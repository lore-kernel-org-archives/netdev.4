Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059432;
	b=WPAaNUvymPZbb5twRpdF+iYfbRA93IyZivKDR4UYbuAv5a6nSdZz6wON7q2JyG7feJdN
	 zJ9iqg1foQ0OUrKQQ9BL0YYKqqJjuVIbWBM/VO4L+CWSHrbuXc2IrdDiyLxyhnXqSy+3I
	 hxRQlyNd22ddyFFTNa/BUla46Wf2Px15pNxt3DwbaskV8HZj3AFT2jn1YVSA7rnBP4sKQ
	 tCvvRbbTN3/iAvKxYsJvwmMDSGnHRW9z0ZOXaTpn0o9azIJYpI/BZkSbbOrDbEEIUJ8Ev
	 7c1CMM4tR/lsdt6cxx4FYJG3qJ401xzoPtknB6wkoKctqZAwDqvvPVwwomHFJ+q2JnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZD6+gbxY9TQkGJSOwILG6XqpdnAHGlKFQEatC9aWPDs=;
	b=zgBIE08Spz51mFxCTczYlgqZqdp7/cUcvuMlDkUnTh6Ffg6/ZrZ90ZsE4vaMT/ngaRIW
	 ecE/n5Pjt6QuNiZiTag7vS2DGh5jAM1PeloZMC4RfgCQPz4MTvwOfy5ZCJHQJvzEKxqoZ
	 4Uqg15ooirrB4NfhFCkG75XBsc15lI7s07bTpXQH60cHXXncwrwUtbzPJ9ITKYbv9sBYe
	 3utjIpu4XeaW8zK5+MU48PapoI+GqLHlvuo0BE0MIXMpAbQ3JL5Xi3xevdVQQmklF4KZQ
	 eYjJu6pkPSaNBWbaRGF+xmxz2qtpTlsdCeevTYHFqO8VAov9WQ62ejgiSdF/zKDbHYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aay79G8T;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D81A606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D81A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aay79G8T
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1328664a91.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796059432; x=1796664232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZD6+gbxY9TQkGJSOwILG6XqpdnAHGlKFQEatC9aWPDs=;
        b=aay79G8T1H7oqI9pqBr1lJuCa4OrFCR4SsisKwALkpIc3kaIJXQ+t8SxOT67y+dROE
         pI54JhtYR9xOYOtv6BckDcZ4QDynlcwotbrEt4171zit/v8+YhZV3BI87/KZ18mRLs+n
         gV8dzDNOb1L3Ss1p+dsbxsnRmm9XJCvbn2+EB5fVY1ASTFBiix/MFCYDbo8CJOab77ky
         xNQdHOMGMo0FaMw6bT8a01WaZ1eCdO7i9saOplE4vfdXZOCJBkvm1CB5ntUDpQ/eXpJo
         618DBcWtuX3OTV5bFmIP3aVdfnJORUBmvkyY3hLrB0+Q4SzmkyY3ZsF/w66Bw5o6bAjp
         3AXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059432; x=1796664232;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZD6+gbxY9TQkGJSOwILG6XqpdnAHGlKFQEatC9aWPDs=;
        b=r4K3ne/WL1BfBNW3dPbaXsAE50A0pfjgxn0oWnpoxBcTZRPEuhUFHDNVz7MkHc97CO
         2GZVmemUIfdhAfp2hxEbg8ScdZcksBHb+F1qzopGazFymLRdQp/8TVKZCY/XhVdWN5Yw
         V/baYzOci5ux37OgXEY4XeGjPNILUBzmDHVufEi1uqZuVSCkOPsWfvimOlVjiNeVwTAS
         +KdOjI1LtZBfGMji3oUlMUXrizcK8A9p5Kr7oAzywHACVQdXc3gjfTtia4GAw/3I+w5f
         nop/NvgRGlf570GwRtuqiIyWoSUVJT8j1M8df+JJEii2+G11cq2T9lIa/piRUG6N3Jju
         7gsw==
X-Gm-Message-State: APuU4Z++BvLEnTt5/0Ni4Jz0BSqAEhj86Y3fTLCAqd3/av4Qimha/8ji
	2vxdQ5WSY3JXXwD04Awn6Sp0GiMXKpHVOszgNupUug6Mmfn70rAmXzLecJTLL3tCMTTkKZtb6Wy
	EAHNyxwE=
X-Gm-Gg: AZFdTZdERY8609jLCFwWZV8JosqwpyruwlZNpI29aVPvAu37rH1J3Q3M5idbDGvvaqw
	Il4lUCcfIM+DyCukDjnSKFrYoUU4oU3LhQIaEu1C/bBV1nH0rSw8qpGOMn6R3xBsxREwKdhjk8O
	5JNyPfRjT1Sn8bTP7NKL8YLZ+W42DRmGIirxy1/ooP4BTQpEIqhpm7VUIZdOst1Ywdpy1TjuAkb
	Ep7hDGTNCk+ONS+NBviDOXD11wRIaS5ayJ+iZ1Vl4VRv33ZI42TO1Wrdt9uNZUIdRoscn0gl3q4
	FIHCyyNtWcYBJQEg+xDS2OvfxjSToy2c2twpyEu40Upi7SzCe2XR92HalvetWX3dJ6IB/Eyw1OV
	BhvWUMbCRJSU1SroXv2MTj1BdwmnxH7IPzW+usGPQB2FLeOzIk5E0nXIlgx93wBxjvD5AFdu4pP
	do7l5K1P50NPiyoetpLhugPlHQQMN37YWDWIF2n9U9rsYxEPMvVLTlcavrG8Q1ayJr0VyBnERfO
	8R1DA63C3zUiI2YLEXlBzzpK8lPbF+NbIF5iAdRDs1s0ry9Pq2QsCjid0nLJQnsTL5J2cHWEQA/
	VV1T9wH06Hx3FCQDxoJ8m0KhBNYzJhgLjFIP2Z0IP2iCv3ZFri5BkHij5QbI4m3Rju+8
X-Received: by 2002:a17:90b:5350:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b41c8fe153mr32054152a91.23.1796059431711;
        Mon, 30 Nov 2026 09:23:51 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm54295494a91.13.2026.11.30.09.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:23:51 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	jhs@mojatatu.com,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 1/2] configure: drop leftovers from removed iptables/xtables support
Date: Mon, 30 Nov 2026 09:23:48 -0800
Message-ID: <20261130172349.209692-1-stephen@networkplumber.org>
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
tc/m_ipt.c and tc/m_xt.c, but left a trail of build glue behind.

 - check_xt_old() and check_xt_old_internal_h() probed for xtables
   from before iptables 1.4.5 (2009). Nothing has consumed the
   resulting TC_CONFIG_XT_OLD and TC_CONFIG_XT_OLD_H symbols since
   that commit, so both tests only slowed configure down.
 - include/xt-internal.h was the private header those tests looked
   for. No source file includes it anymore.
 - $IPTC and $IPTL in check_xt() are never assigned; they expanded to
   nothing on every build.
 - tc/Makefile still had rules to build m_xt.so and m_xt_old.so from
   sources that no longer exist, plus install logic symlinking
   m_ipt.so at whichever of them it found.

Also refresh the check_xt() comment: check_xtables() already gates on
the pkg-config module being present, so the stale version reference is
just noise.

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

