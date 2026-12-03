Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319896;
	b=mn/ZH/Yx7eGGLvz1bs9EZENAZMS2WpAU0MtF9tAPCF1wdbF+tYfuQfkP4AFE2YS/zwcp
	 ncY1Myeea+kVRXeWXEhtAKWwYsTsJAz082+gwAAxJ8UApXEuyYfF68XnI+P+pbscJInjM
	 NXDsvVi36azoDKxZjwJOmoLkJ2ba6ANRDlwoSJM2/hUESHEzGVoyFGjqDDb4P/L/Ie9cd
	 tc3G3CYNIKiJcUMdmHWJnhZu9U1Vwjza9877lpXtiUlknFw8EnTTX1r0DP0TG5yLuIPom
	 9D1Gn2nN8IXffKoNR0aTfVdwvt+UNGT2ozYKpcNlr5JgA3kz8GINVCCxbJLItQa+R4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319896;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uwMJLSwQi5QgKmuoaNuJE5cJB35PRmK3VezLpjLxHZQ=;
	b=gGz06nNhBPeIPAn8/OLxIjeDxeFKRjxqqMZqdUibK7stu2aqS8lUU50viALcy1lOBeQ5
	 uw2D3l7REQSg3+MfHHTiFFdCFicxQ/IPGt6dT0HcyyqmocR/coWjqHfqbUv80ajxi7MvD
	 VCrWa6QO6tSzRSQOUomPX3gphO03cYtvtFTmojwa8EhcsGvKFbG08eH8AOIvvpBgY0SaQ
	 J72DcGMkP43QkWbu/uUFCjKcffSFIiuHmB4zJP786qomqLy2ETzR90NcFkO7bOzYWluud
	 k5KHZFjk9B18xQDGKy0RxuvK6nG+ujv+agfUTQM+hLLGpg6c3081wsxPSoksv0cVpkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=41XVCdbp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=WCC4muqs;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99208606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 17:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99208606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=41XVCdbp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=WCC4muqs
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796319893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uwMJLSwQi5QgKmuoaNuJE5cJB35PRmK3VezLpjLxHZQ=;
	b=41XVCdbpJTGQcD7q1TaEGa0vcAJE/EfR2rbiKH/7dKFlbnpPHeem3C6Fl9SlgZ4jS8U+2e
	FLRjhebOqlpmPbQzfY0BC4wfwZRniIaRTNXOlmr2kSkj/Cnkf5i93c3CErrHVtuoxMyw9k
	iPj7GFYGjmATH7m79LepwIknPJTR/H8nj1rTjo0bjUztSx2/WIy9lS6ue5wmosF6iO4a3w
	D9XkBGMcJJp4/3lm5ri3WpQdPAickGPUS1a2k1N0QZIEjW/0xfOhPtddinMSAkKVtQrqRJ
	Q4B++aIDN1AaRfS/9+Kvwj0oiDhAptMp9ZQzcJZqx1Ysw4Q+68Z0aVKt4JS8ig==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796319893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uwMJLSwQi5QgKmuoaNuJE5cJB35PRmK3VezLpjLxHZQ=;
	b=WCC4muqs+4o3VpMAbREVf+ASsf8aPWSNZeu+gnf88KtsFA8SGc40NnhE6nY5j3+vmlIF7g
	KXp0D3i3uKgj3mCg==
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
Subject: [PATCH net-next v14 1/8] hsr: Add header_ops::parse_protocol
Date: Thu,  3 Dec 2026 18:44:42 +0100
Message-ID: <20261203-hsr_ptp-v14-1-1511ffd4c362@linutronix.de>
In-Reply-To: <20261203-hsr_ptp-v14-0-1511ffd4c362@linutronix.de>
References: <20261203-hsr_ptp-v14-0-1511ffd4c362@linutronix.de>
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

