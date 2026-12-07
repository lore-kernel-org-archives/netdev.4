Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642269;
	b=LzZcT84kw3Y+SUuvLsGinheUGl70zkmPjxhwX5LHMwcqrdcRJPpSUXW6kMiafXF6c1HT
	 Ho9SLdxLvhC4/1h4FD3vyhzlYw674mo/EFbnl3rj4ilSlcpujXxKRZKiywi844Ccun534
	 F9Mv/PJTehPZtHbdan8pNqFl/wLBkyxbGC6jlm3Lcb4//A6oHxC6Z9/Ih7VWMnHT4DKXE
	 iA7fQ03MVJpWU+ML7fOEbljV4KeQIy1E9ZJNgL1xgwiT3pddilWH/4jyS96CTJbVIkeoj
	 OLud6FcbTn18ERaJgzfggBAvS5usII0WTmfdQmcbHIUsVbYuXNG5NBvtmTWcBmoupRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642269;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=E3CI+53lTlJ3gJ8nKQxets6KYCOQb6LFiSsklOHFKJ0=;
	b=mM+nNY4Oa79svAhPvUr4vhwqt6AGOJOTchctls5ZmQ4JCB4uKXD3VXCeNp4Nv2d7wo19
	 QJIRG8hHO7OaqlUBocIVB9ML7NDhaI8TzzYf2886mxKfjfPfoymXE3irIq87PPRdvDktH
	 SAZTR7V7G16U3+it+Ote5jwa/F/+G0Q/y4m9cQWgFXzbq1tbTuhz0lrLJ8xXpml00qdOy
	 WuN82F5we7t41SqEvbEXAoRenNaXJWPI+04rEBnyAl2nPLFPIR+/B2COhp7a5HihytmAP
	 734xNkOk+FbbZOWxgKmGcQY5RKXXjSb+CYe6QqQnlxD7en1qwFokiSP7SA31nmRbHwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=V78x6UcD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KN9IoYsK;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939BC606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 939BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=V78x6UcD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KN9IoYsK
Date: Mon, 7 Dec 2026 12:17:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796642266;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E3CI+53lTlJ3gJ8nKQxets6KYCOQb6LFiSsklOHFKJ0=;
	b=V78x6UcDUfJdYepftRqKRW6/blHF5/KBxsODKXWY3GJ5b/5O9kSAemoM1JEVWPtDoEgNCr
	pTQdEz+XSD5GcqtoDGFuGMV4PuZEHac+/SFiAAoNJfUr1DKHEP6/p2qx2v1HjiBmfsOY33
	peiW1a9LxppF5oR3BRpX6SVqlj/vDeSK9yb+8dtXMzxjhVHMT6MlCEerJmFumtWQWhuV70
	0rYZygX0txGxofsbWSUK/dsJLuXidlD9LyPwZtcueqskCyz1waMizHcnW9TB6bGIep8B8h
	bPQr2xjyWGElyN4zunSrwHh1K7UjKqAu/y5Vp6x0oWCkzmSNPO7gP34GSjqQ5w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796642266;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E3CI+53lTlJ3gJ8nKQxets6KYCOQb6LFiSsklOHFKJ0=;
	b=KN9IoYsKBZI9zH4KYJ6GIh7OfwUelIrfSuZFkWHx8xG0Szpc+vn2hjFjIzzR29O1y0Ksii
	5BfhGUYI8XdNnaAg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
	danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net,
	fmaurer@redhat.com, kuba@kernel.org, neelima@ti.com,
	pabeni@redhat.com, praneeth@ti.com, pratheesh@ti.com,
	richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
	willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
	edumazet@kernel.org
Subject: Re: [PATCH net-next v14 2/8] hsr: Use skb_clone() while adding the
 HSR header
Message-ID: <20261207111744.6dw8MZfO@linutronix.de>
References: <20261203-hsr_ptp-v14-2-1511ffd4c362@linutronix.de>
 <179640694996.3146.70057174470778615@kernel.org>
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
In-Reply-To: <179640694996.3146.70057174470778615@kernel.org>

On 2026-12-04 17:55:49 [+0000], netdev-bot+sashiko@kernel.org wrote:
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 (1) =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
>=20
> - [Medium] hsr: hsr_create_tagged_frame() retains TX timestamp flags on
>   unowned clones
=E2=80=A6
> Pre-existing issues:
> - [Medium] This problem wasn't introduced by this patch, but
>   hsr_create_tagged_frame() returns a bare skb_clone() in two places=E2=
=80=A6
>=20
=E2=80=A6
> [Severity: Medium]
> Before this patch, __pskb_copy() went through skb_copy_header(), which
> only carries over the gso fields of skb_shared_info. The software
> tagged frames handed to the slaves therefore never had any SKBTX_* bits
> set. With skb_clone() that changes.
>=20
> __skb_clone() sets n->sk to NULL. Since frame->skb_std is still alive,
=E2=80=A6
> "hsr: Assign a socket for cloned skbs" later in the series only calls
> skb_set_owner_w() when frame->req_tx_port !=3D HSR_PT_NONE.
=E2=80=A6
> This path already owns a private skb_shared_info after skb_cow_head().
> Would it make sense to clear SKBTX_ANY_TSTAMP there when the clone has
> no socket?

Only packets from the user ask for a timestamp and that gets filled.
There shouldn't be any timestamp requests without a socket aat the end.

> Also, the commit message says skb_shared_info is shared via skb_clone()
> and skb_cow_head(). On this path pskb_expand_head() makes a private
> copy of it instead. Could that sentence be reworded?

It is fine, it is just a detail of what will happen later. The bottom
line that this information remains and is not reset.

> [Severity: Medium]
> This isn't a bug introduced by this patch, but the clone returned here
> still shares its head with frame->skb_std and with the clone made for the
> other port. The same applies to skb_clone(frame->skb_hsr) above. Is that
> safe, given what hsr_xmit() writes into the header afterwards?
>=20
> When frame->port_rcv is the master, hsr_xmit() does:
>=20
> net/hsr/hsr_forward.c:hsr_xmit() {
>     ...
> 	if (frame->port_rcv->type =3D=3D HSR_PT_MASTER) {
> 		hsr_addr_subst_dest(frame->node_src, skb, port);
> 		...
> 		ether_addr_copy(eth_hdr(skb)->h_source, port->dev->dev_addr);
> 	}
>     ...
> }
>=20
> hsr_addr_subst_dest() rewrites h_dest for only one of the ports:
>=20
> net/hsr/hsr_framereg.c:hsr_addr_subst_dest() {
>     ...
> 	if (port->type !=3D node_dst->addr_B_port)
> 		return;
>=20
> 	if (is_valid_ether_addr(node_dst->macaddress_B))
> 		ether_addr_copy(eth_hdr(skb)->h_dest, node_dst->macaddress_B);
> }
>=20
> The h_source writes look harmless, because hsr_dev_finalize() gives both
> slaves the same MAC address. The h_dest substitution is per port, though.
>=20
> Take a slave with NETIF_F_HW_HSR_TAG_INS but without NETIF_F_HW_HSR_DUP,
> and a unicast destination node with a valid macaddress_B on SLAVE_B. Could
> port A's frame, still queued, go out with port B's macaddress_B as its
> destination? Taps that share the head would also see the rewritten
> addresses.
>=20
> The comment above hsr_create_tagged_frame() says "Otherwise, create a
> private frame especially tagged for 'port'", but only the non-offloaded
> path provides that. Should these clones also get a private header before
> they are returned?

Does it mean it needs a skb_cow_head() for the "frame->skb_hsr" case in
hsr_create_tagged_frame()? The other case does it so the header part,
that is modified, should not be shared.

Sebastian
