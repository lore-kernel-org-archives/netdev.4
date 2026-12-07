Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630466;
	b=IOJlyzxh0Tk4XImA0BID3A717kJDe9Dc0zpezy2sLKU6C6kJmJTpyP0qxWzTyc52hUKE
	 HkimtGEFd5TDI82p3Zo3wNOJKi/IYq/HjHAX+w1VfU74etF0iDBNfFeTMJ5otXSINGUiT
	 jMeVLY92YLtyllp5R7LzHtPERGzSqr7kqLVKlVqiHYF6lJFBGDNxltBC9qlzWLJr8q/3a
	 EQojuXVppunEG+GzleI9glTg30SZzOPCZoKdMG/0TQCrv6Eum+2Lpef4aOdDrFyUWyBYS
	 vfSTLc/73u29lVK5Q7O8CttrX2clPEcpSz/hqb0/b0zh7+KmxH21NDV/LbUOc2MKdiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bhJlRDHM+PdSR3rULkBq5sjmkbjE+2zSm9dqHqYDrHQ=;
	b=p1E4h5LjR4iQjrGefP13u9Tc0npcvNXqKsbu08OSEHJR7YHMQkm8uzAxwgOhzdeeoiaO
	 OZfYOBXb2g8izwevmfOKz4Vv33sEnE7U0xWJN7aQwBgRqdmVWZa6W8f3J4HN79Ue7JrOO
	 0LijUz6lU3BAyIYeE3VeXJx0AhYVfwtwhC34BLA1jdrCVqjKhNa9KDMdXKt0jgKCVKK4G
	 33doqgDA5L2jhZ5ercOlVsMY4ST2eTr2W9o1TGiD2C+api0zbYIPVIM2NO8nflaskJntq
	 BbxbY8GCxY7SmQ9vFwXPAmJqN6bjKhzaCGAwymYVP47ZA0wa5rPxh+nOo++tEKf4+SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrHTmslG;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4B4606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4B4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrHTmslG
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso1384224a91.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 00:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630465; x=1797235265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bhJlRDHM+PdSR3rULkBq5sjmkbjE+2zSm9dqHqYDrHQ=;
        b=xrHTmslGe2ifOdN5ymC18RgJBVfQN9I6ZLRINfp/40a3rc/pvEYncFLRkw6pAO3Odj
         3ASZXN+7OaJmRMdw1QpjZXbnbQcoUF5C6VnSZK2YY9mXEPrDFsiCUK4hZjIQdqPs31F9
         u7HBjAQTExkU/ylcg1KWerCktDVWDm2JrvwVwdZWqd1cNZZbQnIsmoqfHmmJ72GGfCsy
         rAbmDa8TvY+xcdmFUxtPP6FLRVoJ72nC0wBpgMurhzMD/fXdQ62r9Njs4ePsVrkuQgQQ
         q6/nURrrneQFvZQ18Yx2sHWlf0Mb8G7PPxl2MvAmUr0GOY0CDrvryJStiYungh4fRU3b
         PeIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630465; x=1797235265;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bhJlRDHM+PdSR3rULkBq5sjmkbjE+2zSm9dqHqYDrHQ=;
        b=w26BbFoMYk7oF2D/WNe0mAjdVa9XGnglDvU/xERVNrOrWbvp/g8JTILOTK5x48MUEp
         u8M5c0T+OMwihswWoEp1eVkWWpsrMAWaw8RzrzxAenHGur/nvRNl83GRY3ipzFQK34lA
         4gziGWMoKUi59IctSpGhy7juQFWx5JvxB5Upb4LKxRWD5Pvf10i2pnXcM/DBF3IP8Btb
         /wYSloyB+jgTRPuT4SaEmitpeDj4v6dPYfaCZ8bffcSwbeJsk5eAThi49ZztkzmfL3P3
         sP9k/mGhqLlMwKqOvI1o11nBIbuEP8Im1Bzao4/tZD8OQx1VbAuudJzjyIkBL6QvTHaa
         KDWw==
X-Gm-Message-State: AB4q+uHfdx8BNkcBPBDxn8wlVokUJous6qOWTwoRfE1JjaI8XYV5CPBM
	XMCXhokjvSXh3xl65Pdceh4IBo7vT5SR2sgs/odFvy09oUWcNADJ9XQI
X-Gm-Gg: AZFdTZeOWVNURylJtByY3tWlLwjL+c0ncry1BG6TPK0PGoBV3ldzU7yGz/UMBpl2icq
	U+SlFCac0YI3arsUE5FjYaLS9wbtQPKDAgytDz8+pfmt3iVlAT2cUXNpdR6RNmqX5aZHmLoWzb4
	8LInCytKpR0u1N4A/Ky8REcWtBeQrT7TxZ79VPQgrCBog8kHRIj17IromkLV2v2ujpu4dI1JzXp
	pAQACkVo9D79V1suILNXtJzAhF63/PmLulD8732KuGc3+TCq6sqHi2Fa7mv/AGXgZt9ySM7/TlS
	FKfH5R/XTOVFzytzN7GSMdeij2CXcbm263/W7v2SbbBAbu275VZ/rqr5O+LWa7b7vEVBOaLNWSr
	rAcZWUEsKlWEnAb01Zmk72G+xOBxOkriyzeEuIe9qO+8hJo5YFe+mii4b7HIhtP0DUnvSfIx3fF
	jajxNOBRKB00v2pYevXFn0ZFW8BoLPbA8nIw9oPn8YYTTLPI3bHs4CN4Jbe8OqJJPEazdX/C2Uz
	LTdpPcFcY5+7Wvnrlu6qjIqm458Xp3QaBc0CqskX4fNZVEnYW5dJhuzD1YpqHD66B4SeXRMDist
	G2ggDY/G5iFW0I6uQD1tL1HB5M37
X-Received: by 2002:a17:90b:390a:b0:3b4:1bf1:9894 with SMTP id 98e67ed59e1d1-3b5e0639662mr8618229a91.33.1796630464744;
        Mon, 07 Dec 2026 00:01:04 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8dfb3cc7b48sm3101584b3a.46.2026.12.07.00.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:01:04 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [PATCH net-next] net: stmmac: enable the XGMAC CSR parity checker
Date: Mon,  7 Dec 2026 16:00:58 +0800
Message-Id: <20261207080058.1529334-1-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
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

DWC_xgmac protects the safety-relevant control registers with parity:
parity is generated for each write to the protected CSRs and validated
on application reads and on a periodic safety read.  A mismatch is
reported through the CPI bit of MAC_DPP_FSM_Interrupt_Status, which
the driver already logs when it handles MAC safety interrupts.

The feature is selected by DWCXG_ASP_ALL, so it is present in every
ASP configuration that reaches this point (0x1/0x2/0x3); the EASP-only
configuration (ASP 0x4) has already returned above.

Enable the checker by setting CPEN of MAC_SCSR_Control.

Tested on XGMAC 3.10 and 3.40 cores.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h      | 2 ++
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c | 7 ++++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index 1fd501728b18..db6616222857 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -174,6 +174,8 @@
 #define XGMAC_TMOUTEN			BIT(0)
 #define XGMAC_MAC_FSM_ACT_TIMER_TMR		GENMASK(9, 0)
 #define XGMAC_MAC_FSM_ACT_TIMER_NTMRMD		GENMASK(19, 16)
+#define XGMAC_MAC_SCSR_CONTROL		0x00000164
+#define XGMAC_CPEN			BIT(0)
 #define XGMAC_MDIO_ADDR			0x00000200
 #define XGMAC_MDIO_DATA			0x00000204
 #define XGMAC_MDIO_C22P			0x00000220
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d5bcbd6dfadf..3aa61e37a9f2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -889,7 +889,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 		writel(value, ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
 	}
 
-	/* 5. Enable Data Path Parity Protection */
+	/* 5. Enable CSR Parity Protection */
+	value = readl(ioaddr + XGMAC_MAC_SCSR_CONTROL);
+	value |= XGMAC_CPEN; /* CSR Parity Feature */
+	writel(value, ioaddr + XGMAC_MAC_SCSR_CONTROL);
+
+	/* 6. Enable Data Path Parity Protection */
 	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
 	/* already enabled by default, explicit enable it again */
 	value &= ~XGMAC_DPP_DISABLE;
-- 
2.34.1

