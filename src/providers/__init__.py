"""
Providers de IA (lazy loading multiplataforma)

Evita importar SDKs pesados (ex.: openai, anthropic) durante a abertura da
janela ou no modo de teste visual (economia de RAM e boot mais rapido).
"""

import importlib
from .base_provider import BaseAIProvider

_PROVIDER_MAP = {
    'openai': ('.openai_provider', 'OpenAIProvider'),
    'anthropic': ('.anthropic_provider', 'AnthropicProvider'),
    'deepseek': ('.deepseek_provider', 'DeepSeekProvider'),
}

__all__ = [
    'BaseAIProvider',
    'OpenAIProvider',
    'AnthropicProvider',
    'DeepSeekProvider',
    'get_provider',
]


def _load_provider_class(provider_name: str):
    key = provider_name.lower()
    if key not in _PROVIDER_MAP:
        raise ValueError(f"Provider '{provider_name}' nao encontrado")
    module_name, class_name = _PROVIDER_MAP[key]
    module = importlib.import_module(module_name, package=__name__)
    return getattr(module, class_name)


def __getattr__(name: str):
    """Compatibilidade com `from src.providers import OpenAIProvider` sob demanda."""
    for module_name, class_name in _PROVIDER_MAP.values():
        if name == class_name:
            module = importlib.import_module(module_name, package=__name__)
            return getattr(module, class_name)
    raise AttributeError(f"module {__name__!r} has no attribute {name!r}")


def get_provider(provider_name: str, config: dict):
    """Factory para obter provider por nome com carregamento sob demanda."""
    provider_class = _load_provider_class(provider_name)
    return provider_class(config)
