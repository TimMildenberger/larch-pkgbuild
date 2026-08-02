pkgname=larch
pkgver=0
pkgrel=0
pkgdesc='A declarative package manager for Arch Linux configured in lua'
arch=('x86_64')
depends=('libalpm.so' 'lua54')
optdepends=()
makedepends=('cargo')
source=(
  'git+https://github.com/TimMildenberger/larch.git'
  'file://config.lua'
)
sha256sums=(
  'SKIP'
  '6a9782cbc0e3cb13aff2496f56a467a220e7ab457871694d8b2b82850ac195dd'
)
backup=('etc/larch/config.lua')
options=('!debug')

build() {
  cd "$srcdir/larch"
  cargo build --release
  ./target/release/larch --print-types > "$srcdir/types.lua"
}

package() {
  cd "$srcdir"
  install -Dm755 "larch/target/release/larch" "$pkgdir/usr/bin/larch"
  install -Dm644 "config.lua" "$pkgdir/etc/larch/config.lua"
  install -Dm644 "types.lua" "$pkgdir/usr/share/larch/types.lua"
}

pkgver() {
  cd "$srcdir/larch"
  printf "r%s.%s" "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"
}
