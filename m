Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672812;
	b=Leybfg0p1oAXXVuMmH3tD5zq4y0EKUm/oMzFE3V8CzG9OMYJqz8Tew4zRmeRG5OUXkJx
	 JLGctJSIuj1cG167rlW1qZIvr9M9QlnVMe8Y+CQqr7vAj6zk3T2nNhITLAp1s1pUqhrSm
	 ANh1937P3l7xlZD2xv/GxR36jjJQZvukykg3HpClIxfHh2BrEkVGOfsDiXP4V2RV3LsK4
	 /khxXNMbnC/p9Hjgi0Ua59SI0vQPdBg4QIHGQiOIOnle52GiQ2FpIm1Dto+AMKeJQUyYp
	 DUnNFYAYBmGHCTFyVrxvl/WHFjShVX56sDkdjv/e17KuO3n2wWrfuEBvyX/Jul3BplQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672812;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=knYxrxYbUCdRf8clxWKSkrui2RFpFATxuX+GiyBJsz0=;
	b=wEu1/8bdDk+xISuecDbRqI1ileoyR771V08v+4lDW2CZQVNzEbizYD1+v5tvMTTp1oHa
	 50ajrZ5xBRESuCm3/GLS7FUGEB5IdGkAd4mSz/KT3vCV0sDxGcDTFwKeQHq2/k0dFvsuJ
	 zlWtLwS5g17kFhXzGiAA1NsifeNsSzaZkO5gZJ+gOu2PVDdKbY5c889oMyiHXzSrglHms
	 Yom047lK03NvCYWiWJrd1RRLz9SJJ3rTv8yBSt4RUs72d1oCPm88CoTypkUocua/kBF7/
	 esvfQGa3zbc/hz5Z+hmOJEMS2wvKyLaLixZdnci/flS6W207Nnz7B+r+/n3IYe2jy8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=M7ILpYOa;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4FD606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E4FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=M7ILpYOa
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2289186a91.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:46:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672812; x=1797277612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=knYxrxYbUCdRf8clxWKSkrui2RFpFATxuX+GiyBJsz0=;
        b=hoD/3/VQPDbHUZjgvrTN732Kpv+yhuZM1boTqvCktd/sbRGGHru96RoGc85BqyoLYe
         p/4j2FOD6EuDitHoeX29sEcI0ZVErylgbR9q2sq3m/roBTVgrVeVhOtYl88Xa2gx4pKf
         DSOO4e84selDng3VGG8klMJBbd2/AkE4HU4qqyF6cll64Ui27ccoxb6N3jcLlcRKG8Ox
         5Fw9I11qV1u90aA+vb+CiJ4ZibC60cky33ccrEpci1f5iiL+6T/2KILK/YH17m/nbAzH
         fwKFeCRCQ+LTrx3wkzAeqOKx5ui/aMKeY9l34FO0dKsuUL78o/Ubr8Jky3CL4Ff2y/Iy
         qb7A==
X-Gm-Message-State: AB4q+uGuPqVWbIr9AM8WVterAobzIdtohdUepV4neTDIzut0aXjWQBdR
	0r6D+AVvTJpi6KKCzxVyJuT0FjkOZKBi6qLcvdoAMWIfkBTNPyedEo0Me8uyAEJnQTG25pQ2TA6
	UiYmF8DMbwWMztgvcpIijkXpfmZuA9bCnO9OR4568RU54LkaXXEm0DCgp5UUC7josHNSA/U9Cti
	ehZUzOG2whOm2TQe6PBTOaEGoBqpHmXPJpdun/mo/TqewDxcdk2w/yK7IjQFxG5jjjYvXrRgOvh
	hHgkTyr6wWtcGxH
X-Gm-Gg: AZFdTZdyYd9Zp9vzQAM+ToJxny/brIg+VHT46ac46Rb3SvDscVxFzDv3NqhiheF5Bh2
	hArOQehJec7WOag+Lq5X4JqxJb6wJ2MdEZSGGRUihIuI8Aj0hhT7fAg6W61X6CjquPFiIhmAowj
	+WnAfaUaWjs7CzGE5oFvOS4DRoq4d8RaSpMZbXiIi3TLX+siGopI+Q68rUTRE/3B5jfnQdZhh2p
	y7epKrClCrdaDS8sqII4yeAtIKo9z3eA6qadCCKHkCmfnMxQ2tmVUwKDz3naEV9qeq3BXwwhimr
	w/7hvPeaKHX67A93koG37rXzVXEIAc7uQZa/JKq+9RMy6ZsOxGKcMFMJqF5YcWYV74ioX8VJieI
	0CYyc5JdKiMDq/O8fJts2Z3mNkXuWBSHWyNxkY87PEqBAuQWjnlYb9HT3YblM4184wke6rHWoIY
	PBy8aLYtrYpxSu2kvnk+bbBkIcCuKbTSKBB/uNcawu75E=
X-Received: by 2002:a17:90b:4ac5:b0:3ac:4e18:2390 with SMTP id 98e67ed59e1d1-3b5e05543cbmr11030576a91.7.1796672811776;
        Mon, 07 Dec 2026 11:46:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e1081f0sm159102a91.5.2026.12.07.11.46.51
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:46:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so7437629eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796672810; x=1797277610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=knYxrxYbUCdRf8clxWKSkrui2RFpFATxuX+GiyBJsz0=;
        b=M7ILpYOa8mi7m+TJQaNxyv+vrc+Gm7Jbm8gMaeFOeWFHmY52T0tEUf0W5jjsOtItaI
         PyD6947deYHh9VvC3SVxxdaDNyHH+GoGmNKHq+q3iSuthkfnVUtxEMaNYat6ImbntYLo
         gUtOGR5gh0+xZiBsBg7R8qh1RPJOoMHrp1NxQ=
X-Received: by 2002:a05:701b:4589:b0:1b5:9075:232d with SMTP id a92af1059eb24-1b5d7114b45mr10848229c88.29.1796672809725;
        Mon, 07 Dec 2026 11:46:49 -0800 (PST)
X-Received: by 2002:a05:701b:4589:b0:1b5:9075:232d with SMTP id a92af1059eb24-1b5d7114b45mr10848182c88.29.1796672809004;
        Mon, 07 Dec 2026 11:46:49 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm38046662c88.1.2026.12.07.11.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:46:48 -0800 (PST)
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
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Michael Walle <michael@walle.cc>
Subject: [PATCH net-next v3 1/5] net: phy: broadcom: Report failed ECD pairs as unspecified
Date: Mon,  7 Dec 2026 11:46:36 -0800
Message-ID: <20261207194640.1454021-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207194640.1454021-1-florian.fainelli@broadcom.com>
References: <20261207194640.1454021-1-florian.fainelli@broadcom.com>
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

The fault type nibble cannot be trusted in this case either, and may
even read as OK. Always read the length register, and when it holds
the failure marker, report an unspecified result and omit the
distance. The distance is only reported for OPEN and SHORT results.

Fixes: 11ecf8c55b91 ("net: phy: broadcom: add cable test support")
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Co-developed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/net/phy/bcm-phy-lib.c | 46 +++++++++++++++--------------------
 include/linux/brcmphy.h       |  1 +
 2 files changed, 21 insertions(+), 26 deletions(-)

diff --git a/drivers/net/phy/bcm-phy-lib.c b/drivers/net/phy/bcm-phy-lib.c
index b64beade8dd9..94b9ef6e7f53 100644
--- a/drivers/net/phy/bcm-phy-lib.c
+++ b/drivers/net/phy/bcm-phy-lib.c
@@ -722,21 +722,28 @@ static bool bcm_phy_distance_valid(int result)
 	return false;
 }
 
-static int bcm_phy_report_length(struct phy_device *phydev, int pair)
+static void bcm_phy_cable_test_report_pair(struct phy_device *phydev,
+					   u8 pair, int fault)
 {
-	int val;
+	int code = bcm_phy_cable_test_report_trans(fault);
+	int len;
 
-	val = __bcm_phy_read_exp(phydev,
+	len = __bcm_phy_read_exp(phydev,
 				 BCM54XX_EXP_ECD_PAIR_A_LENGTH_RESULTS + pair);
-	if (val < 0)
-		return val;
 
-	if (val == BCM54XX_ECD_LENGTH_RESULTS_INVALID)
-		return 0;
+	/* The failure marker takes precedence over the decoded fault type,
+	 * which cannot be trusted when the engine failed, even if it reads
+	 * as OK.
+	 */
+	if (len == BCM54XX_ECD_LENGTH_RESULTS_FAILED)
+		code = ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC;
 
-	ethnl_cable_test_fault_length(phydev, pair, val);
+	ethnl_cable_test_result(phydev, pair, code);
 
-	return 0;
+	if (code != ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC &&
+	    bcm_phy_distance_valid(fault) &&
+	    len >= 0 && len != BCM54XX_ECD_LENGTH_RESULTS_INVALID)
+		ethnl_cable_test_fault_length(phydev, pair, len);
 }
 
 static int _bcm_phy_cable_test_get_status(struct phy_device *phydev,
@@ -772,23 +779,10 @@ static int _bcm_phy_cable_test_get_status(struct phy_device *phydev,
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

