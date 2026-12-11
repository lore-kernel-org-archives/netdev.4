Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017587;
	b=XVGVXsFoc9ZLQ5FQRbtZgc+0yw0gU2YMU8O/3hSpw1KTB1H51e0LziWjcLL7BG+FKufF
	 1CgQb+Ri+HL5eEqS5rPwcVJxiybxqABhMwMnZI+Pvl+bFhJXMZ8JgWY0y8/pmK2yW7Asn
	 ABu8IVa5v2idLkZvOTu/kNjj/G9+x7Ij9TjKI4WS+DFAih3tcwGkHR9B8dQVgvKTPXLZW
	 s2BbaW1oq5Kz+c98nv+rZDKChBXXgcm03YeuyitSNowPZfa6pgfzk6C/WFqsypgP/nMNr
	 +e6ok3agZivgzWnY1lxKgOZIrDYLxkClt7GLXkwMq9a4RItNiDRG8P8cZ9Dh7G7whag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017587;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Djrhr1RkcCywhfp/KGK8CCjktZp1VmRzaZbVoumHDmw=;
	b=Q90VjNXoqKGEzLPAAnZ+lDwNRIq4pZrf9C2TBU9rBDnPD2WyAr+gBRyCB0MycmksSMVx
	 w10CANHIPBKqNVCjQsHB6+bgcTNjDbdICeawmmjdNl/u3TxuqO9iU27LYwkXbAWsr9AKW
	 yV5Zli9rPgGMz6i6tApyM5d1d7XPEp4dPRxcYOXxzr9EKZ0gTh+q0ccDCHV8ZfbqNBDTg
	 /VULxHnzuezYXySGHqE1Un293u2iILaMkZIUSh8HspJa3ld4ANVYRfLJxKEiLKk7S0RkS
	 Lytxh+rY9/8hObEYcEMyX/mxRttqhHFGh+f+KuvOQtf9pluSd4zoahTck/qpo43t00Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Q6it8gE6;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6775E606A33C
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6775E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Q6it8gE6
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso635893a91.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:33:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017587; x=1797622387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Djrhr1RkcCywhfp/KGK8CCjktZp1VmRzaZbVoumHDmw=;
        b=ars6CsCr1+pQvjjWgfJKjF/PotcZzZgUJ36+ccUWJNloASk9kEd398LgEJhMIRLGiz
         7z3DZPOaC73wXTxFYVToc2coXpKxETjaBEK7cwy77BRozKVfoK1MW6vhigGcfY4gx1sr
         DnqfbFu6NvKNy+Ro+nhIzpQqH2jfaCzrPLunIybO8rjl4aLeP2akQ6xqx2f4MBE8wWc/
         PqiyPJfa9ae82VbzlfLPYAedIqmpOJhqABEL37fasUSGzjbD5i6+6jZvQb7rJ+EcS2n2
         iF8g/n8kzDNeOgD3DuxDeT/g/VOUTtq+PDACZlqGANTeXD3E4/Xo2PIonkJCXluo8KEM
         FQyw==
X-Gm-Message-State: AB4q+uHENgz8/nlgyuSjjGKvchuYIHvUGTNrBefR1A6s/ItKuPcvcUuC
	F3DH7L0IawHXaad6oeHk/LWUB5LRhibamPFJFY3Yhd5ph43iLDHRaWkGRnB+Hxb9cF0OkNb99p9
	MYljdYhW9w/BxF//iRQvSw3kXdFHyBgySvqFNTBN2+ptnOzrcMektYnTZyoG3agE04vyeStdrme
	OVe6suMlZ0yB1fe5yNZeRH2vrN7CFJTtJj1/7LXZqLe/CZJhb4TttmBOuP7ZOCFwaAdm5QKR5Ts
	P12XW9H3lslUnKn
X-Gm-Gg: AZFdTZdQWovk81oYbTo8DfO/R+tdBOQEauqsDX2QKZnc/6J7Xe0HBhQSZplq400d4OD
	DDUn/tXZ9D4qtd/vvwtRCWScRmTHjF04kK8HJulwxS86D7itgVcPncB6Tlb4dUqm1ZOJJZ/tpXZ
	ppxc7JHXke/JpSydAZeQQ35J0Ke/wwrswO+BhZZCVDDpzWsOOhx8iBZ8X70UjFf+m+ULPgZGIsV
	HRSvmSe8zI7hDefgEOld2yfct460vy7lE+7Lo6OEamQDLLzsqvTjCMC4AlMaB8Hd7JQ+S5z1zUa
	Dzq9TqRwCPPqWOhePTSJrVFOEP0PqEA3gXJ1T0UYrZzZGLctInHfbNe0pBOFoQv6RL3IrrR8k9W
	Rvnqt8LTHq1RvJT9l+lwjeDjbk8NmuBq3B5RI5544WUphckp8w2zS1zhMrjQaxRHsBWxgIqI9Q3
	UsFo+6ItFcyR6aSjjjvJSbif4rmRaXjckCgm1fPQ==
X-Received: by 2002:a17:90b:2248:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b8c2fbfe2dmr1489713a91.25.1797017586604;
        Fri, 11 Dec 2026 11:33:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b92cf251sm918834a91.1.2026.12.11.11.33.06
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:33:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so1009924eec.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797017585; x=1797622385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Djrhr1RkcCywhfp/KGK8CCjktZp1VmRzaZbVoumHDmw=;
        b=Q6it8gE6uroZu/EuetTYFdhPrwgTr6MZNHXkjX8SZ2Z5FtmqrNckY/dtjMSpYnwqMT
         dJ9fYdEZCYWDBd37PP3Xgmku9q0tOV2/amXhE0VLpNKCxTT4e03Gee4g/pyJOKNuemJc
         Ir0SGbPfS3+K191yzx900588yPVimAI33xdII=
X-Received: by 2002:a05:693c:69da:b0:386:b076:a940 with SMTP id 5a478bee46e88-389e7b084famr2122934eec.26.1797017584637;
        Fri, 11 Dec 2026 11:33:04 -0800 (PST)
X-Received: by 2002:a05:693c:69da:b0:386:b076:a940 with SMTP id 5a478bee46e88-389e7b084famr2122900eec.26.1797017583908;
        Fri, 11 Dec 2026 11:33:03 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f3924001sm443775eec.12.2026.12.11.11.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:33:03 -0800 (PST)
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
Subject: [PATCH net-next v4 1/2] net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN
Date: Fri, 11 Dec 2026 11:32:58 -0800
Message-ID: <20261211193259.3750995-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211193259.3750995-1-florian.fainelli@broadcom.com>
References: <20261211193259.3750995-1-florian.fainelli@broadcom.com>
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

