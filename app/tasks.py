from app.celery_app import celery_app


@celery_app.task(name="taskforceit.health_check")
def health_check():
    return {
        "status": "ok",
        "worker": "celery",
        "project": "DevOps-TaskForceIT-Ceron"
    }
