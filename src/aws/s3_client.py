from collections.abc import Iterable
from typing import Protocol

from src.utils.logging import get_logger

logger = get_logger(__name__)


class S3ClientProtocol(Protocol):
    def list_objects_v2(self, **kwargs: object) -> dict[str, object]:
        ...


def list_keys(
    bucket: str,
    prefix: str,
    s3_client: S3ClientProtocol,
    max_keys: int = 1000,
) -> list[str]:
    logger.info("listing_s3_keys bucket=%s prefix=%s", bucket, prefix)
    response = s3_client.list_objects_v2(
        Bucket=bucket,
        Prefix=prefix,
        MaxKeys=max_keys,
    )
    contents = response.get("Contents", [])

    if not isinstance(contents, Iterable):
        return []

    keys: list[str] = []
    for item in contents:
        if isinstance(item, dict) and isinstance(item.get("Key"), str):
            keys.append(item["Key"])

    return keys
