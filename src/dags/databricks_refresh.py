from dataclasses import dataclass

from src.utils.logging import get_logger

logger = get_logger(__name__)


@dataclass(frozen=True)
class DatabricksJobConfig:
    workspace_url: str
    job_id: int
    environment: str


def build_refresh_payload(config: DatabricksJobConfig) -> dict[str, object]:
    logger.info(
        "building_databricks_refresh_payload job_id=%s environment=%s",
        config.job_id,
        config.environment,
    )
    return {
        "job_id": config.job_id,
        "notebook_params": {
            "environment": config.environment,
            "workspace_url": config.workspace_url,
        },
    }
