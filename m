Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231177;
	b=ob+lxHM15qlPNfWgUefHpGgF5sdozsZ/l4QzIB7T2NaIGW+9fv79UC136QDBEiBHBkym
	 5Q0iiY0wyrb9Q/MnewTnGd3Awvcw5XNJ2vmA5uaBdC6/OtZ3EjIE7Y2DKm+QlMMRwVrqY
	 N/QgC+AsgB+zCndF/uqr/Pr8/5hC/z0MJcIFUD3qTA1Q0llgwm4qm9OwGV9ivsSXoNiDz
	 Cv25ReSzct5eMDhnNYA/OwzRqCVDM0mnGwA+ZA2694/d184sXuFNtyk0GtSntVjsN8wta
	 eo1wqUiIFfEnpRMCpCcT1sEb4HyjWJZxKDsZ5BtB+cTmqfKyuOyXVvYXyXqMRQp6yQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bWffGETui37sRCD5qrvApu/kxGuh3WyPt+b8szKDLiw=;
	b=JgVuT7UpT0fs6CjHNoGjdtGahGvFk2Vlo3QWqtMn9KYv049MLGEe/h0vTCLcg1LGqIQ/
	 MQJRRGmqsUGPcM/AQIbQl0AZJ6lfhL6NJjaXlUAvCE8eJMR2lyzn/TGYsewhoLD938Hae
	 lOyTX5DCzBq58L1lOoTZPpodJjg/N6PNCp1iyHHS/pV2HVbdWg9RG1nyY1eWwTujvT7dm
	 Fvp4Q1UKP74ljKt70eoYXMzgENln5eJmR0JJe1p9ddX6570xsm3BLOXB6mKX4/ffrFLgA
	 8AE2aND0lqyCCE9U5nfxgtAPzZaQMHnV/8U0MT5POeXoa6hcBmb9J/F8ivqpsvv4xng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qw/uu8N+";
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC78E606A32C
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 17:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC78E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qw/uu8N+
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so20862028a12.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 09:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796231175; x=1796835975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bWffGETui37sRCD5qrvApu/kxGuh3WyPt+b8szKDLiw=;
        b=qw/uu8N+AU8y0uNKvlaZcUyWMCX7kVSpOXSvxhWHtjy3ey+ICCHm3kzlgadNiDc5OE
         iy2nrKHUid8x6Hpg6pHe3PSr2uXFjlIYiPCpkY7ZvAfk0m1gW2+c42Agli0h1xQsdR2a
         ez2CcX7E2FEkc5ymIr5Qzysk5BPknGrw4Rd8CWoT6//QWzECX7anJU7+C/Jrcb1dL62U
         kF0DBW3pRXJ1UbtzyTSTl2ceQ6k6zJJllv9M7jm6/emeYorN8zhRyWzDTa/JfErXzOi+
         33ROcr0r8lofSFy61hj/MX1Q1x6RrBnP1G9AdJOTcp6r5xqo86OCRdY9p+uhXi3MKdOd
         56Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231175; x=1796835975;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bWffGETui37sRCD5qrvApu/kxGuh3WyPt+b8szKDLiw=;
        b=L8wUqZNpyU2IPt//iVTSwLvKb4/g9zHerCChZiBqmW5tBApkVDtfgRKUnH3p8nlWSE
         lQn2suzHcWRqM0Fh2Wge/BvLPbpmjrhaXyw69hYPxdBQd/M+cXdMhA/qjTz3YqanuTTy
         CSRaqZO4ibs6JHfsheYE180U/Yz1HcdHOp8SZw1M4w3+7Tj0nF28WCtx04lbOyQrFeng
         tUb1roySXi5rgkXw3ZFyN1EAJorZWQf4Ez+1mVbgjvS8WJYbzls4hmbsKTsHRiNbmSX2
         tDZaimmFWBLJ5hjj8zdlwqpQxksFFjCPweYReUyhyBkAgQzJQPsBT7LeUYFmtN0sA8Uh
         MLiA==
X-Gm-Message-State: APuU4Z9gQwEF8cMEy/NU1SkYbINWB5byPanHjR9/0K04AfNUtyDvFrq2
	FMA1/AY1Dkd/mAjQTwfGleCOx/eUHmIZJTJ+0w3t5rYajdRFC5FH/BY+D4RLgzxp
X-Gm-Gg: AZFdTZfsOv6FJ499GoWr3jxdTQvx3fFHMvCljtggeN+ujq1RO/6W6hSTq8D9slTZ9Vk
	fMrMt7nnxWXyTCmMEdHa1NGhClVk8suh1+EcKRX7EJHJzeua+Nj5KuW79Qiy5cK/U7c5QmEGKRx
	rdRJSWVOl2l6ZYK/kx/kj0cwmXBjc3ek8KA4w2AqLJ5vn1APanu4sZRgOoCUbTxIDWGk1+4DQdX
	2Pq/u17af2EU+fJ/R46m9HyL7pWi8ANEHcF3ZonIM38cYWqVyAisyPEQYz8QvI+n4BtcVoY60vm
	ZOEbEFLG9YVEZXeAuUPq9J0hq0wDt1QpxJaAhkwLdcRH6HQIrGf3Vaw2CesZ92rPtbSfdL3hR2D
	mLEloK5pZK1Eq9o5ilF8uTWWWt8TZPVXfeUkvid0mmS7oLTFkKqHVs4+KJtOsMrA1AJuAKRB2ME
	OBGqpwPoO51lUlwo/HWl0573pmtJt8TA47yMKdKzSmtB+w55u11lCurWQUf2QRqx3YfwAg+UMY+
	HKZ94+lGuH7ynKtyp4p1FLvdclUKsqH5+gq9jFBixSAm1KpGAl8uOsXEMh9yiJFhOT+sOpNiP4O
	voAWjGmMgeknaZDtpQGPvZAzimBSYIvpIqiHkpjWg4QBRNlEufXa0tkqKNz1c19Lrpuhtx7OYEE
	qEzp523sf6VvdjPaF6QlqcOg=
X-Received: by 2002:aa7:c1d9:0:b0:6b5:8c80:d12d with SMTP id 4fb4d7f45d1cf-6ba37e87eefmr22449471a12.37.1796231174888;
        Wed, 02 Dec 2026 09:06:14 -0800 (PST)
Received: from WET-9YN9DY3.hms.se ([195.243.140.190])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fa8a4sm16442169a12.21.2026.12.02.09.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:06:14 -0800 (PST)
From: Savvas Etairidis <setairidis@gmail.com>
To: netdev@vger.kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	saet@hms.se,
	Andre Pribil <andpr@hms.se>,
	Bela Scholtes <besc@hms.se>,
	Michail Georgios Etairidis <miet@hms.se>
Subject: [PATCH net] net: stmmac: hold the MDIO bus lock during the MAC soft reset
Date: Wed,  2 Dec 2026 18:04:39 +0100
Message-ID: <20261202170439.2911343-1-setairidis@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Savvas Etairidis <saet@hms.se>

The MAC soft reset in stmmac_init_dma_engine() stops the MDIO master.
If an MDIO transaction is in flight at that moment, it is cut off in
the middle of a frame. On a Realtek switch managed over MDIO (SMI),
this was seen to store a value in the wrong register (0x00bb written to
0x08a2) or leave the switch not answering.

Take the MDIO bus lock around the reset with stmmac_mdio_lock(), as
dwmac-dwc-qos-eth already does for its pad calibration, so that no
transaction can be running while the reset happens. Every MDIO
transaction holds this lock for the whole frame.

On two boards, forced MAC resets triggered the corruption within 250
resets without the lock. With the lock, 36000 forced resets caused
none.

stmmac_init_dma_engine() is only called from __stmmac_open() and
stmmac_resume(), neither of which holds the bus lock.

This patch was developed with the help of an AI coding assistant
(Claude Code). It wrote the change and the changelog. I reviewed
both and tested the fix on 6.6.162 hardware (36000 forced MAC resets
with the lock, none failing).

Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet controllers.")
Signed-off-by: Savvas Etairidis <saet@hms.se>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index a685ce4638f6..1011e08f20c8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3331,7 +3331,10 @@ static int stmmac_init_dma_engine(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	/* The soft reset stops the MDIO master, so keep the bus idle. */
+	stmmac_mdio_lock(priv);
 	ret = stmmac_reset(priv);
+	stmmac_mdio_unlock(priv);
 	if (ret) {
 		netdev_err(priv->dev, "Failed to reset the dma\n");
 		return ret;
-- 
2.56.1

