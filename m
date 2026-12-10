Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926636;
	b=ZbtXisIGfPMUKTG35J7HmbCkic1mxzmxfWs3Jwkyxk4rQaOdBRFntYX8QzV1mb+wrr7R
	 WoYn7bTq+AD2SSWN+zHWGQw4K0sx+e8kZhAUUAn7IOi//Wk24D30/pz6eT/2nCr7ZNMc8
	 GOWtRDwHr3e4HFSBXdxoBlkvVqHgms6/GKFnpQBfSXa24pHg8v4ptL+PNK3wy95pvPcyY
	 F1j80zd/wGksvCOZrM2zmR+qqCLNpw8W8C8bmDRUzhNkJnH2sH1FWcegPf9EsYaTi7meu
	 DI4wgkeABLsQ1mpE8v46xy20p/m/r9FzoiNwZnF188ucZSfDJ/R9HkYqgPHTv4xzHLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926636;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=U/q9J++6ISYB2SRvvd0nm3qsA7N4Us8r1l8oufkump0=;
	b=Avgw1bnonM6hO1C5v0kzamB8mJkIvWDz0NEXJ1nzIRMJYS5QeYRmaL8xrECudWqiVe79
	 ZHG/3LmGkaLYKd6nUHGmSshMzAoBoJTyb7sqXepjoJoZVz04VCnkhYRljd36WtupDPgqT
	 nu3hJNHNmyyEWmznSIxh2Oj22GBwkm0qrt4A/jXQxloDJpSAayC2TGLjs8kVMhQwmtAL+
	 32Z1XoQAuBzDoZ49QxJPp87IZBF/Bh2KdSUl0CstCjUmA7oPzQVbMgYUnJA8mEAeVRoGP
	 58JbuYULDvJjPlbzc8w7TUaCdLO+SZAAk0Ob41vmsZdQaeh+hQH4azZUPO3wxippoiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="fro/SgE0";
	arc=none smtp.remote-ip=209.85.221.228
Received: from mail-vk1-f228.google.com (mail-vk1-f228.google.com [209.85.221.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38E9606A684
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38E9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fro/SgE0
Received: by mail-vk1-f228.google.com with SMTP id 71dfb90a1353d-5f02470d653so17178e0c.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:17:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926635; x=1797531435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U/q9J++6ISYB2SRvvd0nm3qsA7N4Us8r1l8oufkump0=;
        b=PyCoaA4X162moTKgbt4APN2puIDyhj1Ggeo422fGTKUic7J2ONDZw9T5NQN0eZ+UX3
         3KDyu4WQ1vZLHjaAxA7oPc2vpZwP/QSyRfh1jta9hL+WOrdFLrwimvpkjAJTkMlLyPZd
         rW3tIWRepeDt3448f6FBmzjQHDUcoouQas3zATXtIAUBF9rfWyGAEEzptpU/Gsqmm5SJ
         cwBq4rFUOPzin6IgDZEQtJNI0rn9qzMROcJZU3UhEaKmXTmUVlht07i9RRadUdH/+9qR
         uTjjih4exl2QO/76ioOkZFU0/epQCtz1F1v2UKg7HRyIv3AJgtSPNSSZnhIC8J5cWz3c
         DaSQ==
X-Gm-Message-State: AB4q+uGy/uER13Sl4k98V1CeTcHRlD/xOTqUmk/XFZRFuf41EwEjc4rH
	W1L94SedxPx72PcOx7dmW5TrE33luhVO5/7bUV71njNnxm3kQoJBLvq5Vqh6WuwFlZS7qVltNcR
	FCpnyzD3tezRhgA1r/UTDcj/NOAosiGJKW48x1mj4CoftnBNzy09ru7ipdvMR9fgrmeVmFsfXyM
	pCHVp1WqnECwjhe9ka5D6PgZ8xRXJhjlqjt9/U1wLuc61MhDZw8/KZxZGSLRHaVVYHKC4LmNwBt
	cuc3baV0gac+OqS
X-Gm-Gg: AZFdTZdyt2zkLav4s17sfllQmtdqM+nLnjnZTHwFcMDtI8bLg2qtpIWqKchycfCy0Jj
	2SJX66yFyc1PpyPiK0GJL5VX8vPCIbd8509Hny/Uh34s8sHiik2k2myuXRulSsHJ8dJtmxFGR6/
	vR+0J5vh94jWkHFFluVl+A3tMbpOBVpYzLvXvcOnLv+7AQcyTCd+5xZxdw646OXcto1+dVoSMo8
	LaGa7eJWmTWtDr+C9+WboDTePig1k2oo4ntfLfZyv91B3DqWXUyZrDs5AgtMumgCknReCq0t03q
	sEWGS+vyMGOv34r9lwJSlaEI2C34NQnq0yD7YwAEduONtyBXQyYN6r6LTGWhDSUbtRHzt/h7Mu9
	vOqj/J7hkAqCv/dfNNcqJU++5TyL8/w9/EiQw1If7fRpW8LBkCDgEzx12AdcenEwa
X-Received: by 2002:a05:6122:f8c:b0:5ea:dbae:3cb1 with SMTP id 71dfb90a1353d-5f06766f74emr182411e0c.19.1796926634551;
        Thu, 10 Dec 2026 10:17:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a12d2ebbffsm6974241.12.2026.12.10.10.17.14
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 10:17:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so6127285a.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796926634; x=1797531434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U/q9J++6ISYB2SRvvd0nm3qsA7N4Us8r1l8oufkump0=;
        b=fro/SgE04swMOYc1F6aiagyeLHTPtXia/ke3fjxTc8dcZXKXvS6frS74lr+zFn+/Hl
         3bVJtqm6ESg7duJvgGHpmYgmp8DTlS4sx4d2xlGNPHXMQDE6G/AUPwrVbTttPhn2Jbi5
         W+pVyM3IJJJgu+51OSOZL2fpQUAjoB48mVreg=
X-Received: by 2002:a05:620a:178a:b0:93f:102:566 with SMTP id af79cd13be357-94ac2f36f8bmr1224965085a.67.1796926633610;
        Thu, 10 Dec 2026 10:17:13 -0800 (PST)
X-Received: by 2002:a05:620a:178a:b0:93f:102:566 with SMTP id af79cd13be357-94ac2f36f8bmr1224957885a.67.1796926633031;
        Thu, 10 Dec 2026 10:17:13 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4bfe72csm21995985a.16.2026.12.10.10.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:17:12 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Doug Berger <opendmb@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v3 1/2] net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN
Date: Thu, 10 Dec 2026 10:16:56 -0800
Message-ID: <20261210181657.923745-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210181657.923745-1-florian.fainelli@broadcom.com>
References: <20261210181657.923745-1-florian.fainelli@broadcom.com>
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

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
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

