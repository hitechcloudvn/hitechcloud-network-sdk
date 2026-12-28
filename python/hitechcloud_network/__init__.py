"""Official Python SDK for HiTechCloud Network.

Docs: https://developers.hitechcloud.vn/sdk
"""

from ._runtime import (
    DEFAULT_BASE_URL,
    ENV_ENV,
    ENV_KEY,
    ENV_SECRET,
    ENV_URL,
    PRESETS,
    VERSION,
    ApiError,
    AuthenticationError,
    ConfigurationError,
    ConflictError,
    NetworkError,
    NotFoundError,
    PermissionDeniedError,
    RateLimitError,
    ServerError,
    TimeoutError,
    Transport,
    ValidationError,
    resolve_preset,
)
from .client import Network
from .products import PRODUCTS, Product, filter_services_by_product, product

__version__ = VERSION

__all__ = [
    "Network",
    "PRODUCTS",
    "Product",
    "filter_services_by_product",
    "product",
    "Transport",
    "ApiError",
    "AuthenticationError",
    "ConfigurationError",
    "ConflictError",
    "NetworkError",
    "NotFoundError",
    "PermissionDeniedError",
    "RateLimitError",
    "ServerError",
    "TimeoutError",
    "ValidationError",
    "DEFAULT_BASE_URL",
    "ENV_URL",
    "ENV_KEY",
    "ENV_SECRET",
    "ENV_ENV",
    "PRESETS",
    "resolve_preset",
    "VERSION",
]
