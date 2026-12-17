Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528958;
	b=z016RG/1TFiKbIPydRxIYrvFu3oeAI99d+sN4ymlfbmDvuPB+U12vuxZyE+ZJ1WiOCKZ
	 Vxg8RkkRsYMo9NF7YpUDwKduBbz5xiXv8z0iIu5WIQZMjYgS1m0nlgHKY9gQtSpgKlWRV
	 BCAzoQKR7xl0UWhT39WxlvWPPNPzvPLb7uedruUjDy3GWiFbgGDBaBGtygSpksWCGJmyI
	 Mc97UuCjsIraTqG/xLZ4hVvmYnmMRXkEjCgw3k2HwSXAPWBQGIjKksB2x7JT47bbhjP/M
	 hhaMnZ9LUrof647TGjBnIQV7+wUX/ZqoTHGu6N4UdqF7HKokxuyuvDGdVhKX98Lql6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528958;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=SjNxqjYcQSIuUrRua+4qjO7rHySIt2RXz8sv/DvWFW4=;
	b=rYHCJ3mykwMtEf9W8Oqfw5BFv7iJLP1CH5rmBYJ8y9WbLjkacQ46ytIHBT/nnNYaSKrN
	 yi4lYpXmvVqD3FttiTkMsxF5wQF5ZJj96hl3RMIqsMIb5fdGF2liVMFdKvkDiw/Bm3Vyl
	 xptHxADN227Cvlw9rY8Fdw5aJRiBgfZkCjMKAPq4eaWlZZj8FKBliD2zciIWBkEJ9F4V8
	 GSdw+TKFcndBRUJ3jlY5hLTikLBDnCCAz12FpFvCOVZ650h7VMhKl97MPX3/LhcyLQXDB
	 Pw/GRUCuRdxOkdGKeZFuXjO+MZV2JT9Y8Rvkq+SVApizWxTrtQ170ewTnk6POWTa53Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Hi4v4Q5r;
	arc=none smtp.remote-ip=209.85.128.228
Received: from mail-yw1-f228.google.com (mail-yw1-f228.google.com [209.85.128.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22BE606A32F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Hi4v4Q5r
Received: by mail-yw1-f228.google.com with SMTP id 00721157ae682-8b4ea3c5afaso7428427b3.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528957; x=1798133757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SjNxqjYcQSIuUrRua+4qjO7rHySIt2RXz8sv/DvWFW4=;
        b=El9Q7oFYnoHIuENhZxJVa7PXYxHvzpHUvWlJ0bxpYophAU/yi5GLlF1jc8fRnYoVPt
         inlXI5K+Outjz+Nrd8LXtYsMaD6HDewpUHMlZHdWITUDiq2MGxaJxtPli5CegE9E5rqE
         3PBJIEpcm+AiNaPw7MDGzaJWJ/X0+O2oPYUfEw5Yy/yMzHM3Jof8r3m4rrq2+035vfcU
         o2fNTj/zvcv/ZZj64UCGaDCxJaldWnTcUnpM3sWK9S3s+tKdbjphVf7e/n4jNtWcBcQ7
         yXpSqIvuCaZsUTnkJpbHeECYmoGyf62Ko/XDJEvQQlP70wXIxXKEVz4LyYUfGTuO0tuv
         0Mqg==
X-Gm-Message-State: AB4q+uFiibmaX8nR/gh/qwpKiVgkKY159/1460QQEfwGh0a3TyUc3Id/
	FkqV3+1RnDKpv0/HaQY7GjzY7dWE5wtQDOZNXfuQ3GBZE6pDlsAPfXjH6Ol3jJ47lhbdd20HUkt
	ZQMNDKTJ4bPseOdPIzTmx4rtqNVrYmKMdgptHfQcIoVRYKkEtsfhl5JW1sb2NxDfzDnUYQrCDs7
	GoWLZRnbRw1iRaA8qGYWBSzYGjx6Hw8moirbmN6QRC1owXrLjbXB9utXsZUlcEFFEHqSvMWo563
	ep5HLxTJIQ5LrMe
X-Gm-Gg: AZFdTZfCTA+HO9PMFTdljIHfYaaOFIOJKyPbsLRjVDLZX6GJp0uQnrUmhbs29sUkNHW
	spf796jyvwVsTkq0xqtY4N1CYKFw60LU7jlDQeQCvBCaR1dx7rb1l43cjY1OoPgg3GaFLaKA3zO
	Yhc6ewoCcogK9638OKArIDP4kgd9ZwVgU1tCMCjXirb8/Rz0GXkOexQAWAUK73AZMW4jZl8sUyG
	gaKgXLp3eO8Lz3AJ1X+c0j3OT9ZH0pJVj6Ke4gszorIQaIsNCjMDn6oI9aLg+gP4grEWEjLO6da
	7cRv/3mDY7lHhsDqs5uVGoGjfOlSavL3b6XqTwHZNvKLdQi3fVF+iJHZt/79Li6DAuAznf30Ogv
	wu+Vtnbmrq4cgl0eveppKAfd7qrawq1GNEowYZl5gam++irdpMbLeX2L4kVazaimPRjkHu4/b2L
	EGkzzNLnjjdpF2n55q68YtMcSWYHPFE/lEnNH84MccbDaWKMp5yVQ=
X-Received: by 2002:a05:690c:e298:20b0:8b7:84cb:c0e9 with SMTP id 00721157ae682-8b7d8a263dcmr6571177b3.88.1797528956828;
        Thu, 17 Dec 2026 09:35:56 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b7a8344795sm2172887b3.1.2026.12.17.09.35.56
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:35:56 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so976960eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797528956; x=1798133756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SjNxqjYcQSIuUrRua+4qjO7rHySIt2RXz8sv/DvWFW4=;
        b=Hi4v4Q5rpLTpNgFsUsqefyepmwdg44uvv7uMbaW8A0VT0Cq7QkflxFS2BIke6Wj2Wr
         U4Nqnx1VNv2SYxkeHBZ6GW4lXESLcjkP9bz5aBE1ISbBEhCiUVRnfOFqWVo23ozq3G+e
         AycDzGp+vK+U5MiUdFR43ZF6vYxs2aNrfgVG8=
X-Received: by 2002:a05:7300:8c2a:b0:361:167c:2364 with SMTP id 5a478bee46e88-38a725a4b5dmr3013769eec.8.1797528955598;
        Thu, 17 Dec 2026 09:35:55 -0800 (PST)
X-Received: by 2002:a05:7300:8c2a:b0:361:167c:2364 with SMTP id 5a478bee46e88-38a725a4b5dmr3013720eec.8.1797528954876;
        Thu, 17 Dec 2026 09:35:54 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm23691810eec.24.2026.12.17.09.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:35:53 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Michael Walle <michael@walle.cc>,
	Jonathan Lemon <jonathan.lemon@gmail.com>
Subject: [PATCH net-next v5 5/7] net: phy: broadcom: Use struct bcm54xx_phy_priv for BCM54616S
Date: Thu, 17 Dec 2026 09:35:23 -0800
Message-ID: <20261217173525.2300801-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
References: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

bcm54616s_probe() stores a struct bcm54616s_phy_priv, which only holds
a single bool, in phydev->priv. The BCM54616S driver entry however also
uses callbacks shared with the other bcm54xx PHYs, such as
bcm54xx_get_stats() and bcm54xx_config_init(), which cast phydev->priv
to struct bcm54xx_phy_priv and read members like stats and ptp that lie
past the end of the allocation.

Move mode_1000bx_en to struct bcm54xx_phy_priv and have
bcm54616s_probe() go through bcm54xx_phy_probe() so that the private
data has the type the shared callbacks expect.

Fixes: 5a32fcdb1e68 ("net: phy: broadcom: Add statistics for all Gigabit PHYs")
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/broadcom.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
index 195b44183ee6..c7e5e5d277c4 100644
--- a/drivers/net/phy/broadcom.c
+++ b/drivers/net/phy/broadcom.c
@@ -36,6 +36,7 @@ struct bcm54xx_phy_priv {
 	int	wake_irq;
 	bool	wake_irq_enabled;
 	bool	brr_mode;
+	bool	mode_1000bx_en;
 };
 
 /* Link modes for BCM58411 PHY */
@@ -814,20 +815,19 @@ static int bcm54811_config_aneg(struct phy_device *phydev)
 	return bcm5481x_config_delay_swap(phydev);
 }
 
-struct bcm54616s_phy_priv {
-	bool mode_1000bx_en;
-};
+static int bcm54xx_phy_probe(struct phy_device *phydev);
 
 static int bcm54616s_probe(struct phy_device *phydev)
 {
-	struct bcm54616s_phy_priv *priv;
-	int val;
+	struct bcm54xx_phy_priv *priv;
+	int val, ret;
 
-	priv = devm_kzalloc_obj(&phydev->mdio.dev, *priv);
-	if (!priv)
-		return -ENOMEM;
+	/* The shared bcm54xx callbacks expect a struct bcm54xx_phy_priv */
+	ret = bcm54xx_phy_probe(phydev);
+	if (ret)
+		return ret;
 
-	phydev->priv = priv;
+	priv = phydev->priv;
 
 	val = bcm_phy_read_shadow(phydev, BCM54XX_SHD_MODE);
 	if (val < 0)
@@ -860,7 +860,7 @@ static int bcm54616s_probe(struct phy_device *phydev)
 
 static int bcm54616s_config_aneg(struct phy_device *phydev)
 {
-	struct bcm54616s_phy_priv *priv = phydev->priv;
+	struct bcm54xx_phy_priv *priv = phydev->priv;
 	int ret;
 
 	/* Aneg firstly. */
@@ -877,7 +877,7 @@ static int bcm54616s_config_aneg(struct phy_device *phydev)
 
 static int bcm54616s_read_status(struct phy_device *phydev)
 {
-	struct bcm54616s_phy_priv *priv = phydev->priv;
+	struct bcm54xx_phy_priv *priv = phydev->priv;
 	bool changed;
 	int err;
 
-- 
2.56.1

