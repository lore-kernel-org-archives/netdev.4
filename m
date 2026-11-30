Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066712;
	b=Nd7hrL4+peko4+3ICddLyD89c++n3z+m2EDDs6QzEJPrCmwy3gskIo4cIAaCuaxweKNp
	 Rf0nd2pAQangFKpTChapfRw2lxuPTmEbH+rXyUeT6dtElXdRskIf26Twe5P4ML1OpmPr+
	 ZO7OON0SPXsOLBumYWibnOuNczUxxLvriAd/+iQOAsqGGxvbxAgMWOnAljnWTFFNPIMDr
	 uOSEOK/BLxRryfDxd4qy4shgOrOR/Ju6qTcfU86WoR8hUP8NKHZ8d20ed9LQaQslhR2Cl
	 iyMgipp1pFmAvSY03E9ns7TO2Ya7cLASQtN2eLNytYX5wweYfNlPdny4/EJL7KrJA0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Gt9FAjNUeTNSrzbf3ngYD4eRcuiSpvIH6TJUnF34nYI=;
	b=VPwi2LZKbhvKRz6Rv3QiVeL4mEmPMz4UcIX0uj4IxcQunsDfASph2cbUw+NKVq8y2JCy
	 bk/zj8KM4osMKZ0WEyBN1VHdp7s5c68Dyt2oG+r94H07hCK3sSTMgK5WQhCgOGt3My0vc
	 08RXgBVb9RtXpc9Wvu2pU3vhMUpiwHeV+AjuX9579+57+hkIVVoKNs07uwu3YunHYZZRR
	 8B81WGETRlxI21qN3i/XFaydIR1R39u+o3xCTw6bsf3HHCEuXsC4+MGxZh2qyMOsmOV8t
	 IcYKRbEVbRsJvjOwUhUyCxLxopi6C0kM1FNdkSBysdDE1n3OGXXXnTFhSg5g3d/Xj1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=LtFKL8oI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9A1606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9A1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=LtFKL8oI
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a05b210703so5095106b3a.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:25:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066712; cv=none;
        d=google.com; s=arc-20260327;
        b=pKI78b+z5me5LZAHbdVfp6mZn+IY8msGMoL+UDxjX4XUQVJ0gXuCcp7CdjDvm+lYbU
         +f3dtIWKgJptZHZTsPuljijdYqvXzUgXm8CSBioN1GK8VwwZBclyg1N4ju/rI5ddRtW/
         vyao4rDRo12R9z/l3YwQn2Fvk+Kso0vQoypbhTwcCux1My4omcWiTCybXM+gHLGLoT57
         ENmR3bRFX1d78f0GcTxUxtTx1jiuACbKwADdBBqpzMSCbPkg18+fMr+ssEJyw0ksgFKB
         qw+RuhR48gZBtyzDlTUiPVraNMPV3su1HX2XPPOmBwHeUQ2H3vgYGDXeAx+Pr9YWCSbB
         FniA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gt9FAjNUeTNSrzbf3ngYD4eRcuiSpvIH6TJUnF34nYI=;
        fh=z4yjVBYrMkhflaGaMwlH2UkcrBksxQMPp34b55KvISA=;
        b=OemY1MaiDmkS3BCqnDJL+HEjKrfmIZxnslqbEtKTW/5tMsS/ToXVTBUkZ99flX1hYw
         YvjPBCDyU5FR40jly7lwTs2T28DhRgdPHZO0CKsviSXmSyeLNVTacXi/HJe5Rfg9RcCk
         88zDuaCNKlvO1fymaCpBV8s4cs2cgyI46v+yPWmRQKNci187UZPym7dk7I4T6UhB2I8Z
         rajTQ6zm/r3UMOqMKITjwXSA3NUJfxchXZgDcsaStbxsJJl5nbNkKIHLZ/rdj2epiEva
         LpR+KQwOcJuZCHevaopCi1wcT8mxyE8Vay9+rmVowncz1EBVNmqgAHnI5tSvLmyolkUM
         sBow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796066712; x=1796671512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gt9FAjNUeTNSrzbf3ngYD4eRcuiSpvIH6TJUnF34nYI=;
        b=LtFKL8oIgY1qcjJgb4f881k6glVw+6+4K5SSST5d2bFdDEViky8T6bPCLx2tas1c5q
         421heohqeOvxwDIPRcWuxX3iWubEpbtZs8niZGIGbQkbys8K7xEYeC7RCrPp6CLib4rT
         1YKgJTXUhNNHCPrGmqJ4lKMPXi6Toqx8WDsSo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066712; x=1796671512;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gt9FAjNUeTNSrzbf3ngYD4eRcuiSpvIH6TJUnF34nYI=;
        b=YcGeruLQtsqLyJic92ltVVW6xC9BIH8lc3Pg7K6G9GoG00i6uuHefuDRZrqwO3RTuf
         3f45FKfAmkEO45qZTDeE6GxvbVhk6RTiSVfx/2WD9z8AuveWgZnG5pGp2d5r9+3sZOck
         6MYqwvJmVh45tWTv0g+Ukl6IEwaS7xg+ImnI3oTO8pFm+6zD9IqstKyH5WPMDgEQsUKU
         irAxZn9gwZjVNfOewcGUuYzr1gjH9s9WRBBzDZoWiWrmEuf44aE0koVtXPYUZ5tQ7cMH
         cE0Ha6xZKJ0jeu8I2eM80BHvEAFhCWjaguj4ZIsfR7sNTMxhXZ9soWgt/qOmxHuPhooA
         f8zQ==
X-Gm-Message-State: APuU4Z/ESnf5xGlKTbWji2eRRKVzCMSa/0yGlfcR9XvIlT56oQLSnRs6
	59pOCn/I36m+YAz2fUYX4EJPXsuBPjwI8AObH0pZ66KdGA2I0OwH7ftv8CJwd32GDDa2LOqm/DD
	9qPQL/b0p3nK03Wgp6IwJzAd1tHY230x+PynLUL4d
X-Gm-Gg: AZFdTZfAR4m0Nvku0QvqSLOWNG0F54chh7VQ6SJI3LCPqiw1v65eTBix4m0V9vQqIir
	T1N8LR972eh8GKplmIB1QZKog4NT+tjrdJJwNihLnzDHTEmx1za5EjRnqbV6Ep9qpA7VgbyKF/D
	qkylyo5+NmUjF2UnuCk72a/KBIBcOqkDAH0s9+UjpucH8eTrjKTBUhI/NNqvpUEBWeI2vqU5FPX
	k1Bh7K0N11Uxla1qcHoJVqwlAwIQim4CjY4JHZhw3iJnxKbp0T6zCtyq7H5mVprg4lUDicVB0KL
	JjrviMD1vZF91+m+WRe8uI+fl0cW2bYbb2+fJEowcfqkViHgpTguf13t08KlHEk8u9MjLthzZgU
	forBpk3XdLMXohRMFYAn2j0poQEtRN7QWTnDJ5zqj9KoBW/UcE3l5zRfKecHxSiYrmBDzDglau4
	KbKqPL9+/roNNtRdxvvZBlg6LghdN7zmAYdIAgTPCcznw02aU0re49GB5hksx6sVrRixd2LDsJm
	MOrlHUIHQ==
X-Received: by 2002:a05:6a00:2d96:b0:890:e6dd:52ca with SMTP id
 d2e1a72fcca58-8c87d228520mr31219851b3a.47.1796066711797; Mon, 30 Nov 2026
 11:25:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com> <20261130123028.516696-5-jedrzej.jagielski@intel.com>
In-Reply-To: <20261130123028.516696-5-jedrzej.jagielski@intel.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 30 Nov 2026 14:25:00 -0500
X-Gm-Features: Aa3M54rPPy7eZXQ48xejtTK3D3cWXmoVjz90mOoK5RM-RU1ZqrhLQw-8ooFy2Ns
Message-ID: <CAM0EoMn0ypGEWHv0M9bMFxnZE30-qXNJ2fpo0SFwF9=ORb5kSg@mail.gmail.com>
Subject: Re: [PATCH net v3 4/5] net/sched: cls_u32: feed u32_replace_hw_knode()
 with correct set of flags
To: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, kuba@kernel.org, 
	jiri@resnulli.us, edumazet@google.com, stable@vger.kernel.org, 
	Marcin Szycik <marcin.szycik@linux.intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:53=E2=80=AFAM Jedrzej Jagielski
<jedrzej.jagielski@intel.com> wrote:
>
> When trying to offload u32 cmd by adding skip_sw attributes it gets
> ignored and it cannot be correctly processed by HW and tc_cls_u32_offload
> struct which is then passed to driver lacks skip_sw var enabled.
>
> Encountered the issue while developing ixgbe.
>
> u32_replace_hw_knode is fed with the TCA_ACT_* flags (bits 16+)
> instead of TCA_CLS_* flags (bits 0-4) which actually stores the flags
> parsed by tc, so tc_skip_sw() always returns false. This leads to
> ignoring some of the attributes which meant to be configured on filter
> setup.
>
> None of the TCA_ACT_FLAGS_* is actually used within
> u32_replace_hw_knode(), so there's no point in passing them.
>
> Other classifiers do not put TCA_ACT_FLAGS_* during filter setup.
>
> Looks like commit 695176bfe5de ("net_sched: refactor TC action init API")
> shadowed the local flags variable which used to be set with
> nla_get_u32(tb[TCA_U32_FLAGS]) with the flags as the new function param
> while not replacing for none of the u32_replace_hw_knode() calls.
>
> Because skip_sw is now honored, "tc ... u32 ... skip_sw" add/replace
> commands that previously succeeded (and were silently skipped by the
> software path) will now return -EOPNOTSUPP/-EINVAL when the block or
> driver cannot offload the filter.
>
> Fixes: 695176bfe5de ("net_sched: refactor TC action init API")
> Cc: stable@vger.kernel.org
> Reviewed-by: Marcin Szycik <marcin.szycik@linux.intel.com>
> Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
> Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
> ---
>  net/sched/cls_u32.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
> index bf4dc4244b84..48c581d6830c 100644
> --- a/net/sched/cls_u32.c
> +++ b/net/sched/cls_u32.c
> @@ -956,7 +956,7 @@ static int u32_change(struct net *net, struct sk_buff=
 *in_skb,
>
>                 u32_bind_filter(tp, new, base, tb);
>
> -               err =3D u32_replace_hw_knode(tp, new, flags, false, extac=
k);
> +               err =3D u32_replace_hw_knode(tp, new, userflags, false, e=
xtack);
>                 if (err) {
>                         u32_unbind_filter(tp, new, tb);
>                         __u32_destroy_key(new);
> @@ -1194,7 +1194,7 @@ static int u32_change(struct net *net, struct sk_bu=
ff *in_skb,
>                 struct tc_u_knode __rcu **ins;
>                 struct tc_u_knode *pins;
>
> -               err =3D u32_replace_hw_knode(tp, n, flags, true, extack);
> +               err =3D u32_replace_hw_knode(tp, n, userflags, true, exta=
ck);
>                 if (err)
>                         goto errunbind;

skip_hw is still not honoured.
u32_replace_hw_knode() and u32_replace_hw_hnode() only test
tc_skip_sw(); a skip_hw filter is still handed to the driver, can pick
up IN_HW/offloadcnt, and u32_reoffload() then skips its removal on
unbind so the block stays offload-in-use. Please check both on
!tc_skip_hw(flags) (cls_flower/cls_matchall do it themselves), or say
on-list that it's deferred to the existing follow-up)

cheers,
jamal

> --
> 2.31.1
>
