# move-by-example

[![CI](https://github.com/bynextex/move-by-example/actions/workflows/ci.yml/badge.svg)](https://github.com/bynextex/move-by-example/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-green?style=flat-square)](LICENSE)

A collection of clean, annotated Move programming language examples and architectural patterns for the Sui blockchain. Each module isolates a specific Sui concept with accompanying unit tests.

Sui blockchain üzerinde Move programlama dili için hazırlanmış temiz, açıklamalı örnekler ve mimari tasarım kalıpları koleksiyonu. Her modül belirli bir Sui özelliğini birim testleriyle birlikte inceler.

## Contents / İçerik

1. **hello_world.move**:
   - EN: Module basics, entry functions, and custom event emission (`event::emit`)
   - TR: Temel modül yapısı, entry fonksiyonlar ve özel event yayımı
2. **object_basics.move**:
   - EN: Sui object lifecycle (`UID`, `key`, `store`), owned object creation, transfer, and deletion
   - TR: Sui nesne yaşam döngüsü (`UID`, `key`, `store`), sahip olunan nesne oluşturma, transfer ve silme
3. **capabilities.move**:
   - EN: Capability design pattern (`AdminCap`) for access-controlled privileged functions
   - TR: Erişim kontrolü ve yetkili entrypoint yönetimi için capability (`AdminCap`) tasarım kalıbı
4. **counter_shared.move**:
   - EN: Shared object pattern (`transfer::share_object`) for multi-user concurrent state
   - TR: Çok kullanıcılı eşzamanlı erişim için paylaşılan nesne (`share_object`) deseni
5. **custom_coin.move**:
   - EN: Fungible token standard with one-time witness, `TreasuryCap`, minting, and burning
   - TR: One-time witness ile standart coin tanımlama, `TreasuryCap`, basım ve yakım işlemleri
6. **escrow.move**:
   - EN: Time-locked token escrow with on-chain Clock validation, claim, and refund entrypoints
   - TR: Zincir içi saat doğrulaması, talep ve iade mekanizmalı zaman kilitli emanet kontratı

## Getting Started / Başlangıç

### Prerequisites / Gereksinimler

- Sui CLI (version 1.20+ recommended)

### Build Package / Paketi Derleme

```bash
sui move build
```

### Run Unit Tests / Birim Testleri Çalıştırma

```bash
sui move test
```

## Structure / Yapı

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
