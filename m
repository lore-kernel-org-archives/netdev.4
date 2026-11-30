Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028751;
	b=XW0UAsp3+TIKnQrr0RYNjjaJhyu162cLb+kCOT2eZXJWnL7XF4BrAS0teS8iCJxdwQvy
	 CMzGBMXoy5cNzBZlydDvSJ/SAqWA4mepEjKmFWUPTxTXy+XWPt6qnCdZkMsrMsMBVC8NP
	 VjAQyaCQBots83PsVXiqI5K03cHPJJwaRKJRzEGsjAhaX6ZQYN75ZWMFo1lknhgQTD3+p
	 p+5m0HzkYqyHhKk7Y+v8F4CbPJje8ADYDVhGzJQMLzLKKyows5C9ZpdpoqzRiQLKeRGq8
	 O/79SXytwBnu3o1Xi0bt+znYNUQZQx3oiXKlP4EHXJRtxSiwS9oKkjfjJrUgsbTr+TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028751;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uwMJLSwQi5QgKmuoaNuJE5cJB35PRmK3VezLpjLxHZQ=;
	b=d2vtQCP94CQowqSzqGjnUR0WC5NS1vdsmcSvXxPrxDZ5GZbgTUDmB71cw9NKjzWY/QwO
	 HW02v4iq2Or+ZyZysgxq2mvPCMiqCvrkRF8cIucNlbFo6cEB3x+vr2eR1sCqjo+fdXTod
	 A//XiXwoWP5fwMbysnqH1tsI9tFSlEhHaFg6wmz/aBOAlsoACNGDfj+cb3+LXU4aeM5Ct
	 9w+2e0T8DqxXgkqacbNGXgiXNkAlVk52S6Og7xh2h4yDvzbAhvwb4j/XYUT0i4aTEqbxw
	 REgJBG+imSE8nMPkgtgnmKkoTuCilZboH1Ex9CqrFKzq9HivpGG+pxsjk2FgWo02moA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YZ9XzbkR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OVYSZm3p;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5A5606A32D
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B5A5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YZ9XzbkR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OVYSZm3p
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796028749;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uwMJLSwQi5QgKmuoaNuJE5cJB35PRmK3VezLpjLxHZQ=;
	b=YZ9XzbkRxLAci6wuK2g6d6okEs9TMkPX4cxgGc/yGXiZgYue9dSJZOmXjfGAubi7n0kkXX
	2uhVgbQ6QB+IAKz+mJwextZ2W06elYl4p+StqPhXT6+EGxI6Gb5BDgiBda4tgl4xiB+etS
	LE/ACp6mBddH2bL5k4WW1d8Qf2dZ1vzgk3fj2TiN/DeTo6fejoK0e7GlM9TGOt0+LkJlG0
	dJ9AbWOQxqGgTUUryOX6AYBP3QygPniUhchx94QHM132fCQJZtBFuzMrhMW+hFibd7aLDg
	ioEc6WSF5db+jZ72854f2ihvetn7Ca4R0Dphk6syV0V+e1g7l1B4gtE3ybY49g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796028749;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uwMJLSwQi5QgKmuoaNuJE5cJB35PRmK3VezLpjLxHZQ=;
	b=OVYSZm3pVcz4HkmPTegF0vqdgNTOtH84VCCIKKJ/eYlclxCBwsOF5L9JN2WEQbnNVZRThX
	No1/xGW/d6wgPgCw==
To: netdev@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	"(JC), Jayachandran" <j-rameshbabu@ti.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Danish Anwar <danishanwar@ti.com>,
	Daolin Qiu <d-qiu@ti.com>,
	"David S. Miller" <davem@davemloft.net>,
	Felix Maurer <fmaurer@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Neelima Muralidharan <neelima@ti.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Praneeth Bajjuri <praneeth@ti.com>,
	Pratheesh Gangadhar TK <pratheesh@ti.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Eric Dumazet <edumazet@kernel.org>
Subject: [PATCH net-next v13 1/8] hsr: Add header_ops::parse_protocol
Date: Mon, 30 Nov 2026 09:52:18 +0100
Message-ID: <20261130-hsr_ptp-v13-1-598326208fc5@linutronix.de>
In-Reply-To: <20261130-hsr_ptp-v13-0-598326208fc5@linutronix.de>
References: <20261130-hsr_ptp-v13-0-598326208fc5@linutronix.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

af_packet uses dev_parse_header_protocol() to assign skb::protocol.
The hsr stack does not assign a callback so the field is assigned to 0.

There is nothing known to be broken because this is missing. Having a
callback assigned makes it possible to use the protocol field later in
the series by packets which originate from the AF_PACKET interface.

The header used by the HSR stack corresponds to the ethernet header for
the "first" part so the protocol member is at the same position.

Use eth_header_parse_protocol() for the hsr_header_ops's parse_protocol
callback.

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 net/hsr/hsr_device.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/hsr/hsr_device.c b/net/hsr/hsr_device.c
index fc512204600cd..59df647d2fd45 100644
--- a/net/hsr/hsr_device.c
+++ b/net/hsr/hsr_device.c
@@ -247,6 +247,7 @@ static netdev_tx_t hsr_dev_xmit(struct sk_buff *skb, st=
ruct net_device *dev)
 static const struct header_ops hsr_header_ops =3D {
 	.create	 =3D eth_header,
 	.parse	 =3D eth_header_parse,
+	.parse_protocol =3D eth_header_parse_protocol,
 };
=20
 static struct sk_buff *hsr_init_skb(struct hsr_port *master, int extra)

--=20
2.55.0

