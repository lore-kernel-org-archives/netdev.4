Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798117499;
	b=EVbulsQe/Ev/OgWLPYS5VnXDZhUY3G63yNOFrpCeC5YLWyaDYMOSlcqWNq4EfBAO4NMN
	 CAuV5RN5sHhubIrdQH0C9du06c3iCft6icyHTIR58fcNtO2mJsfccthhHH1rWQLl5c8xZ
	 QZAXUhWZUda/FbVtrSQyL2Lj5341T62hLV4cRRCjymQ8WdTX3VeF2wbYS/WoTvd9OC3vq
	 diL8vlD+c56+MQJuqtNXf+AXlt+2f8111twLbP8qASi4WsaUREgxr2azhFuxUBsnH/itr
	 uv8WL6TVOanKZmwPktFAEPn2jq81HJ/F7S4ev9GXzBuyZnli7T7BF17mPtiocyCudHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4y8D1F872VsmDY/lYe9IeJxRuw1Rw4CICot9VcNMKPY=;
	b=bGWyzblxYJ0nlR3Yw249EQgw/+tzsFjNn6mCaCyVkZIiKMLOOmty0mf0lxNOCCMa6Syf
	 Tn1CSEYMBG1155yED/1vPaoKu83nX0chnS2n8Adsj+F230KWNFSnHNd8nzIQIPI1C86Pg
	 JqQnWdijBb5r8VqB7t9ZwzNGzqperhskyagSxBy7e9I+jmP61YiJBKRY+EqIWpiZomYGJ
	 l1TwoLEBxLbumiJmANDVVlcy6FKlrsHZUZ1jOmRphk1ob7ISCfDdMrTbQtXM9b1aBOBtY
	 0Dw0K4oGII6OjCXZ0brT7fScgP2Hle02Z2dIMZLlM5uOunqRUQl7MHpwh/ubZ9Srpcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhTP8D6J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBFF606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 13:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhTP8D6J
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-68093fbb824so2048012d50.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 05:04:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798117498; cv=none;
        d=google.com; s=arc-20260327;
        b=WQPBze2u7p4hG4pZRFf/uEMb8fhASm1kopUxlaYjXpiS8sTa8dZBitHgEPjknn+Bod
         jv5CsXl0EsBEby6SDhNSdVTMKK/u8m800rvhphrHfvdTqDjKfoiBoflBfl5s2ztJbHxE
         Oa2Typdyfnj6Ic+OqZz+sQJj0d96arlXLZ6Vk/TGA61umY9LGsTQNAh+lOV+jBnbDKDn
         kZ/7Elu22LhxaRqqUbsrMi0AmuBHcvvANhyerkiZGPTSnPdzg0MhpgawS4YDDW/XrUI+
         8XYqUlLZ0gWNaZqLqf5kKA3YaHGQmInhbEPaF6qetWEhTxFcQR9z/h9Qe/Nl50HmDxXN
         Izzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4y8D1F872VsmDY/lYe9IeJxRuw1Rw4CICot9VcNMKPY=;
        fh=VyjurnFWvSO9wCrgT4aZOtC35xmprIXiSUpTnTiQh+M=;
        b=nsrxC+jBra2rsbnNrgKuWQCQ3T2fDnHEMUluaVhSHGUOcb2eWHKbgz1jtq6pKolWph
         FzORElvDfvvYWmkhc3smCy5mVIiumdTFgsPhYfVV0qW8ThT9hV4z0K0nd1Byvj3pN1yk
         Hb8cWzJrsqJJilGNkkun167NywrUjAwO2OnDrVHgM5TuHsxgRKiRhsw17Bpzam86vgU2
         /QV2d/ygYh8wW5MqObx6FDBixFlA73AChYhYKtFPDc4RTkzs6DT6ehMYLCSys1+OGfAf
         xDmaD2s3agTtRQXEaF5/l78mlqzHXBrVxSojdZ/2xNA8GbPqxZR1GLRPEchHVBDfAyH5
         qDcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798117498; x=1798722298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4y8D1F872VsmDY/lYe9IeJxRuw1Rw4CICot9VcNMKPY=;
        b=qhTP8D6JXt+SCAJBIQiRv5wPzofrjV+uOMNSrlNocVaKhJDTffEH+DeFtXB56wGHdJ
         JqE1rtEJKRKVWksrU3My6Y90WTdThlOWSgZpRkj62ccmBaGAOm1jf9VzM9qBH3KFMWk9
         WfiIBX61l5Z7bQblTy5wMIMWLmIJQ55eHjXsjS0qHhklG+IZIacAabcEvpGSy+yER/pR
         gvJpPbiigC1NQZe+N+aU1wDtQxPCcsraguBmZ14i0+vLTo1hFQzAnJUhSyfO/+7Uo3X3
         UcWQ/PTy9BYAIssDkw+l9pjLUtKiavVxWBIhZDGTOBj2ECfobzVcki3kc0jiEHh1KR6b
         avxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117498; x=1798722298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4y8D1F872VsmDY/lYe9IeJxRuw1Rw4CICot9VcNMKPY=;
        b=n9pFATHf0QDksHA1tgiI2yVs9Ow75nZTxN+tleLTKY5JN6zGj0z+Zd/bNvjcy6ZmCV
         tp9H+kbaM1eBHJIgT4siBX0/UHZ0cl3XWFHXHNOa97qQrs1YdOt3CFzQor52Em1Dt3mq
         6yKPI5y7jsAupD/YrYS8JOEbfxFr+IIZ/AZzjSlma7lhw+aoqvpGHkRIUQl1gKnt9El6
         ox2VMySUlRkGVmziviyYagzMnYxLv3KAupZnYlzNbR3XAbTXlGVcQr/NnA0IoDRTiy8O
         VjdlJUk3XglNaPlB0TlVKteq8Dzxxp0yBxI7Qd+RZivexrbjQeu/YAZCOXfwR5QE9ppJ
         gm6A==
X-Forwarded-Encrypted: i=1; AL+hErGtyVyjsuBkQFVIzJO9KTtAAkCK0E+gcsPUber3u+9nt4ICTJ6G8szAILv8/uzhFULP4bStXbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4YzSP7alaFxedqp0w8gyvfiWidhvIfPQve3YBN8yWWgH3OgIr
	bXCTdxWLlC8omfOU4/XP/Zl4m2MaoX8CjmCz3dSLHPdVJMlTsXfkSscJNFY2KXD0YXZwtEUrkz8
	Qy/7kd/0DChy60ZugU1f6ZuKTs8nDcgg=
X-Gm-Gg: AZFdTZdmje4D4tyhWgzph2o/JlhBPkvlS0G8qA84hx+wB0jvtKRLxzdJ8V05PQPNziU
	eYlbCz7B4dKdybxH7Nlwlw9U3FIwqxQ77UWrYaHIBuZQeccsvMsU8ERLDi5OPMByPkwBAchRZRW
	mUo3p2SKmOKJDQo4QcoBBd+hQH1YmN9YDpBBdDMheRaBihXqN9iUIt62ureOdC6jPKAAxiHsVkw
	0VVA19trkV1PVxM+k2iL2cENCi+ROX2lArcchxPhY4SPR0EBZSC97mXqCwDj6QTa6BmNrOl1g93
	qL5/boT8PPYS4X80IIcAXqn0WgFdNvZ2651UpIBjfUlgMrG+zUFd4t/odOlRupnC6bBhXsgZvuP
	4BcRKHo3m/YHQEmarwELVqr5Y+XFh3dLJ9BD1qswD9JCgwh2wV+8kvHWXxIHXW4wmdFBuF9+HPS
	BRb5yWHujW4Qj3
X-Received: by 2002:a05:690e:a42:b0:682:29ef:1627 with SMTP id
 956f58d0204a3-68229ef1c38mr979718d50.31.1798117497965; Thu, 24 Dec 2026
 05:04:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221180854.2398402-4-bestswngs@gmail.com> <179809259157.179043.1785032580392231265@kernel.org>
In-Reply-To: <179809259157.179043.1785032580392231265@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 24 Dec 2026 21:04:21 +0800
X-Gm-Features: Aa3M54rLUoTLlDVL8kHhow3oJnLpVjv-Pd6Ly0_T-CnNDLCKclKqz6zp7THbQwY
Message-ID: <CANgPUi2SoikKG=_B4d2CfpSbVsan2KnpL=RXVGV7Yk9QYj8GEw@mail.gmail.com>
Subject: Re: [PATCH net] gre: derive GSO outer header length from GRE entry mac_header
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, co+e2314469e27fe82e@bugs.sh, xmei5@asu.edu, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 2:09=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix covers GRE but leaves the UDP-tunnel sibling with the
>   same bug.
>
> --
>
> gre: derive GSO outer header length from GRE entry mac_header
>
> The patch moves the outer_hlen and gre_offset calculation in
> gre_gso_segment() so it runs before skb_mac_gso_segment(), and derives it
> from skb->mac_header - mac_offset instead of skb_tnl_header_len(). This
> stops the NSH layer from being counted twice when GRE is stacked with
> nsh_gso_segment(), which caused an out-of-bounds write after __skb_push()
> moved skb->data below skb->head.
>
> > diff --git a/net/ipv4/gre_offload.c b/net/ipv4/gre_offload.c
> > index c8129782d39de..3272622852199 100644
> > --- a/net/ipv4/gre_offload.c
> > +++ b/net/ipv4/gre_offload.c
> > @@ -54,6 +54,9 @@ static struct sk_buff *gre_gso_segment(struct sk_buff=
 *skb,
> >       offload_csum =3D !!(need_csum && !need_ipsec &&
> >                         (skb->dev->features & NETIF_F_HW_CSUM));
> >
> > +     outer_hlen =3D skb->mac_header - mac_offset;
> > +     gre_offset =3D outer_hlen - tnl_hlen;
> > +
> >       /* segment inner packet. */
> >       segs =3D skb_mac_gso_segment(skb, features);
> >       if (IS_ERR_OR_NULL(segs)) {
> > @@ -64,8 +67,6 @@ static struct sk_buff *gre_gso_segment(struct sk_buff=
 *skb,
> >
> >       gso_partial =3D !!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL);
> >
> > -     outer_hlen =3D skb_tnl_header_len(skb);
> > -     gre_offset =3D outer_hlen - tnl_hlen;
>
> [Severity: High]
>
> This fixes GRE, but does __skb_udp_tunnel_segment() in
> net/ipv4/udp_offload.c have the same problem? It still calculates the
> outer header length after the inner segmentation returns:
>
> net/ipv4/udp_offload.c:__skb_udp_tunnel_segment() {
>     ...
>         segs =3D gso_inner_segment(skb, features);
>     ...
>         outer_hlen =3D skb_tnl_header_len(skb);
>         udp_offset =3D outer_hlen - tnl_hlen;
>         skb =3D segs;
>         do {
>     ...
>                 __skb_push(skb, outer_hlen);
>                 skb_reset_mac_header(skb);
>                 skb_set_network_header(skb, mac_len);
>                 skb_set_transport_header(skb, udp_offset);
>     ...
> }
>
> VXLAN, VXLAN-GPE and Geneve use ENCAP_TYPE_ETHER. For that type,
> skb_udp_tunnel_segment() sets gso_inner_segment to skb_mac_gso_segment(),
> which sends ETH_P_NSH to nsh_gso_segment().
>
> A TEB frame whose inner Ethernet type is ETH_P_NSH ends up there. So does
> VXLAN-GPE, because vxlan_build_skb() sets inner_protocol =3D skb->protoco=
l
> and tun_p_from_eth_p() accepts ETH_P_NSH.
>
> nsh_gso_segment() moves the parent skb's mac_header past NSH. It pushes
> NSH back only onto the segments:
>
> net/nsh/nsh.c:nsh_gso_segment() {
>     ...
>         __skb_pull(skb, nsh_len);
>
>         skb_reset_mac_header(skb);
>     ...
>         for (skb =3D segs; skb; skb =3D skb->next) {
>                 skb->protocol =3D outer_proto;
>                 __skb_push(skb, nsh_len + outer_hlen);
>                 skb_reset_mac_header(skb);
>     ...
> }
>
> When NSH is inside the UDP tunnel, skb_tnl_header_len() measures from
> SKB_GSO_CB(skb)->mac_offset to the moved parent mac_header. outer_hlen
> then also counts the inner Ethernet header and the NSH header, which
> nsh_gso_segment() has already put back on each segment.
>
> When NSH is outside the tunnel, mac_offset still points at the frame star=
t
> before NSH. outer_hlen then counts NSH, and nsh_gso_segment() pushes it a
> second time.
>
> In both cases, can __skb_push(skb, outer_hlen) in the segment loop move
> skb->data below skb->head once the excess is larger than the segment's
> headroom?
>
> If it does, skb_reset_mac_header() stores a truncated negative offset in
> the 16-bit mac_header. The udp_set_len_short() and uh->check writes, and
> the outer inet_gso_segment()/ipv6_gso_segment() header writes, then land
> out of bounds. That matches the KASAN splat in the commit message.
>
> The Fixes: tag names c411ed854584 ("nsh: add GSO support") as the root
> cause, and that cause affects the UDP tunnel path the same way. Does
> __skb_udp_tunnel_segment() need the same "outer_hlen =3D skb->mac_header =
-
> mac_offset" calculation before gso_inner_segment()? Alternatively, could
> the parent mac_header handling be fixed in nsh_gso_segment(), so both
> tunnel handlers are covered?
>
> >       skb =3D segs;
> >       do {
> >               struct gre_base_hdr *greh;
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261221180854.2398402-4-bestswngs%40gmail.com

Hi,

Yes, __skb_udp_tunnel_segment() has the same issue (fixing
nsh_gso_segment() alone would miss outer NSH). I sent a separate
fix for the UDP tunnel path here:

https://lore.kernel.org/all/20261224130228.2545831-2-bestswngs@gmail.com/

Thanks,
Weiming
