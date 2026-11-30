# move-by-example

[![CI](https://github.com/bynextex/move-by-example/actions/workflows/ci.yml/badge.svg)](https://github.com/bynextex/move-by-example/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-green?style=flat-square)](LICENSE)

A collection of clean, annotated Move programming language examples and architectural patterns for the Sui blockchain. Each module isolates a specific Sui concept with accompanying unit tests.

Sui blockchain uzerinde Move programlama dili icin hazirlanmis temiz, aciklamali ornekler ve mimari tasarim kaliplari koleksiyonu. Her modul belirli bir Sui ozelligini birim testleriyle birlikte inceler.

## Contents / Icerik

1. **hello_world.move**:
   - EN: Module basics, entry functions, and custom event emission (`event::emit`)
   - TR: Temel modul yapisi, entry fonksiyonlar ve ozel event yayimi
2. **object_basics.move**:
   - EN: Sui object lifecycle (`UID`, `key`, `store`), owned object creation, transfer, and deletion
   - TR: Sui nesne yasam dongusu (`UID`, `key`, `store`), sahip olunan nesne olusturma, transfer ve silme
3. **capabilities.move**:
   - EN: Capability design pattern (`AdminCap`) for access-controlled privileged functions
   - TR: Erisim kontrolu ve yetkili entrypoint yonetimi icin capability (`AdminCap`) tasarim kalibi
4. **counter_shared.move**:
   - EN: Shared object pattern (`transfer::share_object`) for multi-user concurrent state
   - TR: Cok kullanicili eszamanli erisim icin paylasilan nesne (`share_object`) deseni
5. **custom_coin.move**:
   - EN: Fungible token standard with one-time witness, `TreasuryCap`, minting, and burning
   - TR: One-time witness ile standart coin tanimlama, `TreasuryCap`, basim ve yakim islemleri
6. **escrow.move**:
   - EN: Time-locked token escrow with on-chain Clock validation, claim, and refund entrypoints
   - TR: Zincir ici saat dogrulamasi, talep ve iade mekanizmali zaman kilitli emanet kontrati

## Getting Started / Baslangic

### Prerequisites / Gereksinimler

- Sui CLI (version 1.20+ recommended)

### Build Package / Paketi Derleme

```bash
sui move build
```

### Run Unit Tests / Birim Testleri Calistirma

```bash
sui move test
```

## Structure / Yapi

```text
move-by-example/
├── sources/
│   ├── hello_world.move
│   ├── object_basics.move
│   ├── capabilities.move
│   ├── counter_shared.move
│   ├── custom_coin.move
│   └── escrow.move
├── tests/
│   └── example_tests.move
├── Move.toml
├── LICENSE
└── README.md
```

## License

MIT License. See LICENSE for details.

Author: bynextex (https://github.com/bynextex) | X: https://x.com/kuntekul
