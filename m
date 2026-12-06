Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576879;
	b=XOZ6iRXG+kTOZcPq2Co/srLuxLD1JVqm6pi6HjuC8i/oiXeALHYHZMP+ANa2spZ/a6Ei
	 Ske5rsIXqLXVWYFZXTefCHpuHT8H2a/l2ehwna6/9GOJqT/CcfXaQhnCBBDid2Krv3Go6
	 3fn4/AyMVxMYs73h9llcmVoWMWMY6JB94HSOq4UVv+/r9k4agHHlx/ohqncYKtkeEo28+
	 puo755hrJBeBdoIp+xWRTtExZn7ON/obeYQM8pcq8Cbmedeh+zLdZ6v4HKo1ygJBwEY4Q
	 SG7FJTI1vGxmpsegaTHjQAuYbUBdtMliaQKDVj+OTAsVTIx2WZNX3fRWHpSy0IYFnkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=om2SWvvhZFHTX2yBfV7scN+Ojaz0UNnsEpVzgTz1TYA=;
	b=4SDCdeFp0GE3vnLgEvriVnm2aNrUzCSCYigSGuEMaUfBzXitDK1ODotZBsIeNctQD1Nf
	 ekPCHKZiRCkCO3VRnkiqKMCOg9uFSF/Ide5+YVuNgzArQD9mfQ5VZxFbri3sqOIGTqkwR
	 Mi41PuSIDLm6tOXI6b4lc8QNaf/AIPKGdW3R7V7Aqky8ABk15bG2CdBr/EquGpXmxTrIZ
	 NQDiOxJ3l3jRslN1zRZPYFjETeGgai/RFfODU2UzvfYSqz51l+EzF8LC8VFm6D3w1UM+F
	 4ZR1rz5Wu6bDlb4/niLxkkyfCDLPe3oiIQaG91BXLzmFeHhzZ0Qi5q3exi7FgjKAgWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ivOuYJDP;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D217606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 17:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D217606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ivOuYJDP
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04f61282dso14931365ad.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 09:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796576879; x=1797181679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=om2SWvvhZFHTX2yBfV7scN+Ojaz0UNnsEpVzgTz1TYA=;
        b=ivOuYJDPQZWF33PzGuddayS39nAuDL+1Bzd+t48WaCCuMbNwSOztVqflLBNyZtWaeI
         241RXlqyElFjj6f7Jhj9wHj/MOFuapZrIcTSAGzLgclzTS3eNj255pfTNZC5AYHR1AeF
         jkgeaD1UC1KaHqqmV1IVfUL15pi5WbqGKvXRn1PigZ1eL+A6R4lKEPoL+pmWrX9XLosv
         VgtGaPDipXxxWrftFGy6DBYhfez/z3vSruiVoNmltPFIOPY9FZWd8PpLBRUAyiX/VPrV
         DLdNIf+Hh8OX5JKBvKZ2L/n0dDyogwYMfn3w7L0DLNaxppU/IADtBp+Fehc5EUDQ4wiX
         DoxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576879; x=1797181679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=om2SWvvhZFHTX2yBfV7scN+Ojaz0UNnsEpVzgTz1TYA=;
        b=PhcNxxZS4IyZpDFqU9SF2/OpmbVzdeDmYB0e2zRd2L22GtYyfsTHME23bSr5G/iM7y
         MSzk6bw/SUjvTbJYJi5Pyp6+u8mgM1V9BpZCMtmEfP7xOVjTJ/2rjFRThvc8oGdJhwrM
         LPq8NSZ/40YBk7yFP+OGnd89Yrp2bpJAIAGzwc0QWT+dQH8Jx/fpbik5SjECBhlI8cCM
         ZsQ7myuovuyjkGsk5A1+6SQLpTH8FAdgvLZEVZq6BqP/UQhfiCGmvGtnx1vJqO8qp94D
         MtLdq/+7mNVcbekMicR4tQnv2d7avxVj/YjMT8kXIQ7CsDqmJv/rB0kJsgAl32/km4zz
         H2Jg==
X-Gm-Message-State: AB4q+uGMpz5aa1jS5+tvvbQgS6CUXLVWhsNJBk6JqokrUjgYSK4ZluQ3
	ChkqgZusXD0iQJ055ekKcJv62C9PU9CE4PxELO/pBLGNBDTvmWtJKo+swVB0GYvFrZjuaw5obWb
	x9c2j
X-Gm-Gg: AZFdTZdSyLqFr9Ikd9HYQPMf5Zq+r3Pyhsiy1+mByuArfQ65T6zlU/F4+vb7hdOWre5
	dc6shgCVJHc7Z4sDZ9cnF6O3SOlhwDFhIOk058q7cKixxyYesIZnSYuDv4kcMnNC0596FotCF1n
	wEVgiC7BACf1WzivTz3PNYQHZpuCWUHK5od5HNsG0lmrDMTi/UrAj+NQSGnAznos76c84SyEpSg
	Z9AP2/PjThOwmTLA9rZbG9u3EodkpQ9zhLZm15+2Nk/F5eMcd3wYJzI6pKAUIP3RGNFAzeY5+p7
	r6lh872QynNLQYX3xhyGb5+9nUQ2uk3psY28T/W1jmPo21LqMSprqMxBzlbVN1A+bY9iOpUWeFD
	ccmDAuJRh8QqqMDfABP22pfwOfmnW0uEWr++rImVrwrVCAAg4fjmdpXC0h63HsWGVtXipaGEpP8
	SOljopUwzpRXqGZtufcWnKn4tCKSr+p1wm6cRo5f8RVPc2hOgxmcLy/fhYGd/Q10P5yh6rE7s0Y
	oizrCQ9Hmz7apFL6eJ3AGz3eSgiPZvvzea2s8/ovGPP3nhnluc0yLc4xNz2fINM9YMtGBirDsV8
	o7Hhli2MPxq5mwar5dvUc8rcqaqxucpEYYmQk2ogYG4KbapA89A6bp8M3BOaOUNgYuuH
X-Received: by 2002:a17:90a:e7d0:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3b5e067d7a5mr7206528a91.61.1796576878938;
        Sun, 06 Dec 2026 09:07:58 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f0101c0sm4583445b3a.3.2026.12.06.09.07.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 09:07:58 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 3/6] configure: drop old xtables probes
Date: Sun,  6 Dec 2026 09:07:55 -0800
Message-ID: <20261206170755.2400135-1-stephen@networkplumber.org>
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

45dc1046 ("remove support for iptables action") deleted m_xt_old.c and
with it every reader of TC_CONFIG_XT_OLD and TC_CONFIG_XT_OLD_H, but left
check_xt_old() and check_xt_old_internal_h() emitting them. Remove both
probes and include/xt-internal.h, the header the second one tested for,
whose only consumer was m_xt_old.c.

TC_CONFIG_NO_XT is decided by check_xtables before the IPT block runs, so
dropping these does not change which machines take the xtables path. On a
system old enough to fail check_xt, config.mk now simply lacks two
variables that nothing reads.

include/xtables.h stays; tc/em_ipt.c and tc/em_ipset.c still use it.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 configure             | 70 -------------------------------------------
 include/xt-internal.h | 67 -----------------------------------------
 2 files changed, 137 deletions(-)
 delete mode 100644 include/xt-internal.h

diff --git a/configure b/configure
index ebc0d97a..33d935af 100755
--- a/configure
+++ b/configure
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
@@ -600,8 +532,6 @@ check_xtables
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
-- 
2.53.0

