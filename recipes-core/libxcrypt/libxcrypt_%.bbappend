# if vmsep is in distro features, we need a static libxycryp, so we can build
# a static busybox. The end result of this is:
#    EXTRA_OECONF:remove = "--disable-static"
EXTRA_OECONF:remove = "${@bb.utils.contains('DISTRO_FEATURES', 'vmsep', '--disable-static', '', d)}"

# With static libraries enabled, TESTS also lists the symbols-static.pl and
# symbols-renames.pl scripts. They are build-tree checks in ${S}, which the
# OE-core ptest install can't find in ${B}, so leave them out.
LIBXCRYPT_PTEST_SKIP:append = "${@bb.utils.contains('DISTRO_FEATURES', 'vmsep', ' test/symbols-static.pl test/symbols-renames.pl', '', d)}"
