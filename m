Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293924;
	b=l4HTL5eth6dsQuQn/+0NJtk9DAXzVMPa9nMBA3tDfpoJi6zfXntcbr7rsrg+augOLly+
	 hbFxF0zU9stEJJC6Y0J3/4SsG3a54hpFl6imzkP83XyHr1NN0Ir3Sg8rVYLfKUSquFPKt
	 ZTmFq+qsUCeJOJLcE4sF8u5NmkhKnz+fv3GEBWfVH9gbCkNARTEeMlkYRToyszaitn1k2
	 FGPqNuEVowshNV/dFpYEUQMuugyojTv5F8otHif9/BwfnVzXLoy2xhNW9JETvTKGasSIK
	 xKmzz75TWpEjvTtPd/7l8DS2KG4AcxGU3C2S5DM3HQC0OcsfRYEmMriCxa6S3mgK9/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293924;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Djrhr1RkcCywhfp/KGK8CCjktZp1VmRzaZbVoumHDmw=;
	b=WC/kIrEqKwWuICg2sMG5vmguJdwhuvynOfXA34juWuko7wymhwOp87ksg8kZzDZsY9l1
	 vHme5FuZJ0zKlBVKh7qwAPdKs03mFTGmm3mVOlcN9tEFBbZqC06AG487OnhzTwp5HsWJo
	 7ppR4gT//D3XnrJafH5q6R/uJa2OHyHukCv2D/bd4WTuYI90uTSEqRUPOZFLMOQCg8Cch
	 JOKYWM3Qae3CSug+Ob887wE2SAAO33fTdHKuurbOXy1V2KUp+hadPjjEICpNU1MOZocBR
	 lch2MWYzLRdsC9wRO7dMWvajOnDR8W40MPTL6M+UkvFjwuG6YvL40Kj8A4vVAhhk7eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="g7qg6/08";
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C983606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C983606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=g7qg6/08
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso48902a12.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:18:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797293923; x=1797898723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Djrhr1RkcCywhfp/KGK8CCjktZp1VmRzaZbVoumHDmw=;
        b=ExAkCYy4cob0A23BHe3UagPuuQaWtnE5t3yPOwsOf+QCEfX0kZWrjDmGqpq9iA/JUf
         Q3OlM1R696oiCVkJirLCbKRF0KUEkuWmxKkBdtCBwWwLlN8lMOPR/B7jeOPOVWKB/Fc6
         qJNQ+ts8F3N4jeCxEYm0Jc/InGKkQkqiWMbtehSWd6jzXkc8N0pEwfxouGnh1lekfCKo
         h8npa1rU1FdXfxfckfPdfUudanyOrKkn2yVNBlRuR+cgm+20BA918PRXMmsyksWIiMx0
         uxt2ss9WmsvP+mVUZM/tFpjBsKCM3V+ptJ5k/tr8OUYRliijfbxMsX/mVnz2PA/swrie
         yULA==
X-Gm-Message-State: AB4q+uGuwZuLkn8ryWPLRqS/6WmvqzypnZhKjU3kIEdt6UVJriWh2xit
	vxmAHl4crC3dPLxK2Oe49z347up9lUYmgNZfYkE0WcGhHZe0Rh2kegevl3NabcVnO1FFuCl6W8/
	ZAyth4UtvQNlxFr7AdZPPmMyxjGlIc6lSsZtAs0ipsVtarIs+N0iIIqz8LUjjb4xnRtRGqPgykE
	Udg9noSNXyzDFaZ2KNw/n6yrDnNS26Vn8ZpIfC19HPwtJX3CthwqsupxGBeZOAr6rJzz1BDppD0
	Z1XJC9mMtkHtzbc
X-Gm-Gg: AZFdTZedogYfzvkXlXuPB6NaPOZtFYnT7dqYX6HAspl0xXzIuXpPQO6oNCZmvNZta/d
	XuGLQP/KBk09auJwIQ98hbMvsLgX2QHU8otOwhRVkUvofVGzdVN/7D+zTSwqXPFuAGB76tGTDdY
	bgiOVif3xBFVn/G6xR8DmrieF3wZCJ/WzPYXXkXIfk8FQ15zZNVY52bK7pSXAGEKC/wfRcixyB0
	0CcU1uSx60GpGR+85fQ5yVIlH1Loy9xf1bW4PJ5U1Psn60LOO+ktP+WHxpMphTqAyaYuO9ZY6aL
	w04uR4IGAg8H9dLKcXTe/21PML+fsnw55eXeNGa1H0/khjcVW0O7HBwkxNMPpUqNxL45YMShEsJ
	Q1TIfNUWFG5D6Z/4efsKhe+Qqnt0X4ZkRpcawXBz+/B7hXqLF1hVo9/rCqgyfEW+q
X-Received: by 2002:a17:90b:57c6:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b931418f6emr475785a91.63.1797293922698;
        Mon, 14 Dec 2026 16:18:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8ef7a5a1e15sm645b3a.7.2026.12.14.16.18.42
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:18:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso174526eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797293921; x=1797898721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Djrhr1RkcCywhfp/KGK8CCjktZp1VmRzaZbVoumHDmw=;
        b=g7qg6/08roFj0H4ubQ5OgLJmTCd8X3HpboZW7h9q76uow6iBpKypcawTRkceBniMYU
         WMu8BFB8Cikw13O7xV9VhX/bECu7uGWrfqFjURWb3/R7tlWpBcQ3IhauaOoAzPuodRVU
         6jBp6BbpXgjlPrpG1pEBNsC4rMoRH1mOzWcnY=
X-Received: by 2002:a05:7300:503:b0:389:f269:35dd with SMTP id 5a478bee46e88-38a40b8edfdmr459134eec.36.1797293920902;
        Mon, 14 Dec 2026 16:18:40 -0800 (PST)
X-Received: by 2002:a05:7300:503:b0:389:f269:35dd with SMTP id 5a478bee46e88-38a40b8edfdmr459082eec.36.1797293920074;
        Mon, 14 Dec 2026 16:18:40 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a34425sm702769eec.18.2026.12.14.16.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:18:39 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Doug Berger <opendmb@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v5 1/2] net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN
Date: Mon, 14 Dec 2026 16:18:34 -0800
Message-ID: <20261215001835.3649787-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215001835.3649787-1-florian.fainelli@broadcom.com>
References: <20261215001835.3649787-1-florian.fainelli@broadcom.com>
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

bcmgenet_wol_power_down_cfg() forces CMD_CRC_FWD on so that the
UniMAC can match magic packets, and bcmgenet_wol_power_up_cfg()
unconditionally turns it back off and clears priv->crc_fwd_en.

That is fine as long as the driver never forwards the FCS on its own,
but a following change makes this depend on NETIF_F_RXFCS. On a
successful WoL exit bcmgenet_resume() does not re-apply the features,
so clearing the state here would silently drop the user's setting.

Derive priv->crc_fwd_en from dev->features when leaving WoL and only
clear CMD_CRC_FWD when the FCS is not wanted. Since NETIF_F_RXFCS is
not advertised yet, there is no functional change.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c b/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c
index 984432952963..ff34c4df4f4a 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c
@@ -223,7 +223,8 @@ int bcmgenet_wol_power_up_cfg(struct bcmgenet_priv *priv,
 	}
 
 	clk_disable_unprepare(priv->clk_wol);
-	priv->crc_fwd_en = 0;
+	/* Keep forwarding the FCS if the user asked for it */
+	priv->crc_fwd_en = !!(dev->features & NETIF_F_RXFCS);
 
 	bcmgenet_intrl2_0_writel(priv, UMAC_IRQ_WAKE_EVENT,
 				 INTRL2_CPU_MASK_SET);
@@ -248,10 +249,11 @@ int bcmgenet_wol_power_up_cfg(struct bcmgenet_priv *priv,
 	reg &= ~RBUF_ACPI_EN;
 	bcmgenet_hfb_reg_writel(priv, reg, HFB_CTRL);
 
-	/* Disable CRC Forward */
+	/* Disable CRC Forward unless NETIF_F_RXFCS needs it */
 	spin_lock_bh(&priv->reg_lock);
 	reg = bcmgenet_umac_readl(priv, UMAC_CMD);
-	reg &= ~CMD_CRC_FWD;
+	if (!priv->crc_fwd_en)
+		reg &= ~CMD_CRC_FWD;
 	bcmgenet_umac_writel(priv, reg, UMAC_CMD);
 
 	/*
-- 
2.56.1

