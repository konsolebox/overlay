# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=7

KONSOLEBOX_SCRIPTS_COMMIT="1bbeebe7ada78deb7de46d7e34f36e58f84ccc72"
KONSOLEBOX_SCRIPTS_EXT=bash
KONSOLEBOX_SCRIPTS_RUBY_SINGLE_TARGETS=(ruby3{3,4} ruby40)
KONSOLEBOX_SCRIPTS_RUBY_TEST_DEPENDENCIES=(test-unit)
KONSOLEBOX_SCRIPTS_TEST=hist.test.rb

inherit konsolebox-scripts

DESCRIPTION="Shows or modifies Bash's history data"
LICENSE="public-domain"
RDEPEND="sys-apps/gawk"
IUSE="nounset"
