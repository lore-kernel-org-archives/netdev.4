Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361072;
	b=b095QnZLhBjMkJxGnYb4QqPwaGlyG+BElG36d42oDRrBmtZyq7uLQyIFWL0Qzb3JgIAm
	 ZNq6yQoGIPCtDQqxeY11aBGkvr90XvUJ73ZkMzrDDgF+NGXMfiJlwzYzIy/TmsYgAo/LK
	 6egqSn6kWg2ENg0dS0aBKLcinBjcXbL1Kfu4tBxAeJ27oVT4pQoNLxlfMQnskFVYpV5U8
	 QCW1rW2MXj15us2wroTqyNOQJ/9fIcAURlR57cura2eJEc5ce3j//nELfWnyaoreWpuQG
	 4/pTPVE0nrKkZBAXrka3GRsCXyLjLF2ZOlZX/AsxjFRvnmT9dYC7LwDUoU64qnAA5ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361072;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=U/q9J++6ISYB2SRvvd0nm3qsA7N4Us8r1l8oufkump0=;
	b=ImidQgM+/TOHatJko2XiXIgBdMw+DNl1diiLFpoGldTQclvxjUf2a7vhMHUZPtdusAU6
	 5BMlMda2g6lsosCy0b+cXLXTVmu6p2g5MsLsDH0UvolQ/Jme5aoCRyKDgGvMyDuhB+5Xp
	 tbq04mzRisIpmBudrJq0KC2MOLKqcW8c2FbCtpcBHbGbJV/XtfsXmK0RXL2fKiswrlxTy
	 QZBNsf3zO+MaBxJ2uiLARUuU8Qvx1C7eC5TipHdfu7tA+Awjanp91uG/HimnEto2m/84D
	 LcjpjaK8VFcaT5TvuBtz2x1s14I9nNqIu+1iFpbOJHG37MrVsmnvdrPO/LRKBzspP7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Aq0oim2Q;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE87B606A32D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE87B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Aq0oim2Q
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so490453b3a.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:57:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361071; x=1797965871;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U/q9J++6ISYB2SRvvd0nm3qsA7N4Us8r1l8oufkump0=;
        b=hVPta6ozbotsrVf31KfSnaH7nriYqDViSnc9eVo82M3Xz36YCh1KuSIavtogUHFuKI
         DeFaXQbifr0RXENA9CVVrUYbmPfnoTo2Rl8KqKEb+Gzau+JZtKTptidCT62ePeDl8U86
         /Ibeyz1h1nDsvoNe0QoNC7JRFpxXSMy/B8Il3s0nKL9MsrpfeXnEGUoLwKs15jn4P7c8
         xWrfLhjfuRqFIyNVdVA9hdBs9eaAMgl62apeceX7T1zuLZPzUkJIWCIwb0MkwlmEQ4Uj
         gmOmp75Drp5QzjBIa+KTuryWcGP602HiH/6HaJcmfirhN3tcG0Lm0QU9Rcl6DI2DdPR3
         9rWw==
X-Gm-Message-State: AB4q+uFjny9Q+AXd7inH069wRJVWF0O9NFuCWzSsnjgoQglyyrA5rMLQ
	DSRXWtru4P90LahCltCk3oPUCBNEsHpeQsDJ3/4+tTfJegQrruAPqNPd8Agql90JuzWrJpmjVmG
	3zFpYLk6TRGMpPK1F5gPJW8JOtt5Id3Be2Wqbv9hYbQ3xU207NVvA0cI567kitrDLwNG+xj0k8B
	U7vsGvUOQY/hf6oojuYFY0pvLDZMOyA25jQKxYt2vjX1DhiMOrdUXI/2s9CqdJFwDeOr7zSKOYO
	638ylW+1eX5gesx
X-Gm-Gg: AZFdTZcr6nOiZQ0FIMo3jBXasr1T9WUdN1MN1ORrnS1t2EE1w/+5uqsGTVVveOtfwgG
	yOQNHLRb41Rd2sqCbrxFA5OOYpOEK3iZujI8tiMjgN/2Ci2Sy/iHUGJtGOr1UKrlLyW1qPbwtpL
	ufNSOvewHzN4+SgnOdXTrXQOu7xPcBeRwYtLqK/CTKG30Bk+15FB/KeCb7lWWZ+qH5XfJvshw0A
	x6ktq7pbggMCQ8Jv2vlSkXw5+d7dYjf6qtImDkD/kNf1mYtx8zortxfARkTejG57o8icLF6NGNO
	Mrp3IvlMxr65MBc2ePcoMnEiZ4c3dAo5xWoM5kHtR8OzPicKd/cl14T5v5CojxBRto8LMMnwI8B
	8KOeTUPkjycW3hoxMMtSg/Qkg+Y/ha6DzsPt4u6OOwHtBMHAKUFIwbI/6hrERujEIig5hYyO7pB
	/QcxiY+x3uCB/BoujPxuwyZbErqddHIM/zfHvIf2vjGqvZn/SdlA4=
X-Received: by 2002:a17:90b:1350:b0:3b4:1a5f:8664 with SMTP id 98e67ed59e1d1-3b9461e34dcmr287890a91.65.1797361070430;
        Tue, 15 Dec 2026 10:57:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934bba028sm1109492a91.8.2026.12.15.10.57.49
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:57:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so1141008eec.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797361068; x=1797965868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U/q9J++6ISYB2SRvvd0nm3qsA7N4Us8r1l8oufkump0=;
        b=Aq0oim2QZ97wuUi6Y3AJHDXjmlRBo0GRH3yRcBDZHI79ytrUGLqZJ/5b+P3ACPsw2U
         4bg5i7+SXM5ax0QCvPIkdUeBXlSC+JKe3DjAr2AeLQOSWm8FK34JOWP4vUl2adyN4Y3q
         RbzEBjT/EbRaB+l0jYvUoEGM+X8KO+/9idu0I=
X-Received: by 2002:a05:7301:1f06:b0:386:b26b:d67a with SMTP id 5a478bee46e88-38a542fa25fmr308534eec.12.1797361068417;
        Tue, 15 Dec 2026 10:57:48 -0800 (PST)
X-Received: by 2002:a05:7301:1f06:b0:386:b26b:d67a with SMTP id 5a478bee46e88-38a542fa25fmr308482eec.12.1797361067632;
        Tue, 15 Dec 2026 10:57:47 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm5975826eec.28.2026.12.15.10.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:57:47 -0800 (PST)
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
Subject: [PATCH net-next v6 1/2] net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN
Date: Tue, 15 Dec 2026 10:57:42 -0800
Message-ID: <20261215185743.1166547-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215185743.1166547-1-florian.fainelli@broadcom.com>
References: <20261215185743.1166547-1-florian.fainelli@broadcom.com>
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

