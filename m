Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862863;
	b=0480wjj9W4uxJXwbwv25j7SKIno5IyOIUOQ4IPgMNoPHwX8iRPyxvxXFfmiMcxxITvD3
	 1SwgDaxJYBQkJp//5W+LfKPSduqyIHTmvwgtegXRjDyBu0d0xUKNeUqN90JHGmKkmS6aC
	 HRMxMFj3AEMqr1qmHmiEtNnMF8yXx7NM/OzNyGthnwJSqG/7pXXJBEooWceR4fdOxunpO
	 zOW4kJOyD3HolNTZqlt+Y2eq6ND9GOju5fk2VaOso+of0T4+xDfxw917LBsUFCnubnkbt
	 ZqK+9uL+yXt9YSIOHP40W/OLKSjzBvO3/7AjA8Pw/GLRAYWnKRNx81fKAnxgZ6OmjaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=sapIXRfuNd7I8ywvaRZTRQw9jKnCk4PRMzMhPVcFZc4=;
	b=xPb51/a4UsSHs2VZKby8j+73FAUExWgPNyGB8FLLbnkxqonKs0pDmCfl9wSr7cf2qqRB
	 jTAwAhBI6uRUcrj3rAMP0x16yVzb9KEjJsEmn1wBQApuiU4+xYZj4yUUclDcIKTdJe2fq
	 TIP1qTmWACd7G3z4ASAf2wPfirEWIax59v2Ouefl20bH8I2P9TrPLfSPZWvY/clx9dS2j
	 NvyzCjllnIPeog/q8R6TFnFzkEK+kwsC4DsFyj1fdTlHbSLa/xVXm52gAi8MsxOMogYAl
	 KvnwblV1L7SJnBnHsYL6QPvqHbTtgk0UsXAv+WplfBxLeyFXcdAo/HLLrDEnUthzW3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IuEokVxL;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10087606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10087606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IuEokVxL
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2c49c3d9so1204391cf.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796862862; x=1797467662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sapIXRfuNd7I8ywvaRZTRQw9jKnCk4PRMzMhPVcFZc4=;
        b=IuEokVxLB1jD8ITidLeZGZupA5Tk+SOTtCo7+bYdSIgaU/p6qIvIWhXXTBrFR4f9zc
         qFOLyiynvMAsb8EPBDN8T2MbDAYr+/EUxZX6eMJYPQIvvisSsr5LMFgy2G+7dxGc0sm8
         7PahamzwmmOrlsJ4WbuVVAZnYcMpg+TmWGzcNml8xDmeHFgihlP+r/ttGIhBVmflW7j4
         rETw5bkFgDHL++NHzBz3rakcNoGJ3bqNCUjz+A9yycP/UcvgszE6adozXo6JVbLMt58N
         MwgbSYptgx2LJSwBFt5lXhfcV7A9AH5TCwTUgS+mgLnAHPFd1Meb9B7lB/T0HvECHv8l
         9EKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862862; x=1797467662;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sapIXRfuNd7I8ywvaRZTRQw9jKnCk4PRMzMhPVcFZc4=;
        b=yUwiKhqOXnFI9llxZO564lXX7w+jNTWledfpk69Mlw1TYdtVxISXU48Y791mno9dNs
         8nD6SRgI0GJOBoFOcwiuc0iMt3xlofnQdgq6+wnnSXV8KkQZYmSVzqvHJ/zzpuFEmvta
         NNRbA6F8bOt3fzreq60jAEjlZvozzMcx5ftMKoGwkyX3TT657/Hbqv1ezVk5hyKmi8hM
         q6uGdUwd06MwBh6G3S+3UAFOv/RdW2pyMMvuEPSpSNf5m+ZRHmahTPQvO0tiAP8Uo2dh
         8RyWzeB9OWovksI/ohzEywSLsobTaQjU+WIWXtOwXtiiSovgYIhyZGYlONoQAahpcfpH
         T1tg==
X-Gm-Message-State: APuU4Z+ZL78bY1cAJJkfoE1WHy5C2n0x7Iia83kP895HUsQQBEFUiWuW
	lteucGcZ05e/AFONzXQfPtWzy0EVDwxbpGEWclW7PW3aZ/oc4Mb0h5OIDfN+5BS5DEilb4YLghl
	SH1lhXgWFxA==
X-Received: from qtpa13.prod.google.com ([2002:ac8:720d:0:b0:536:6542:9ba1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:6908:0:b0:55d:84ac:5791
 with SMTP id d75a77b69052e-55e7da5b849mr64199691cf.62.1796862861665; Wed, 09
 Dec 2026 16:34:21 -0800 (PST)
Date: Wed, 09 Dec 2026 19:34:21 -0500
In-Reply-To: <20261207105356.cuR1hV9V@linutronix.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-hsr_ptp-v14-3-1511ffd4c362@linutronix.de>
 <179640695177.3146.2663103305771169996@kernel.org> <20261207105356.cuR1hV9V@linutronix.de>
Message-ID: <willemb.442884ccd09@google.com>
Subject: Re: [PATCH net-next v14 3/8] hsr: Add a magic header for sending PTP packets
From: Willem de Bruijn <willemb@google.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch, 
	danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com, 
	kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com, 
	pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com, 
	willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com, 
	edumazet@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Sebastian Andrzej Siewior wrote:
> On 2026-12-04 17:55:51 [+0000], netdev-bot+sashiko@kernel.org wrote:
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 3 =C2=B7 Low: 0
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> >=20
> > - [Medium] The new UAPI struct hsr_inline_header
> >   (include/uapi/linux/hsr_ptp.h) is only partly validated, and nothing=
=E2=80=A6
> > - [Medium] hsr: hsr_ptp_parse_header() breaks transport_header and
> >   csum/GSO invariants
> > - [Medium] hsr: missing checksum update on skb_pull() in
> >   hsr_ptp_parse_header()
> >=20
> =E2=80=A6
> > [Severity: Medium]
> > The inline header is stripped with a plain skb_pull(), so the checksum
> > state of the skb is not adjusted. Suppose the skb is CHECKSUM_PARTIAL
> > and csum_start lies inside the 14 bytes being removed. Then
> > skb_checksum_start_offset() goes negative while ip_summed stays
> > CHECKSUM_PARTIAL.
> =E2=80=A6
> > Would skb_pull_rcsum() be enough here? For CHECKSUM_PARTIAL it only
> > downgrades the skb to CHECKSUM_NONE when the start offset goes
> > negative. On transmit that means nobody fills in the checksum. Should
> > hsr_ptp_parse_header() instead refuse CHECKSUM_PARTIAL skbs outright?
>=20
> The frames come from the user with no checksum set.

An AF_PACKET SOCK_RAW socket with PACKET_VNET_HDR sets
skb->ip_summed =3D CHECKSUM_PARTIAL.
=20
> > [Severity: Medium]
> > hsr_dev_setup() advertises NETIF_F_GSO_MASK and NETIF_F_HW_CSUM on the
> > HSR master, and hsr_features_recompute() keeps them. As a result,
> > validate_xmit_skb() passes CHECKSUM_PARTIAL and SKB_GSO_DODGY skbs to
> > hsr_dev_xmit() untouched. An AF_PACKET sender using PACKET_VNET_HDR can
> > set csum_start to 20, and skb_partial_csum_set() puts transport_header
> > at the same spot.
> >=20
> =E2=80=A6
> > Is there any reason a PTP frame sent this way should carry checksum or
> > GSO offload state? If not, could hsr_ptp_parse_header() reject
> > skb->ip_summed =3D=3D CHECKSUM_PARTIAL and skb_is_gso(skb), and reset
> > transport_header after the pull?
>=20
> The packet comes from the user. There should be no GSO set.

AF_PACKET + PACKET_VNET_HDR
with VIRTIO_NET_HDR_F_NEEDS_CSUM (csum_start =3D 20) and
VIRTIO_NET_HDR_GSO_TCPV4 / UDP_L4 sets CHECKSUM_PARTIAL


> > [Severity: Medium]
> > This patch makes struct hsr_inline_header part of the UAPI. Should
> > hsr_ptp_parse_header() be stricter about the values it accepts?
> >=20
> > The pad fields are rejected when they are non-zero, but has_hsr_header
> > is read as:
> >=20
> >     *has_hsr_header =3D !!hsr_inline_hdr->has_hsr_header;
> >=20
> > so any value from 1 to 255 means "has header". Could values above 1 be
> > rejected, so this byte can still carry flags later?
>=20
> It is a bool. So if 1=E2=80=A6255 is true then so be it.

Not for a new permanent kernel UAPI. Disallow > 1 to preserve those
values for later.

Also

`hsr_inline_hdr->eth_type` is never checked against htons(ETH_P_1588).
When userspace sets sll_protocol =3D htons(ETH_P_1588), af_packet sets
skb->protocol directly without calling parse_protocol, allowing
uninitialized/garbage eth_type values to pass silently despite the
stated contract.

`hsr->prot_version =3D=3D PRP_V1` is not rejected.

Etcetera. Don't trust userspace. Syzkaller will generate all kinds of
awful packets and open follow-up bugs.

>=20
> > The eth_type field is never checked either. hsr_dev_xmit() decides
> > whether to parse the inline header from skb->protocol alone:
> >=20
> >     if (skb->protocol =3D=3D htons(ETH_P_1588) &&
> >         hsr_ptp_parse_header(skb, &has_hsr_header, &req_tx_port))
> >=20
> > af_packet fills skb->protocol from offset 12 via
> > hsr_header_ops.parse_protocol only when the sender gave protocol 0 or
> > ETH_P_ALL. packet_snd() and tpacket_fill_skb() skip the assignment for
> > ETH_P_ALL.
> >=20
> > So if sll_protocol is ETH_P_1588, the inline header is accepted no
> > matter what eth_type contains. If a different concrete protocol is
> > given, a well-formed inline header is sent on the wire unchanged as
> > the Ethernet header.
> >=20
> > Should hsr_ptp_parse_header() also check that
> > hsr_inline_hdr->eth_type =3D=3D htons(ETH_P_1588)?
>=20
> Well, if that skb->protocol is not fed from the frame so be it.
>=20
> > What happens when has_hsr_header is set on a PRP_V1 device, or on an
> > HSR device when the inner frame is not ETH_P_HSR (or ETH_P_PRP for
> > HSRv0)?
>=20
> This is not going to work for PRP.
>=20
> > The new UAPI header also has no comments, and nothing under
> > Documentation/ describes the format. That includes the magic value,
> > the port encoding, the PRP behaviour, and the rule that the header is
> > mandatory for ETH_P_1588 frames sent through the HSR master. Could
> > this be documented, in hsr_ptp.h or under Documentation/?
>=20
> That is true. There is nothing under Documentation/ for anything hsr
> related. If will send a follow-up for the hsr_ptp.h but most of this
> self-explanatory.
>=20
> Sebastian


