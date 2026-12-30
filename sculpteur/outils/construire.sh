#!/bin/bash
# Prepare l'atelier : telecharge Luau et three.js puis compile l'hote dans $ATELIER (/opt par defaut)
set -e; ici=$(cd "$(dirname "$0")"&&pwd); D=${ATELIER:-/opt}; mkdir -p $D/luau $D/three
cd $D/luau; [ -d luau-0.700 ] || { curl -sSL https://codeload.github.com/luau-lang/luau/tar.gz/refs/tags/0.700|tar xz; }
cmake -S luau-0.700 -B b -DCMAKE_BUILD_TYPE=Release -DLUAU_BUILD_TESTS=OFF -DLUAU_BUILD_CLI=OFF >/dev/null; make -C b -j8 >/dev/null
R=luau-0.700; g++ -O2 -std=c++17 -I$R/VM/include -I$R/Compiler/include -I$R/CodeGen/include -I$R/Common/include "$ici/hote.cpp" -o $D/hote $(find b -name 'libLuau.CodeGen.a') $(find b -name 'libLuau.Compiler.a') $(find b -name 'libLuau.VM.a') $(find b -name 'libLuau.Ast.a') $(find b -name '*Common*.a') -lpthread
cd $D/three; [ -d node_modules/three ] || { npm init -y >/dev/null; npm i three@0.170 >/dev/null; }
echo "atelier pret : $D/hote"
