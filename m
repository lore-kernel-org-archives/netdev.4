Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801397;
	b=PLCn0BzFxjx8RxbJ16wo8tEoZpDQOwO5HddOIoRel+b2vN1he42B69dp7qK9SjfP/3GU
	 /iF7ewO7aR0PtC5wLXx5beSYDmtTKaRTmCMzqUGchGoxt5X6G1bqhBmk9ChKUJ7hSafuo
	 9AT1VoliH9RX3ACef2+JwcN27aBdOiQOXSyF203OJGaFiwH8DdlHinZ7GOmab5Gaosk1a
	 /IEsvITT4yfbi9vUWoIUP54D8JlM6jwbkK1LkEMDxfHM1J1jojQAXix0kPWyymhFauf2c
	 kpsZWdQoRJw9tP+7kzHTzDPiMhemAmV6F+kXffCvzFmmJERLxtu/7m28HZfSDwMSkHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ugJZSNfBqQSGVyBZo5Wrr6JCaX621s291uk4TabJEtg=;
	b=TYzU0Xpw4PDPQxGoab3/enHYBqn7Gflz/zXoeNV9AohOeMzpj3OE4eVn4I2j7BzfAunf
	 +tEBnjGRQYhdkmTrSB1StwCnLXlDBts3FfwHEGydhiinE2nOR/I9qlqdp4xVwwqOUsR7x
	 byqLWj4qDuJlYBE938xO8mWQGCi6Y+lZquCYKPdh+hWFHDcuvW7cdAuDMCT2C2EmxaUcz
	 gTgaH53J97GeSnWn76HGGlP83KK58phGv9NakG9Z0hGUBD4wo0QvAInJkoPvBzXFRs+7e
	 MGKFLfrlBN/68lVvw1Gt0uMGFyER0+YrgVZ2O6jP5tgupsraOTDEi2MMXhvqJDN/wog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Gix6zAqX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7B0606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 07:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C7B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Gix6zAqX
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so328431a91.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 23:29:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796801396; cv=none;
        d=google.com; s=arc-20260327;
        b=a8P2+uNchY6x32xHN4oo61jq3MttKUnvXuOKGw4jtJKj+bvaz8MCUUM2q+cGiHEsL8
         bQuoQKPy0vKWcPCMsAbagwLpkMHwhUmOB9W+O8lcGQRmWKrd4KKwGMLOH2K3WyvHZmuq
         Ffh7KinsDneiQTEIP44v8QJygEAcS35icWNPxV7I09tSEeq1jZmhYTZ7dTTDv3iZO81C
         rtr4JEhtoGcdlEPhNgy0cMELtWgmlivMhb8XVUD4gtkm35r2UiaE4RnKlYXwSWBnnTxk
         zjYRRQW5zyQgAhbmFgTwJpedKamwREXIZ2/23fi4BcDevy5JDzb1WrK+kFhF7aRBlxBN
         igmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ugJZSNfBqQSGVyBZo5Wrr6JCaX621s291uk4TabJEtg=;
        fh=+hOlKZRkbRZ/TjLFEYZ3YmYPxJXdkWicSe2Qw1kBh6w=;
        b=q6dI9PBQrDimr2L6PC++n/1299pakQ6Za30d6v62+8VOe4J4bnigZAH5m45FN8GMWr
         DhRQuT+bZwBcZpYRRKw7s/VM2tcAJ+YRrYl1EUH+QcsuNOjdoky+AhIbdywh4RviP9Ig
         0yWSnWAtVqZSZuOzGpvQ0vKp5tPQ9Dr9PSL+e/Se3bO6ThyEGPDhehsl96L5Dj3caG07
         UVKEUyg2c52vTAWNroJtGvmUzYzlgQrwEQwPPtSrxPJRJzMoNPUaAg8Fxg8yAXax752k
         9eoCu70HxjjEzVcUWg4fJs0HgA75PFuoEjZkQX9m2cT36Q1Tq+naMqJmkKHMJnQSR1hF
         7yBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796801396; x=1797406196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ugJZSNfBqQSGVyBZo5Wrr6JCaX621s291uk4TabJEtg=;
        b=Gix6zAqXmeKthasXZO3HV+BpRxQIj4urrTJqF0ms1n4+1S+RykuI+WAWbpMMt7rX45
         XGQhYjDwd4A4irOl7+xz2RJy66GIC2tkd/G2P6FFflL+rka2TZNc/ZGmPVX8jsMHa7A8
         7Pk+iOCmGakstCJUwXDCL/Pul6dE+3jGJ9wCk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801396; x=1797406196;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ugJZSNfBqQSGVyBZo5Wrr6JCaX621s291uk4TabJEtg=;
        b=tfGpEvmGW9W9yEzXjepZdRV39CdTO7LUZVHelx0xi9wWxwTSJ5j4Ejb2NzuNJVbrti
         PWlYqeSUffUAWPtuNehp97UGU1CK7jCR/9nwIzNbuOACmWDo3+sUdHsM3DndBF45qe/l
         QLEZKJ1cgyxPU9g+URxbg+VhSuZt2qU6ut21OqtZ8P0rGN+pi3O87Gdni/MbHHklYvwp
         hpwU/D2v4xcBLdBSygDjZpw7sgcaeGU7JeEd8K+RxpNeuRLd9AYXeMYLAjf4sxLyviza
         G9X7eMk0fuAveEW/tgBvHnCduSuu8JBIC98lHlugfR4RCa2DdwnlMSFhwFPzKNt/B7YX
         MG5Q==
X-Gm-Message-State: AB4q+uHGRvF5IDQrEqhI5LaPD8HzQIbQPYwbsE43ckFwKR4LOjD7MpIz
	Fe8sn2yQYE3btzy8C1HN8RdP9zxVlyNXGrfkQs5Ye+7d52GgRaW14DfVE0f7WYUpaLMHysoDtU9
	qU+omorV7i4NIMtbDiKRwVfH2G84U7N0IqBSkLWqa9idzDuJtq+MmsfFu
X-Gm-Gg: AZFdTZdV+BFFepDVcmH3rYJ9WV0k20W+WW/icEkgu1eEnDxWwfKxNHU09DuTCb95WJ3
	MrAxg9I41dCyC8E7M+8xFQUDekyOIeFGEx/Vv/1oa/oSoDyXkpRTU0UNx/rqfOEGwFEksibeuKg
	FrpdaRtcdkfQPzVJknlP8390Pp5/3hUFEzV/UCTDeBH0T+ncTc6peuqkupSi9LL8nDFpce6QUiO
	gB7e7cAh/u8LAm53xUnj+2nIMAuhxqIAWwpj8BEpYVW1SuVjtaEoJ0qqv5VxL3t6OSd3diXa3Ii
	lrRMAPh64FpQos2NRRVRPaxHbSZ9LOqn8SRh25JwC6JMxyxNvgj+nrgU2Klqisg2+nh9p/XzQHF
	6NhNLVpNfM4NHpS9dHRVD6aPBHA76En+6ffBYHNoHnHvLV2x0FZNHVhSulvF+gWxND38SPP/Ggo
	+BK4CCfET0JRJzT9Oo2Zaf3tCS1kds0hpRNF+T2xmBUPolaznkbpy5lCh0ePVpN8JJgcyqOarkQ
	xdaQWo=
X-Received: by 2002:a17:90b:5190:b0:3b0:a511:fb75 with SMTP id
 98e67ed59e1d1-3b86f726d4amr2092572a91.40.1796801396221; Tue, 08 Dec 2026
 23:29:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208164929.73330-1-stephen@networkplumber.org>
In-Reply-To: <20261208164929.73330-1-stephen@networkplumber.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Wed, 9 Dec 2026 02:29:42 -0500
X-Gm-Features: Aa3M54olnR_uVrx7e5WXww8zF4wYCrkjir0AWI99rtvLGhNdOwrrDfslnorRgd4
Message-ID: <CAM0EoMmAHi9zPdSAC2jLFbpvXFm49B2uxmtOrZtd1uKwDn1cvQ@mail.gmail.com>
Subject: Re: [PATCH net-next] net/sched: Retire ipt ematch
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, 
	Eyal Birger <eyal.birger@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:49=E2=80=AFAM Stephen Hemminger
<stephen@networkplumber.org> wrote:
>
> Found while cleaning up stale xtables support in iproute2: the ipt
> ematch has not worked in two years, and nothing in tdc exercises it.
>
> Since iptables v1.8.11, xtables_free_opts() frees xt_params->opts
> unconditionally. iproute2 points that at a static array, so tc aborts
> in free() before sending a single netlink message:
>
>   free(): invalid size
>
> The only reports since have come from scanners, not users. Commit
> 94cea342e891 ("net: sched: em_ipt: validate hook value from netlink")
> came from a security audit, reached by writing the netlink attributes
> directly rather than through tc. The last feature change was in 2019.
>
> Retire it rather than fix a frontend nobody has missed. The iproute2
> side is being removed in parallel.
>
> TCF_EM_IPT is kept in the uapi header and marked obsoleted, as was done
> for TCA_ACT_IPT in commit ba24ea129126 ("net/sched: Retire ipt action").
>

excellent.

Acked-by: Jamal Hadi Salim <jhs@mojatatu.com>

cheers,
jamal
> Cc: Eyal Birger <eyal.birger@gmail.com>
> Cc: Jamal Hadi Salim <jhs@mojatatu.com>
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  include/uapi/linux/pkt_cls.h              |   2 +-
>  include/uapi/linux/tc_ematch/tc_em_ipt.h  |  20 --
>  net/sched/Kconfig                         |  12 -
>  net/sched/Makefile                        |   1 -
>  net/sched/em_ipt.c                        | 300 ----------------------
>  tools/testing/selftests/tc-testing/config |   1 -
>  tools/testing/selftests/tc-testing/tdc.sh |   1 -
>  7 files changed, 1 insertion(+), 336 deletions(-)
>  delete mode 100644 include/uapi/linux/tc_ematch/tc_em_ipt.h
>  delete mode 100644 net/sched/em_ipt.c
>
> diff --git a/include/uapi/linux/pkt_cls.h b/include/uapi/linux/pkt_cls.h
> index 28d94b11d1aa..76b4c76c0797 100644
> --- a/include/uapi/linux/pkt_cls.h
> +++ b/include/uapi/linux/pkt_cls.h
> @@ -785,7 +785,7 @@ enum {
>  #define        TCF_EM_VLAN             6
>  #define        TCF_EM_CANID            7
>  #define        TCF_EM_IPSET            8
> -#define        TCF_EM_IPT              9
> +#define        TCF_EM_IPT              9 /* obsoleted, can be reused */
>  #define        TCF_EM_MAX              9
>
>  enum {
> diff --git a/include/uapi/linux/tc_ematch/tc_em_ipt.h b/include/uapi/linu=
x/tc_ematch/tc_em_ipt.h
> deleted file mode 100644
> index 49a65530992c..000000000000
> --- a/include/uapi/linux/tc_ematch/tc_em_ipt.h
> +++ /dev/null
> @@ -1,20 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
> -#ifndef __LINUX_TC_EM_IPT_H
> -#define __LINUX_TC_EM_IPT_H
> -
> -#include <linux/types.h>
> -#include <linux/pkt_cls.h>
> -
> -enum {
> -       TCA_EM_IPT_UNSPEC,
> -       TCA_EM_IPT_HOOK,
> -       TCA_EM_IPT_MATCH_NAME,
> -       TCA_EM_IPT_MATCH_REVISION,
> -       TCA_EM_IPT_NFPROTO,
> -       TCA_EM_IPT_MATCH_DATA,
> -       __TCA_EM_IPT_MAX
> -};
> -
> -#define TCA_EM_IPT_MAX (__TCA_EM_IPT_MAX - 1)
> -
> -#endif
> diff --git a/net/sched/Kconfig b/net/sched/Kconfig
> index 6ddff028b81a..537717dff85c 100644
> --- a/net/sched/Kconfig
> +++ b/net/sched/Kconfig
> @@ -687,18 +687,6 @@ config NET_EMATCH_IPSET
>           To compile this code as a module, choose M here: the
>           module will be called em_ipset.
>
> -config NET_EMATCH_IPT
> -       tristate "IPtables Matches"
> -       depends on NET_EMATCH && NETFILTER && NETFILTER_XTABLES
> -       help
> -         Say Y here to be able to classify packets based on iptables
> -         matches.
> -         Current supported match is "policy" which allows packet classif=
ication
> -         based on IPsec policy that was used during decapsulation
> -
> -         To compile this code as a module, choose M here: the
> -         module will be called em_ipt.
> -
>  config NET_CLS_ACT
>         bool "Actions"
>         select NET_CLS
> diff --git a/net/sched/Makefile b/net/sched/Makefile
> index 5078ea84e6ad..a2c4b7a9a0d4 100644
> --- a/net/sched/Makefile
> +++ b/net/sched/Makefile
> @@ -82,4 +82,3 @@ obj-$(CONFIG_NET_EMATCH_META) +=3D em_meta.o
>  obj-$(CONFIG_NET_EMATCH_TEXT)  +=3D em_text.o
>  obj-$(CONFIG_NET_EMATCH_CANID) +=3D em_canid.o
>  obj-$(CONFIG_NET_EMATCH_IPSET) +=3D em_ipset.o
> -obj-$(CONFIG_NET_EMATCH_IPT)   +=3D em_ipt.o
> diff --git a/net/sched/em_ipt.c b/net/sched/em_ipt.c
> deleted file mode 100644
> index 26f1c4269a48..000000000000
> --- a/net/sched/em_ipt.c
> +++ /dev/null
> @@ -1,300 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0-or-later
> -/*
> - * net/sched/em_ipt.c IPtables matches Ematch
> - *
> - * (c) 2018 Eyal Birger <eyal.birger@gmail.com>
> - */
> -
> -#include <linux/gfp.h>
> -#include <linux/module.h>
> -#include <linux/types.h>
> -#include <linux/kernel.h>
> -#include <linux/string.h>
> -#include <linux/skbuff.h>
> -#include <linux/tc_ematch/tc_em_ipt.h>
> -#include <linux/netfilter.h>
> -#include <linux/netfilter/x_tables.h>
> -#include <linux/netfilter_ipv4/ip_tables.h>
> -#include <linux/netfilter_ipv6/ip6_tables.h>
> -#include <net/pkt_cls.h>
> -
> -struct em_ipt_match {
> -       const struct xt_match *match;
> -       u32 hook;
> -       u8 nfproto;
> -       u8 match_data[] __aligned(8);
> -};
> -
> -struct em_ipt_xt_match {
> -       char *match_name;
> -       int (*validate_match_data)(struct nlattr **tb, u8 mrev);
> -};
> -
> -static const struct nla_policy em_ipt_policy[TCA_EM_IPT_MAX + 1] =3D {
> -       [TCA_EM_IPT_MATCH_NAME]         =3D { .type =3D NLA_STRING,
> -                                           .len =3D XT_EXTENSION_MAXNAME=
LEN },
> -       [TCA_EM_IPT_MATCH_REVISION]     =3D { .type =3D NLA_U8 },
> -       [TCA_EM_IPT_HOOK]               =3D { .type =3D NLA_U32 },
> -       [TCA_EM_IPT_NFPROTO]            =3D { .type =3D NLA_U8 },
> -       [TCA_EM_IPT_MATCH_DATA]         =3D { .type =3D NLA_UNSPEC },
> -};
> -
> -static int check_match(struct net *net, struct em_ipt_match *im, int mda=
ta_len)
> -{
> -       struct xt_mtchk_param mtpar =3D {};
> -       union {
> -               struct ipt_entry e4;
> -               struct ip6t_entry e6;
> -       } e =3D {};
> -
> -       mtpar.net       =3D net;
> -       mtpar.table     =3D "filter";
> -       mtpar.hook_mask =3D 1 << im->hook;
> -       mtpar.family    =3D im->match->family;
> -       mtpar.match     =3D im->match;
> -       mtpar.entryinfo =3D &e;
> -       mtpar.matchinfo =3D (void *)im->match_data;
> -       return xt_check_match(&mtpar, mdata_len, 0, 0);
> -}
> -
> -static int policy_validate_match_data(struct nlattr **tb, u8 mrev)
> -{
> -       if (mrev !=3D 0) {
> -               pr_err("only policy match revision 0 supported");
> -               return -EINVAL;
> -       }
> -
> -       if (nla_get_u32(tb[TCA_EM_IPT_HOOK]) !=3D NF_INET_PRE_ROUTING) {
> -               pr_err("policy can only be matched on NF_INET_PRE_ROUTING=
");
> -               return -EINVAL;
> -       }
> -
> -       return 0;
> -}
> -
> -static int addrtype_validate_match_data(struct nlattr **tb, u8 mrev)
> -{
> -       if (mrev !=3D 1) {
> -               pr_err("only addrtype match revision 1 supported");
> -               return -EINVAL;
> -       }
> -
> -       return 0;
> -}
> -
> -static const struct em_ipt_xt_match em_ipt_xt_matches[] =3D {
> -       {
> -               .match_name =3D "policy",
> -               .validate_match_data =3D policy_validate_match_data
> -       },
> -       {
> -               .match_name =3D "addrtype",
> -               .validate_match_data =3D addrtype_validate_match_data
> -       },
> -       {}
> -};
> -
> -static struct xt_match *get_xt_match(struct nlattr **tb)
> -{
> -       const struct em_ipt_xt_match *m;
> -       struct nlattr *mname_attr;
> -       u8 nfproto, mrev =3D 0;
> -       int ret;
> -
> -       mname_attr =3D tb[TCA_EM_IPT_MATCH_NAME];
> -       for (m =3D em_ipt_xt_matches; m->match_name; m++) {
> -               if (!nla_strcmp(mname_attr, m->match_name))
> -                       break;
> -       }
> -
> -       if (!m->match_name) {
> -               pr_err("Unsupported xt match");
> -               return ERR_PTR(-EINVAL);
> -       }
> -
> -       if (tb[TCA_EM_IPT_MATCH_REVISION])
> -               mrev =3D nla_get_u8(tb[TCA_EM_IPT_MATCH_REVISION]);
> -
> -       ret =3D m->validate_match_data(tb, mrev);
> -       if (ret < 0)
> -               return ERR_PTR(ret);
> -
> -       nfproto =3D nla_get_u8(tb[TCA_EM_IPT_NFPROTO]);
> -       return xt_request_find_match(nfproto, m->match_name, mrev);
> -}
> -
> -static int em_ipt_change(struct net *net, void *data, int data_len,
> -                        struct tcf_ematch *em)
> -{
> -       struct nlattr *tb[TCA_EM_IPT_MAX + 1];
> -       struct em_ipt_match *im =3D NULL;
> -       struct xt_match *match;
> -       int mdata_len, ret;
> -       u8 nfproto;
> -
> -       ret =3D nla_parse_deprecated(tb, TCA_EM_IPT_MAX, data, data_len,
> -                                  em_ipt_policy, NULL);
> -       if (ret < 0)
> -               return ret;
> -
> -       if (!tb[TCA_EM_IPT_HOOK] || !tb[TCA_EM_IPT_MATCH_NAME] ||
> -           !tb[TCA_EM_IPT_MATCH_DATA] || !tb[TCA_EM_IPT_NFPROTO])
> -               return -EINVAL;
> -
> -       if (nla_get_u32(tb[TCA_EM_IPT_HOOK]) >=3D NF_INET_NUMHOOKS)
> -               return -EINVAL;
> -
> -       nfproto =3D nla_get_u8(tb[TCA_EM_IPT_NFPROTO]);
> -       switch (nfproto) {
> -       case NFPROTO_IPV4:
> -       case NFPROTO_IPV6:
> -               break;
> -       default:
> -               return -EINVAL;
> -       }
> -
> -       match =3D get_xt_match(tb);
> -       if (IS_ERR(match)) {
> -               pr_err("unable to load match\n");
> -               return PTR_ERR(match);
> -       }
> -
> -       mdata_len =3D XT_ALIGN(nla_len(tb[TCA_EM_IPT_MATCH_DATA]));
> -       im =3D kzalloc(sizeof(*im) + mdata_len, GFP_KERNEL);
> -       if (!im) {
> -               ret =3D -ENOMEM;
> -               goto err;
> -       }
> -
> -       im->match =3D match;
> -       im->hook =3D nla_get_u32(tb[TCA_EM_IPT_HOOK]);
> -       im->nfproto =3D nfproto;
> -       nla_memcpy(im->match_data, tb[TCA_EM_IPT_MATCH_DATA], mdata_len);
> -
> -       ret =3D check_match(net, im, mdata_len);
> -       if (ret)
> -               goto err;
> -
> -       em->datalen =3D sizeof(*im) + mdata_len;
> -       em->data =3D (unsigned long)im;
> -       return 0;
> -
> -err:
> -       kfree(im);
> -       module_put(match->me);
> -       return ret;
> -}
> -
> -static void em_ipt_destroy(struct tcf_ematch *em)
> -{
> -       struct em_ipt_match *im =3D (void *)em->data;
> -
> -       if (!im)
> -               return;
> -
> -       if (im->match->destroy) {
> -               struct xt_mtdtor_param par =3D {
> -                       .net =3D em->net,
> -                       .match =3D im->match,
> -                       .matchinfo =3D im->match_data,
> -                       .family =3D im->match->family
> -               };
> -               im->match->destroy(&par);
> -       }
> -       module_put(im->match->me);
> -       kfree(im);
> -}
> -
> -static int em_ipt_match(struct sk_buff *skb, struct tcf_ematch *em,
> -                       struct tcf_pkt_info *info)
> -{
> -       const struct em_ipt_match *im =3D (const void *)em->data;
> -       struct xt_action_param acpar =3D {};
> -       struct net_device *indev =3D NULL;
> -       u8 nfproto =3D im->match->family;
> -       struct nf_hook_state state;
> -       int ret;
> -
> -       switch (skb_protocol(skb, true)) {
> -       case htons(ETH_P_IP):
> -               if (!pskb_network_may_pull(skb, sizeof(struct iphdr)))
> -                       return 0;
> -               if (nfproto =3D=3D NFPROTO_UNSPEC)
> -                       nfproto =3D NFPROTO_IPV4;
> -               break;
> -       case htons(ETH_P_IPV6):
> -               if (!pskb_network_may_pull(skb, sizeof(struct ipv6hdr)))
> -                       return 0;
> -               if (nfproto =3D=3D NFPROTO_UNSPEC)
> -                       nfproto =3D NFPROTO_IPV6;
> -               break;
> -       default:
> -               return 0;
> -       }
> -
> -       rcu_read_lock();
> -
> -       if (skb->skb_iif)
> -               indev =3D dev_get_by_index_rcu(em->net, skb->skb_iif);
> -
> -       nf_hook_state_init(&state, im->hook, nfproto,
> -                          indev ?: skb->dev, skb->dev, NULL, em->net, NU=
LL);
> -
> -       acpar.match =3D im->match;
> -       acpar.matchinfo =3D im->match_data;
> -       acpar.state =3D &state;
> -
> -       ret =3D im->match->match(skb, &acpar);
> -
> -       rcu_read_unlock();
> -       return ret;
> -}
> -
> -static int em_ipt_dump(struct sk_buff *skb, struct tcf_ematch *em)
> -{
> -       struct em_ipt_match *im =3D (void *)em->data;
> -
> -       if (nla_put_string(skb, TCA_EM_IPT_MATCH_NAME, im->match->name) <=
 0)
> -               return -EMSGSIZE;
> -       if (nla_put_u32(skb, TCA_EM_IPT_HOOK, im->hook) < 0)
> -               return -EMSGSIZE;
> -       if (nla_put_u8(skb, TCA_EM_IPT_MATCH_REVISION, im->match->revisio=
n) < 0)
> -               return -EMSGSIZE;
> -       if (nla_put_u8(skb, TCA_EM_IPT_NFPROTO, im->nfproto) < 0)
> -               return -EMSGSIZE;
> -       if (nla_put(skb, TCA_EM_IPT_MATCH_DATA,
> -                   im->match->usersize ?: im->match->matchsize,
> -                   im->match_data) < 0)
> -               return -EMSGSIZE;
> -
> -       return 0;
> -}
> -
> -static struct tcf_ematch_ops em_ipt_ops =3D {
> -       .kind     =3D TCF_EM_IPT,
> -       .change   =3D em_ipt_change,
> -       .destroy  =3D em_ipt_destroy,
> -       .match    =3D em_ipt_match,
> -       .dump     =3D em_ipt_dump,
> -       .owner    =3D THIS_MODULE,
> -       .link     =3D LIST_HEAD_INIT(em_ipt_ops.link)
> -};
> -
> -static int __init init_em_ipt(void)
> -{
> -       return tcf_em_register(&em_ipt_ops);
> -}
> -
> -static void __exit exit_em_ipt(void)
> -{
> -       tcf_em_unregister(&em_ipt_ops);
> -}
> -
> -MODULE_LICENSE("GPL");
> -MODULE_AUTHOR("Eyal Birger <eyal.birger@gmail.com>");
> -MODULE_DESCRIPTION("TC extended match for IPtables matches");
> -
> -module_init(init_em_ipt);
> -module_exit(exit_em_ipt);
> -
> -MODULE_ALIAS_TCF_EMATCH(TCF_EM_IPT);
> diff --git a/tools/testing/selftests/tc-testing/config b/tools/testing/se=
lftests/tc-testing/config
> index 0e5618be0335..f7724c463e56 100644
> --- a/tools/testing/selftests/tc-testing/config
> +++ b/tools/testing/selftests/tc-testing/config
> @@ -79,7 +79,6 @@ CONFIG_NET_EMATCH_META=3Dm
>  CONFIG_NET_EMATCH_TEXT=3Dm
>  CONFIG_NET_EMATCH_IPSET=3Dm
>  CONFIG_NET_EMATCH_CANID=3Dm
> -CONFIG_NET_EMATCH_IPT=3Dm
>  CONFIG_NET_CLS_ACT=3Dy
>  CONFIG_NET_ACT_POLICE=3Dm
>  CONFIG_NET_ACT_GACT=3Dm
> diff --git a/tools/testing/selftests/tc-testing/tdc.sh b/tools/testing/se=
lftests/tc-testing/tdc.sh
> index 25cdc256287d..d286e70ec987 100755
> --- a/tools/testing/selftests/tc-testing/tdc.sh
> +++ b/tools/testing/selftests/tc-testing/tdc.sh
> @@ -46,7 +46,6 @@ try_modprobe cls_u32
>  try_modprobe em_canid
>  try_modprobe em_cmp
>  try_modprobe em_ipset
> -try_modprobe em_ipt
>  try_modprobe em_meta
>  try_modprobe em_nbyte
>  try_modprobe em_text
> --
> 2.53.0
>
