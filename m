Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748572;
	b=aHNTk2IyncriATlPjyNJRXRp6SpKiHgMd/xImoq/DnjakUE6zNydxdL3ootvLFrs17X7
	 /7t8Qp2NCpXLBHpgmkXdTXyX+jTc/b1SkQB7vE8mkl/KsWSnYucQurH0qCIhFDkXKw3tJ
	 3gUuc3qRPpmRTy61Jq4ZKlTNO996Uo6w0NN8pU7F6wSeNBIs7qyE5Doz5hbDVmxBc3aKO
	 JU6YIZ50E2iTwFNovJS20ppO2NZkTrfYw3r2usOOa0iqBrdNq+C2AD8759oPx8A5aPqvL
	 LIMlbWf2c70QvOyTlObs3riLfqc27Rtjtjigd0SeQRy1LQ8pnGHVclYfV9b8V6RRFHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=13cBORFLAacKlEd1t2vw/14EpM0asecOhgXvc2RxEQQ=;
	b=aFqrhF/j/e0LpW/YqKbJB4qSAsFbAKT8yZsUJKGE+rUl0J5It2dCOLYtHh7LL6gTPvjw
	 vHLB8LVAFICEkGfLTk95IxlFaxfjEsf+EO4nzKgowHvGB2c5q71xNf+T46qzlgiW1iLOF
	 Ty03AX54/ensNH7+jMXvF01je2ptMpibt9GqBNfuXAAd/SHNpaQ4lO/q9RJZJQwVTnrCQ
	 CONoQHiCH6lBSz6QXxHLFSRIUsF7kWf+rnnTrM+ByD3CHePswrHPDr5qNfcFRYNIbYcaj
	 e8ZlKFB57EZvP/GISFxONKyJXbX6g4U5WQFuRtDLt9YPARt5X/dFP+PcNiWezno7cnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UK+yVDxe;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF68606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF68606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UK+yVDxe
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso28636b3a.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796748571; x=1797353371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=13cBORFLAacKlEd1t2vw/14EpM0asecOhgXvc2RxEQQ=;
        b=UK+yVDxeKNFm3myOefWu2+7O//0ARQfxJhBTXf4qP1r1sqkcIdOXMzH/Z+3UMhZJ2D
         2HWH1PfbEafH9zPFy7FehZl0G2lA4DT/hz+5XX4ApdJVAioVY2q+G6Qijx1dvji1XmUQ
         6ZKN0IkccL5AEmo97AwyeJ3Lg1aaPcQxY27SZSf6ezwYZGWTekvzDmaZpM2H1NKRaMeN
         P8m4nPEr+k4Eh/oD1XcHfh8rsJz9HfnKrDpL6MqrZ9djNhLA+eO0ECGoOMii4l5PALWC
         5OIja68VArmWiDpUkOKUY9uHuPYrNtBTH8ZNYWo+z7lDGy18Ebu4x4J5mwUbP2Gbvq4q
         f9Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748571; x=1797353371;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=13cBORFLAacKlEd1t2vw/14EpM0asecOhgXvc2RxEQQ=;
        b=SbZWJfbqnG5USEOxCsyIPe0u6xm9gLowOmoCEUTvEcYHQq+8btqOsMsh/9YuBOKUn0
         QhXD0DoZNriHGW3IySLzwKLPrOEUMw3dNs85XG4+kaKOWwzKVM17822AS8+pt/wGPG9R
         DtGF0Hub9Jt3n1yOuzwISspWRvYHUxeTlSGWi2wm9abL8How9ac6ndB0JhgMjtcdlhQi
         S+n1cKCOe16//vPcst7bv63zes5W4qNMvpcOMAQKb1mMB8nZZfGHGn3u3TPYk9GoH3Aq
         sWpGeDi78+YS5QIO1SD6ladyZGjU20cMEYvc5uD/DpkmpK2ksY+XRU/lbgZRkQgwo7Ye
         tvDQ==
X-Gm-Message-State: APuU4Z+kDADWGEiyljvP7XA3q9rpReqDOifzvVMXe1Vy8UAP1dGkL/3o
	eFJ6oEOemU7fjW1aDAPEuM9+tLdd39/5SWWNqh1IEBsPxX1JinPAqCAFMkV1/RLa/MKuZCLAPDS
	hCqZjNtGWbA==
X-Gm-Gg: AZFdTZc6F4dVyO9IW/odWZJCwvSFu+0mbBpoWs2f/GRV/QCXNqJrv54UFytpMXj1pOo
	feZ+nH/bUiqhdmOTL7YEP3HhIkwMff8QepfVspvwv7e8Gk+g5Nry/nosQW1UKOqXLsidGH/6IYB
	Q0sZg9ceW9nmsiEnVmJbZg81w74ePdWhCllyi2QoL9kvrb8xxTc2AATPWbzhXDgduJdEjNlniZz
	hMILwUOtIqwafqAXOGPVca2CO0JrZRciewX9XXN8Mpnr7iTByUADrYET/aOEH18jsZUYudNAz62
	r7iaXIarAEnxdkkd00hIP6auiij2XThbNPNvtA/giGy5JvW6tYB235KqL0PfREjyvcD8mbImwec
	MnJqVNa7e6JKdCYgcDkXZUARvOLsJvog1anXGbg2KGgLgs4S78292Y3f8qU75mtDay72hwakDhd
	QEz2/IHml0+fc2Im7I3h4mmElVJFL3x3Nym8gn82Umj4j5LwkGrm711Fjh/I+CJY9k/VkkcDVqG
	qWhuZwXh5fNyC0K3UKxeRFcHaunu7q+dfG45gkDj0yAHaGstU2Hdld5mbntO5j2mVRE8poG7BfC
	isS/bRb5NNOdEHrl8wqRaIo3O3C1M++326HOnsQOySG7J0vWHvlQvj9EZGBQdjsHyx9D
X-Received: by 2002:a05:6a00:4c15:b0:8e2:5976:3e47 with SMTP id d2e1a72fcca58-8e4ff0faf3bmr79480b3a.11.1796748571490;
        Tue, 08 Dec 2026 08:49:31 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fea19d4bsm37485b3a.17.2026.12.08.08.49.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:49:31 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>,
	Eyal Birger <eyal.birger@gmail.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH net-next] net/sched: Retire ipt ematch
Date: Tue,  8 Dec 2026 08:49:29 -0800
Message-ID: <20261208164929.73330-1-stephen@networkplumber.org>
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

Found while cleaning up stale xtables support in iproute2: the ipt
ematch has not worked in two years, and nothing in tdc exercises it.

Since iptables v1.8.11, xtables_free_opts() frees xt_params->opts
unconditionally. iproute2 points that at a static array, so tc aborts
in free() before sending a single netlink message:

  free(): invalid size

The only reports since have come from scanners, not users. Commit
94cea342e891 ("net: sched: em_ipt: validate hook value from netlink")
came from a security audit, reached by writing the netlink attributes
directly rather than through tc. The last feature change was in 2019.

Retire it rather than fix a frontend nobody has missed. The iproute2
side is being removed in parallel.

TCF_EM_IPT is kept in the uapi header and marked obsoleted, as was done
for TCA_ACT_IPT in commit ba24ea129126 ("net/sched: Retire ipt action").

Cc: Eyal Birger <eyal.birger@gmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 include/uapi/linux/pkt_cls.h              |   2 +-
 include/uapi/linux/tc_ematch/tc_em_ipt.h  |  20 --
 net/sched/Kconfig                         |  12 -
 net/sched/Makefile                        |   1 -
 net/sched/em_ipt.c                        | 300 ----------------------
 tools/testing/selftests/tc-testing/config |   1 -
 tools/testing/selftests/tc-testing/tdc.sh |   1 -
 7 files changed, 1 insertion(+), 336 deletions(-)
 delete mode 100644 include/uapi/linux/tc_ematch/tc_em_ipt.h
 delete mode 100644 net/sched/em_ipt.c

diff --git a/include/uapi/linux/pkt_cls.h b/include/uapi/linux/pkt_cls.h
index 28d94b11d1aa..76b4c76c0797 100644
--- a/include/uapi/linux/pkt_cls.h
+++ b/include/uapi/linux/pkt_cls.h
@@ -785,7 +785,7 @@ enum {
 #define	TCF_EM_VLAN		6
 #define	TCF_EM_CANID		7
 #define	TCF_EM_IPSET		8
-#define	TCF_EM_IPT		9
+#define	TCF_EM_IPT		9 /* obsoleted, can be reused */
 #define	TCF_EM_MAX		9
 
 enum {
diff --git a/include/uapi/linux/tc_ematch/tc_em_ipt.h b/include/uapi/linux/tc_ematch/tc_em_ipt.h
deleted file mode 100644
index 49a65530992c..000000000000
--- a/include/uapi/linux/tc_ematch/tc_em_ipt.h
+++ /dev/null
@@ -1,20 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef __LINUX_TC_EM_IPT_H
-#define __LINUX_TC_EM_IPT_H
-
-#include <linux/types.h>
-#include <linux/pkt_cls.h>
-
-enum {
-	TCA_EM_IPT_UNSPEC,
-	TCA_EM_IPT_HOOK,
-	TCA_EM_IPT_MATCH_NAME,
-	TCA_EM_IPT_MATCH_REVISION,
-	TCA_EM_IPT_NFPROTO,
-	TCA_EM_IPT_MATCH_DATA,
-	__TCA_EM_IPT_MAX
-};
-
-#define TCA_EM_IPT_MAX (__TCA_EM_IPT_MAX - 1)
-
-#endif
diff --git a/net/sched/Kconfig b/net/sched/Kconfig
index 6ddff028b81a..537717dff85c 100644
--- a/net/sched/Kconfig
+++ b/net/sched/Kconfig
@@ -687,18 +687,6 @@ config NET_EMATCH_IPSET
 	  To compile this code as a module, choose M here: the
 	  module will be called em_ipset.
 
-config NET_EMATCH_IPT
-	tristate "IPtables Matches"
-	depends on NET_EMATCH && NETFILTER && NETFILTER_XTABLES
-	help
-	  Say Y here to be able to classify packets based on iptables
-	  matches.
-	  Current supported match is "policy" which allows packet classification
-	  based on IPsec policy that was used during decapsulation
-
-	  To compile this code as a module, choose M here: the
-	  module will be called em_ipt.
-
 config NET_CLS_ACT
 	bool "Actions"
 	select NET_CLS
diff --git a/net/sched/Makefile b/net/sched/Makefile
index 5078ea84e6ad..a2c4b7a9a0d4 100644
--- a/net/sched/Makefile
+++ b/net/sched/Makefile
@@ -82,4 +82,3 @@ obj-$(CONFIG_NET_EMATCH_META)	+= em_meta.o
 obj-$(CONFIG_NET_EMATCH_TEXT)	+= em_text.o
 obj-$(CONFIG_NET_EMATCH_CANID)	+= em_canid.o
 obj-$(CONFIG_NET_EMATCH_IPSET)	+= em_ipset.o
-obj-$(CONFIG_NET_EMATCH_IPT)	+= em_ipt.o
diff --git a/net/sched/em_ipt.c b/net/sched/em_ipt.c
deleted file mode 100644
index 26f1c4269a48..000000000000
--- a/net/sched/em_ipt.c
+++ /dev/null
@@ -1,300 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * net/sched/em_ipt.c IPtables matches Ematch
- *
- * (c) 2018 Eyal Birger <eyal.birger@gmail.com>
- */
-
-#include <linux/gfp.h>
-#include <linux/module.h>
-#include <linux/types.h>
-#include <linux/kernel.h>
-#include <linux/string.h>
-#include <linux/skbuff.h>
-#include <linux/tc_ematch/tc_em_ipt.h>
-#include <linux/netfilter.h>
-#include <linux/netfilter/x_tables.h>
-#include <linux/netfilter_ipv4/ip_tables.h>
-#include <linux/netfilter_ipv6/ip6_tables.h>
-#include <net/pkt_cls.h>
-
-struct em_ipt_match {
-	const struct xt_match *match;
-	u32 hook;
-	u8 nfproto;
-	u8 match_data[] __aligned(8);
-};
-
-struct em_ipt_xt_match {
-	char *match_name;
-	int (*validate_match_data)(struct nlattr **tb, u8 mrev);
-};
-
-static const struct nla_policy em_ipt_policy[TCA_EM_IPT_MAX + 1] = {
-	[TCA_EM_IPT_MATCH_NAME]		= { .type = NLA_STRING,
-					    .len = XT_EXTENSION_MAXNAMELEN },
-	[TCA_EM_IPT_MATCH_REVISION]	= { .type = NLA_U8 },
-	[TCA_EM_IPT_HOOK]		= { .type = NLA_U32 },
-	[TCA_EM_IPT_NFPROTO]		= { .type = NLA_U8 },
-	[TCA_EM_IPT_MATCH_DATA]		= { .type = NLA_UNSPEC },
-};
-
-static int check_match(struct net *net, struct em_ipt_match *im, int mdata_len)
-{
-	struct xt_mtchk_param mtpar = {};
-	union {
-		struct ipt_entry e4;
-		struct ip6t_entry e6;
-	} e = {};
-
-	mtpar.net	= net;
-	mtpar.table	= "filter";
-	mtpar.hook_mask	= 1 << im->hook;
-	mtpar.family	= im->match->family;
-	mtpar.match	= im->match;
-	mtpar.entryinfo = &e;
-	mtpar.matchinfo	= (void *)im->match_data;
-	return xt_check_match(&mtpar, mdata_len, 0, 0);
-}
-
-static int policy_validate_match_data(struct nlattr **tb, u8 mrev)
-{
-	if (mrev != 0) {
-		pr_err("only policy match revision 0 supported");
-		return -EINVAL;
-	}
-
-	if (nla_get_u32(tb[TCA_EM_IPT_HOOK]) != NF_INET_PRE_ROUTING) {
-		pr_err("policy can only be matched on NF_INET_PRE_ROUTING");
-		return -EINVAL;
-	}
-
-	return 0;
-}
-
-static int addrtype_validate_match_data(struct nlattr **tb, u8 mrev)
-{
-	if (mrev != 1) {
-		pr_err("only addrtype match revision 1 supported");
-		return -EINVAL;
-	}
-
-	return 0;
-}
-
-static const struct em_ipt_xt_match em_ipt_xt_matches[] = {
-	{
-		.match_name = "policy",
-		.validate_match_data = policy_validate_match_data
-	},
-	{
-		.match_name = "addrtype",
-		.validate_match_data = addrtype_validate_match_data
-	},
-	{}
-};
-
-static struct xt_match *get_xt_match(struct nlattr **tb)
-{
-	const struct em_ipt_xt_match *m;
-	struct nlattr *mname_attr;
-	u8 nfproto, mrev = 0;
-	int ret;
-
-	mname_attr = tb[TCA_EM_IPT_MATCH_NAME];
-	for (m = em_ipt_xt_matches; m->match_name; m++) {
-		if (!nla_strcmp(mname_attr, m->match_name))
-			break;
-	}
-
-	if (!m->match_name) {
-		pr_err("Unsupported xt match");
-		return ERR_PTR(-EINVAL);
-	}
-
-	if (tb[TCA_EM_IPT_MATCH_REVISION])
-		mrev = nla_get_u8(tb[TCA_EM_IPT_MATCH_REVISION]);
-
-	ret = m->validate_match_data(tb, mrev);
-	if (ret < 0)
-		return ERR_PTR(ret);
-
-	nfproto = nla_get_u8(tb[TCA_EM_IPT_NFPROTO]);
-	return xt_request_find_match(nfproto, m->match_name, mrev);
-}
-
-static int em_ipt_change(struct net *net, void *data, int data_len,
-			 struct tcf_ematch *em)
-{
-	struct nlattr *tb[TCA_EM_IPT_MAX + 1];
-	struct em_ipt_match *im = NULL;
-	struct xt_match *match;
-	int mdata_len, ret;
-	u8 nfproto;
-
-	ret = nla_parse_deprecated(tb, TCA_EM_IPT_MAX, data, data_len,
-				   em_ipt_policy, NULL);
-	if (ret < 0)
-		return ret;
-
-	if (!tb[TCA_EM_IPT_HOOK] || !tb[TCA_EM_IPT_MATCH_NAME] ||
-	    !tb[TCA_EM_IPT_MATCH_DATA] || !tb[TCA_EM_IPT_NFPROTO])
-		return -EINVAL;
-
-	if (nla_get_u32(tb[TCA_EM_IPT_HOOK]) >= NF_INET_NUMHOOKS)
-		return -EINVAL;
-
-	nfproto = nla_get_u8(tb[TCA_EM_IPT_NFPROTO]);
-	switch (nfproto) {
-	case NFPROTO_IPV4:
-	case NFPROTO_IPV6:
-		break;
-	default:
-		return -EINVAL;
-	}
-
-	match = get_xt_match(tb);
-	if (IS_ERR(match)) {
-		pr_err("unable to load match\n");
-		return PTR_ERR(match);
-	}
-
-	mdata_len = XT_ALIGN(nla_len(tb[TCA_EM_IPT_MATCH_DATA]));
-	im = kzalloc(sizeof(*im) + mdata_len, GFP_KERNEL);
-	if (!im) {
-		ret = -ENOMEM;
-		goto err;
-	}
-
-	im->match = match;
-	im->hook = nla_get_u32(tb[TCA_EM_IPT_HOOK]);
-	im->nfproto = nfproto;
-	nla_memcpy(im->match_data, tb[TCA_EM_IPT_MATCH_DATA], mdata_len);
-
-	ret = check_match(net, im, mdata_len);
-	if (ret)
-		goto err;
-
-	em->datalen = sizeof(*im) + mdata_len;
-	em->data = (unsigned long)im;
-	return 0;
-
-err:
-	kfree(im);
-	module_put(match->me);
-	return ret;
-}
-
-static void em_ipt_destroy(struct tcf_ematch *em)
-{
-	struct em_ipt_match *im = (void *)em->data;
-
-	if (!im)
-		return;
-
-	if (im->match->destroy) {
-		struct xt_mtdtor_param par = {
-			.net = em->net,
-			.match = im->match,
-			.matchinfo = im->match_data,
-			.family = im->match->family
-		};
-		im->match->destroy(&par);
-	}
-	module_put(im->match->me);
-	kfree(im);
-}
-
-static int em_ipt_match(struct sk_buff *skb, struct tcf_ematch *em,
-			struct tcf_pkt_info *info)
-{
-	const struct em_ipt_match *im = (const void *)em->data;
-	struct xt_action_param acpar = {};
-	struct net_device *indev = NULL;
-	u8 nfproto = im->match->family;
-	struct nf_hook_state state;
-	int ret;
-
-	switch (skb_protocol(skb, true)) {
-	case htons(ETH_P_IP):
-		if (!pskb_network_may_pull(skb, sizeof(struct iphdr)))
-			return 0;
-		if (nfproto == NFPROTO_UNSPEC)
-			nfproto = NFPROTO_IPV4;
-		break;
-	case htons(ETH_P_IPV6):
-		if (!pskb_network_may_pull(skb, sizeof(struct ipv6hdr)))
-			return 0;
-		if (nfproto == NFPROTO_UNSPEC)
-			nfproto = NFPROTO_IPV6;
-		break;
-	default:
-		return 0;
-	}
-
-	rcu_read_lock();
-
-	if (skb->skb_iif)
-		indev = dev_get_by_index_rcu(em->net, skb->skb_iif);
-
-	nf_hook_state_init(&state, im->hook, nfproto,
-			   indev ?: skb->dev, skb->dev, NULL, em->net, NULL);
-
-	acpar.match = im->match;
-	acpar.matchinfo = im->match_data;
-	acpar.state = &state;
-
-	ret = im->match->match(skb, &acpar);
-
-	rcu_read_unlock();
-	return ret;
-}
-
-static int em_ipt_dump(struct sk_buff *skb, struct tcf_ematch *em)
-{
-	struct em_ipt_match *im = (void *)em->data;
-
-	if (nla_put_string(skb, TCA_EM_IPT_MATCH_NAME, im->match->name) < 0)
-		return -EMSGSIZE;
-	if (nla_put_u32(skb, TCA_EM_IPT_HOOK, im->hook) < 0)
-		return -EMSGSIZE;
-	if (nla_put_u8(skb, TCA_EM_IPT_MATCH_REVISION, im->match->revision) < 0)
-		return -EMSGSIZE;
-	if (nla_put_u8(skb, TCA_EM_IPT_NFPROTO, im->nfproto) < 0)
-		return -EMSGSIZE;
-	if (nla_put(skb, TCA_EM_IPT_MATCH_DATA,
-		    im->match->usersize ?: im->match->matchsize,
-		    im->match_data) < 0)
-		return -EMSGSIZE;
-
-	return 0;
-}
-
-static struct tcf_ematch_ops em_ipt_ops = {
-	.kind	  = TCF_EM_IPT,
-	.change	  = em_ipt_change,
-	.destroy  = em_ipt_destroy,
-	.match	  = em_ipt_match,
-	.dump	  = em_ipt_dump,
-	.owner	  = THIS_MODULE,
-	.link	  = LIST_HEAD_INIT(em_ipt_ops.link)
-};
-
-static int __init init_em_ipt(void)
-{
-	return tcf_em_register(&em_ipt_ops);
-}
-
-static void __exit exit_em_ipt(void)
-{
-	tcf_em_unregister(&em_ipt_ops);
-}
-
-MODULE_LICENSE("GPL");
-MODULE_AUTHOR("Eyal Birger <eyal.birger@gmail.com>");
-MODULE_DESCRIPTION("TC extended match for IPtables matches");
-
-module_init(init_em_ipt);
-module_exit(exit_em_ipt);
-
-MODULE_ALIAS_TCF_EMATCH(TCF_EM_IPT);
diff --git a/tools/testing/selftests/tc-testing/config b/tools/testing/selftests/tc-testing/config
index 0e5618be0335..f7724c463e56 100644
--- a/tools/testing/selftests/tc-testing/config
+++ b/tools/testing/selftests/tc-testing/config
@@ -79,7 +79,6 @@ CONFIG_NET_EMATCH_META=m
 CONFIG_NET_EMATCH_TEXT=m
 CONFIG_NET_EMATCH_IPSET=m
 CONFIG_NET_EMATCH_CANID=m
-CONFIG_NET_EMATCH_IPT=m
 CONFIG_NET_CLS_ACT=y
 CONFIG_NET_ACT_POLICE=m
 CONFIG_NET_ACT_GACT=m
diff --git a/tools/testing/selftests/tc-testing/tdc.sh b/tools/testing/selftests/tc-testing/tdc.sh
index 25cdc256287d..d286e70ec987 100755
--- a/tools/testing/selftests/tc-testing/tdc.sh
+++ b/tools/testing/selftests/tc-testing/tdc.sh
@@ -46,7 +46,6 @@ try_modprobe cls_u32
 try_modprobe em_canid
 try_modprobe em_cmp
 try_modprobe em_ipset
-try_modprobe em_ipt
 try_modprobe em_meta
 try_modprobe em_nbyte
 try_modprobe em_text
-- 
2.53.0

