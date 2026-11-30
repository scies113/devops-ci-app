FROM python:3.12-slim
LABEL org.opencontainers.image.source="https://github.com/scies113/devops-ci-app"
LABEL org.opencontainers.image.description="DevOps CI sample application"
RUN useradd --system --no-create-home app
WORKDIR /opt/devops-ci
COPY app/requirements.txt ./requirements.txt
RUN pip install --no-cache-dir -r requirements.txt
COPY --chown=app:app app/ /opt/devops-ci/app/
USER app
RUN python -c "from app.app import app"
EXPOSE 5000
CMD ["python", "-m", "gunicorn", "--bind", "0.0.0.0:5000", "--access-logfile", "-", "app.app:app"]
