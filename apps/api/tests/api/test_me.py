from uuid import UUID

from sqlalchemy import text

from app.core.security import AccountContext, current_account
from app.db.session import get_session

A = "11111111-1111-1111-1111-111111111111"


def _login(app, db_session, email="priya@example.com"):
    app.dependency_overrides[current_account] = lambda: AccountContext(UUID(A), email)
    app.dependency_overrides[get_session] = lambda: db_session


async def test_first_call_creates_account(app, client, db_session):
    _login(app, db_session)
    r = await client.get("/v1/me")
    assert r.status_code == 200
    body = r.json()
    assert body["display_name"] == "priya" and body["language"] == "en"
    assert body["id"] == A and body["email"] == "priya@example.com"
    assert body["created_at"]


async def test_second_call_is_idempotent(app, client, db_session):
    _login(app, db_session)
    r1 = await client.get("/v1/me")
    r2 = await client.get("/v1/me")
    assert r1.json() == r2.json()
    count = (await db_session.execute(text("select count(*) from accounts"))).scalar_one()
    assert count == 1


async def test_existing_display_name_is_not_overwritten(app, client, db_session):
    await db_session.execute(
        text("insert into accounts (id, display_name) values (:i, 'Custom')"), {"i": A}
    )
    _login(app, db_session)
    assert (await client.get("/v1/me")).json()["display_name"] == "Custom"


async def test_missing_email_leaves_display_name_null(app, client, db_session):
    _login(app, db_session, email=None)
    body = (await client.get("/v1/me")).json()
    assert body["display_name"] is None and body["email"] is None


async def test_current_account_row_creates_row_for_new_account(app, client, db_session):
    """Any route writing account-owned rows depends on current_account_row (FK to accounts)."""
    from typing import Annotated

    from fastapi import Depends

    from app.features.me.dependencies import CurrentAccount, current_account_row

    seen = []

    @app.post("/v1/probe-write")
    async def _(current: Annotated[CurrentAccount, Depends(current_account_row)]):
        seen.append(current)
        # A write that needs the account row (FK members.account_id -> accounts.id).
        await db_session.execute(
            text("insert into members (account_id, name, relation) values (:a, 'x', 'self')"),
            {"a": current.account.id},
        )
        return {"id": str(current.account.id)}

    _login(app, db_session)
    before = (await db_session.execute(text("select count(*) from accounts"))).scalar_one()
    assert before == 0
    r = await client.post("/v1/probe-write")
    assert (r.status_code, r.json()) == (200, {"id": A})
    assert seen[0].ctx == AccountContext(UUID(A), "priya@example.com")
    assert seen[0].account.display_name == "priya"
    rows = (await db_session.execute(text("select id from accounts"))).scalars().all()
    assert [str(i) for i in rows] == [A]


async def test_current_account_row_requires_auth(app, client):
    from typing import Annotated

    from fastapi import Depends

    from app.features.me.dependencies import CurrentAccount, current_account_row

    @app.post("/v1/probe-write-2")
    async def _(current: Annotated[CurrentAccount, Depends(current_account_row)]):
        return {}

    r = await client.post("/v1/probe-write-2")
    assert (r.status_code, r.json()["error"]["code"]) == (401, "auth_required")


async def test_me_requires_auth(client):
    r = await client.get("/v1/me")
    assert (r.status_code, r.json()["error"]["code"]) == (401, "auth_required")
    assert r.headers["www-authenticate"] == "Bearer"


# --- beta seat cap -------------------------------------------------------------------------

B = "22222222-2222-2222-2222-222222222222"
C = "33333333-3333-3333-3333-333333333333"


async def _count(db_session) -> int:
    return (await db_session.execute(text("select count(*) from accounts"))).scalar_one()


def _cap(app, n):
    app.state.settings = app.state.settings.model_copy(update={"beta_max_accounts": n})


async def _seed(db_session, *ids):
    for i in ids:
        await db_session.execute(text("insert into accounts (id) values (:i)"), {"i": i})


async def test_beta_under_cap_creates_account(app, client, db_session):
    _cap(app, 2)
    await _seed(db_session, B)
    _login(app, db_session)
    assert (await client.get("/v1/me")).status_code == 200
    assert await _count(db_session) == 2


async def test_beta_at_cap_new_account_gets_403_and_no_row(app, client, db_session):
    _cap(app, 1)
    await _seed(db_session, B)
    _login(app, db_session)
    r = await client.get("/v1/me")
    assert r.status_code == 403
    assert r.json()["error"]["code"] == "beta_full"
    assert r.json()["error"]["message_key"] == "error.beta_full"
    assert await _count(db_session) == 1


async def test_beta_existing_account_still_works_over_cap(app, client, db_session):
    _cap(app, 1)
    await _seed(db_session, A, B)
    _login(app, db_session)
    assert (await client.get("/v1/me")).status_code == 200


async def test_beta_no_cap_is_unlimited(app, client, db_session):
    _cap(app, None)
    await _seed(db_session, B, C)
    _login(app, db_session)
    assert (await client.get("/v1/me")).status_code == 200
    assert await _count(db_session) == 3


async def test_beta_deleted_account_frees_a_seat(app, client, db_session):
    _cap(app, 1)
    await _seed(db_session, B)
    await db_session.execute(text("delete from accounts where id = :i"), {"i": B})
    await db_session.execute(text("insert into deleted_accounts (id) values (:i)"), {"i": B})
    _login(app, db_session)
    assert (await client.get("/v1/me")).status_code == 200


async def test_beta_full_blocks_rate_limited_routes_without_storing_usage(app, client, db_session):
    _cap(app, 1)
    await _seed(db_session, B)
    _login(app, db_session)
    r = await client.get("/v1/products/barcode/8901058000290")
    assert r.status_code == 403 and r.json()["error"]["code"] == "beta_full"
    assert await _count(db_session) == 1
