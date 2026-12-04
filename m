Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427402;
	b=ps/L8UdqrzZtD5923AgfLGPNE12pls3R1MjO4TB1klDztPTn3g6+jeieeZgTsA25YjYx
	 2zCsOeRSVA9i/hbyl2WPzXqgM7Pq9kCmt8PKe27Xni9WBmL9bavsgPybh4AGxtXafWcXN
	 yUk7seLR+bVoQ0hqPrh7e3AY8VRHAN+hOGCSodT2InNdtNTvzt2Jy7O7D1Xs8nKsQtEi9
	 mWiVbAepYel/jyzovLDzH9aCCIVq3iZpTrtgV9JSFrNKADFfX4KHALTyUn8IOdmXfFRCd
	 01Qd/vEDe36qLXCRieRHb4mUOCF97Xhw2f2/XT8C1o56yQLVbZkAkhbCWmo030YUu2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427402;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=3WA1N4tEw3LOR7ZCge7SZLFxlijzHEvkZClsGfoKtws=;
	b=E9MwaviwD3fXPfhxFYQCGlphd8Rnu5fLC0891n8hVkROnm6nhm0SYaFoJ+yhURx0UVAF
	 MmAejK2zG8WHF6lfX3FfC4AxPr17hriNrCiAA2E4qlRTWFUggcFCNavFkq2dohJ+hP+y4
	 JQdp5Qv+pIaNKCB1Hvp4/sQDEx43dqn0RSirhitIilN9R/XOVrBXr2sPcbrUOGG8I3BTX
	 54FnvOqDY1lVaYqw7+oOQre0eAzWAi7rVH707Zu8RDtHaxxtfSKEvgaSo7crMMHsDlrev
	 xE2HSBPPGWKZcbb4/d/FHqhJEAgs/FsFxmYspphJEjwb40Bv2JaWb5EEX/TuITAPM3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hDArZagX;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B947A606A693
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 23:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B947A606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hDArZagX
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso640264a12.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:36:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427401; x=1797032201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WA1N4tEw3LOR7ZCge7SZLFxlijzHEvkZClsGfoKtws=;
        b=lErl/XexuUYEPPRGXYsme5RDqy9dx3JJoOzCNe+FbZAIr36jc+JaYAKBLIZ6RW00+p
         mad+FFCeeEQwg1BxGPPbquamyI8ZPRB7RQtyD0hmIQUDtyTn9VzZhtQzSOK0OY9c2seG
         EdgDHLX9/VzBwiQ+cPIDZTWX5lJWoK1OjUEfPzTRH0M5lEDdmQI6zLSvtC2iNyaVPMF+
         OdrsO6OAsLLOdfId/ioF+rPAySlrU+SirjEBmG/6jAX3KeXQy9XUMciBJGxew0Bcehy7
         tlslkH4umNfkbkdotQjJ7opq0TwJk3lV1SUolD7I5hbphGG5hfAHlCwflzhna2Xw9FNe
         GEvQ==
X-Gm-Message-State: AB4q+uHpaAdoHV2lGtQq1A61gX6wxof/84cXKgrFQWrY5IVDGGVz7L01
	eOH/7kggcL8Za2TCYHt3tIG94RBTDTyRDLODpBM0g5GmZ6Cw3h4T8TLUog+Uh5SrfLhJ6RrP+yi
	1DRGst14z5ky75/qjS9ENgdOA3996qxII7sIvXJ4MoCOs+uB0XvyRkFT59tU28G4y3rJdajOwEu
	rUNUYbv6D4oAnn+LKH6fw+J1I+9qhA26DJiXLux+mvzlolAgCpzqJmreC59ewDMhmtemJFRDZLv
	2BgoPnERAHqdt7F
X-Gm-Gg: AZFdTZc/A3vWzKttN7YvQNMohSyEhA7kgDUAW3RnxG2pkfkKyhMG7phaFVXuTiRZ3vz
	WsKkcUVfjcbjQTEmQwugWCsfTqxwasbdSh1Si5rFaLC+kCHW0CzdrSy+hYc2s8TQOtVhc0xcWe5
	j5oUDqa/zTHKaGs7El1dEBpyk6isJvzWXbkFxuKO89SKFtZiMh92X3FtL0ih/niAWD2ksyRozkb
	Zty5jhKC0FSBOPr/dI7UFrq+sUzkC7XNz2NPaqPHDKFdv8YvoQl7D8XlF805BJpFo60y6Z4KdY0
	LbKdpL+49u9Zh1IlAjuLfGBTxPtOPN4qw/vllGaVWfw6HBgKIbpgmwoYG1SY0lPMghrNrqPZqce
	pm3m/qPL8NrXeVgDzb3/e8D3Sa+7x3XaUPr18ENemJE4wfSWnapzqGzj/3DDpRWRLz9roG1dKWS
	tz8ZCYeNwN56DSpSXWN5/NeafAZgvhmBwMgghK5TlC
X-Received: by 2002:a17:90b:2882:b0:3b3:b417:607e with SMTP id 98e67ed59e1d1-3b5e06996a2mr2815243a91.44.1796427400882;
        Fri, 04 Dec 2026 15:36:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddc15634sm2376767a91.3.2026.12.04.15.36.40
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:36:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a75bc3ba8so225215585a.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796427400; x=1797032200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WA1N4tEw3LOR7ZCge7SZLFxlijzHEvkZClsGfoKtws=;
        b=hDArZagXLWsFf4VX0kSShWurwsf0kRbemzu7HdlR/VZKaLQ6lDKVeVlaJbty2aAj9H
         dp5lB/sT3JG6hePLZBfj2HXdq583BOsPQTJLiyYoemaNsIN/fDb5p0zPesI4a51PtuPT
         sL/XM1fL2EjesTuxXeQJxaeHzIeV7SK2km2Xs=
X-Received: by 2002:a05:620a:17a1:b0:93e:d364:c9fc with SMTP id af79cd13be357-94a8268dc98mr624318985a.5.1796427399746;
        Fri, 04 Dec 2026 15:36:39 -0800 (PST)
X-Received: by 2002:a05:620a:17a1:b0:93e:d364:c9fc with SMTP id af79cd13be357-94a8268dc98mr624316285a.5.1796427399266;
        Fri, 04 Dec 2026 15:36:39 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm341803785a.31.2026.12.04.15.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:36:38 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Nicolai Buchwitz <nb@tipi-net.de>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v2 1/4] net: phy: broadcom: Report failed ECD pairs as unspecified
Date: Fri,  4 Dec 2026 15:36:30 -0800
Message-ID: <20261204233633.3790143-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204233633.3790143-1-florian.fainelli@broadcom.com>
References: <20261204233633.3790143-1-florian.fainelli@broadcom.com>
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

From: Nicolai Buchwitz <nb@tipi-net.de>

The ECD engine can return the saturated value 0x47ae in a pair's
length register when the measurement fails. The shared result
handler currently reports it as a fault distance of 18350 cm.

The fault type is also invalid in this case. Check the length
before reporting the pair, report an unspecified result on
failure, and omit the distance.

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Co-developed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/bcm-phy-lib.c | 46 +++++++++++++++--------------------
 include/linux/brcmphy.h       |  1 +
 2 files changed, 20 insertions(+), 27 deletions(-)

diff --git a/drivers/net/phy/bcm-phy-lib.c b/drivers/net/phy/bcm-phy-lib.c
index b64beade8dd9..4911dc8210cd 100644
--- a/drivers/net/phy/bcm-phy-lib.c
+++ b/drivers/net/phy/bcm-phy-lib.c
@@ -722,21 +722,26 @@ static bool bcm_phy_distance_valid(int result)
 	return false;
 }
 
-static int bcm_phy_report_length(struct phy_device *phydev, int pair)
+static void bcm_phy_cable_test_report_pair(struct phy_device *phydev,
+					   u8 pair, int fault)
 {
-	int val;
+	int code = bcm_phy_cable_test_report_trans(fault);
+	int len = -ENODATA;
 
-	val = __bcm_phy_read_exp(phydev,
-				 BCM54XX_EXP_ECD_PAIR_A_LENGTH_RESULTS + pair);
-	if (val < 0)
-		return val;
+	if (bcm_phy_distance_valid(fault))
+		len = __bcm_phy_read_exp(phydev,
+					 BCM54XX_EXP_ECD_PAIR_A_LENGTH_RESULTS +
+					 pair);
 
-	if (val == BCM54XX_ECD_LENGTH_RESULTS_INVALID)
-		return 0;
+	/* The fault type is not valid either when the engine failed */
+	if (len == BCM54XX_ECD_LENGTH_RESULTS_FAILED)
+		code = ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC;
 
-	ethnl_cable_test_fault_length(phydev, pair, val);
+	ethnl_cable_test_result(phydev, pair, code);
 
-	return 0;
+	if (len >= 0 && len != BCM54XX_ECD_LENGTH_RESULTS_INVALID &&
+	    len != BCM54XX_ECD_LENGTH_RESULTS_FAILED)
+		ethnl_cable_test_fault_length(phydev, pair, len);
 }
 
 static int _bcm_phy_cable_test_get_status(struct phy_device *phydev,
@@ -772,23 +777,10 @@ static int _bcm_phy_cable_test_get_status(struct phy_device *phydev,
 	pair_c = FIELD_GET(BCM54XX_ECD_FAULT_TYPE_PAIR_C_MASK, ret);
 	pair_d = FIELD_GET(BCM54XX_ECD_FAULT_TYPE_PAIR_D_MASK, ret);
 
-	ethnl_cable_test_result(phydev, ETHTOOL_A_CABLE_PAIR_A,
-				bcm_phy_cable_test_report_trans(pair_a));
-	ethnl_cable_test_result(phydev, ETHTOOL_A_CABLE_PAIR_B,
-				bcm_phy_cable_test_report_trans(pair_b));
-	ethnl_cable_test_result(phydev, ETHTOOL_A_CABLE_PAIR_C,
-				bcm_phy_cable_test_report_trans(pair_c));
-	ethnl_cable_test_result(phydev, ETHTOOL_A_CABLE_PAIR_D,
-				bcm_phy_cable_test_report_trans(pair_d));
-
-	if (bcm_phy_distance_valid(pair_a))
-		bcm_phy_report_length(phydev, 0);
-	if (bcm_phy_distance_valid(pair_b))
-		bcm_phy_report_length(phydev, 1);
-	if (bcm_phy_distance_valid(pair_c))
-		bcm_phy_report_length(phydev, 2);
-	if (bcm_phy_distance_valid(pair_d))
-		bcm_phy_report_length(phydev, 3);
+	bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_A, pair_a);
+	bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_B, pair_b);
+	bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_C, pair_c);
+	bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_D, pair_d);
 
 	ret = 0;
 	*finished = true;
diff --git a/include/linux/brcmphy.h b/include/linux/brcmphy.h
index 174687c4c80a..e90b0f7fc7b8 100644
--- a/include/linux/brcmphy.h
+++ b/include/linux/brcmphy.h
@@ -527,5 +527,6 @@
 #define BCM54XX_RDB_ECD_PAIR_D_LENGTH_RESULTS	0x2a5
 #define BCM54XX_EXP_ECD_PAIR_D_LENGTH_RESULTS	(MII_BCM54XX_EXP_SEL_ER + 0xc5)
 #define BCM54XX_ECD_LENGTH_RESULTS_INVALID	0xffff
+#define BCM54XX_ECD_LENGTH_RESULTS_FAILED	0x47ae	/* saturated, ECD failure */
 
 #endif /* _LINUX_BRCMPHY_H */
-- 
2.56.1

