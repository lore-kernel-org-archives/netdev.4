Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798363574;
	b=oEfl1mFeE3ViqiebxxLEmxATGTAyweMdbsffuuAuOmvfyY2XJztQK/kAh4W04mdPnTzD
	 XLVuo548DIXvtAmwau7WashXpCvm3vA+bqFx5/ctOp/WBtfh7K0+AGvXkkumCNi8m4mqd
	 I50B/ZWafSgVGrHAagqA+NkFWhLbPsrR5JJGWhkemciNCRhh6STAucaOsivx+eUEhW++2
	 kMmmVswwT4nNSQ5dTTahJmzPVi67TgPPheBu8r9hgOeJnIJyyjvCQkJPY4XiJgNNtCdoc
	 2gjbvrR7ZhcuTlAslVoA6WMrJwjrGaGUTBScIGCYu5AlZordxKHwsSu+yjF9yzLJYyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FX6bbWWCzrG19sF1IonrR6fOMKKnj0quDhZejcaP/BY=;
	b=Wm/klCu1qfUWtgWFeOJif2uBm+vJNWQkO9L90sfQGqK0A0rdxJLfh0A6D7PLYhY6bwB3
	 VDvPzJ7EHKYpfDqHHKPSn26LFWETCy9JIcg9zQktbuQA5/V+WSJqb/J/ocQ+DQdN1ZTua
	 bz20od0VBIk5ma66Res4zBwEPsFprpemF1flv/B9K4aS16SVXhlpd3gKFPpV2ZOoetIuW
	 rSLVVgyw1Z2OHaUQzSrnsl6FlMfjQ0rzvDZWglSo22tA+0OgTrV/cSCUQ/u2KauD7W9Pk
	 FdfKgGfE/AYf5wjCl5NZvEzXZw37xwzM8Q6wpDYeZNLmJQq6ERfctveDnFHUnnl3F1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7qgcf1Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEFF606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 09:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDEFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7qgcf1Y
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b8fd3018cbso37585377b3.3
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 01:26:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798363573; cv=none;
        d=google.com; s=arc-20260327;
        b=RGs0UFJow3PskpJn7ZUsYwyO/LpsrXHygiZ30/WhtR9XqI0CnVGn6pbwW4COOrDxnp
         BrsRTiPC30Om9K+mnKIZqtIf47+30muj2XSqoTYC2Rey8Ok8/aAWd1Df/YwRFHoY4HKv
         4UcezctAPiHo5+6ylIMExBGTEMg7jantetMbHV2xD3TGdBAa9evmiygN+d5MbEZEmsqf
         HgEp3gBeQuFf+XA1irzfqqiiKd7Ivcc+IJe2/QAS8W06a5kK224yAhZ6nD4SLTlRHpo/
         TXhoDcnuobIjBHp6QNjfrgoi58Hf9Hx/NnrPYYeOIv73yX+8VJiFwcxlI9cKgZ/EX5nb
         zx6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FX6bbWWCzrG19sF1IonrR6fOMKKnj0quDhZejcaP/BY=;
        fh=CQKef9nT/Cphuykn02k8r4U/K/+MjQF1GZQAgHY4yvA=;
        b=cG+XIycEttgM1uAW87wS16L3YJmEGjchiU691oL+cDik+MDLiulMVMxsHLyKF1khuq
         2k7xQOL/Dz0BQBKGS89/zrzES2bVm17mc07RZ0nWfnf9mAkfHQjQM+7yGfprLmfJw5fl
         QT8vwCX6n2iQQz4tD8KRigNhVjQUv4XwTmqrKazY8rGhaDsxzd4fB73BJprwWce1vgTm
         GUEH26BW1eRmL+tfrED6QqDKPIHiHfm4nlBPiJkg/wHnO7Sn9lA527+JEQa4rRR9obRU
         CnJSTSCHr+S0iG8Bla+7scSm2WPMbMUzWD69v3vHfjQeOdkwCEnIhEFqMcCxIwJeNA2D
         o/Zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798363573; x=1798968373; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FX6bbWWCzrG19sF1IonrR6fOMKKnj0quDhZejcaP/BY=;
        b=Y7qgcf1YY5rYPtw0rEM/9XjoqNusMJ+YtkAQf3R5B9iJ5yhn7JjnXIALRtoB+C2OUK
         6MPyM3WzgO6KIgAscbgcZCSXJAzqupxb8umtEZ9mZCGy+GhAeCmKgqVpl9n3Oah8YBU1
         5P/fz/8KOIq+Rr5sgXFllBdN6UP9jb2ev1rmNCeFqkQR4EXdk9zalml9ZMvVqo7NZudH
         UkVNPAIu3ElQsfZR7S4vyufXMB+v4oWBTQUzk47nWc6+SGsAdiiIcsWuFhJ6kHbY63gQ
         2wRrfSBxVF7RizYd9LrlU3QYNG7njdvo5FTtsbO7KjQgdD/nR8TnJWXfnbqhELZXed81
         iJcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798363573; x=1798968373;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FX6bbWWCzrG19sF1IonrR6fOMKKnj0quDhZejcaP/BY=;
        b=mgD0yvYip+/c/zxuykdh0pxv3AEXpDWg3azGgqhMMvwFF35wflqCp+afXpOrVPVZdi
         en7F9StxmSoIkdvDNfTQ7JTWSS64i6k8eDSO2+K9uyjuDS1fWDP2mFWd5LOJmHY5/vAv
         deW1WZRrW2rDwmjvjoDM5ws7ROpyJXwXIrqr3zFS6MUmtsJBqGp7Jj70rSivonybCwfM
         iUOWGZ5EPt7MZj1h8Lj9fLR1sjROqFychpIacg9uIFwrlAl2OyUbX+/WXjmIYsm+teua
         YcV8Tyy7FsBDhU2amQ1vxB6cjLFWUhwLUGyNuLBEs02DWCL+YVsxqJOGQ59QE6L87h50
         D1AA==
X-Forwarded-Encrypted: i=1; AL+hErEav5AVwJr04kaeI2q7a02+UfA19gx5FEBKibd47+DHQI1lIZ0zh2DYB9SP9n4lY6OmjcAWG/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uESdtU4JcUdcD0RMknHV7b6GtNIJsJc3yqIKdppowZF0gDR2VY6
	/4Fqqpwj47tsdHQrEQvy3oW2VWxIPlJIMlH8s77EU9BrQj14v3vBBVlJoFMr9PfMfdHTjbfJiq0
	CtcYHD1ZrO7tRVJavJH5r1ivdKnluWr8=
X-Gm-Gg: AZFdTZeqjc3Hx/tMUDovsVkNUwc5u802K2S763KswwAluptOkITQA8gPJ5BuFpRS2fC
	MEdFtMsTOAerwD3bkny2tmwRcZtI6EEbMXGtxH/ySR4GKTx1EA4PFxD/lFKH9o6M+is1r+L9wzO
	mHqECGABUxFSGwHDjM068nj2PpAQEv1u5/kDWA2gYcsmWGOnlier6gxDPjTTYvjHa//d0SJFthn
	CJM/GyGYDaaglYMlNfK8v/hyOhjRGKIBLG4lmES68jBt4jDBE2HPOelVhsm6TTjrMTTOcOP2rET
	lpNlRc/429EeytSlGQhwb/edhWQ5CHhyUxPeAtl0ZCoa2jpMLTayugkj6fbpuiCUhEzdHZUHy7l
	jL6shPz5cbTiCBPqB8B/itM1h5OiuzmzuDFf5r5Qek33yXtJQ+qTNTXMZhuBiZqyrQMerpqLm3n
	HBRpZmO27UFS6mRRA=
X-Received: by 2002:a05:690c:30e:b0:8b9:139f:e474 with SMTP id
 00721157ae682-8b919320a49mr51544887b3.31.1798363572824; Sun, 27 Dec 2026
 01:26:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220132659.75794-4-bestswngs@gmail.com> <179799675894.179043.17587769658767716755@kernel.org>
In-Reply-To: <179799675894.179043.17587769658767716755@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Sun, 27 Dec 2026 01:25:35 -0800
X-Gm-Features: Aa3M54ouh_gXUx77I-eLb-gpXVcjYPcbd_S2gh-dDFXDEmw1-q2C-PV8OljXJOQ
Message-ID: <CANgPUi3oYjXJ9m-2sLpwr4P=L70cpQhWZ-__hTgbxus-eZtuGA@mail.gmail.com>
Subject: Re: [PATCH net] net: neighbour: reject invalid skb network offset
 before __skb_pull()
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu, 
	stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 7:32=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 0 =C2=B7 Low: 3
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix is incomplete.
> - [High] The patch treats a symptom, not the cause.
> - [Low] The Fixes tag names 1a37e412a022 ("net: Use 16bits for *_headers
>   fields of struct skbuff", May 2013).
> - [Low] The new invalid-offset drops in neigh_resolve_output() and
>   neigh_connected_output() use SKB_DROP_REASON_NEIGH_HH_FILLFAIL.
> - [Low] neigh_network_offset_valid() was inserted between the existing
>   `/* Slow and careful.
>
> --
>
> net: neighbour: reject invalid skb network offset before __skb_pull()
>
> This patch adds neigh_network_offset_valid(). It is called in
> neigh_resolve_output() and neigh_connected_output() before __skb_pull(),
> and drops skbs whose network header is outside the linear data. The
> problem it targets is a negative skb_network_offset(), caused by a
> truncated 16-bit network_header on a netkit device created with
> IFLA_NETKIT_HEADROOM =3D 65535.
>
> > Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct sk=
buff")
>
> [Severity: Low]
> Is this the right Fixes target? 1a37e412a022 made the truncation
> possible in principle.
>
> The trigger that users can actually reach is the unbounded
> IFLA_NETKIT_HEADROOM parsing. That came in with b9ed315d3c4c ("netkit:
> Allow for configuring needed_{head,tail}room").
>
> With the tag as written, stable would take this into trees that have no
> known trigger. The netkit commit is also not referenced.
>
> > diff --git a/net/core/neighbour.c b/net/core/neighbour.c
> > index ae2db3912454a..fe6e485f709ca 100644
> > --- a/net/core/neighbour.c
> > +++ b/net/core/neighbour.c
> > @@ -1614,10 +1614,22 @@ static void neigh_hh_init(struct neighbour *n)
> >
> >  /* Slow and careful. */
> >
> > +static bool neigh_network_offset_valid(const struct sk_buff *skb)
> > +{
> > +     const unsigned char *nh =3D skb_network_header(skb);
> > +
> > +     return skb->data >=3D skb->head && nh >=3D skb->data &&
> > +            nh <=3D skb_end_pointer(skb) && skb->len >=3D skb->data_le=
n &&
> > +            (size_t)(nh - skb->data) <=3D skb_headlen(skb);
> > +}
>
> [Severity: High]
> Does this check close the bug the commit message describes? The same
> unchecked pull of a possibly negative network offset exists in
> dev_loopback_xmit():
>
> net/core/dev.c:dev_loopback_xmit() {
>         skb_reset_mac_header(skb);
>         __skb_pull(skb, skb_network_offset(skb));
>         skb->pkt_type =3D PACKET_LOOPBACK;
>         ...
>         netif_rx(skb);
> }
>
> On the same netkit setup, loopback clones reach that function before the
> original skb gets to neigh_output():
>
> IPv4 broadcast (RTCF_BROADCAST) or multicast loop:
>
>   ip_mc_output()
>     skb_clone()
>     NF_HOOK(NF_INET_POST_ROUTING, ..., ip_mc_finish_output)
>       ip_mc_finish_output()
>         dev_loopback_xmit()
>
> IPv6 multicast:
>
>   ip6_finish_output2()
>     NF_HOOK(NF_INET_POST_ROUTING, ..., dev_loopback_xmit)
>
> With an offset of -65536, __skb_pull() computes skb->len -=3D 0xffff0000.
> That wraps to len + 0x10000, which is still >=3D data_len, so BUG() is no=
t
> hit. skb->data ends up about 4 GiB past skb->head.
>
> On receive, skb_reset_network_header() truncates the offset to 16 bits
> again, so ip_hdr() and udp_hdr() still point at the real headers in the
> headroom. The checksum is treated as unnecessary, because
> dev_loopback_xmit() sets CHECKSUM_UNNECESSARY or the skb is
> CHECKSUM_PARTIAL. udp_recvmsg()->copy_linear_skb() then copies from the
> wild skb->data to userspace.
>
> Could an unprivileged user in a user namespace use this for an
> out-of-bounds kernel read, which either leaks memory to userspace or
> oopses? Two examples are a UDP broadcast with SO_BROADCAST, and IPv6
> multicast to ff02::1 with the default mc_loop.
>
> br_arp_send() has the same pattern before netif_rx():
>
> net/bridge/br_arp_nd_proxy.c:br_arp_send() {
>         ...
>         skb_reset_mac_header(skb);
>         __skb_pull(skb, skb_network_offset(skb));
>         skb->ip_summed =3D CHECKSUM_UNNECESSARY;
>         skb->pkt_type =3D PACKET_HOST;
>
>         netif_rx(skb);
>         ...
> }
>
> A bridge takes on a port's needed_headroom through update_headroom(), so
> a bridge with a netkit port looks exposed as well.
>
> [Severity: High]
> Would it be better to fix this where the oversized headroom comes from?
> netkit accepts the full u16 range for IFLA_NETKIT_HEADROOM, while the
> neighbouring scrub attribute has an upper bound:
>
> drivers/net/netkit.c:netkit_policy[] {
>         ...
>         [IFLA_NETKIT_HEADROOM]          =3D { .type =3D NLA_U16 },
>         [IFLA_NETKIT_TAILROOM]          =3D { .type =3D NLA_U16 },
>         [IFLA_NETKIT_SCRUB]             =3D NLA_POLICY_MAX(NLA_U32, NETKI=
T_SCRUB_DEFAULT),
>         ...
> }
>
> netkit_new_link() and netkit_set_headroom() then store the value without
> clamping in dev->needed_headroom and the peer's needed_headroom.
>
> With headroom 65535 and hard_header_len 14, LL_RESERVED_SPACE() is
> ((14 + 65535) & ~15) + 16 =3D 65552. That does not fit in a 16-bit header
> offset. skb_reset_network_header() states that invariant:
>
>         DEBUG_NET_WARN_ON_ONCE(offset !=3D (typeof(skb->network_header))o=
ffset);
>
> So every builder that calls skb_reserve(LL_RESERVED_SPACE()) and then
> sets header offsets truncates them silently. For example,
> __ip_append_data() writes the IP and UDP headers via ip_hdr() and
> udp_hdr() inside the headroom. The bytes at skb->data where those
> headers belong stay uninitialized.
>
> Anything that runs before, or instead of, the neighbour pull sees this:
>
> - netfilter POST_ROUTING: NFQUEUE or NFLOG copying skb->data to
>   userspace would expose the uninitialized header bytes.
> - the dev_loopback_xmit() paths above.
> - helpers based on csum_start.
>
> The commit message says "device paths that allow oversized headroom need
> their own fixes", but the patch is still Cc'd to stable.
>
> Would capping the headroom so that LL_RESERVED_SPACE() stays at or below
> U16_MAX remove the need for a per-packet check in neigh_resolve_output()
> and neigh_connected_output()? The cap could go in netkit's netlink
> policy and netkit_set_headroom(), or centrally wherever needed_headroom
> is set.
>
> Several terms in the helper also look redundant:
>
> - skb->data >=3D skb->head and skb->len >=3D skb->data_len always hold fo=
r
>   a sane skb.
> - nh <=3D skb_end_pointer(skb) follows from the skb_headlen() term.
> - The second check inside the do loop in neigh_resolve_output() repeats
>   the check at function entry. network_header does not change in
>   between, and after dev_hard_header() the offset is positive.
>
> [Severity: Low]
> This isn't a bug, but the new helper now sits between the
> "/* Slow and careful. */" comment and neigh_resolve_output(), so the
> comment describes the wrong function. That comment pairs with
> "/* As fast as possible without hh cache */" above
> neigh_connected_output(). Could the helper go above the comment instead?
>
> > +
> >  int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
> >  {
> >       int rc =3D 0;
> >
> > +     if (unlikely(!neigh_network_offset_valid(skb)))
> > +             goto out_kfree_skb;
> > +
>
> [Severity: Low]
> The new invalid-offset drops here and in neigh_connected_output() both
> end up in:
>
>         kfree_skb_reason(skb, SKB_DROP_REASON_NEIGH_HH_FILLFAIL);
>
> include/net/dropreason-core.h documents that reason as:
>
>         /** @SKB_DROP_REASON_NEIGH_HH_FILLFAIL: failed to fill the device=
 hard header */
>
> On this path neither neigh_event_send() nor dev_hard_header() has run.
> Should a different drop reason be used here? As it is, drop monitor and
> kfree_skb tracepoint users would see a corrupted network_header reported
> as a hard header fill failure.
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261220132659.75794-4-bestswngs%40gmail.com

Agreed. As Ido noted earlier in this thread, I will drop the neighbour
check and cap IFLA_NETKIT_{HEAD,TAIL}ROOM in netkit_policy in v2 with
Fixes: b9ed315d3c4c.
