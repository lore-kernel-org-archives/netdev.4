Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786607;
	b=Bl12197o9pwgPfkyWDZLl8c/ygR3Q7qE0yvKntmdywxy69i/62g6+3NS6qGLyn/OB1kN
	 KB/ANwDvAWKaroMaFbXp/XEDpikG1+bJqTwX8EJSnpSnH4/RbRCKIDIStOSkwZMfU4YdR
	 mVcI4HybidbMyuLN9203EEpXWcDVrR4mZnXUmQlHlETww5ryqfAWSYwmAQl4OdWIZZMu8
	 7gksbQPOacTCHxojbvTN9687sHLZpGqabOa7n4RqTH9FJXoapmkPnIZahpjecrQMgZ8+M
	 3OUikCKu+y8/Ip4PDCBnsjQUW+81bH9XjRTbG585hw/TlUYs1X5SqNHgZapqr9ATAzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786607;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=/VJyczGKiYhS2TEFdhi3EEu1kChfR0dArDiyscisgqc=;
	b=vylOzlZvMVg48fe2lDi9YDoo3XaWNTIIus+i9uUcQryHO1kQtxId4QRnMhIsiQ0Cqvk9
	 valELrxGOxZlE/CJnRpg1Q1rP588X0h7llOyF5RZkMqmCDvNCcRcNBCU3xQUcyk14J3mo
	 vUzu4vzFjwkf33k6sD27B/PPbM0W5l7qL6PSBV2cfrMAhoaLoYn59tv83kuRNeXIQRK6+
	 hqMx8VbTdN8cdDjCJCG4MNoWp5MQpxDXcfwRqkiuyZVBDFYwXHjf+RjTuXDzO2iySLuQr
	 tc+sm8fP2fh6f+OZl3QnrabXD1oi9ZSupgds070mjcSA0oTR1OsvVoJvC0k/RY39HcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=hbT+ygpU;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04231606A68D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04231606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=hbT+ygpU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796786605;
	bh=FJy7noArLi0GwL83/z6unDL314OxSIlfUqd27V+Aqh0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=hbT+ygpUaFLlmMck59d3hQHDCCyWcTdvBxUopVc8PD+6NSD2At1jnRiQw6icbH5+X
	 12BUUYL1vuXSLUBM7GcEI4y6jD9B3afqYJwRTWolj/upUqHAJtPU/6sbdHTme6fO1P
	 v4int4p7ZoUsctOrgEOmb/gzyq6OTHin56iFakXw3uwu07sIDwY7TBQMWQhl6YgS52
	 uwEbHv9jS4Es4gv7PyHJ+QbAtjjr4YdLSUv5tpYjwJyIrGvgHtW2X2cvyYkPWfORy1
	 4iN+4Mgv+448pY2N55gSBqWRhzxhtPWhy7vjAAOK34K7+NCqH5sEI92spZ5/doK3p0
	 RB+0O/NtJeBwg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0522217E3B0D;
	Wed, 09 Dec 2026 04:23:24 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 05:22:54 +0200
Subject: [PATCH net v2 08/11] net: phy: as21xxx: Remove unsupported 10/100
 link modes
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-as21xxx-fixes-v2-8-a867366a7806@collabora.com>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
In-Reply-To: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: kernel@collabora.com, netdev@vger.kernel.org
X-Mailer: b4 0.15.2

The supported link modes are read by genphy_c45_pma_read_abilities(),
which reports 10baseT/Half, 10baseT/Full and 100baseT/Half, but the
firmware of the AS21xxx PHYs never advertises them during
auto-negotiation.  The ability bits of the Clause 22 registers mapped in
the AN MMD are not updated by the firmware either, so there is no
reliable way to get this information from the hardware.

Clear the link modes that are never advertised after reading the
abilities.

Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 735957ec9e06..8adcdb0b19aa 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -659,9 +659,23 @@ static int as21xxx_probe(struct phy_device *phydev)
 
 static int as21xxx_get_features(struct phy_device *phydev)
 {
+	int ret;
+
 	linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
 
-	return genphy_c45_pma_read_abilities(phydev);
+	ret = genphy_c45_pma_read_abilities(phydev);
+	if (ret)
+		return ret;
+
+	/* The PHY supports neither 10BASE-T nor half duplex */
+	linkmode_clear_bit(ETHTOOL_LINK_MODE_10baseT_Half_BIT,
+			   phydev->supported);
+	linkmode_clear_bit(ETHTOOL_LINK_MODE_10baseT_Full_BIT,
+			   phydev->supported);
+	linkmode_clear_bit(ETHTOOL_LINK_MODE_100baseT_Half_BIT,
+			   phydev->supported);
+
+	return 0;
 }
 
 static int as21xxx_read_link(struct phy_device *phydev, int *bmcr)

-- 
2.56.0

