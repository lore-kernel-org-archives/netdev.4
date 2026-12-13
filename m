Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135052;
	b=GbO3DWxyzg3j2Tg9MzJI6Dyg9jyOBbcVZ9omxj7aScmXqyzhJtayTJCh6sdzOFoImc+k
	 utSIbK4lLDezDiMWxBwlzzd9LcimpeS8/Hu7gYoadU503hrzXRsEWvCsQ1+uxjTqZNZHD
	 e5/9abEw/NRwcqA/l7186bppRbtjZajBo9c/f53XYG/7MIzZBCSB3f849tyrnWlsgXiwp
	 6OTvRPch4t5hhut+46NwcEbFLPj4OnoObfiadvshpvwoPR6J39cOQp7y0nb7iD8WgkUAK
	 jVjY1uZIvdRX/h3clCw2I/Q/Fi8nNZYoCZdzbIUGlTIzH4SZUVAzi7IYCHz7YYITjzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=d2udkll5/2DNgPQ2yIAqDgCbB9fItkKE8CcLlhmXBiU=;
	b=p0VEr9r+M0jfYU/QndHgymMGb+dC8VwQuafQez3mhFkkJFX+Pmu2D24mvZrJ55U577pv
	 IXWq/FQoU6izd4UykNGZaGvDEKUyYoRxj8HU7T4o0/kPrWIT1Jutdvxb+kl5mIlxZF4DL
	 GUnhI1Ms9VzLFfec06rPy3mUu16kHbvECrg353XI5AqugRkn9tgQbUIudfOj2ILnCplmW
	 Dl27Ka4LTXe8up+XoLXiAdqj9kBco16YipMNYq7Rez25teNrZKW/8+pFsnHNHMrPRWm+v
	 KsQ78eHYYIiaJmcWVJwa+7ZqM+AaVGaV3Xa1sXxe5SvA32hhAiR55ADhVoJCn3Che4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IKN525Np;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48785606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48785606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IKN525Np
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92109408212so41772566d6.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 20:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797135051; x=1797739851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d2udkll5/2DNgPQ2yIAqDgCbB9fItkKE8CcLlhmXBiU=;
        b=IKN525NprLPC9nnHhQwr0/gsUM+KwzG8kMsUBYNZJr0A5KcW1wqqf8QwEDgecZJgN/
         Mn1O8gOb9Y8hzsvh6YwR1ZXONEThY/uX/z/yFM6AIyQaZm49cgOvF5ALVeChQrqgGu+0
         1z3nF2TNgNNLaJoiMwztEAMhaYauxK9OEJbox/NuGR4UHMseoZl+85hUBSMHE9hnnx5g
         bxLh5M++5YAL6/fUU3sHe8dkSzQAByzQCSxuWILbIuY4JQECth8/U8omotrHft2cZeJR
         rEA5iq80OUWQjDeW2WbbmyujX0VIL25HzV0DNzScqu2RPzd2v80FWBi3A6gG3zU9jT/1
         oxtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797135051; x=1797739851;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2udkll5/2DNgPQ2yIAqDgCbB9fItkKE8CcLlhmXBiU=;
        b=FvTEtJgfe+PcKyOiy2kQ9W0pdaoU0t2tK9qjpkYJWS5zjILERZDhXukIPPKCTaIUfY
         J2vcYMRJYdNB9/1ysnteiBUgUd72X6WxG4hDdD8Zs7MuZOrxZDOnJC8paZ9nz3s215RU
         y7e4Zqd7F3m2BMZWGWCf5ws69mYgn24BW+Mm3Zyhi1/nyxWz6PyiwbIP+kfJ9DkSRCMW
         t6rmW3M0LzAqIxK2DmRET8PFFYqyVUds/iFZytig8cs3p7CDLxUvVIgFvbhHIi2yu3my
         FXeEftBB7cnMI0ABrUN5Kjk03PT6pT4vwCjb3HMTW7hUXnITLdJ+dGjLFRV2yxKzjG06
         fi+w==
X-Forwarded-Encrypted: i=1; AL+hErGF5A/UvojJ7RQIox+C66CIpbGQfW1fIghVkiobrtmv2ABRWqFE1NcfzTDmRBYtdVPi8agA0+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM+53oKrm7OBgPGixgpKExcUhVyoSqt4YFsRByJ3SzhjbBImaw
	6yhZVhhbnBx5gnHo5x7qdocrw3/qsNELY4tq85L7zHUPQPV0ueoRnJF+TuwDef/HQ+qWStCYMWz
	G1HZdEEXJyw==
X-Received: from qvbk17-n2.prod.google.com ([2002:a05:6214:61d1:20b0:920:f8f3:95db])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5991:b0:923:e3db:7ca
 with SMTP id 6a1803df08f44-923f5e6af0amr63169716d6.58.1797135050992; Sat, 12
 Dec 2026 20:10:50 -0800 (PST)
Date: Sat, 12 Dec 2026 23:10:50 -0500
In-Reply-To: <179657318220.3148.12465726452993772879@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205151201.2705110-3-julius@bairaktaris.de> <179657318220.3148.12465726452993772879@kernel.org>
Message-ID: <willemb.1a14a45cb6fdc@google.com>
Subject: Re: [PATCH net 2/2] net/sched: sch_cake: charge an SCTP GSO packet by
 its own segments
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, julius@bairaktaris.de
Cc: toke@toke.dk, netdev@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] net/sched: cake_overhead() returns 0 for GSO_BY_FRAGS with
>   NULL frag_list
>=20
> --
>=20
> > diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> > --- a/net/sched/sch_cake.c
> > +++ b/net/sched/sch_cake.c
> > @@ -1426,6 +1426,20 @@ static u32 cake_overhead(struct cake_sched_data =
*q, const struct sk_buff *skb)
> >  	if (segs =3D=3D 1)
> >  		return cake_calc_overhead(q, len, off);
> > =20
> > +	/* SCTP: each skb on the frag list is one packet, sent behind the
> > +	 * headers of the head
> > +	 */
> > +	if (shinfo->gso_size =3D=3D GSO_BY_FRAGS) {
> > +		const struct sk_buff *frag;
> > +		u32 hdr =3D skb->len, adjlen =3D 0;
> > +
> > +		skb_walk_frags(skb, frag)
> > +			hdr -=3D frag->len;
> > +		skb_walk_frags(skb, frag)
> > +			adjlen +=3D cake_calc_overhead(q, hdr + frag->len, off);
> > +		return adjlen;
> > +	}
> > +
> >  	/* borrowed from qdisc_pkt_len_segs_init() */
> >  	if (!skb->encapsulation)
> >  		hdr_len =3D skb_transport_offset(skb);
>=20
> [Severity: Medium]
> If this branch is entered with skb_shinfo(skb)->frag_list =3D=3D NULL,
> both skb_walk_frags() loops run zero times and cake_overhead()
> returns 0. Before this patch the function always went through
> cake_calc_overhead(), so it could never return 0.
>=20
> gso_size =3D=3D GSO_BY_FRAGS together with qdisc_pkt_segs() !=3D 1 does
> not guarantee a frag list, though.
>=20
> A cls_bpf program calling bpf_skb_pull_data(skb, skb->len), or
> act_pedit through skb_ensure_writable(), ends up in
> __pskb_pull_tail(). That pulls the frag_list skbs into the head and
> clears frag_list, but leaves gso_size and the pkt_segs value cached
> by qdisc_pkt_len_segs_init() alone. With no-split-gso on a device
> that advertises NETIF_F_GSO_SCTP (veth, lo, ifb, ...), that skb
> reaches cake_overhead() unsegmented.
>=20
> xen-netback also accepts a guest-supplied gso.size of 0xffff on TCP
> frames, which never have a frag list there. For header-only frames
> gso_segs comes out as 0, so even the default split-gso path does not
> catch it.
>=20
> With adjusted_len =3D=3D 0:
>=20
> - cake_advance_shaper() charges nothing to the tin, global and
>   failsafe shapers.
> - cake_dequeue() takes nothing out of flow->deficit or
>   b->tin_deficit.
> - The mpu, overhead and ATM/PTM handling in cake_calc_overhead(),
>   and the netlen and adjlen statistics, are skipped entirely.
>=20
> Such packets are sent for free and their flow is never made to
> yield.
>=20
> Could this path be limited to skb_has_frag_list(skb), with anything
> else charged as a single packet via cake_calc_overhead(q, len, off)?
> Or do you see a better way to account for how such an skb will
> actually go out? Either way, cake_overhead() should not be able to
> return 0 here.
>=20
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261205151201.2705110-1-julius%40bairaktaris.de

Please fix Patch 2/2 per Sashiko's Medium finding: handle
!skb_has_frag_list(skb) inside the GSO_BY_FRAGS branch (returning
cake_calc_overhead(q, skb->len, off) rather than 0, and guarding segs <=3D
1) so linearized or xen-netback frames cannot bypass shaper accounting.
Given v7.4-rc6, please also retarget v2 to [PATCH net-next v2] keeping
the Fixes tags.

pw-bot: cr
