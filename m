Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283997;
	b=NJipww8INHq4B9hEmFQaUZ2f13nU0JedrAs/0BBzsdFXl5xSIOZwxHgmyO4U7Iae9urN
	 IjS7wk1zYYryUcn4OL8dF5Ht+Iyf+KM8inQVceUmGOKEIaDLlQ8d13dTSXb44sqAY7ypS
	 Yb0ju7Nf3q/UoXwTVjFovNbdnFCD1VF+sNDadLnhuoDxjYJQG0XcDHNsRJQ/1Tu+g6LXH
	 +sm5IVgpNQibWSNEeNRuNWWeh2pV2OGlDfnck4BVLTwuRYEifcAjogOYcvRYHnNPPoMfn
	 gbJJIkxk1TaOldAnsBjaWKl9umj7LXfPnTn95zECFK/vbglP6YbL1/LTP7H0s3v1kSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tKSZjSX4mIDUxmPAzDimYugmerYmp66v5WWx2KPGhKY=;
	b=vLBol44EejzRBKaH0RRDcoD5/zFmE66+cN3L2Fss48lhXw6XeIXpqEG4Ofbo8vEQYq4D
	 jQU02e/j6IrAgDbGuzMoqCUzE+zHyR4vFvW/Udjv+ZAN/fntgeKs2JLPml8a7ZkrCVIuq
	 7XwEbFmiKogZcKRv2ZXM6+7OgUkg6tn+yyoBXaU5SgDjUe7NYqrL8EG1Br+sBgFqmlZvz
	 Im3xnLQDWWF4IfSaIedVYVcnHi1BGBAa1eipqWw7643lRWVmU2Et4jXFi6SiUJRXgCkiL
	 SqDTaaz01/UM2rUSG6rWep16CgNDwq+IEoR5sfsbwp8eMHdZuyPgX6XVLwavpaR7Tcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m64/ZKO8";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEAF606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 07:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FEAF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m64/ZKO8
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so110946855e9.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 23:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796283995; x=1796888795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tKSZjSX4mIDUxmPAzDimYugmerYmp66v5WWx2KPGhKY=;
        b=m64/ZKO8dppCmv6k7qz5JqMk87Sb9ly/6FEVO4h2zsK0iSrqFSHYYT0qWgQ2TR2coY
         zlpc9Qmzhe7a8K2wyJ7nQIx1n4lOrs5y5jDhJ8+AKtC5udWL+YT86NUc/hmGUGVy3K2i
         hGpmeqQSFwYuqURv+pMIzVDZnO/tuPGA+vS8DWOSCROZw2SYp9pc6182BLkiWR/Kzr+r
         zpGp0/Q2ao0WkqFppK+n7lWuQwpOLu4PkZJg4IqElTZJknmNGwJ2JG8rMMBsTUUUnTbp
         wjSmVEcpluixdJ5xep419ljKzazqBj7ExnOF9k/Qs8WKyPIt4sPa08I145nfCKqkgSIP
         Kcvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283995; x=1796888795;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tKSZjSX4mIDUxmPAzDimYugmerYmp66v5WWx2KPGhKY=;
        b=Y82KbIIGviF1Wuvk0YuYowm4RLmKrm1n3EnPdQ2fmSwPjBX3IKwDTJJbWGx4cs5vDK
         sSbIPsuZ8jH/vfqP4DPIJQsm/zgwr+gZnBe4+NL/M9WU7yOvlmXEGB/4+U9LOTqaRmc0
         Qxh0nAY502PpXrwrYcEyKR0/l31lv3j8VComlZIM2zHNEuiGJNjDGXS2vi5jb2g+gito
         uKDFhm8RRBWSfdhtB0cPV9p65QC1wDya0A315LpqXqIff4i5shVg6821aQMbixlA1eel
         159QFYdPhwon1FSFaCVZghr/89WS4PfzGGFEqNdZpRP62U4bNTM44SMyNXtMpuLy4vx3
         d1xg==
X-Gm-Message-State: APuU4Z9/sXLJqZC9jZSSzXVUMPMeFWDnHUxbXjVmBBLz1F9RG1RznuCQ
	54jqHTmFHs4Cq1H69SIM0lJC/rPPYNaSa6VuKUVVHedOMkIFW+oyTR+w
X-Gm-Gg: AZFdTZc7up7ITGucTHeqZ7KAiAbvvnwosRywmsw6u8mTMUY5UmVqnyrxF1HUg0/cq68
	yWYgTJ5BOG+PWiKn3e1jT9s8yK788IbCltwIQMZbgLe2f5QmLwaSXlrvF8wSoul9qq4pC7rXq+F
	6X7UL5Vfbr3jisBh4ZRIy63cZeCbLJnfEeXTh4WMJ488X9+a6QYJapzt6A6o/+OKpp8XOkDoNeE
	7gm6EZ3kncbSi4hPd9HAOqlA9PQIxMxWZBx7OsD5nY+HRYwBwQ9AViNUVYGpu927k/jXpvP41Lw
	L19H1e28fS7KTSP5rkPso3tfNyb/z8tf/H4zlXboSv9FEFFdNSjMY+B2MayQiePeO1EwqDD1Eb8
	Hh532V/nvDtovseqvP0qxBGeLutaDu9Pw7w8r/8q3lM07swTZD1oIcsl5g/BEVf4yEatGNNE9Km
	lRC4VMOvNsCxzipLPCp0Ui5Bzxr4ee85ctFlL+97VQugy1eDxXqZECWOqLLu2C42aEtoixHYXM4
	Wrin8NksueEXZnQVLu+0FgrGXgv4JlknORbHIQizHqS+uZNEeOdKYyJFN5lbyypr5BRON2i0ARw
	Ygiu3D0iHY4qlG3AvVTcT+RQ/GUjQxKjirw7BDzd7Oo295pQkqG4duidZ6blGq/LeBo2GkiX/cA
	oDnW9LiqOjX+t
X-Received: by 2002:a05:600c:828e:b0:4a1:e6a9:4086 with SMTP id 5b1f17b1804b1-4bb88785a99mr793560435e9.0.1796283995342;
        Wed, 02 Dec 2026 23:46:35 -0800 (PST)
Received: from linux.home (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032819sm47428425e9.3.2026.12.02.23.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:46:34 -0800 (PST)
From: =?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>
Cc: netdev@vger.kernel.org,
	Rosen Penev <rosenp@gmail.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Subject: [PATCH net-next V5] net: dsa: b53: prefer CPU port 8 when available
Date: Thu,  3 Dec 2026 08:46:27 +0100
Message-ID: <20261203074627.15461-1-zajec5@gmail.com>
X-Mailer: git-send-email 2.51.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Rafał Miłecki <rafal@milecki.pl>

Port 8 allows using all switch features as in opposite to ports 5 and 7.

Signed-off-by: Rafał Miłecki <rafal@milecki.pl>
---
V5: Prefer port 8 for all devices except BCM5325/5365 (not just Northstar)
V4: Add check for NULL pointer
 
 drivers/net/dsa/b53/b53_common.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..da78185fec11 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -758,6 +758,34 @@ void b53_disable_port(struct dsa_switch *ds, int port)
 }
 EXPORT_SYMBOL(b53_disable_port);
 
+static struct dsa_port *b53_preferred_default_local_cpu_port(struct dsa_switch *ds)
+{
+	struct b53_device *dev = ds->priv;
+	struct dsa_port *cpu_dp;
+
+	/* BCM5325/5365 only have CPU port 5 (port 8 is an alias) */
+	if (is5325(dev) || is5365(dev))
+		return NULL;
+
+	/*
+	 * Most devices have 3 CPU ports: 5 (IMP1), 7, 8 (IMP0). They are
+	 * connected to separated Ethernet controllers. This design allows e.g.
+	 * dual IMP setups where WAN traffic goes to port 5 and LAN traffic goes
+	 * to port 8.
+	 *
+	 * Port 8 (IMP0) is the fully featured CPU port. Ports 5 and 7 support
+	 * Broadcom header but don't support features that relay on trapping to
+	 * CPU (e.g. EAP, STP).
+	 *
+	 * Prefer CPU port 8 if available.
+	 */
+	cpu_dp = dsa_to_port(ds, B53_CPU_PORT);
+	if (cpu_dp && dsa_port_is_cpu(cpu_dp))
+		return cpu_dp;
+
+	return NULL;
+}
+
 void b53_brcm_hdr_setup(struct dsa_switch *ds, int port)
 {
 	struct b53_device *dev = ds->priv;
@@ -2903,6 +2931,7 @@ static const struct dsa_switch_ops b53_switch_ops = {
 	.port_setup		= b53_setup_port,
 	.port_enable		= b53_enable_port,
 	.port_disable		= b53_disable_port,
+	.preferred_default_local_cpu_port = b53_preferred_default_local_cpu_port,
 	.support_eee		= b53_support_eee,
 	.set_mac_eee		= b53_set_mac_eee,
 	.set_ageing_time	= b53_set_ageing_time,
-- 
2.51.0

