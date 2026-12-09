Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847592;
	b=kOVmM91V0hkxvVC66gHs0OEkxlmMaUCTuM6wWJEKOB9e1E7OGE4w8BkDuQL55BoBN752
	 Hy0KDVynGRNVbHZCAIlqyfeYZDt4yjmM2W8HjOP9BN+9J/XL9iEYq+H/5sLpbBGG0An7Z
	 IZPXyFfIldMNmczyE2PsCXuF6SXhrNnNjOoPq6LWSTErNIm9klRs3XscIMwnYMLWcg/rp
	 I4hX1U5t/pEbTqXbx1vdc6MWcNG6cBns2JbpZgnvthEP4KRw5TmiLBQo39pMDHmUU84g2
	 f0zq3cs39nff4CdyBBqZAAjkFkCAonQFJgn8Ndljsc1ggrJbHjIPxBDS1KCg7M3d07A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=u/j4ElGpc4f217DRgTCiB8di0ygpo+imtUUA0QgSnyY=;
	b=yiVEWy5yiyJA0SvG1m7DvvxCQta+AbmJz3rpM9g6r8bKK6vnG6pillL7tD9/QqTMmgKD
	 zVugBkzQjQxnjRk6LWzXGVAMqKxbA/EGWVMvMag0NGL51NmX8l64BPlmAU6U5AGh97bKR
	 WzSzN6ZdbYPgghXctsyInO3a43+9cdbMBIJ+TWCZJdWCdky0mo/9tRtjxJ4glHwVx5gWQ
	 jFyWdNSIE/B/dVwLLX9wdKMn94wixW0m2ovHKKUE5bSVNYFPt43XS721tmr/aOfsXv6Ch
	 NV06udW8O/Kr6H/eCE+7zVy3xhl/DbfQvsmBA1R5DfzsTc7sp5s6rXeGuCmgMaZImVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OkUXVXqe;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85ED6606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85ED6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OkUXVXqe
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so132515a91.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796847591; x=1797452391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u/j4ElGpc4f217DRgTCiB8di0ygpo+imtUUA0QgSnyY=;
        b=OkUXVXqeRyOIZrG3S4pjt6fL2h84idaZJuv4m9pqYeVokdl9SYrCTQJuyzcOaTkn9p
         Kbci0W4HxUkc8PeWgOQynDQfpUeyJLnRwpyNo0jmZsn7dAw6KCnVS5jITTSaG0qfxnUU
         WTPVqnuh8497emnrkjomFzbXRCaQG8bTM2jhvCC0FV2dYbKfqkidW6580/04vlsPpSln
         qQHU6KBntOV4vKFLN3XTPRJGTzTqZfS4Zc56bth/JNyZH7FTcsq3f22bYeQEpON7mV8y
         hNTlj4+s7lAqa2k3ok8MjN1ehQC6JXY129mse/9LJl92syMjqq5bA/wUDIUsnA0Ss73b
         FVjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847591; x=1797452391;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/j4ElGpc4f217DRgTCiB8di0ygpo+imtUUA0QgSnyY=;
        b=eWlLsvcy209PQ8SP3x5Id3FvJ2nyO1EzTQPNrZWhQ3vuvt2e/mM2bvvMgnw0En7Ebv
         /VvTaxegd9d/oiartdTLMLyOhTj/hszYwVQlL1x+JHs0SqBXvmPqwXfuaLczmV0BLAoH
         8jsqJqoxS6LME7S6477h2Nz9Vjea9OXguZpS1tVHwHGlK1f/wEn7dPtai7hlo+bZzGqe
         sXRQ6TtnHXpOxXrIyPURICdUhMgDhM5Go5RvJ/9FWxWuNHm8I80DPwlLzP+iM1Ln/ZRF
         xjgjqvDZAhzdtLrP0WJ1mqlvcOjt/wLSM89fVD73XtJUEiZsb8Hg2E77Ep6ISnsyv0+W
         Iz7Q==
X-Gm-Message-State: AB4q+uGScYV0iKz1o3DC8ImsYoUxOunW2c5GmWgpcnjupuiKAOjC/Xv0
	U11ElUZhmvnSHr2CEHxuz15d5xk3Jm+X5vaCS+jqfYLYkFDGTkwWCKmfSSuzcW4pujdu/UNTyy7
	u6LMb333LJQ==
X-Gm-Gg: AZFdTZcKtHevski/DcHJIeICyUeH4cwMBkAtrQLfns11S2ZdfWSI9BVDpHj/eeSEQzr
	OAPvyTUnuEvxpoE/Dm3IOoocG+lEAkuV83KqlYwl/P14l7RiFRz2TmOWkcxrRQyErgvKrqan8TT
	tTPox7U5vzNCHLjQJWcuswFpDFYBckiovJQhcHbGl0XdYKKsdWmCjqvNH+JIEFhirZymrLWNHe8
	cGTYZbYgiIglpvqse06MDmoOAdnzzzuGQr0dTrPDcigrL2ImSBFp3xDg5bbzMAf/tdbYPJTTc70
	bI5ubXEGyQ3FAbHSLhisefujWwnqu9V/ePfn8biq7/3Yk0wshWSU56zZWhUIY6Jy+7ILqJQREXR
	w2huMK8oSd94SK1CvAg23LbtjYAl1DXsrsxWkRqwX1A9o3+bnaSPrF2vsLI70QiGqbUJdZKU8yC
	36k38rWeuIEHhv1rvwXaHBoIhHkgQfGNhvJQhiv0nK4KHBS1lZwx/Ldqp5yRenMinQrDJGYRmPI
	CQ4QQNNBXHAQO9gGJwbZrdmBSEZW+ITbq0su0MTCh7Ss+S9+Oys9hbGEsLndVWlal/gNWHK7G7D
	x6ewHlR3RsQnM9pYtwhYyHL4XduYEtv/W4Oivc8Q0IDqZsOt0I3vkAvhRngaNlhfTCyH
X-Received: by 2002:a17:90a:1688:b0:3ac:1629:4091 with SMTP id 98e67ed59e1d1-3b89d284993mr236213a91.45.1796847590777;
        Wed, 09 Dec 2026 12:19:50 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fba11sm2423998b3a.3.2026.12.09.12.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:19:50 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: jhs@mojatatu.com,
	jiri@resnulli.us,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	eyal.birger@gmail.com,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH net-next v2] net/sched: Retire ipt ematch
Date: Wed,  9 Dec 2026 12:18:41 -0800
Message-ID: <20261209201948.82200-1-stephen@networkplumber.org>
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

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Eyal Birger <eyal.birger@gmail.com>
Acked-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v2 - retain the EM_IPT defines and enum
     because module autoload indexes off of kind

 include/uapi/linux/pkt_cls.h              |   2 +-
 include/uapi/linux/tc_ematch/tc_em_ipt.h  |   1 +
 net/sched/Kconfig                         |  12 -
 net/sched/Makefile                        |   1 -
 net/sched/em_ipt.c                        | 300 ----------------------
 tools/testing/selftests/tc-testing/config |   1 -
 tools/testing/selftests/tc-testing/tdc.sh |   1 -
 7 files changed, 2 insertions(+), 316 deletions(-)
 delete mode 100644 net/sched/em_ipt.c

diff --git a/include/uapi/linux/pkt_cls.h b/include/uapi/linux/pkt_cls.h
index 28d94b11d1aa..77541f6643c3 100644
--- a/include/uapi/linux/pkt_cls.h
+++ b/include/uapi/linux/pkt_cls.h
@@ -785,7 +785,7 @@ enum {
 #define	TCF_EM_VLAN		6
 #define	TCF_EM_CANID		7
 #define	TCF_EM_IPSET		8
-#define	TCF_EM_IPT		9
+#define	TCF_EM_IPT		9 /* obsolete, do not reuse */
 #define	TCF_EM_MAX		9
 
 enum {
diff --git a/include/uapi/linux/tc_ematch/tc_em_ipt.h b/include/uapi/linux/tc_ematch/tc_em_ipt.h
index 49a65530992c..2c4333c4f6e5 100644
--- a/include/uapi/linux/tc_ematch/tc_em_ipt.h
+++ b/include/uapi/linux/tc_ematch/tc_em_ipt.h
@@ -5,6 +5,7 @@
 #include <linux/types.h>
 #include <linux/pkt_cls.h>
 
+/* Unused; kept only for source compatibility */
 enum {
 	TCA_EM_IPT_UNSPEC,
 	TCA_EM_IPT_HOOK,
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

