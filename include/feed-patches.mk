# SPDX-License-Identifier: GPL-2.0-only
#
# Repository-local build hook: apply the patches kept under patches/feeds/ to
# the feed checkouts before prepare-tmpinfo scans package metadata.
# Idempotent: already-applied patches are detected and skipped.

.PHONY: feed-patches

feed-patches:
	@bash $(TOPDIR)/scripts/apply-feed-patches.sh

prepare-tmpinfo: feed-patches
