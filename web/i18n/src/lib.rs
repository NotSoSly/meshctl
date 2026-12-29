// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Óscar García Amor <ogarcia@connectical.com>

//! The panel's `i18n` module, which build.rs makes from its catalogs.

include!(concat!(env!("OUT_DIR"), "/i18n/mod.rs"));
