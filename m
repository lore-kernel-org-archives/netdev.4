Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065639;
	b=Jzt453/1/mqUhl9/zMLP04jeQcSuRLLCVdHzGhGwkutr5PmWKSxO0s45Cgwq33T/d8vv
	 8CI3qjby52glj6hyzSMDdN/i78Yd14+4ZGN/RA+oYCnuhVwvNJH7npAi1MXix/8TnNXrK
	 IN/9NZGcaoOOirT6be2FQjB4z/RbMDww01mQWEiuJx7+EEoRhZ8xwVUSVWTdwlDRI7Ajt
	 6imhUW/rQo8kkKkIQDmhgsAn31bCP98e6sySTSVVXLQxQnaKwZWo89n4jaE38MPDusgsS
	 vEV9SRbkXOoHOhzhjcBfEeg1HY0X/fefMG77KbHHXG+UUIqfelljaoEC41K3XrzU16g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+POZLQT+SZF3oX6SU8kJ6GdynszoPZCiL8P9yZg8+I8=;
	b=THPnHbkG01cJEniTYFkO0MGsyjX+KZXBKIJ9P87emU31+Bp4FUXLLqKELqZb/5WQ9y2w
	 expJ2e7XpNFWgx+njoYB3mzs84wyJUq5ZFsyEFNf1Ls8UglOSzCSw1hmMkmPUndEQrLxg
	 NzpMSV5bpxX6EjYwajaXvVTQTGQkS8cCwy7qqp2fqiYSqbjgomB4JkYoD8qqYsjsBwaQw
	 xaIgecOrb2uB3QCSGDvKo14+CfhOaNOSSdBrm9O14IpuDl6NDPeSjaWJNjNqDYRGSorKt
	 1zRNRFmxJk4km2rdrtk+xNsnrDC0x2QkNZfGUbKo5/vt4a8frFiuOQf/CEbIc8fI4bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZQmZc2Ol;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B856B606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B856B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZQmZc2Ol
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso5666405b3a.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:07:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065638; cv=none;
        d=google.com; s=arc-20260327;
        b=imx9uEWT1DsEM2QxYSvolA/4PU5BPueimgrYBv4owQ38ASrErn4WM/+y3eTZLQHdZB
         OVhuzTRRYwqIZo65KMrAYNI22PFji3lPwCILi9jbjGbTUDxJ/8Uwihj7/4UUrF/KuHnq
         hAyir2NjLz4ldGSzE1JwrUZ/qRG/izYfhcZPlLjEFqr47BLNGUZo3KoECC2jcVBbza0M
         5KIHnFdo0uQjg+5hnDZES65nZuvLFFCCzLMsBcnv10EhKQtNtkp7eXvSBqMxd9Sw96WT
         mA+9o7G0/DtOesvETzrjEL3anr252vN6F50UBmUhicSGbqS9sEALgw1YVMVFgx0vRORi
         F9LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+POZLQT+SZF3oX6SU8kJ6GdynszoPZCiL8P9yZg8+I8=;
        fh=dlVy2H69TsIr6/kV18oBxbbbtjA5NSfZcJaY7jwY2Ro=;
        b=JHkDBKR11wtyNeHsAAcPDEXlhWs2Gt/byGgCo5muaTjx9JF+q5lOerzlEizPo8D0wk
         xukMgagPqmcNaSljtuARxt44rWe2/5q1pj2wBqJK1smasbX3bXu2+YYBaAVGadocSUid
         5w1v2fSQI8DUsD+F9xBjj3Nj5CnJlJxjcmi1ygAnq1cz7zTfnVK+ZrMNkjf2+Ypw9jE5
         nbJEIqtcultxVnjIaYmyLGAQW++SYJ4QcFEV89j4LLKpMMC2KVsQABIQIrB8+odQhKBq
         lsrwAlodf2yZSJLVTCcJuAPx5GOt6BYy/O2Lr0+QyOd43hT2ZzswDmsKxNASqYO55Qln
         9quw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796065638; x=1796670438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+POZLQT+SZF3oX6SU8kJ6GdynszoPZCiL8P9yZg8+I8=;
        b=ZQmZc2OlIvr25TDnQTfgr+RY2gfAnhPyMGXpDJd1QEq98g/UiyXEA1N31Whl12Vfdm
         WxJFbqfoMrKRLTtvJZgcUNvSSmBY6PLbVdjKADAqP7IQ7pg7/oih/E24Ni/U6CZ2suu8
         ULG9vhSS6OROaqigzMq4S0ceSHvSCnzCmEs1E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065638; x=1796670438;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+POZLQT+SZF3oX6SU8kJ6GdynszoPZCiL8P9yZg8+I8=;
        b=Jii8HODEVu1QqygUH9k3IqnY+1FvBwQ7bpZqbGKIQ9niuU4ePnAat7k43KdVqmU2jK
         4O2LYWXX76sywESLThLnkfvu3W4TwO4ltPojK3gI/tlE5skqHPSFvVNzvFH++3orih0S
         H5h3a5wqB7EAe/EHStQzK19vOQOAyX0yZFzZuzp5ODV2teVON/dqbuf+Pxx3Ji6TFsEJ
         rCiNrjwyN2TYiWPiQkyKBBayE5k4uhia1sdDaRvfoBLgkNEqmfRYztnegXwnMmQWZ9zr
         YSygGsnJcivoIvq927OkOeapOTbbxnaqsG8CJycMmcrNvIfwp85Wxql8UBB8fUWRS0JM
         borg==
X-Gm-Message-State: APuU4Z8NZ2LDKyrVI1xavuoZ/5C4i0HROmlajzdqC6NvdRfJzLbV1oSL
	x0t/GG/EFxn/OACsAkNgMdvtnzY8tvhYRkk2CG4Dngz4HYGjpTUm0HRSU5KHRvMDmrU1WYcE6MB
	FIKZKpVdZdEA+/85ppYkTYz3uKS5Ua2PCxL+ciG2AyICInQzueu47xD6e
X-Gm-Gg: AZFdTZc3jK3lQMQFXfFIFWhS1xRjJVu2BFaXOK1SV/qBX+5BXlZr2V3saQ3z2gp52Z5
	dA/ToqotqbEN0lqbHL2JVgK3mjdognp5pFEetM2luYGaXOj97L+rXDwbhxU0klbxw9vLh/6lUz6
	tGE3CW3QVgiHDx8QFkbWq+B0WqnGYJI8hs36a1xSnLviVb5K7SrOutCwUOrOyNfQztYyfk5yM/S
	TjvHyUl8mU3c/MWCyx3j5VU8EptIgWcK3OMIPL1c0z/duM4UAQTpyGwVAEIByudJlf7HXZW0k+L
	9HkBvm4nawoF43/Dgb/oNwGfXpZbBn/5Ydlk20SyXaCAQMc1dDhQaFrOCr2a67+dietTslhhBr0
	hEsOQjoBKx+dqfD+iGCdN4TOy74dfvTtaN/whOwUeF1nG+C8FY/O1BjXa9aQdx+jiNTrkMS5bH1
	3mrUGyYxxmvIgNRrTgZXpjOXhsaXKKxLmpu9cInZDj0b4gQKw7AKgSh0u/ssUqLZi3nSrGsIgYb
	3M2tScq9Q==
X-Received: by 2002:a05:6a21:4c0c:b0:3e1:4e53:4e7f with SMTP id
 adf61e73a8af0-4014dd5d533mr25474393637.27.1796065638122; Mon, 30 Nov 2026
 11:07:18 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com> <20261130123028.516696-2-jedrzej.jagielski@intel.com>
In-Reply-To: <20261130123028.516696-2-jedrzej.jagielski@intel.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 30 Nov 2026 14:07:05 -0500
X-Gm-Features: Aa3M54rie3wamKf8ddRvxgNUtMtMJVhqqI-e-P1BrEBEWEiK6HEQwOo8Ce2R4Zo
Message-ID: <CAM0EoM=9R23KtjWKPjZ8Ynbo2q02ESwrseHGO82uWXgmCkuSFw@mail.gmail.com>
Subject: Re: [PATCH net v3 1/5] net/sched: cls_u32: fix linked hash table
 refcount leak
To: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, kuba@kernel.org, 
	jiri@resnulli.us, edumazet@google.com, stable@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:52=E2=80=AFAM Jedrzej Jagielski
<jedrzej.jagielski@intel.com> wrote:
>
> When a new filter is created with TCA_U32_LINK, u32_set_parms() resolves
> the linked hash table and increments its reference count, storing it in
> n->ht_down.
>
> If u32_replace_hw_knode() subsequently fails, execution jumps to the
> errunbind label which frees the node with kfree(n) but never drops the
> reference on n->ht_down. This leaves the tc_u_hnode refcount permanently
> elevated, preventing it from being freed when the hash table is later
> deleted.
>
> Drop the ht_down reference at errunbind before freeing the node.
>
> This is a forward fix for currently dead code, which will be uncovered
> by the upcoming patch "net/sched: cls_u32: feed u32_replace_hw_knode()
> with correct set of flags".
>
> Fixes: d34e3e181395 ("net: cls_u32: Add support for skip-sw flag to tc u3=
2 classifier.")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/20260807100356.1083774-1-jedrzej.j=
agielski%40intel.com
> Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>

Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>

cheers,
jamal
> ---
>  net/sched/cls_u32.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
> index 91f4e6458785..c544c8e4e876 100644
> --- a/net/sched/cls_u32.c
> +++ b/net/sched/cls_u32.c
> @@ -891,7 +891,7 @@ static int u32_change(struct net *net, struct sk_buff=
 *in_skb,
>                       struct netlink_ext_ack *extack)
>  {
>         struct tc_u_common *tp_c =3D tp->data;
> -       struct tc_u_hnode *ht;
> +       struct tc_u_hnode *ht, *ht_down;
>         struct tc_u_knode *n;
>         struct tc_u32_sel *s;
>         struct nlattr *opt =3D tca[TCA_OPTIONS];
> @@ -1221,6 +1221,9 @@ static int u32_change(struct net *net, struct sk_bu=
ff *in_skb,
>
>  errunbind:
>         u32_unbind_filter(tp, n, tb);
> +       ht_down =3D rtnl_dereference(n->ht_down);
> +       if (ht_down && refcount_dec_and_test(&ht_down->refcnt))
> +               kfree(ht_down);
>
>  #ifdef CONFIG_CLS_U32_MARK
>         free_percpu(n->pcpu_success);
> --
> 2.31.1
>
