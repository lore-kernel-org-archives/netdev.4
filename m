Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413631;
	b=5JFjT+wHIhDbF7Xc1RvvhD0zYYNg5CdG+6QGlcsRmWxChGlvGXMLGFMV+vXP85/P2Wai
	 ZAj3CaRbexTRiYZEJSvbaEbkGpau6zhXxsdqSuHc8nzv4X7vfkVbxvUx0zVu89lEGCPdo
	 ueKnoQo7GAN9gjeRhvtCTLw1q7X0/S5ylGhFzs/S0GAXuyLwIZ6X4wqI0X6cMm0fUgbw3
	 1r5rwZUxlQZW/uyPs1JTQxXHexs+gpi0kQRzWarpWVNlfe7iQiBUEHJ8Y1hMRstPk4waS
	 ECisFwtDi5ChBnU4aKenmR94jo0kP2L1IWsM0TrVjFFNHzUiNb6tWfbru9pGuUPylIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5qwD+Krm5TGX1CWLRqxw+AI6Vv+NqDBFn0lP+ewYO7A=;
	b=hxBKDgwDJLRKDWjRWLgNMoLYRKQe2vRn99QgLmlUtcVtpxurPJv9/W/Stucr55RSDPWR
	 7N7VTaM9jCx6tWIbYpvzztUTgafkiNaEXUjR9jN7Pa47e5XI6f2vmGwZMwK/OP1Q5Yw2n
	 iBPJWBxyOF+Z9vndlg/EyLJkp/6h/nEdzFS21Zho3TtU7euhWdMg+mnwTwDSaMAPhyuFP
	 HYbO4txiTSkdI5gmrcUb54si9QdSevW8fGKyE26/0KfkN3zbeldiThziyRQEvEEOrsbfG
	 /Xtt7Y95SCsQVgr0F/Qbu0Yi/f7LH2CbPpeHfihttFk/RZiqtiSn/uwL/8agtmAXtNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=DS9gTJ2M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDC5606A33B
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDC5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=DS9gTJ2M
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1136115b3a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:33:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797413628; cv=none;
        d=google.com; s=arc-20260327;
        b=JAb84NTojkB00GnPMHWRa4lLsYqvk8/yqSdpe8j5eJeSLKBBqzoeUuRKDBk4AcvbPK
         PUQ0jMzhGKAGPDAOLmzDKvIUY2YxqD5bvlw/wkYOHg64hCqiQ6oE+At8X5QDnqFGHZO3
         SyAO4khq4behVzRghWYdm0BtI0SrY41AWW/y9PkWznLRYwzNmDSuGH9G+3SvGLHYsIfV
         SuNeJeKDrje0C7nOqnKAQ3X043+quqWRLrveyfTT/JIKFFlUIGCNBqrchXqwxxbIo/q4
         mM37DeIvzeZ9nyFS7EM9BF+qoSIoBayL+y4fxwnWmtugVi/J40tr2od1737hLouCa4Jx
         ni4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5qwD+Krm5TGX1CWLRqxw+AI6Vv+NqDBFn0lP+ewYO7A=;
        fh=ZGPImp+j0pVgwXQLRESM7DZmOq2z9DPs9hK3SoKSNfA=;
        b=pyzJrLiAYfhKzjpC4qLb39+l/flg6F1bE1KwSyEcWa64C8l5j5IxcgiO66sz8na2z4
         Mr6LMvIt3KSjrLndidCMR2/jnJmr6/yhdB4+Iew1etnXZYZu+SMiH2k+T1nENF4hqtCS
         /UpiIwvEZUud5xqyvjpc0+lZuKs2Qwk4rt9shHrT3guDBFlNB8eOuxlkyGmnc1aKK6dD
         PrwwaNxfgS/JqWiG/GYBL6fuwIZEnSS1NZFx07J2Am0CEZlPsE7zTGQhsOLT6t9Ej+1x
         Q71D/Xi4qK4fpbKhKbLB5cNanBObM2gzY6CodaEQMozcZZf0WNfrra3sFaOADWh2Nag1
         hw1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797413628; x=1798018428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5qwD+Krm5TGX1CWLRqxw+AI6Vv+NqDBFn0lP+ewYO7A=;
        b=DS9gTJ2Mm+cKuuwvpXe/JMHiydE4FYWhImCWZs3dwPv0kGATCoEk7VRe+0XmYn6KjQ
         SFiEV1ktmc544MbxyIeG6iF9IoHRCK83wyJIn4VKZWShXpu5SguEEEHa439WX4CvAjd3
         zmzwdbA3Uf0fxl18z1vy9OZAi0CQ+nHFzY9Lw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413628; x=1798018428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5qwD+Krm5TGX1CWLRqxw+AI6Vv+NqDBFn0lP+ewYO7A=;
        b=nxrz3uHjsSYGfLGk0D6RqQeRT18nk60sk1x71D5ADQBdhc6HIigaNE/mubzLLc3Vuk
         wkuuGicQkiJ35OVsCbABNZ9suE7BE63T7Xb3YhFGf+/LiLH6XTYDF0sFgNrdO+nbDYdB
         SRI4oeHS8eNl1Flp1BQLTh2FhCxC3RHKMB623aBexWU5XX0OL62SoYTMgCnEu8DsO7J+
         yAo77pJqUVpHpeqGwjSavR36WzWCqD3MRloofObBWAHucc/VgUrbX2fuK30A++CHen1P
         pTZK24TBjI4Jq2z8aJND0GiT12mEnV7L89P6OgwW4cATJTnawW7Rh93gFlBpRGjQat41
         wniQ==
X-Forwarded-Encrypted: i=1; AL+hErEgHZzg7ZdAEc3oMu9ny1gS10YbAYzC+MRjyliFi7usLZSladKaXnqj/cV7e9GcoLeU4hasoOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR5o1oUUHuCDNXtrPK1vEwdmx5NgMVnfY2nz5o40vkIHgyWLHv
	iKLitb11OIIFVNbyhPjGWbflbOjCqXeJiE34Xmzcwnxd3fbf1TmgfPftBuCIRmfgS4/FFQlgvGk
	wFpHNTtsQjXQ1Zo/78xFW7p5HjId3McMgZL7GnVBe
X-Gm-Gg: AZFdTZeY8munhoY7cdf3gtcTLFfRm+ZslqapdgFAwDMlGYzjqrNG+L6i8nGiH6n0Ty7
	leAu2juBo3lRZDgp/H/yL/YcSFxK2SE2D2xAkNeZCL8CWvxi0SIPCUBOGGiAXHNS0gX3/D3Cu2I
	xgL40LfezK9PlWT+z64BN+3wdtjpbt858AjCBATNRKZNeQ7fklXuf46Pik7ZKyAP9Rr10cBGHWY
	cNZTbM8s7+m7FaiCwYnYElJRkEjX24R/Igb5KVFt+5iF3ioytfs2VeGlgcKidj0Ntjnl1/AjUTd
	R0V4QOyZUjRtu7Vv+IIaUFvia30tohiWoWVzlsmk2Z6e1b2d+Jjgi2bSqGs7tu8Xuw8kKOIUjrD
	oqkxrpson3PPGs/NFae0ZqXiru4W16z4D/3ZuF/Iv4qFfvEvSf4L/n+nTixxPl/fS7IxkwLZhsJ
	jjPcy3dhmwzO1JHEh6ZZAZdohtDVnQoQKHBFl4Fm3Yji432lQKxRHLnNVXPKR9n/4rIvAdkqOlF
	SNyhFtPWCwXstz/kqSIcmkol1KMyP3oku0kF8I44j+vy6WMmQ==
X-Received: by 2002:a05:6a00:94d4:b0:8e2:1c28:59b9 with SMTP id
 d2e1a72fcca58-8f0a303cd91mr1317147b3a.40.1797413628534; Wed, 16 Dec 2026
 01:33:48 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216082959.90885-1-z2ad0nam@gmail.com>
In-Reply-To: <20261216082959.90885-1-z2ad0nam@gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Wed, 16 Dec 2026 04:33:37 -0500
X-Gm-Features: Aa3M54qsHE4nv5n1darJW0dbCUHH4fltlBUmNl809H6DmZpf2So9lHc6T4Opn7w
Message-ID: <CAM0EoMkso6=+3b_Eg3A9pFuyOaipvfhXMB8FrGvK+tgAYq6ecg@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: act_ct: restore tc_at_ingress after defragmentation
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Paul Blakey <paulb@mellanox.com>, 
	Yossi Kuperman <yossiku@mellanox.com>, Ilya Maximets <i.maximets@ovn.org>, 
	Zero Day Initiative <zdi-disclosures@trendmicro.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi

On Wed, Dec 16, 2026 at 3:30=E2=80=AFAM Sanghyun Park <z2ad0nam@gmail.com> =
wrote:
>
> When a fragment that is not the first one completes a datagram,
> inet_frag_reasm_prepare() morphs it into the head of the queue, so the
> skb that act_ct gets back from nf_ct_handle_fragments() carries the
> header fields of the first fragment. tcf_ct_handle_fragments() puts
> the tc control block back after the call, but skb->tc_at_ingress is
> one of those header fields and stays as it was when the first fragment
> was queued.
>
> The first fragment may have been queued by act_ct on the other hook.
> If it was queued at tc ingress and act_ct on the clsact egress hook
> completes the datagram, the skb leaves sch_handle_egress() with
> tc_at_ingress set, although __dev_queue_xmit() cleared it before
> running the hook. A mirred redirect in a filter of the device's root
> qdisc then takes the ingress path: it does not clone the skb, passes
> it to the target device and returns TC_ACT_CONSUMED. The qdisc
> classify functions do not handle that verdict, so the qdisc enqueues
> an skb that has already been transmitted and freed.
>
> Save the flag before calling nf_ct_handle_fragments() and restore it
> together with the control block.
>
> This was found with the help of an AI coding assistant. I reproduced
> the use-after-free on unmodified x86_64 kernels in QEMU with KASAN,
> with a reproducer that I can share privately. With this patch the
> reproducer shows no KASAN report, and the reassembled packet is cloned
> and redirected as it is when both fragments go through the egress
> hook. The existing tc-testing tests in actions/ct.json pass with the
> patch applied.
>
> Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>

This issue was reported earlier by zdi-disclosures@trendmicro.com -
can you work with them to get a proper fix.
For act_ct your patch touches partially the root cause but does not
fix it totally for the angle reported by zdi.
Also Ilya had a resolution for the ovn side.

cheers,
jamal
> ---
>  net/sched/act_ct.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
> index 7602733d7f..96df055d80 100644
> --- a/net/sched/act_ct.c
> +++ b/net/sched/act_ct.c
> @@ -852,6 +852,7 @@ static int tcf_ct_handle_fragments(struct net *net, s=
truct sk_buff *skb,
>         enum ip_conntrack_info ctinfo;
>         struct tc_skb_cb cb;
>         struct nf_conn *ct;
> +       bool at_ingress;
>         int err =3D 0;
>         bool frag;
>         u8 proto;
> @@ -873,12 +874,14 @@ static int tcf_ct_handle_fragments(struct net *net,=
 struct sk_buff *skb,
>                 return 0;
>
>         cb =3D *tc_skb_cb(skb);
> +       at_ingress =3D skb_at_tc_ingress(skb);
>         err =3D nf_ct_handle_fragments(net, skb, zone, family, &proto, &c=
b.mru);
>         if (err)
>                 return err;
>
>         *defrag =3D true;
>         *tc_skb_cb(skb) =3D cb;
> +       skb->tc_at_ingress =3D at_ingress;
>
>         return 0;
>  }
> --
> 2.47.3
>
