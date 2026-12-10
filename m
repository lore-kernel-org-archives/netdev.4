Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902056;
	b=1VwIGR04iYHrifUtC/eA7Eo647tI92+XJxJkGVyOQdQ4t/tyH7IkVyAVPIeyQWfF1AGq
	 KB1VB9d5WbPGrvHVRu08TDmA2rGsV825mWv9biAKFWgQe8DUiO4vLqinza0hl0rFHXDVV
	 cD/tC8jigdIXH17XYQoICXztH5r8oY4u1Ns6/kKT6mSI7tN04qf+/EbMeB+81UI8Q2MMY
	 E8R6Rcj/+WDx45ehM/4E5aozfBawFVNGP5NBOiVBk34WtNPYVR4+pbug8mZdVT04J7qiv
	 svy403aJA0/XkaAWGjivBSqPupxvH6+9Wf6NT9HBCJo+8Hi9Um5uQdsvcN/OnMKMC/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902056;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uwMJLSwQi5QgKmuoaNuJE5cJB35PRmK3VezLpjLxHZQ=;
	b=3rD2ZFG4+aMv+bSkT/L7WOVaH1NncQ4117Fops5iISR7c/lUA2eGpxM/p9wolG/zsQ8Z
	 BDjoZ+GQy1TUenXk20QetR0kCn05q2+3a4WxzBk3e7ia1UWQAhTCGfpymY3YC8KvXSw6B
	 cbTv0LoSu1crQvNyaalG8VQwLXqNLibb94JLgYDxsW6FeMkuEzRaVGkVqJtZqGUXAjft0
	 Kw6tXJuAxTgSo1Ey5rPIQh4Gx2XFAkNOvOVvAlnChf5fkaDUZwSU1tk6653s1jYk3X37l
	 p0lYkshSgOqha5QuHzNDUpwtsLrY75Odb1B1HufsDDVViA9i2MyXw9a9X33Cd7URwgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZWy1nuQ2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=f0gmq7Nr;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B453606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B453606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZWy1nuQ2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=f0gmq7Nr
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796902048;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uwMJLSwQi5QgKmuoaNuJE5cJB35PRmK3VezLpjLxHZQ=;
	b=ZWy1nuQ2r8Vnr23zavZ5mKO6HRqCORdDF9pxuNADQnLXoV0HiVbrdaJWls7h+LgADsJqqL
	27ftfVaZIKQk/MCZ/1KMKP/iCESwtw2KTLTX0uN0LnK/wpgx8koTAv8fjwwGjPA30eeDxv
	Wrw8pMsgQ6lXZ7lTQiNaTDCaTF/gd2GGniSN2untXIYXhnczGumW2HoSCN3x41AdkpCLqz
	TjuCbET3rk56Bxal+0LeUnamVpyRMkmDCPPjSeQQR1gcAo50stsUzeME77Lrjr9q/VnfI9
	kuv+ibdkcKb74j6iJaKwBO2cDLgXX1HNXDUbuCqXT/FLe20BCYbQyLIQax4OeA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796902048;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uwMJLSwQi5QgKmuoaNuJE5cJB35PRmK3VezLpjLxHZQ=;
	b=f0gmq7NrsqkvMXr7TY/AwAZMPJdvYO18pWaxLh5i8ko2A6e+qUdlrJK6vKyPTi2ccZi8ui
	rVHqzjsUCqdljPDg==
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
Subject: [PATCH net-next v15 1/8] hsr: Add header_ops::parse_protocol
Date: Thu, 10 Dec 2026 12:27:17 +0100
Message-ID: <20261210-hsr_ptp-v15-1-a18a18130a52@linutronix.de>
In-Reply-To: <20261210-hsr_ptp-v15-0-a18a18130a52@linutronix.de>
References: <20261210-hsr_ptp-v15-0-a18a18130a52@linutronix.de>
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

