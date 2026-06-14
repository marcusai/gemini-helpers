from typing import Any

def get_latest_stable_models(client: Any) -> dict[str, str | None]:
    """
    Fetches active models via the client, filtering out experimental,
    preview, and fine-tuned (-001) models. Categorizes and returns
    the latest stable flash, flash-lite, and pro models.
    """
    flash_models = []
    flash_lite_models = []
    pro_models = []

    for model in client.models.list():
        name = model.name

        # Ignore experimental, preview, and fine-tuned (-001) models
        if "exp" in name.lower() or "preview" in name.lower() or "-001" in name:
            continue

        if "flash-lite" in name.lower():
            flash_lite_models.append(name)
        elif "flash" in name.lower():
            flash_models.append(name)
        elif "pro" in name.lower():
            pro_models.append(name)

    return {
        "latest_flash": sorted(flash_models, reverse=True)[0] if flash_models else None,
        "latest_flash_lite": sorted(flash_lite_models, reverse=True)[0] if flash_lite_models else None,
        "latest_pro": sorted(pro_models, reverse=True)[0] if pro_models else None,
    }