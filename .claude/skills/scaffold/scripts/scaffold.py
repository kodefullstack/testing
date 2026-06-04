#!/usr/bin/env python3
"""
Scaffold script — buat struktur folder dan file kosong untuk feature baru.
Usage: python scaffold.py <feature> <subfeature> [--models m1,m2] [--entities e1,e2] [--usecases u1,u2]

Contoh:
  python scaffold.py auth login --models login_response_model --entities login_entity --usecases login_submit
  python scaffold.py theme theme --models theme_config_model,theme_request_model --entities theme_config_entity,theme_request_entity --usecases theme_config,theme_load,theme_change,theme_current_time
"""

import os
import sys
import argparse

BASE = "lib/features"


def touch(path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    if not os.path.exists(path):
        open(path, "w").close()
        print(f"  created: {path}")
    else:
        print(f"  exists:  {path}")


def scaffold(feature, subfeature, models, entities, usecases):
    f = feature
    s = subfeature
    base = f"{BASE}/{f}"

    print(f"\n=== Scaffolding {f}.{s} ===\n")

    # Data layer
    touch(f"{base}/data/datasources/{s}/{s}_datasource.dart")
    touch(f"{base}/data/datasources/{s}/{s}_datasource_impl.dart")

    for model in models:
        touch(f"{base}/data/models/{s}/{model}/{model}.dart")

    touch(f"{base}/data/repositories/{s}_repository_impl.dart")

    # Domain layer
    for entity in entities:
        touch(f"{base}/domain/entities/{s}/{entity}/{entity}.dart")

    touch(f"{base}/domain/repositories/{s}_repository.dart")

    for usecase in usecases:
        touch(f"{base}/domain/usecases/{s}/{usecase}_usecase.dart")

    # Presentation layer
    touch(f"{base}/presentation/blocs/{s}/{s}_bloc.dart")
    touch(f"{base}/presentation/blocs/{s}/{s}_event.dart")
    touch(f"{base}/presentation/blocs/{s}/{s}_state.dart")
    touch(f"{base}/presentation/pages/{s}/{s}_page.dart")

    print(f"\n=== Selesai! ===")
    print(f"\nLanjutkan dengan:")
    print(f"  1. /domain  → isi entity, repository abstract, usecase")
    print(f"  2. /data    → isi datasource, model, repository impl")
    print(f"  3. /presentation → isi event, state, bloc, page")
    print(f"  4. /injector → daftarkan ke GetIt")
    print(f"  5. /route   → daftarkan route")
    print(f"  6. /test    → buat unit test")


def main():
    parser = argparse.ArgumentParser(description="Scaffold Flutter Clean Architecture feature")
    parser.add_argument("feature", help="Feature name (e.g. auth)")
    parser.add_argument("subfeature", help="Subfeature name (e.g. login)")
    parser.add_argument("--models", default="", help="Comma-separated model names (e.g. login_response_model)")
    parser.add_argument("--entities", default="", help="Comma-separated entity names (e.g. login_entity)")
    parser.add_argument("--usecases", default="", help="Comma-separated usecase action names (e.g. login_submit)")

    args = parser.parse_args()

    feature = args.feature.strip()
    subfeature = args.subfeature.strip()

    models = [m.strip() for m in args.models.split(",") if m.strip()] if args.models else [f"{subfeature}_response_model"]
    entities = [e.strip() for e in args.entities.split(",") if e.strip()] if args.entities else [f"{subfeature}_entity"]
    usecases = [u.strip() for u in args.usecases.split(",") if u.strip()] if args.usecases else [f"{subfeature}_load"]

    scaffold(feature, subfeature, models, entities, usecases)


if __name__ == "__main__":
    main()
