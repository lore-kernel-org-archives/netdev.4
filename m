Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747752;
	b=RgBgFhtrHuWgoG+aVkp8pLcMR34juwMuohI4EGBEohkHm7B97khtpldUiDexA5E2qdSh
	 cJcxKzra1/EUk6+n6v/HY27vvFSZArcWWomIWcEDeNccUUUrGHqr3rOcT9FG7woJUKt47
	 ncnM8SOHJ8n00WkWV6UJxQQrP4eRa/n2+1HZdGqqdNZPc/pWIfv76zG+E3Kva6ckd2Q4e
	 BMdRnUDwkuJGQ36UKAlPYYHf2B/BRdMxTbt4VoeXWLAd0IviAwQ0zN1pxtyjKltndCHkG
	 xyI4zvo1Cyzf/gB6ii96Z34mPLLrW7RbH+fPO7W1q9p1SgOKL0f4288xLpEd/W1XB+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lwcTD3Jsw64e+ajVzPz3nrNRu6I+uCvtn9kZ+JftVEg=;
	b=3KXrzvUE15F4PXT+tOP4vQb3gFsXBUuU92qOj5gNkmqhFjrUUf8mYy8fF6FED+7NJth7
	 URp+Y8O/mYgFl+pJhdUCGd3g5Aep0gj+jgQV49k28Y/12/qFNA0yZakp2Adapornm76FZ
	 YH/6gaujLYgzmzbDPfiNmQ+HL6+WMUgHAXVSajtyCrJN+U8s2kCdf+C8Pl3YkuqNtV88K
	 CBt0hoPQjYjIwPU3FAtkDN6KCinRRj1ZXFwtqe4LEM97Blw43Sg00yruhiO9nqX3I5D+8
	 t6KF5vEO6IA/wY3W3NSfR/RD1FdOmBLzyg6TcqGkAo12IO1J/pi3kUxREiW0PORnWgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="rzZ6/rKw";
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F3D606A6A2
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F3D606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rzZ6/rKw
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so3297389a91.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796747751; x=1797352551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lwcTD3Jsw64e+ajVzPz3nrNRu6I+uCvtn9kZ+JftVEg=;
        b=rzZ6/rKwkTgJA0AdDTHS4fS4jgLsKULWMMMm3w0QWiLR623y7TeZeyTtejWlfy4u4c
         VW7rNjBtfKv4tkWTLWnAS0NWZY6hX6WscQCdjIYe+NqXexblKJtuew7Yzj3fOnDwPFRI
         XDQjHqOvsJj4susSEevWBDupp3/iSI6GgrBkcS24Dwx5vob3hZr1dHwHNO1d4SBAzUzz
         FEr2YLQRh/DFd6NcwrzDgH0rPfapLelLUbIWUviaE9GMAEHCsmzL6Hb5xMG+Bsb5kZ3Q
         mXp+K1GwlV+PjlTvq+4FS0S6hTEEBJ32ze4gFf0jhxhg73gGIiXoh4GwEqxzL4il3Cks
         +pnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747751; x=1797352551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lwcTD3Jsw64e+ajVzPz3nrNRu6I+uCvtn9kZ+JftVEg=;
        b=DiBpTxte1rTqFCiV/Ex0ZZxTRBbsQFShNZB1o2P8a/FnmwlCrrwzZ/OfgNc9tZz98g
         ReOH1wo56wzYvvumOPRU0XgNZ/att34oJFuSRT3vlmk0YwOUNWWp176bxm1v85DbIXer
         gZqOLDcRiMzGuAe1aUZJwOCIQBuSjRNg8q7000uyaSE/nKzIB4xVZjDgzz3bV1YJfqDm
         zOkTVaXw0z6/zERfM14AjCT8qgu4Dh7G6dtr8CP+PRtQy5n4O/+Y9R5XTSHb4NsetxxG
         O8MsDSMQZ2tOu8tUG7//qXN84d306DmxNfRdFYY3vvq8lfXu8U3iDUlEB7VVXZrjecxW
         18nw==
X-Gm-Message-State: AB4q+uGoRH7ZF3aLuynWGQr3CI+h9aj3jMeiHPzVG0ZghiblycN9PV6q
	p4ajfKWkWWoiOnYurzG9isLKdLSNT0P9VmoaLD9SzX+aDjmW5ehXnlNVBmc/+8H6HinLRKA52r7
	ClNbXEKCTAQ==
X-Gm-Gg: AZFdTZdnxaSyHTBnwlN/9wUTgmol2XROlNsQpYcAVlNEyrpUIqIkvvFi2NuwXVa9TLr
	Rs2HH2LCkpWUJyC8Q/ybs9YTpv7l2MZD8qNBjl4w0/of9XwQDuEvmjRKxfXUZyla3JrcOYnjBst
	GhoHk86zz7XaRFcN0Mh81ePuNQ7GZT52Rl2DOO/06nWsaetHz/7fNeBwWzo/Vgsf+rZNOJhvA53
	1Nz/+37scNSO4exTZQ443y5gQCnnFc3ipovBGridQ+zeSsgrQWPOGw2SCehM81/obBK2suBRztn
	l0ARVmMc/Lymydfz1dmLN6wz9uRhENeP4HYsoaKeLIQQC6ke2CNnLFHsfK1oZc2HU/lK5HzA0qf
	RyjxUy6s0CTjGejPMLTo5d/UBTGNu+EkdB6rIyAH5Yp5e/wUh5JM/4nIg/aCdPGO/8npiTphYeP
	MV2JARXsBMy4ci28/Xv/h4EA9Uht708K6dpZEcs6XuU3erGgrQQPa+PnQ4DfgjaARzfESWMuzpB
	0ZSDNA09fFzj17nagx8tUgep56MoiHN4Iyf7K1tD3+tpL0OpJtJuatGH0+KI7UWXO6y85Rptz2N
	+E90rIgy5ZcdznXakiGuXyvWBNoa9YZVfbzPXybVGtZubIXvwVQuOp2H9Kpj53Mk+8L1
X-Received: by 2002:a17:90b:58cf:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b86f3d7741mr74501a91.49.1796747751193;
        Tue, 08 Dec 2026 08:35:51 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8849sm5220660a91.8.2026.12.08.08.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:35:50 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2-next 1/3] tc: remove the ipt ematch
Date: Tue,  8 Dec 2026 08:35:10 -0800
Message-ID: <20261208163548.25162-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208163548.25162-1-stephen@networkplumber.org>
References: <20261208163548.25162-1-stephen@networkplumber.org>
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

The ipt ematch aborts in free() the first time it is used, on any
system with libxtables 1.8.11 or newer. That is current mainline
distributions: RHEL 10, Debian stable, Ubuntu 25.10, Fedora 43 and
Tumbleweed all ship it:

	$ tc filter add dev lo parent ffff: protocol ip prio 1 \
	      basic match ipt\(-m limit\)
	free(): invalid size
	Aborted

The ematch declares its option table like this:

	static struct xtables_globals em_tc_ipt_globals = {
		.orig_opts = original_opts,
		.opts = original_opts,
	};

iptables keeps .opts NULL until the first option merge and only ever
sets .orig_opts. That matters because xtables_merge_options() ends
with xtables_free_opts(), which used to skip the free when the two
pointers were equal. iptables 1.8.11 picked up 933e6051 ("xshared:
Fix for memleak in option merging with ebtables") and dropped that
test, so the free now hits a static array. valgrind:

	Invalid free() ... in xtables_free_opts
	Address is 0 bytes inside data symbol "original_opts"

Whether it aborts or corrupts the heap depends on what the linker put
in front of original_opts. Here the preceding padding reads as a zero
chunk size and glibc catches it.

The older long-term releases are not affected: RHEL 8 and 9, Debian
oldstable, Ubuntu 22.04 and 24.04 all predate 1.8.11. So this is not
a decade of rot, more like the year since the current releases
started shipping it.

Still, everything released now aborts on first use and nobody has
mentioned it, which is a fair sign the ematch has no users left. The
classifier stays in the kernel; only the tc front end goes. 45dc1046
("remove support for iptables action") did the same for the iptables
action.

TCF_EM_IPT stays in include/uapi/linux/pkt_cls.h since uapi headers
are synced from the kernel, not edited here.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 etc/iproute2/ematch_map |   1 -
 man/man8/tc-ematch.8    |  15 ---
 tc/Makefile             |   3 -
 tc/em_ipt.c             | 207 ----------------------------------------
 4 files changed, 226 deletions(-)
 delete mode 100644 tc/em_ipt.c

diff --git a/etc/iproute2/ematch_map b/etc/iproute2/ematch_map
index 4d6bb2f0..18239837 100644
--- a/etc/iproute2/ematch_map
+++ b/etc/iproute2/ematch_map
@@ -5,4 +5,3 @@
 4	meta
 7	canid
 8	ipset
-9	ipt
diff --git a/man/man8/tc-ematch.8 b/man/man8/tc-ematch.8
index 3df870f0..b8f4997f 100644
--- a/man/man8/tc-ematch.8
+++ b/man/man8/tc-ematch.8
@@ -98,17 +98,6 @@ When using the ipset ematch with the "ip_set_hash:net,iface" set type,
 the interface can be queried using "src,dst (source ip address, outgoing interface) or
 "src,src" (source ip address, incoming interface) syntax.
 
-.SS ipt
-test packet against xtables matches
-
-.IR ipt "( " [-6] " "-m " " MATCH_NAME " " FLAGS " )
-
-.IR MATCH_NAME " := " string
-
-.IR FLAGS " := { " FLAG " [, " FLAGS "] }
-
-The flag options are the same as those used by the xtable match used.
-
 .SS canid
 ematch rule to match CAN frames
 
@@ -151,10 +140,6 @@ Check if packet source ip and the interface the packet arrived on is member of "
 
 # 'ipset(interactive src,src)'
 
-Check if packet matches an IPSec state with reqid 1:
-
-# 'ipt(-m policy --dir in --pol ipsec --reqid 1)'
-
 .SH "AUTHOR"
 
 The extended match infrastructure was added by Thomas Graf.
diff --git a/tc/Makefile b/tc/Makefile
index 062a5102..d3f1aa3c 100644
--- a/tc/Makefile
+++ b/tc/Makefile
@@ -82,7 +82,6 @@ TCMODULES += q_ets.o
 TCSO :=
 
 ifeq ($(TC_CONFIG_XT),y)
-  TCMODULES += em_ipt.o
   ifeq ($(TC_CONFIG_IPSET),y)
     TCMODULES += em_ipset.o
   endif
@@ -137,8 +136,6 @@ clean:
 
 em_ipset.o: CFLAGS += $$($(PKG_CONFIG) xtables --cflags)
 
-em_ipt.o: CFLAGS += $$($(PKG_CONFIG) xtables --cflags)
-
 ifeq ($(TC_CONFIG_XT),y)
   LDLIBS += $$($(PKG_CONFIG) xtables --libs)
 endif
diff --git a/tc/em_ipt.c b/tc/em_ipt.c
deleted file mode 100644
index 69efefd8..00000000
--- a/tc/em_ipt.c
+++ /dev/null
@@ -1,207 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * em_ipt.c		IPtables extensions matching Ematch
- *
- * (C) 2018 Eyal Birger <eyal.birger@gmail.com>
- */
-
-#include <getopt.h>
-
-#include <linux/tc_ematch/tc_em_ipt.h>
-#include <linux/pkt_cls.h>
-#include <xtables.h>
-#include "m_ematch.h"
-
-static void em_ipt_print_usage(FILE *fd)
-{
-	fprintf(fd,
-		"Usage: ipt([-6] -m MATCH_NAME [MATCH_OPTS])\n"
-		"Example: 'ipt(-m policy --reqid 1 --pol ipsec --dir in)'\n");
-}
-
-static struct option original_opts[] = {
-	{
-		.name = "match",
-		.has_arg = 1,
-		.val = 'm'
-	},
-	{
-		.name = "ipv6",
-		.val = '6'
-	},
-	{}
-};
-
-static struct xtables_globals em_tc_ipt_globals = {
-	.option_offset = 0,
-	.program_name = "tc-em-ipt",
-	.program_version = "0.1",
-	.orig_opts = original_opts,
-	.opts = original_opts,
-#if (XTABLES_VERSION_CODE >= 11)
-	.compat_rev = xtables_compatible_revision,
-#endif
-};
-
-static struct xt_entry_match *fake_xt_entry_match(int data_size, void *data)
-{
-	struct xt_entry_match *m;
-
-	m = xtables_calloc(1, XT_ALIGN(sizeof(*m)) + data_size);
-	if (!m)
-		return NULL;
-
-	if (data)
-		memcpy(m->data, data, data_size);
-
-	m->u.user.match_size = data_size;
-	return m;
-}
-
-static void scrub_match(struct xtables_match *match)
-{
-	match->mflags = 0;
-	free(match->m);
-	match->m = NULL;
-}
-
-/* IPv4 and IPv6 share the same hooking enumeration */
-#define HOOK_PRE_ROUTING 0
-#define HOOK_POST_ROUTING 4
-
-static __u32 em_ipt_hook(struct nlmsghdr *n)
-{
-	struct tcmsg *t = NLMSG_DATA(n);
-
-	if (t->tcm_parent != TC_H_ROOT &&
-	    t->tcm_parent == TC_H_MAJ(TC_H_INGRESS))
-		return HOOK_PRE_ROUTING;
-
-	return HOOK_POST_ROUTING;
-}
-
-static int em_ipt_parse_eopt_argv(struct nlmsghdr *n,
-				  struct tcf_ematch_hdr *hdr,
-				  int argc, char **argv)
-{
-	struct xtables_globals tmp_tcipt_globals = em_tc_ipt_globals;
-	struct xtables_match *match = NULL;
-	__u8 nfproto = NFPROTO_IPV4;
-
-	while (1) {
-		struct option *opts;
-		int c;
-
-		c = getopt_long(argc, argv, "6m:", tmp_tcipt_globals.opts,
-				NULL);
-		if (c == -1)
-			break;
-
-		switch (c) {
-		case 'm':
-			xtables_init_all(&tmp_tcipt_globals, nfproto);
-
-			match = xtables_find_match(optarg, XTF_TRY_LOAD, NULL);
-			if (!match || !match->x6_parse) {
-				fprintf(stderr, " failed to find match %s\n\n",
-					optarg);
-				return -1;
-			}
-
-			match->m = fake_xt_entry_match(match->size, NULL);
-			if (!match->m) {
-				printf(" %s error\n", match->name);
-				return -1;
-			}
-
-			if (match->init)
-				match->init(match->m);
-
-			opts = xtables_options_xfrm(tmp_tcipt_globals.orig_opts,
-						    tmp_tcipt_globals.opts,
-						    match->x6_options,
-						    &match->option_offset);
-			if (!opts) {
-				scrub_match(match);
-				return -1;
-			}
-
-			tmp_tcipt_globals.opts = opts;
-			break;
-
-		case '6':
-			nfproto = NFPROTO_IPV6;
-			break;
-
-		default:
-			if (!match) {
-				fprintf(stderr, "failed to find match %s\n\n",
-					optarg);
-				return -1;
-
-			}
-			xtables_option_mpcall(c, argv, 0, match, NULL);
-			break;
-		}
-	}
-
-	if (!match) {
-		fprintf(stderr, " failed to parse parameters (%s)\n", *argv);
-		return -1;
-	}
-
-	/* check that we passed the correct parameters to the match */
-	xtables_option_mfcall(match);
-
-	addraw_l(n, MAX_MSG, hdr, sizeof(*hdr));
-	addattr32(n, MAX_MSG, TCA_EM_IPT_HOOK, em_ipt_hook(n));
-	addattrstrz(n, MAX_MSG, TCA_EM_IPT_MATCH_NAME, match->name);
-	addattr8(n, MAX_MSG, TCA_EM_IPT_MATCH_REVISION, match->revision);
-	addattr8(n, MAX_MSG, TCA_EM_IPT_NFPROTO, nfproto);
-	addattr_l(n, MAX_MSG, TCA_EM_IPT_MATCH_DATA, match->m->data,
-		  match->size);
-
-	xtables_free_opts(1);
-
-	scrub_match(match);
-	return 0;
-}
-
-static int em_ipt_print_epot(FILE *fd, struct tcf_ematch_hdr *hdr, void *data,
-			     int data_len)
-{
-	struct rtattr *tb[TCA_EM_IPT_MAX + 1];
-	struct xtables_match *match;
-	const char *mname;
-	__u8 nfproto;
-
-	if (parse_rtattr(tb, TCA_EM_IPT_MAX, data, data_len) < 0)
-		return -1;
-
-	nfproto = rta_getattr_u8(tb[TCA_EM_IPT_NFPROTO]);
-
-	xtables_init_all(&em_tc_ipt_globals, nfproto);
-
-	mname = rta_getattr_str(tb[TCA_EM_IPT_MATCH_NAME]);
-	match = xtables_find_match(mname, XTF_TRY_LOAD, NULL);
-	if (!match)
-		return -1;
-
-	match->m = fake_xt_entry_match(RTA_PAYLOAD(tb[TCA_EM_IPT_MATCH_DATA]),
-				       RTA_DATA(tb[TCA_EM_IPT_MATCH_DATA]));
-	if (!match->m)
-		return -1;
-
-	match->print(NULL, match->m, 0);
-
-	scrub_match(match);
-	return 0;
-}
-
-struct ematch_util ipt_ematch_util = {
-	.kind = "ipt",
-	.kind_num = TCF_EM_IPT,
-	.parse_eopt_argv = em_ipt_parse_eopt_argv,
-	.print_eopt = em_ipt_print_epot,
-	.print_usage = em_ipt_print_usage
-};
-- 
2.53.0

