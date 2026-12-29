import pytest

from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker
from sqlalchemy.pool import StaticPool

from app.database import Base, get_db
from app.main import app
from app.models import Task


@pytest.fixture
def client():
    engine = create_engine(
        "sqlite://",
        connect_args={"check_same_thread": False},
        poolclass=StaticPool
    )

    TestingSessionLocal = sessionmaker(
        autocommit=False,
        autoflush=False,
        bind=engine
    )

    Base.metadata.create_all(bind=engine)

    def override_get_db():
        db = TestingSessionLocal()
        try:
            yield db
        finally:
            db.close()

    app.dependency_overrides[get_db] = override_get_db

    with TestClient(app) as test_client:
        yield test_client

    app.dependency_overrides.clear()
    engine.dispose()


def test_create_task(client):
    response = client.post(
        "/tasks",
        json={"name": "Prueba CRUD"}
    )

    assert response.status_code == 201
    assert response.json()["name"] == "Prueba CRUD"
    assert response.json()["status"] == "pending"


def test_list_tasks(client):
    client.post("/tasks", json={"name": "Tarea 1"})

    response = client.get("/tasks")

    assert response.status_code == 200
    assert len(response.json()) == 1


def test_get_task(client):
    created = client.post(
        "/tasks",
        json={"name": "Tarea consulta"}
    ).json()

    response = client.get(f"/tasks/{created['id']}")

    assert response.status_code == 200
    assert response.json()["name"] == "Tarea consulta"


def test_update_task(client):
    created = client.post(
        "/tasks",
        json={"name": "Tarea original"}
    ).json()

    response = client.patch(
        f"/tasks/{created['id']}",
        json={"status": "completed"}
    )

    assert response.status_code == 200
    assert response.json()["status"] == "completed"


def test_delete_task(client):
    created = client.post(
        "/tasks",
        json={"name": "Tarea eliminar"}
    ).json()

    response = client.delete(f"/tasks/{created['id']}")

    assert response.status_code == 204

    check = client.get(f"/tasks/{created['id']}")

    assert check.status_code == 404
