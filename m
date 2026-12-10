Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897058;
	b=HlDa1+Kuh3VaePTRNATy5iEB1wzkzNGypp93GT2Ca0hO1MfzCaB9NxRBkwwMpx4H74t4
	 kybMAZMA8eV93no2q6oySbTxJwLie6iB8313p5oEQkpRRXnLkH53QwTKqjFgWKzynjf3R
	 0ayvZ7qORP44UL+klSUhWhVlwWd/5Q7qqsfvnur2pH77CSaAQ9fT6D9WEFB1RA7wMUiqK
	 asuSgtAA6dscWCybKsI2LBPnkZzTqJLiBjnXnLaQVEsk6X/fY3caahuDFWPRfQAbXAoPN
	 1+FibAAqyb139n999AJlZeJfKbXOI2QYNHwQzMkX0Vx8tdZFO3gRqCGiCvACVuvY0Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897058;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Z1vWlEtVAr2KvPsRCLwhvm+i8K0jbgg1+8/gxDcWNjE=;
	b=jZTseIVa5LHH+HgGzWgrORSqgIlN5ZXPNXtcvhP7oaiH93wpxz7igbPqwRFVphmipz3E
	 3BcEtRWkAuwBtwan+RU0OqTu9ZvrIGPavAiaeebqbcoKW1quAYM74JFoTTCXjzXhznLjX
	 9rM7kz+CsFcUSEcV+eJnI1B+ftyrs44PSoVutYsRj1lT9I6KD4Dg799IN0yli7yevJ32i
	 Qr313d4XXvPsb7DUO2kkHN3nt6b2O0xKW9r+rEV6aPl8Y8VjqJMrCqedrt9VpXPBc9nhB
	 EYu7lkYM5IxHOW9aCct3XVt85wWhNDksXp2iMspEvxhx7QMD3Mv5GbbsEKTkTPcaCVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MM7z3iSm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=n1uQQpSg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58931606A6B5
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58931606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MM7z3iSm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=n1uQQpSg
Date: Thu, 10 Dec 2026 11:04:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796897052;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Z1vWlEtVAr2KvPsRCLwhvm+i8K0jbgg1+8/gxDcWNjE=;
	b=MM7z3iSm+WkQQLuP2W9FbLQQAHRUAxADTRbSLTozHmhKK3ibOTgF7w7BzSqAZdH6zm2D4s
	TeUhZt1g7hKYW4Gms9XeXC8KzDsBE5R93fVXy0GbquxhpGNkNGSzGEtv6jQxIccg5O6hlp
	hRbSOWAWTnNqc1TtGva1UGXRTd+OMi1gGGpdyufVnbb1mBykyBvm81nTNgYQZZIcqMlpd2
	p494lj0s77b0T5rlXDojBcg6mYsc2swMC064P5fkya9VgaiOdbqyGGMkgt8vfV00ZeT2Ja
	7YeUhoGJvpOmwoGYnmqHnxjO3/K1c81HLBYOnAuCepylxsvwVpTUiYTMLp44zw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796897052;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Z1vWlEtVAr2KvPsRCLwhvm+i8K0jbgg1+8/gxDcWNjE=;
	b=n1uQQpSg6JlAzq9hFV+WXDAhCE31caT1ocqwXvKmbFYztz+cXrKA7PTjeofUehIb54tgYr
	g83MzHZwVDLVkEBg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
	j-rameshbabu@ti.com, andrew+netdev@lunn.ch, danishanwar@ti.com,
	d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
	kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com,
	pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org,
	vigneshr@ti.com, willemdebruijn.kernel@gmail.com,
	daniel.machon@microchip.com, edumazet@kernel.org
Subject: Re: [PATCH net-next v14 3/8] hsr: Add a magic header for sending PTP
 packets
Message-ID: <20261210100410.or8S8YfI@linutronix.de>
References: <20261203-hsr_ptp-v14-3-1511ffd4c362@linutronix.de>
 <179640695177.3146.2663103305771169996@kernel.org>
 <20261207105356.cuR1hV9V@linutronix.de>
 <willemb.442884ccd09@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <willemb.442884ccd09@google.com>

On 2026-12-09 19:34:21 [-0500], Willem de Bruijn wrote:
=E2=80=A6
> > The frames come from the user with no checksum set.
>=20
> An AF_PACKET SOCK_RAW socket with PACKET_VNET_HDR sets
> skb->ip_summed =3D CHECKSUM_PARTIAL.
> =20
> > > [Severity: Medium]
> > > hsr_dev_setup() advertises NETIF_F_GSO_MASK and NETIF_F_HW_CSUM on the
> > > HSR master, and hsr_features_recompute() keeps them. As a result,
> > > validate_xmit_skb() passes CHECKSUM_PARTIAL and SKB_GSO_DODGY skbs to
> > > hsr_dev_xmit() untouched. An AF_PACKET sender using PACKET_VNET_HDR c=
an
> > > set csum_start to 20, and skb_partial_csum_set() puts transport_header
> > > at the same spot.
> > >=20
> > =E2=80=A6
> > > Is there any reason a PTP frame sent this way should carry checksum or
> > > GSO offload state? If not, could hsr_ptp_parse_header() reject
> > > skb->ip_summed =3D=3D CHECKSUM_PARTIAL and skb_is_gso(skb), and reset
> > > transport_header after the pull?
> >=20
> > The packet comes from the user. There should be no GSO set.
>=20
> AF_PACKET + PACKET_VNET_HDR
> with VIRTIO_NET_HDR_F_NEEDS_CSUM (csum_start =3D 20) and
> VIRTIO_NET_HDR_GSO_TCPV4 / UDP_L4 sets CHECKSUM_PARTIAL

If I get this right, I do skb_pull_rcsum() and reject GSO packets.

>=20
> > > [Severity: Medium]
> > > This patch makes struct hsr_inline_header part of the UAPI. Should
> > > hsr_ptp_parse_header() be stricter about the values it accepts?
> > >=20
> > > The pad fields are rejected when they are non-zero, but has_hsr_header
> > > is read as:
> > >=20
> > >     *has_hsr_header =3D !!hsr_inline_hdr->has_hsr_header;
> > >=20
> > > so any value from 1 to 255 means "has header". Could values above 1 be
> > > rejected, so this byte can still carry flags later?
> >=20
> > It is a bool. So if 1=E2=80=A6255 is true then so be it.
>=20
> Not for a new permanent kernel UAPI. Disallow > 1 to preserve those
> values for later.
>=20
> Also
>=20
> `hsr_inline_hdr->eth_type` is never checked against htons(ETH_P_1588).
> When userspace sets sll_protocol =3D htons(ETH_P_1588), af_packet sets
> skb->protocol directly without calling parse_protocol, allowing
> uninitialized/garbage eth_type values to pass silently despite the
> stated contract.
>=20
> `hsr->prot_version =3D=3D PRP_V1` is not rejected.
>=20
> Etcetera. Don't trust userspace. Syzkaller will generate all kinds of
> awful packets and open follow-up bugs.

Okay, added.

Sebastian
