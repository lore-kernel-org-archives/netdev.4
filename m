Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640840;
	b=4PDGDSt3js4GR/osmj/2yXOqv/0/7G/kLdTyglrF7J8zPtxpPnmog+oo+gTM4GK2n+Hi
	 hB5q6QO+porIvg89HIHFOhk08TZteRhOtFM4Cir26l3nKP6/EyvH/q4+v1aIhrHZrJ4vP
	 27MB20CrpP7W/RHqKl+u9O5Codc59OLM3o2qVnuPoF4U80ajTvbJYD9f4xKklVdNP21Py
	 GkExTB1Wue0oI9zeBpf2jvzCRVORVyAdz5oHQY+5rl2hcfwEDNdK1W/8ttZDu3+CK4MPR
	 TbrFzlSavlSDWooA/9wB0KdeOLpxA0WZgEokxZ/XmmMJ75FC+wxbR6hC6Q1mruwZj0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640840;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vtrO6Z3RDWIQcwzZotosXvZF99eZrmJsYNr2/PviRa0=;
	b=jygY91iJBE7gcRxUX/1kY6cLTIi9LjgYq6QRE4GN01QB4BzCpnF4FbkA8tEnTcLrgc6r
	 90CaEj5ofxcf+9RGjpGodJ/aCReAR1Jzh3A34VmV5Rh6xHLy4+oUaqZarDK9yUYOkRiq1
	 0RKULC3OF6ix9Cp5DP4cSjhjS4vPHrDt0I1yxGSTMNb9ygb4uIJG3OJpPPdZigviRjBqj
	 PKJPyYzwqxdOjuyVG890Xldqnj5WmAx8BwBE7wPpSHc/B/VZ+hstVTXLyYm2fRuJCF40x
	 wAxmam6cnctrIFbMzryjV766sBRiUjgm0iqjYB+n+4d2DPWrqlrTCm43Cq2ueO54Tkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZnpaKr11;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GRZs9RMZ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4532606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4532606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZnpaKr11;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GRZs9RMZ
Date: Mon, 7 Dec 2026 11:53:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796640838;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vtrO6Z3RDWIQcwzZotosXvZF99eZrmJsYNr2/PviRa0=;
	b=ZnpaKr11+5nnFKeOuuVZHetEPjp0QdZvQq27x2sdXnEbLxb1VCHBcJS1FeCiPoEKGABUMm
	vPcFVfVSz7r/M3U7bwvyXJLgCzlKSEtxeIFb4A+Qvezbggc9uMspzKjO/zYg/5+Koq79UO
	+aGOnM5FIuRPAiwTHCr9dAigiSXiqwFGQn4aXBnJxTtFQkMkbAk0oVZa5jhTFKYDL2WfBY
	0+P6uEV9K0WnPVmmYuOA8gkh8TTSQyEi6IDOD8LdibHwg+h1aIqcD8jncfKVkOjve+xlxA
	SEwq58BnNeJ8k68mDQMUeEH929dwtyHuO7r1+45Hum2Adx+J2wZ3HWTHc8/Jmw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796640838;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vtrO6Z3RDWIQcwzZotosXvZF99eZrmJsYNr2/PviRa0=;
	b=GRZs9RMZnV9PagEMJmr27ZeaH9M4vcOwYD/wo6NzA5qP15gBGQ3Vb8GCPxo386MF0WHNas
	8kU5adD3lXCmrJBA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
	danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net,
	fmaurer@redhat.com, kuba@kernel.org, neelima@ti.com,
	pabeni@redhat.com, praneeth@ti.com, pratheesh@ti.com,
	richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
	willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
	edumazet@kernel.org
Subject: Re: [PATCH net-next v14 3/8] hsr: Add a magic header for sending PTP
 packets
Message-ID: <20261207105356.cuR1hV9V@linutronix.de>
References: <20261203-hsr_ptp-v14-3-1511ffd4c362@linutronix.de>
 <179640695177.3146.2663103305771169996@kernel.org>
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
In-Reply-To: <179640695177.3146.2663103305771169996@kernel.org>

On 2026-12-04 17:55:51 [+0000], netdev-bot+sashiko@kernel.org wrote:
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 3 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
>=20
> - [Medium] The new UAPI struct hsr_inline_header
>   (include/uapi/linux/hsr_ptp.h) is only partly validated, and nothing=E2=
=80=A6
> - [Medium] hsr: hsr_ptp_parse_header() breaks transport_header and
>   csum/GSO invariants
> - [Medium] hsr: missing checksum update on skb_pull() in
>   hsr_ptp_parse_header()
>=20
=E2=80=A6
> [Severity: Medium]
> The inline header is stripped with a plain skb_pull(), so the checksum
> state of the skb is not adjusted. Suppose the skb is CHECKSUM_PARTIAL
> and csum_start lies inside the 14 bytes being removed. Then
> skb_checksum_start_offset() goes negative while ip_summed stays
> CHECKSUM_PARTIAL.
=E2=80=A6
> Would skb_pull_rcsum() be enough here? For CHECKSUM_PARTIAL it only
> downgrades the skb to CHECKSUM_NONE when the start offset goes
> negative. On transmit that means nobody fills in the checksum. Should
> hsr_ptp_parse_header() instead refuse CHECKSUM_PARTIAL skbs outright?

The frames come from the user with no checksum set.

> [Severity: Medium]
> hsr_dev_setup() advertises NETIF_F_GSO_MASK and NETIF_F_HW_CSUM on the
> HSR master, and hsr_features_recompute() keeps them. As a result,
> validate_xmit_skb() passes CHECKSUM_PARTIAL and SKB_GSO_DODGY skbs to
> hsr_dev_xmit() untouched. An AF_PACKET sender using PACKET_VNET_HDR can
> set csum_start to 20, and skb_partial_csum_set() puts transport_header
> at the same spot.
>=20
=E2=80=A6
> Is there any reason a PTP frame sent this way should carry checksum or
> GSO offload state? If not, could hsr_ptp_parse_header() reject
> skb->ip_summed =3D=3D CHECKSUM_PARTIAL and skb_is_gso(skb), and reset
> transport_header after the pull?

The packet comes from the user. There should be no GSO set.

> [Severity: Medium]
> This patch makes struct hsr_inline_header part of the UAPI. Should
> hsr_ptp_parse_header() be stricter about the values it accepts?
>=20
> The pad fields are rejected when they are non-zero, but has_hsr_header
> is read as:
>=20
>     *has_hsr_header =3D !!hsr_inline_hdr->has_hsr_header;
>=20
> so any value from 1 to 255 means "has header". Could values above 1 be
> rejected, so this byte can still carry flags later?

It is a bool. So if 1=E2=80=A6255 is true then so be it.

> The eth_type field is never checked either. hsr_dev_xmit() decides
> whether to parse the inline header from skb->protocol alone:
>=20
>     if (skb->protocol =3D=3D htons(ETH_P_1588) &&
>         hsr_ptp_parse_header(skb, &has_hsr_header, &req_tx_port))
>=20
> af_packet fills skb->protocol from offset 12 via
> hsr_header_ops.parse_protocol only when the sender gave protocol 0 or
> ETH_P_ALL. packet_snd() and tpacket_fill_skb() skip the assignment for
> ETH_P_ALL.
>=20
> So if sll_protocol is ETH_P_1588, the inline header is accepted no
> matter what eth_type contains. If a different concrete protocol is
> given, a well-formed inline header is sent on the wire unchanged as
> the Ethernet header.
>=20
> Should hsr_ptp_parse_header() also check that
> hsr_inline_hdr->eth_type =3D=3D htons(ETH_P_1588)?

Well, if that skb->protocol is not fed from the frame so be it.

> What happens when has_hsr_header is set on a PRP_V1 device, or on an
> HSR device when the inner frame is not ETH_P_HSR (or ETH_P_PRP for
> HSRv0)?

This is not going to work for PRP.

> The new UAPI header also has no comments, and nothing under
> Documentation/ describes the format. That includes the magic value,
> the port encoding, the PRP behaviour, and the rule that the header is
> mandatory for ETH_P_1588 frames sent through the HSR master. Could
> this be documented, in hsr_ptp.h or under Documentation/?

That is true. There is nothing under Documentation/ for anything hsr
related. If will send a follow-up for the hsr_ptp.h but most of this
self-explanatory.

Sebastian
