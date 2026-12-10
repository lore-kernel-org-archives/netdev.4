Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928469;
	b=QyLj8ySu3BnY7Ai+Psti00CX4Qh2goJoapPpdpC7GPPvAHft+zxt9YahgvQJGlgE1LXt
	 9mfrN7LkM6nCdJlzH4/y5wEMay/poF3m0cPvQMJ2QVPVQrA1Qh+uxlNqAOTTdZv4u2q8/
	 cLGu2IzpqstBBAgtlcW9MjFHaScBHSy+SrDY0mNU6KKeCYjTwxJ9djIYB2Ipjdvc1Jv8f
	 5uBoybjnU540ZpyoNiuTH0Mvj7rcm+jhKufey9RAIWvkcr/d8llQiy9ozChHi7LE1T6VG
	 GlsUTcj214ma+2aHll9bJGitFR7rjO9bes3hARpitmzUlREZHBBsdb44gIw7GyM3NFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=vQmh0cyzRL+O3s7j1BSn31+aX9gNqLwjU4D+Vdg1uVU=;
	b=dumbPxHKtB1wPrB9TI2gqdp/yEkY96zK3ZZOs0KuGMyHiLXZLD5DtTP/KIaoKX7QVYQR
	 mgridPLSlvSesSRH5PEfSiIz9e1jC1q+AberR7mjGhjluMrxW7gh00L2dKTaLFrNzCbVX
	 tiaV11nBZdPVVrQnAAyA/IG3u2IkDfZeUQAXaAHMrzRMDrBcuHRXZ6NRrAZ4BxZdA4im7
	 RBWsdRuZQtc8dZQRpuwpkVCrftRBTLV6DSgqfWX2kAOF5m8Ua3No+MuHsBZovoAgNZubQ
	 eBngiehKQoiWRZKIt3/DIi65RzvpSP50P9lyPYiCPuh+S+47kQ6/cCV4TW6Fw2e3p9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aXxWBw1K;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34083606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34083606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aXxWBw1K
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so17351785a.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796928468; x=1797533268; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vQmh0cyzRL+O3s7j1BSn31+aX9gNqLwjU4D+Vdg1uVU=;
        b=aXxWBw1KOY9Fv6nSkAcXitxWUKq9ikogX9hirtEACqcz+56RL9cqM0nSOEc9jx++df
         Z3JbHkHXSVdjw0E4GE169vB/IDeXAYUE7uSHvYeJ2TeBWrvMCm4kDBkW8sVdS4Q7R408
         dxk1n7iOh417ZspTwNRE/2bpPKc9GQMQTiJpAe10Fbl23eutUP68tsHEYSMNpnaXqSSh
         LaKGEr8YbYWfBfBCjKcEKelY8FEl3122Vv1MKdlU+xGDGethZ63MJjTChzYl3nU0cG41
         iCuwSqGRRrQf3uxQ7fjv3DY7/y1WVY+OxHO/mwbBPhw6appxrZVrOCBWtf4GBCMRlrCu
         +H1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928468; x=1797533268;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vQmh0cyzRL+O3s7j1BSn31+aX9gNqLwjU4D+Vdg1uVU=;
        b=GyrhwZ77kqt6JJUNB9v6DpTyQ7QKuhwvnyxclQSQZD1UPpeqk8/wdtMg2lMcdy4//8
         C3kihQgoBLYW1bzdgia8f8aRsVPdI99wdqX9RpUErMqeUvJOkBV7+3HyFJTKOfCiMBrk
         d+Ud1vzcLEgasu20ZU/tSj6Nz3TR8ImiTEzkt5cfTaX9q1VDhOa+tstEmrjGYWeVn/J3
         lRV/hFZoKAKcjzDbiBTV+XlqjQjKEig3k91Dc1EEdQxPolNC/mArmHmvNnc4sgmgaSMb
         KgGpeZdI5NJ10ww7DMLSIMSdo8M/XwKE2ZZR6mz5OCbXB8pCvR+7L77VGwZxc+1igK17
         /ocw==
X-Forwarded-Encrypted: i=1; AL+hErGuem5ESnA4zMoTIurMvShfGIYpPlUnQp1NAp6YLM/hHgWpV38w1FhHBA3PxesOiL3YzynZ5js=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hWpu6DPy/GxzCLbl8y8gi65efT9JrpnIfQRXNUA1ZTTPfEtpE
	5nVWALuUCVTY3d0vgDTtdgvnqGb2G8nCLLh8Mzqkzruv42mFIF1+2PDbCBxyy84gmGERIgHmFTO
	TaJq3hVJ6ew==
X-Received: from qkgs18.prod.google.com ([2002:ae9:f712:0:b0:93f:1da6:2e49])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1787:b0:949:873d:3dbf
 with SMTP id af79cd13be357-94ac2e9c210mr1210059185a.59.1796928467826; Thu, 10
 Dec 2026 10:47:47 -0800 (PST)
Date: Thu, 10 Dec 2026 13:47:47 -0500
In-Reply-To: <20261210100410.or8S8YfI@linutronix.de>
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
 <willemb.442884ccd09@google.com> <20261210100410.or8S8YfI@linutronix.de>
Message-ID: <willemb.106edaa6524e1@google.com>
Subject: Re: [PATCH net-next v14 3/8] hsr: Add a magic header for sending PTP packets
From: Willem de Bruijn <willemb@google.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, j-rameshbabu@ti.com, 
	andrew+netdev@lunn.ch, danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, 
	fmaurer@redhat.com, kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, 
	praneeth@ti.com, pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, 
	vigneshr@ti.com, willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com, 
	edumazet@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Sebastian Andrzej Siewior wrote:
> On 2026-12-09 19:34:21 [-0500], Willem de Bruijn wrote:
> =E2=80=A6
> > > The frames come from the user with no checksum set.
> >=20
> > An AF_PACKET SOCK_RAW socket with PACKET_VNET_HDR sets
> > skb->ip_summed =3D CHECKSUM_PARTIAL.
> > =20
> > > > [Severity: Medium]
> > > > hsr_dev_setup() advertises NETIF_F_GSO_MASK and NETIF_F_HW_CSUM on =
the
> > > > HSR master, and hsr_features_recompute() keeps them. As a result,
> > > > validate_xmit_skb() passes CHECKSUM_PARTIAL and SKB_GSO_DODGY skbs =
to
> > > > hsr_dev_xmit() untouched. An AF_PACKET sender using PACKET_VNET_HDR=
 can
> > > > set csum_start to 20, and skb_partial_csum_set() puts transport_hea=
der
> > > > at the same spot.
> > > >=20
> > > =E2=80=A6
> > > > Is there any reason a PTP frame sent this way should carry checksum=
 or
> > > > GSO offload state? If not, could hsr_ptp_parse_header() reject
> > > > skb->ip_summed =3D=3D CHECKSUM_PARTIAL and skb_is_gso(skb), and res=
et
> > > > transport_header after the pull?
> > >=20
> > > The packet comes from the user. There should be no GSO set.
> >=20
> > AF_PACKET + PACKET_VNET_HDR
> > with VIRTIO_NET_HDR_F_NEEDS_CSUM (csum_start =3D 20) and
> > VIRTIO_NET_HDR_GSO_TCPV4 / UDP_L4 sets CHECKSUM_PARTIAL
>=20
> If I get this right, I do skb_pull_rcsum() and reject GSO packets.

Not sure, but if the HSR code does not expect such packets, could you
detect and drop them, rather than working to support them? Might be
simpler.
=20
> >=20
> > > > [Severity: Medium]
> > > > This patch makes struct hsr_inline_header part of the UAPI. Should
> > > > hsr_ptp_parse_header() be stricter about the values it accepts?
> > > >=20
> > > > The pad fields are rejected when they are non-zero, but has_hsr_hea=
der
> > > > is read as:
> > > >=20
> > > >     *has_hsr_header =3D !!hsr_inline_hdr->has_hsr_header;
> > > >=20
> > > > so any value from 1 to 255 means "has header". Could values above 1=
 be
> > > > rejected, so this byte can still carry flags later?
> > >=20
> > > It is a bool. So if 1=E2=80=A6255 is true then so be it.
> >=20
> > Not for a new permanent kernel UAPI. Disallow > 1 to preserve those
> > values for later.
> >=20
> > Also
> >=20
> > `hsr_inline_hdr->eth_type` is never checked against htons(ETH_P_1588).
> > When userspace sets sll_protocol =3D htons(ETH_P_1588), af_packet sets
> > skb->protocol directly without calling parse_protocol, allowing
> > uninitialized/garbage eth_type values to pass silently despite the
> > stated contract.
> >=20
> > `hsr->prot_version =3D=3D PRP_V1` is not rejected.
> >=20
> > Etcetera. Don't trust userspace. Syzkaller will generate all kinds of
> > awful packets and open follow-up bugs.
>=20
> Okay, added.
>=20
> Sebastian


