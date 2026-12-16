Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412189;
	b=q43qztOCdB4jkNTBMtL9CV3EdZ7TbGXvQhcEfmuMp2Urg8Co2CrmBrYTNyzl4FRW9asD
	 6hZIa8sykLzR1R9RTJAqcbUkAwnrCDc1gZmg12N4y4leglvsGbvWnWG5/bP13+ffYiR6x
	 wxoDLlfgYwKN+qfggn4fa1ABSZgkwSN5OVOvoeZStf69+G9+Nn752EEUXwiMBmM9zWCeu
	 ottKsuqnWU/R/WQlKyAzKOp/IqjHaFVdEhK6q+SUX6VI344eODFFtKQNGw65WfIZdbKBw
	 1FIVsU1jpOfdXlJ9f1T5dy0cqtFI208Er+SQFSr004gQIocw0DbAmO7TznrcMZeV5OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412189;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uwMJLSwQi5QgKmuoaNuJE5cJB35PRmK3VezLpjLxHZQ=;
	b=ZfqSTjNGR5p5J0a3cjjjuJoYGXxH4vThf+4s6IQBa303F4a/IAx9ojcMTJprSuq1Rqcs
	 RhG8BsApGwzEJSPtl2h0Z0YjZgdZOcqqzSszC3x5CbFJemkrSpQkmdp9DNadWZdKpwItv
	 7htVUhh/1X3o/695QynbqLntb6tRNQyG0EovQ0tM/W2ZodOAR/4PT37+IrDFCfcF8trVM
	 Far5l6vgqfcBvTC36iru9l96jKPJo1tlDGLPQs55pLb7QMxYKZa0NNo+oMoU6ou8aYfnH
	 s7kdYb469GAyjrl6un7UVEsRlMNKoq3xE9KNOVoVp3EIhbsnQZEjqtUINLkdx81Ta1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3QnaP2nh;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uBsxsUIy;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0BE606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0BE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3QnaP2nh;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uBsxsUIy
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797412187;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uwMJLSwQi5QgKmuoaNuJE5cJB35PRmK3VezLpjLxHZQ=;
	b=3QnaP2nheVa/unufRnzcuR68C6fEWDdFK/SDLeHTLbIALif6VxEnWA5/FflP3csdffMeCm
	xH1Dszi2gtux9FzUEF77X4j4XLj03JcItpB++VYyawSoq6xrJlGrbTdxlZ0rHlFmCYzuS1
	pFyjviv+PxTtinArNkKM+9ZpMi4tUxpDqmkdzgoll19SLQY0t1nR1dbnaKflDmG3Re5E80
	ZEnUbjCqGqgQ4VA9YvkIL/WCOq2cAlDQsGbdKvFdpWfb6Yzx79W0Kf2X+oREJeE32X80Vt
	LFO9iiIlUU9rp09trCa7JsVV+/AOrvMUXO/qrlf7H13QVXO6Q+Jfy+UYLDcaQw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797412187;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uwMJLSwQi5QgKmuoaNuJE5cJB35PRmK3VezLpjLxHZQ=;
	b=uBsxsUIyXKne+8Q0jLTjLC3yKqxgaAqOHp6lHOLO+VPi4WYeufv9SCb6d6XAfHVIjIHmCf
	ge8mwbv7BDy7d/Dg==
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
Subject: [PATCH net-next v16 1/8] hsr: Add header_ops::parse_protocol
Date: Wed, 16 Dec 2026 10:09:10 +0100
Message-ID: <20261216-hsr_ptp-v16-1-4e49015e0e14@linutronix.de>
In-Reply-To: <20261216-hsr_ptp-v16-0-4e49015e0e14@linutronix.de>
References: <20261216-hsr_ptp-v16-0-4e49015e0e14@linutronix.de>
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

