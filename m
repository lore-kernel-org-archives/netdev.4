Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061429;
	b=znhgC8X01pc37vjfsB140lwhUWi7L9aM4u+i0kMVNGYMcMj6gS9rHogKm+rHrGjF6lQZ
	 AQZeY4TJu2vtnvoUeapOy0gy+Z+TJ88c9/BZaLBXlKLvjds5gAldJiyFuvuMx2mwTNAad
	 apDI9O995vVW3oM9iGdaQoRKd0rjf72Gn7qmjl/hVxOf4fN7kUle2icxWfRcBctT3aSK9
	 azY5JXTx/NVXtrhE0D3OvtBvyPvTZDkFFaE/Pxv94OldvGQgwT+Jck+/QyIKMBbiovFMb
	 Fn+vsRnguKKB3swLxYTC5t4qDUaz+PpkUTPqYjoolv+269iEjT6aivgHxm8fWsAuZDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OXPaeX+DyBZVz+e39WWzefxqM2HnAIpi68M3Youw4S0=;
	b=itf7DUrClWX12Sw+nF1CV1gJy5QpzSTMAe8VSdW59UDnGdM2I/ma+OEudbGdlX9uYAZg
	 P6wUU0tR8YugDKxTWZA9ty4NbKI0RMpWraxI1Av+WPvhysz3tLmROFHA8pXUCHnMUIs3c
	 J0pZ7FBCM58Dhe6QWUfuRkQnPqEDI+zFy7UsQUvwZgS436gcjkpzny+5Mb95DjIKq3QWu
	 vzRI06nXPoy1NFIx51D2ANqd5fKF1yU34Dw93kbTwikcY/qBI8tTlrB52UQSH9785MUNh
	 FebejmR+nB6zE/JF31IkwtyZglnf4MOQhoD6SjZgxBUNtpMufg/ELFtazPxMgtNMgBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bkn94xJ1;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE267606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE267606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bkn94xJ1
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04fab527eso80934835ad.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796061428; x=1796666228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXPaeX+DyBZVz+e39WWzefxqM2HnAIpi68M3Youw4S0=;
        b=Bkn94xJ1zEP6cq3YL2LXnotQthR6YM169pQvEYIWAmjPHYwD1zDWv2frufuS2hXHL+
         7+qoWsV+f5WOGdNoTVXlGtZGT2bDjXvCXjIXUucJb7n0epEUWDLGyT/m1medKi7zPQ6M
         c5m1fZda+STTQqirBl7p/VDo+wR1cTfLDjZy0cIE07eeoYWHnVEbl5Cjj27HPSg61Bfn
         qkPldCpY1DOPL7RRwoaaJtkhfITeGS2Xz57JmIsX7ZChSERv7DcnBy+qCYF+yqSUamd6
         Xg5YgKzPfKLjlZHsiEswV2Tq6hvUS4Cl2Be4rbD9i5aO/jtiTfj7TtN9ZA7e0eqFXgDq
         5uog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061428; x=1796666228;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXPaeX+DyBZVz+e39WWzefxqM2HnAIpi68M3Youw4S0=;
        b=1y5XoArBspYxc+2ciCDVA7RFl86XX6UP54LKsbYj1H66xik4/Yj/5VGSy0PquoBBxI
         5tKguPz95cGsZPVZ7JNwSlsSBt73v+BoUcz82FLvHYNGIRAapvwykqRPDTALZJh4xsez
         +VoaE69rHl0A2GIt+qxd0c8GSQRmEocNkwYSeXZNOYG+j8ojDX11gXbloNOGAmcsKDWR
         CAWyh0N+EdE7BWAGKtsDMx3U/KxCheOLATLw0lAGp1uOlDQ9eFEXDEGkpV+o4CDABvxL
         yLjJelDF2nYn+8UWp+Trm9vbkYYJzqqUg4sl1upKYztl6fRJv6iwhJUqb61WYONZfHYL
         5dlw==
X-Gm-Message-State: APuU4Z/0zm48IMGMFi/Zle6MPNTjHgmPZjjaStyYXmYGX2hVlkxFlJjo
	2goLEbaIWqYu6UbuEgmiMwFuQIRJWQZuJkCia5CwnLqM8txtyIMbSp0RXFkiUVahtF5AiFkO14k
	xO7iWcSI=
X-Gm-Gg: AZFdTZcPXIlx6RjZFsGNA+hN85oFoV+XsPObVz+1/ZyFPmP4fVIVkHau0wjiz+ECdpY
	CZbDkEV5VrSpXnmS2CkSays0YyzQ159F4TDnW7vhJJJo/r1tPUuDs92JyvregoN6pYnPHmDKIfi
	vVbb+dnz0oqmXS4G3rsnilVIohKsQG846rCStquOZ0rfsFvR9IKDTjFtr+G//Yo1IyzdzDbOMaw
	PliwcD0mSxLt01VEO0NnYfGEoAikQNz4d1AGFZg7jMjSZJvrmxof27bipFfxLONrhVx/PauvHOg
	hFHIXlLMFa/+3OzW6Pg1YfCJG+bKl8zy2GdZkj//acnuzPZ317M9eFJHKL6aHdUceUCj77mtLmk
	gaGjIW4M1M36gwEalT/mqIKDA/+lDG8eSu1Xt9q/+Xs0er6fb2JQjI5dBhjqpq+PI/vfdlwOznH
	k0/xzr464ogBQboHmsfnsJxMaWXd1PjnsLngC8WFASvVaNMhvukPUgnQiGzzXsNfvOgIv31VZMr
	ThH2NGvtAj6KsPbXG084DevdUb8k0rzx2a3dpTa7rd+4vXpNyshLR6Yoyo83Ka7P45uzDqeoWJS
	AKQ+MD3232PNKu1yS9sweo9/PwJ16OAyXA1E8Np45yvz5CQ6370UQRYgc77RJWirGo9M
X-Received: by 2002:a17:903:4b0c:b0:2e2:d77b:e586 with SMTP id d9443c01a7336-2f03f26bea1mr336511905ad.60.1796061428296;
        Mon, 30 Nov 2026 09:57:08 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0f5a31dcasm72384895ad.66.2026.11.30.09.57.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:57:07 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	jhs@mojatatu.com,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next v2 1/3] configure: drop leftovers from removed iptables action
Date: Mon, 30 Nov 2026 09:57:03 -0800
Message-ID: <20261130175706.336492-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 45dc10463dd5 ("remove support for iptables action") deleted
tc/m_ipt.c and tc/m_xt.c but left the build glue for them behind.

check_xt_old() and check_xt_old_internal_h() probed for xtables older
than iptables 1.4.5 (2009); nothing has read TC_CONFIG_XT_OLD or
TC_CONFIG_XT_OLD_H since. include/xt-internal.h was the private header
they looked for and is now unused. $IPTC and $IPTL in check_xt() were
never assigned. tc/Makefile still had rules to build m_xt.so and
m_xt_old.so from the deleted sources.

No change to the generated config.mk.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 configure             | 74 ++-----------------------------------------
 include/xt-internal.h | 67 ---------------------------------------
 tc/Makefile           | 13 --------
 3 files changed, 2 insertions(+), 152 deletions(-)
 delete mode 100644 include/xt-internal.h

diff --git a/configure b/configure
index 4e68dd44..d81a6a81 100755
--- a/configure
+++ b/configure
@@ -35,7 +35,7 @@ check_xtables()
 
 check_xt()
 {
-    #check if we have xtables from iptables >= 1.4.5.
+    #check that the xtables library is usable
     cat >$TMPDIR/ipttest.c <<EOF
 #include <xtables.h>
 #include <linux/netfilter.h>
@@ -55,7 +55,7 @@ int main(int argc, char **argv)
 }
 EOF
 
-    if $CC -I$INCLUDE $IPTC -o $TMPDIR/ipttest $TMPDIR/ipttest.c $IPTL \
+    if $CC -I$INCLUDE -o $TMPDIR/ipttest $TMPDIR/ipttest.c \
 	$(${PKG_CONFIG} xtables --cflags --libs) -ldl >/dev/null 2>&1; then
 	echo "TC_CONFIG_XT:=y" >>$CONFIG
 	echo "using xtables"
@@ -63,74 +63,6 @@ EOF
     rm -f $TMPDIR/ipttest.c $TMPDIR/ipttest
 }
 
-check_xt_old()
-{
-    # bail if previous XT checks has already succeeded.
-    grep -q TC_CONFIG_XT $CONFIG && return
-
-    #check if we don't need our internal header ..
-    cat >$TMPDIR/ipttest.c <<EOF
-#include <xtables.h>
-char *lib_dir;
-unsigned int global_option_offset = 0;
-const char *program_version = XTABLES_VERSION;
-const char *program_name = "tc-ipt";
-struct afinfo afinfo = {
-	.libprefix      = "libxt_",
-};
-
-void exit_error(enum exittype status, const char *msg, ...)
-{
-}
-
-int main(int argc, char **argv) {
-
-	return 0;
-}
-
-EOF
-
-    if $CC -I$INCLUDE $IPTC -o $TMPDIR/ipttest $TMPDIR/ipttest.c $IPTL -ldl >/dev/null 2>&1; then
-	echo "TC_CONFIG_XT_OLD:=y" >>$CONFIG
-	echo "using old xtables (no need for xt-internal.h)"
-    fi
-    rm -f $TMPDIR/ipttest.c $TMPDIR/ipttest
-}
-
-check_xt_old_internal_h()
-{
-    # bail if previous XT checks has already succeeded.
-    grep -q TC_CONFIG_XT $CONFIG && return
-
-    #check if we need our own internal.h
-    cat >$TMPDIR/ipttest.c <<EOF
-#include <xtables.h>
-#include "xt-internal.h"
-char *lib_dir;
-unsigned int global_option_offset = 0;
-const char *program_version = XTABLES_VERSION;
-const char *program_name = "tc-ipt";
-struct afinfo afinfo = {
-	.libprefix      = "libxt_",
-};
-
-void exit_error(enum exittype status, const char *msg, ...)
-{
-}
-
-int main(int argc, char **argv) {
-
-	return 0;
-}
-
-EOF
-	if $CC -I$INCLUDE $IPTC -o $TMPDIR/ipttest $TMPDIR/ipttest.c $IPTL -ldl >/dev/null 2>&1; then
-	    echo "using old xtables with xt-internal.h"
-	    echo "TC_CONFIG_XT_OLD_H:=y" >>$CONFIG
-	fi
-	rm -f $TMPDIR/ipttest.c $TMPDIR/ipttest
-}
-
 check_lib_dir()
 {
 	LIBDIR=$(echo $LIBDIR | sed "s|\${prefix}|$PREFIX|")
@@ -501,8 +433,6 @@ check_xtables
 if ! grep -q TC_CONFIG_NO_XT $CONFIG; then
 	echo -n " IPT	"
 	check_xt
-	check_xt_old
-	check_xt_old_internal_h
 
 	echo -n " IPSET  "
 	check_ipset
diff --git a/include/xt-internal.h b/include/xt-internal.h
deleted file mode 100644
index 07216140..00000000
--- a/include/xt-internal.h
+++ /dev/null
@@ -1,67 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _XTABLES_INTERNAL_H
-#define _XTABLES_INTERNAL_H 1
-
-#ifndef XT_LIB_DIR
-#	define XT_LIB_DIR "/lib/xtables"
-#endif
-
-/* protocol family dependent information */
-struct afinfo {
-	/* protocol family */
-	int family;
-
-	/* prefix of library name (ex "libipt_" */
-	char *libprefix;
-
-	/* used by setsockopt (ex IPPROTO_IP */
-	int ipproto;
-
-	/* kernel module (ex "ip_tables" */
-	char *kmod;
-
-	/* optname to check revision support of match */
-	int so_rev_match;
-
-	/* optname to check revision support of match */
-	int so_rev_target;
-};
-
-enum xt_tryload {
-	DONT_LOAD,
-	DURING_LOAD,
-	TRY_LOAD,
-	LOAD_MUST_SUCCEED
-};
-
-struct xtables_rule_match {
-	struct xtables_rule_match *next;
-	struct xtables_match *match;
-	/* Multiple matches of the same type: the ones before
-	   the current one are completed from parsing point of view */
-	unsigned int completed;
-};
-
-extern char *lib_dir;
-
-extern void *fw_calloc(size_t count, size_t size);
-extern void *fw_malloc(size_t size);
-
-extern const char *modprobe_program;
-extern int xtables_insmod(const char *modname, const char *modprobe, int quiet);
-extern int load_xtables_ko(const char *modprobe, int quiet);
-
-/* This is decleared in ip[6]tables.c */
-extern struct afinfo afinfo;
-
-/* Keeping track of external matches and targets: linked lists.  */
-extern struct xtables_match *xtables_matches;
-extern struct xtables_target *xtables_targets;
-
-extern struct xtables_match *find_match(const char *name, enum xt_tryload,
-					struct xtables_rule_match **match);
-extern struct xtables_target *find_target(const char *name, enum xt_tryload);
-
-extern void _init(void);
-
-#endif /* _XTABLES_INTERNAL_H */
diff --git a/tc/Makefile b/tc/Makefile
index 6264a772..0e48ba38 100644
--- a/tc/Makefile
+++ b/tc/Makefile
@@ -132,24 +132,11 @@ install: all
 	for i in $(TCSO); \
 	do install -m 755 $$i $(MODDESTDIR); \
 	done
-	if [ ! -f $(MODDESTDIR)/m_ipt.so ]; then \
-	if [ -f $(MODDESTDIR)/m_xt.so ]; \
-		then ln -s m_xt.so $(MODDESTDIR)/m_ipt.so ; \
-	elif [ -f $(MODDESTDIR)/m_xt_old.so ]; \
-		then ln -s m_xt_old.so $(MODDESTDIR)/m_ipt.so ; \
-	fi; \
-	fi
 
 clean:
 	rm -f $(TCOBJ) $(TCLIB) libtc.a tc *.so emp_ematch.tab.h; \
 	rm -f emp_ematch.tab.*
 
-m_xt.so: m_xt.c
-	$(QUIET_CC)$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) -shared -fpic -o m_xt.so m_xt.c $$($(PKG_CONFIG) xtables --cflags --libs)
-
-m_xt_old.so: m_xt_old.c
-	$(QUIET_CC)$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) -shared -fpic -o m_xt_old.so m_xt_old.c $$($(PKG_CONFIG) xtables --cflags --libs)
-
 em_ipset.o: CFLAGS += $$($(PKG_CONFIG) xtables --cflags)
 
 em_ipt.o: CFLAGS += $$($(PKG_CONFIG) xtables --cflags)
-- 
2.53.0

