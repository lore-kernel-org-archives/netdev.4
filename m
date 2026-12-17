Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528949;
	b=aC2I65zqrVwDtpcUrYCRsAD/Exu1YmTXrHCuQ2m9XmHdT9yABrEqd78nfBCSWJhewLzK
	 wHDXcYrBeDcWGBwZfBTH2AoxjCkyry+a2xBwEwqGcVQ5YC7CS452ZS11kzhX+H+GkzJOx
	 vj3K1NgK8pAK9nTcezGBEoR+UnUJ1cNX69sEIGnuZh0C9AiN1JgDTqggZpmDWypVl3qzx
	 /phN7Sst/PuPOxBxWRKnI9lnOV31VnS2Hyh8zNRwuFkCw8/M8pWSb5VUanYTtxcSNkDAL
	 hyMdHyg5TAkOr+XRBp9o0s877gckFeqc97wRPik79Om8egcnO5AMf2uETTnetMaQ9zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528949;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=oVDTxZDDT8HLLP4gva4aflDkwGHeTZgd5T3Qeq5+E94=;
	b=UUcGayfYr8hSDuogB7aBq12jyF7Y4Fty2WLjp8yU4gG/xeZsCl3tCK7y3t0RHE2ysKPO
	 2NNJPHyYNKykTTjzCw0BF1Ycgj/xqUZ+aIndCevgmCPN/Oqr9SvYwMxPylpO/Zib/rB5b
	 Ymq7sq6SAfpYliK2Oql3r6IbjVUl9osWmpQ7enMx7UyhvO3Me1b/BIgMF0wiByRjF/jVL
	 NOEsIJK2vA7JJnZ7Pz20PWM+CRzERBf8VGcYQpZjLs9WXGVXyDfxP0Czq+9YtqXOeqZkT
	 VkMLMPFTC6wGVjPrfUuX6sFxA6auO8jeb1zNyihnp+0IymvXoNP0LyHNgvixBmg4Obg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="cOxK+z/e";
	arc=none smtp.remote-ip=74.125.224.100
Received: from mail-yx1-f100.google.com (mail-yx1-f100.google.com [74.125.224.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69684606A32C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69684606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cOxK+z/e
Received: by mail-yx1-f100.google.com with SMTP id 956f58d0204a3-68025ff7ea2so813558d50.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528948; x=1798133748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVDTxZDDT8HLLP4gva4aflDkwGHeTZgd5T3Qeq5+E94=;
        b=BV67v8YVyMl/MpBNZm5nB/0HyduUWc4Mb1M7csaWKMRLF1T4A12beZ1Y2REQqXrewx
         rW3wX22xokmlD2XU58v2hbDuUr32UkLd/CnUmEomzlKWH9tgMtgfIotpZ4gBFozsDit2
         B7dzgEoR4Y5fYekw6Jr78BSUFUrw+LJaHEHBcZT6NL7BnJV+sfLO4uKKx1gYwwIyu0zc
         ttctUhzCTiTjPj3CkucrZmsg2ER5Og/G0feZ/D1oHFr8NUQAGqyg5YFrLMl4sQrdFolX
         2CmiD3a7jApBmaYeqFFVgRyzA2JxQGy+NxMFCsdfqXEk4kYSqvIMO/yKqPQrMDkzLWW9
         CO/w==
X-Gm-Message-State: AB4q+uENY0EfeagTl67PmW6tfxtuFrascUziwthyaj0mchB6QIfNHhyD
	enHEvLTrF/ajkTvNjimZ6wPaOKeBZwKmMSS0aVU0fF9ef6RKfNDYikmqHot7pYmEibPF7Bwbn5c
	NFF5SWxaTzrhLnTKCxzMZR7VhUvQYvOxyJNvN2KRLYoaCxzjKko2YIpFuNo99eWss+pNhR9kJhp
	tMMxRc0IGc02FRb3OfYEmIYL6l47vbvJNid6tvAEC5tZP7RBrHIcPLAamgwPakMYj5qf5tCCiFE
	TySmw6ivpEdhfo4
X-Gm-Gg: AZFdTZd53mc9lxCpfnxqmW8pL2n527+qrsBz1+GTj94cO3zd2TH9y9A4YHgLAAev3pf
	giVDNhnefgjeJ1V7zIdxoybZ9zQrfrszrsv9PjvK88zo/0Zm97v3mXDGXMQy9ZhMbqQBCpDC9GB
	AJH42zjuNUeUNZaqVigFqHfWDOS5JCkZaKk8Nmnppy4I77Qg5VoWqrdYtAjr6EH19+zPkKqPHo0
	uzhXFy1OKddRC4HX56nwXjjhaIjDD79gPhr/1tDCrs4XwVLitZlIpg3tIe/ibfrZTlLWG6kjhUR
	TlQ8hmhqeEAL6nFU+NHg8EcaJoD1hDR2g8Oh/s5rmKuTqZh4noVpHZTM/Tw3nWZGvOwtFSELgX7
	zn9v60gfnJK7f0PgKVC2HLqrW8d/dXilSxxckcAC5rw1OVlCqHGLL5GG/la5yh/spWJw6pNAQlg
	t7H/mN5vi/bVwdS6tGtyZO6xoGzDdjRGeTeu7gNQ+utU4S4/Dx
X-Received: by 2002:a05:690e:12c3:b0:67d:be72:877b with SMTP id 956f58d0204a3-680bd5b5720mr754089d50.109.1797528948372;
        Thu, 17 Dec 2026 09:35:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-680c1f1b095sm44000d50.45.2026.12.17.09.35.48
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:35:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1167194eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797528947; x=1798133747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oVDTxZDDT8HLLP4gva4aflDkwGHeTZgd5T3Qeq5+E94=;
        b=cOxK+z/eFX/SUiauG2J794+BVCOaMA+Ed0m4MV/oVW1cGEyGzp++fuoseGYygPDp7k
         YAghtZ9+p7U2hstLjQakRL0ALFhzaDdPttWph0G+Z1B+swcKPvPTNRDvXNyt/46840kf
         Ba7VPx5c0s8XBFKQzpO7bj6/lcquA0zf5P9XY=
X-Received: by 2002:a05:7300:80c2:b0:386:cef4:1ffc with SMTP id 5a478bee46e88-38a725da9afmr3085409eec.12.1797528947126;
        Thu, 17 Dec 2026 09:35:47 -0800 (PST)
X-Received: by 2002:a05:7300:80c2:b0:386:cef4:1ffc with SMTP id 5a478bee46e88-38a725da9afmr3085334eec.12.1797528946328;
        Thu, 17 Dec 2026 09:35:46 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm23691810eec.24.2026.12.17.09.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:35:44 -0800 (PST)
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
	Michael Walle <michael@walle.cc>,
	Jonathan Lemon <jonathan.lemon@gmail.com>
Subject: [PATCH net-next v5 1/7] net: phy: broadcom: Report failed ECD pairs as unspecified
Date: Thu, 17 Dec 2026 09:35:19 -0800
Message-ID: <20261217173525.2300801-2-florian.fainelli@broadcom.com>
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
 drivers/net/phy/bcm-phy-lib.c | 61 +++++++++++++++++++++--------------
 include/linux/brcmphy.h       |  1 +
 2 files changed, 37 insertions(+), 25 deletions(-)

diff --git a/drivers/net/phy/bcm-phy-lib.c b/drivers/net/phy/bcm-phy-lib.c
index b64beade8dd9..28f7d4cb8591 100644
--- a/drivers/net/phy/bcm-phy-lib.c
+++ b/drivers/net/phy/bcm-phy-lib.c
@@ -722,19 +722,31 @@ static bool bcm_phy_distance_valid(int result)
 	return false;
 }
 
-static int bcm_phy_report_length(struct phy_device *phydev, int pair)
+static int bcm_phy_cable_test_report_pair(struct phy_device *phydev,
+					  u8 pair, int fault)
 {
-	int val;
+	int code = bcm_phy_cable_test_report_trans(fault);
+	int len;
 
-	val = __bcm_phy_read_exp(phydev,
+	len = __bcm_phy_read_exp(phydev,
 				 BCM54XX_EXP_ECD_PAIR_A_LENGTH_RESULTS + pair);
-	if (val < 0)
-		return val;
+	if (len < 0)
+		return len;
 
-	if (val == BCM54XX_ECD_LENGTH_RESULTS_INVALID)
-		return 0;
+	/* The ECD engine refreshes all four length registers on every run, so
+	 * a failure marker is never stale. It takes precedence over the decoded
+	 * fault type, which cannot be trusted when the engine failed, even if
+	 * it reads as OK.
+	 */
+	if (len == BCM54XX_ECD_LENGTH_RESULTS_FAILED)
+		code = ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC;
 
-	ethnl_cable_test_fault_length(phydev, pair, val);
+	ethnl_cable_test_result(phydev, pair, code);
+
+	if (code != ETHTOOL_A_CABLE_RESULT_CODE_UNSPEC &&
+	    bcm_phy_distance_valid(fault) &&
+	    len != BCM54XX_ECD_LENGTH_RESULTS_INVALID)
+		ethnl_cable_test_fault_length(phydev, pair, len);
 
 	return 0;
 }
@@ -772,23 +784,22 @@ static int _bcm_phy_cable_test_get_status(struct phy_device *phydev,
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
+	ret = bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_A,
+					     pair_a);
+	if (ret)
+		goto out;
+	ret = bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_B,
+					     pair_b);
+	if (ret)
+		goto out;
+	ret = bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_C,
+					     pair_c);
+	if (ret)
+		goto out;
+	ret = bcm_phy_cable_test_report_pair(phydev, ETHTOOL_A_CABLE_PAIR_D,
+					     pair_d);
+	if (ret)
+		goto out;
 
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

