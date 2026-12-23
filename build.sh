#!/bin/bash
cargo build --release  --target wasm32-unknown-unknown && \
echo "wasm..." && \
wasm-bindgen --out-name fake_life   --out-dir docs   --target web target/wasm32-unknown-unknown/release/fake_life.wasm && \
ls -l docs &&
echo "opt..." && \
wasm-opt -Oz --output optimized.wasm docs/fake_life_bg.wasm &&  \
mv -f optimized.wasm docs/fake_life_bg.wasm && \
ls -l docs && \
echo "assets..." && \
cp -a assets docs/


