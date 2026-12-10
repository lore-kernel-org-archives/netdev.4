Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862637;
	b=OE8cYfuXAGdl5ysh38/pNTxTTRH9pgCpOOoU+AH/p/45jzrNUPXw7EVCBWlbnfSGbo75
	 M/hMuZ1/gCxLhTWdmKD3leME406KBt4M8LHkwDmRmHDJ5dbyTmFNeh3Qch9FgjeVzk7X/
	 WIGbeIZOoU7ZCyFSa8aRjjqU4/u45k/wcrqqOAnPpWL8L69zD2GpF5duV86K78WI54tSm
	 /N0G+BgVxbMKdvANpfmR2UuvyG/WBHcldaNhaiJZftxONXps4iYKn3kcai1I15b0gZk4V
	 VSd/hobg0RYmblwgjtpHLctfmxNu0/TasLASAh0ziXZDjeEYZaBSAIZ60tTCTycVZSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=WpWK4u3nJsUWjh9RG102Ckofudk0hlIkb1cNUcw+an8=;
	b=cS5W4khJqXODq9/nWa3x/k6y8zKaBiAfxZ22ORB8ZkxrnOkUeP0FcchaBlpQQDaHxj7z
	 VL4habP4soTWrSa9bj/ASUXpKYNTxgxlRq5QIxJC1aOobc63Xevgr/uEMhp0d8xbNvFcT
	 JwmSX1s9kVl8u0oevJKF1F5Ywj5juCgsXmBhPKI54VkbkzAqDpaSnrk6sX1aaeoEkiKu9
	 4iS7IbJDOlGYzevhz61AUWxTGIRhQVNEbL6X0c5R2+oiWB+J+ONy/7qOy8Er/qZegsuLK
	 aNS0Lh4D48c4k29gj3adDv/Snuo34z+B+0/igm0OCdxc706Ht8E5nz+QZaeINrK8xZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i1nVE7GZ;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1BE606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i1nVE7GZ
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960131b4eso320736085a.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796862636; x=1797467436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WpWK4u3nJsUWjh9RG102Ckofudk0hlIkb1cNUcw+an8=;
        b=i1nVE7GZCEqy8ZZ9u27N4JlJkz2m5rI/qB4wtbQSCjzGjA708+XsdyQLR1aaLNJISu
         ZrXSxoaGyEl8z2AQ7H+TyS2OYsb+d7qTjS+wm/eWUWpPEGCgxjGez1BOdRaI19GnXv1e
         uiCGtC7Kyc1/62BbU2fOaGEhqAJ6VjFNFW5KjWp8nHolyEZ34EIENxU7tM1pH62kNPGQ
         wGvv9fuEKm0MaGnrFsf/XsyMzSDj6PV9CQ+R3jcTSaUeLLCPqbuyYbcr1TLYr6D3u4vO
         IZDgZvgJN/X2i196J53U2PB461LbdRKXKg00B51Wa8V+w3jJDXqddKQk5rAToLIkP6qk
         l5WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862636; x=1797467436;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpWK4u3nJsUWjh9RG102Ckofudk0hlIkb1cNUcw+an8=;
        b=Dw5drsdB/7t4jc66FspjeJ+ws6k/NOpkkeGZf9DdEMO6v3oXT7I2tsNQ1ITu/wiVqw
         slPFNDSrsQ1u7pqX6HWexeyfwncEU8XM5tgWPLZXKEYe9a/1mfGRxKRFsdY931dmCtNA
         TBkm3FzdIZSuSl0V9Ded0NUH31ZVpbYfZaRvOspTAv9/RSQyQ2CF+AoWzkiVroiz+jKv
         wMhm/G9gCErW5PXP2i9xCNrF13V1nVQJz+IkoZI3owELq3nKGK4nFLP70NbbZiXUBmeS
         jesAQ27iVkPM89RhcxrHDY9YGvJPfkMSs1uvATTHeqAxFojakzlMvnSBxIzEOSsIyBsz
         GcxQ==
X-Gm-Message-State: APuU4Z+06V8Ay/wiDBfKyZeOVSMTiZdqdX7YqP8F1bzCiY8avWCpwld8
	ONKuItoSPgenzjZGofBrmEEQR/VYH8ifvmDzQ3GGYaA5V1zk3oV0WebpSDn6x8pUgxv0Gc12izG
	f0HfXFfsxyQ==
X-Received: from qkhb20.prod.google.com ([2002:a05:620a:4f4:b0:93f:6448:7e42])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1b87:b0:947:6585:aedd
 with SMTP id af79cd13be357-94ac2ca8e85mr842959585a.6.1796862635761; Wed, 09
 Dec 2026 16:30:35 -0800 (PST)
Date: Wed, 09 Dec 2026 19:30:34 -0500
In-Reply-To: <20261207111744.6dw8MZfO@linutronix.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203-hsr_ptp-v14-2-1511ffd4c362@linutronix.de>
 <179640694996.3146.70057174470778615@kernel.org> <20261207111744.6dw8MZfO@linutronix.de>
Message-ID: <willemb.34904d089207c@google.com>
Subject: Re: [PATCH net-next v14 2/8] hsr: Use skb_clone() while adding the
 HSR header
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
> On 2026-12-04 17:55:49 [+0000], netdev-bot+sashiko@kernel.org wrote:
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 (1) =C2=B7 Low: 1
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> >=20
> > - [Medium] hsr: hsr_create_tagged_frame() retains TX timestamp flags on
> >   unowned clones
> =E2=80=A6
> > Pre-existing issues:
> > - [Medium] This problem wasn't introduced by this patch, but
> >   hsr_create_tagged_frame() returns a bare skb_clone() in two places=E2=
=80=A6
> >=20
> =E2=80=A6
> > [Severity: Medium]
> > Before this patch, __pskb_copy() went through skb_copy_header(), which
> > only carries over the gso fields of skb_shared_info. The software
> > tagged frames handed to the slaves therefore never had any SKBTX_* bits
> > set. With skb_clone() that changes.
> >=20
> > __skb_clone() sets n->sk to NULL. Since frame->skb_std is still alive,
> =E2=80=A6
> > "hsr: Assign a socket for cloned skbs" later in the series only calls
> > skb_set_owner_w() when frame->req_tx_port !=3D HSR_PT_NONE.
> =E2=80=A6
> > This path already owns a private skb_shared_info after skb_cow_head().
> > Would it make sense to clear SKBTX_ANY_TSTAMP there when the clone has
> > no socket?
>=20
> Only packets from the user ask for a timestamp and that gets filled.
> There shouldn't be any timestamp requests without a socket aat the end.

Any ordinary, unprivileged UDP/TCP/raw socket sending
non-PTP traffic over hsr0 can enable SO_TIMESTAMPING with
SOF_TIMESTAMPING_TX_HARDWARE

Since this path already owns a private skb_shared_info after
skb_cow_head(), clear the timestamp bits whenever the clone has no owner:

        if (!skb->sk)
                skb_shinfo(skb)->tx_flags &=3D ~SKBTX_ANY_TSTAMP;
=20
> > Also, the commit message says skb_shared_info is shared via skb_clone()
> > and skb_cow_head(). On this path pskb_expand_head() makes a private
> > copy of it instead. Could that sentence be reworded?
>=20
> It is fine, it is just a detail of what will happen later. The bottom
> line that this information remains and is not reset.
>=20
> > [Severity: Medium]
> > This isn't a bug introduced by this patch, but the clone returned here
> > still shares its head with frame->skb_std and with the clone made for t=
he
> > other port. The same applies to skb_clone(frame->skb_hsr) above. Is tha=
t
> > safe, given what hsr_xmit() writes into the header afterwards?
> >=20
> > When frame->port_rcv is the master, hsr_xmit() does:
> >=20
> > net/hsr/hsr_forward.c:hsr_xmit() {
> >     ...
> > 	if (frame->port_rcv->type =3D=3D HSR_PT_MASTER) {
> > 		hsr_addr_subst_dest(frame->node_src, skb, port);
> > 		...
> > 		ether_addr_copy(eth_hdr(skb)->h_source, port->dev->dev_addr);
> > 	}
> >     ...
> > }
> >=20
> > hsr_addr_subst_dest() rewrites h_dest for only one of the ports:
> >=20
> > net/hsr/hsr_framereg.c:hsr_addr_subst_dest() {
> >     ...
> > 	if (port->type !=3D node_dst->addr_B_port)
> > 		return;
> >=20
> > 	if (is_valid_ether_addr(node_dst->macaddress_B))
> > 		ether_addr_copy(eth_hdr(skb)->h_dest, node_dst->macaddress_B);
> > }
> >=20
> > The h_source writes look harmless, because hsr_dev_finalize() gives bot=
h
> > slaves the same MAC address. The h_dest substitution is per port, thoug=
h.
> >=20
> > Take a slave with NETIF_F_HW_HSR_TAG_INS but without NETIF_F_HW_HSR_DUP=
,
> > and a unicast destination node with a valid macaddress_B on SLAVE_B. Co=
uld
> > port A's frame, still queued, go out with port B's macaddress_B as its
> > destination? Taps that share the head would also see the rewritten
> > addresses.
> >=20
> > The comment above hsr_create_tagged_frame() says "Otherwise, create a
> > private frame especially tagged for 'port'", but only the non-offloaded
> > path provides that. Should these clones also get a private header befor=
e
> > they are returned?
>=20
> Does it mean it needs a skb_cow_head() for the "frame->skb_hsr" case in
> hsr_create_tagged_frame()? The other case does it so the header part,
> that is modified, should not be shared.
>=20
> Sebastian


