Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292671;
	b=FFzS4MFu+wr1Yh+Z6qLKnViqzeWeTwC1wt5B05dzjWtA7SE2vdCNkk+qD6R7VFIX33CB
	 0tpb1TmWp1k7WOkTf1Xxp98mYdSZYX8YmG2QJ7bN+ElLKwFXyJzlRUeLrlkv5qBNGh+VG
	 +M/1ogMPB6nhfFL/22RaTkoc1Qhcevf0RXWDdA8RWyV8T6cFwM5flyPxv9H0JB1viQ/0P
	 VfTWiF3cr8iHXAdBmiI5mImz8CBDavR8B7Qa5g5AtCznFuZz3VAtVVzwqBRwYlehObvoj
	 FVBH+QYyNsExXyZIOMMnC4gC38UyqthFyy0ZaoBaMDQrtK+ArMejJRsFQImC0G33KAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292671;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=oVDTxZDDT8HLLP4gva4aflDkwGHeTZgd5T3Qeq5+E94=;
	b=AxPz7OauNwdmJDDYIlAzbjwaWssBSx7nO42YuO3EOtF4NhoFCxO7fSy0Kabtcrl3We4O
	 hSYJWaVJq7Dn+evc0ADp2Um99JgCdlPRXnzr4alT29gbOMjALJMGZ/YOHVSSR/YAwV4t6
	 Z5qluneegDZyB21SOnf6M1XQ9GXtwlJYlPNmiG160MLgUdFIqUlFM3GENqgbRoliABoIh
	 vS53NZcrEa6JKvmBKQIG9RfzAZfDBHbclWksfg0l1nrxoPriBTTA8W2lhjtIAXh7VTtZV
	 k8DQGAXrtrcIo509qAtXkltb9HmaYNgf1Hc4WRULuFal4cAEeva66BiopCJbqQRj7NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FWOYPhkf;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD72606A324
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD72606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FWOYPhkf
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-389abda70cbso190169eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292670; x=1797897470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVDTxZDDT8HLLP4gva4aflDkwGHeTZgd5T3Qeq5+E94=;
        b=WPjRW5CNG/Y0s2ygXXJEmy78hFVDPrzCUM/PuBpfX92gl8vULgNcKTyvYc7yx33Ot7
         dRXDxTBdKK3ookQEHTJkJ/o8QkcC7K8ULhuHSwS6wgux2HZ9m11Ged2vK2RuUS0zw5yO
         hVK6rscC4POkesGB6iYypcCvsZBGdqCb4UMYjaOFOjCfT4WVEp4sUO8p9fSg0F57+Qrs
         /XuC7cGXaZIFIQICiJH4NFewavQHn785exUlmIae1MUjJPuT5zKH4L//iu/aQ6acpvLa
         6BVd7HpqPHbFKBvP8yx8SY9kO7mbG7urOHEimjvJW4EWMp9eRIQ5yid19cdxaBwSUYxi
         5ekw==
X-Gm-Message-State: AB4q+uFZMwCyeMor7723tXamjzrjctvqUJ9lrGbxh0qxrTNrQr6o4LMP
	rCXJFgw9zk8uD3SlhBT6qVxkil5+vRWq1exOVKjFG/maZeEy8nlub+iKyFx5WKYdP9Z9tou3ixP
	XdSeEjqP6v1uLAFztQrrEYCtD5Pp0owCi0Yod8rcM4HMbM5wrtFQIwPXGBSHYoE5GEGjSg+AxBi
	ndxq+1mTYv9eFecVb2szrdBmMjnpwTHlqdoYmOhZPaH3BWul1Y/cubNvwmny0R/N4XC6cqdBsNq
	/YhA1LigoGgz04S
X-Gm-Gg: AZFdTZeWGSnXd4nMu92Pa1I9Xrx8VB/i8ckxoMBckW/Rkr2dt2xnkcjni16gV5qOPbi
	sI7n8sYl8M/NDsX3NxYF5kN9Sk3kFg1ogS3pWKt9Jm0/gdUgQ+4YFT0L08FlQvdGSnOXbvJwGgR
	2pVO5dJaHPl7KXXDJcO6+DNhUOhJQdhMI9bLF+x6wQm/A6FfAbjRBWdBQ3e21wf69jpC7zIwXZB
	UFqbgW8w9JgdCFjfrogaFH/YsvdBCxnxoWx1qQzObI/pwBLxwj51OIJmJx1Tg7mnKnGBvcI/pe8
	SDlyvIfc6sQLXXIv/lAkIDNXKVSlvUg/ODVTCrx3cZiwP9lGRVGiFadF7v6AUU+7DglY+q537rp
	J+3vnFrR0AI809BvLTc5+o5IIMUd5Ljz6BwkPUYhvZMwrxTO7xSi2YEDecSpzstgBSR7tUdlBxI
	wrJoAnRAn8Jo1Xsn7u3NZisV64rhC5nIG6k3O4JA==
X-Received: by 2002:a05:7301:608:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38a40ab5611mr375235eec.17.1797292670295;
        Mon, 14 Dec 2026 15:57:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a41970a02sm16727eec.19.2026.12.14.15.57.49
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:57:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so109700eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797292668; x=1797897468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oVDTxZDDT8HLLP4gva4aflDkwGHeTZgd5T3Qeq5+E94=;
        b=FWOYPhkfOR6hH6nE/51DYi7BJVqbb/rYyVWcMXgc3SksZefS6bg+lpplwwK3iLKupX
         hJvJA0+RfbIfcmL8NAKUWvQa5pJvjJxI8JHir9x4yYPF9VvjjCwD8smv8NnE4dkcXziB
         4W1rUYvQzIBm/o6sf1aoRlIGNoFkGlxruXTp4=
X-Received: by 2002:a05:7300:a90d:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38a40781df8mr344443eec.5.1797292668017;
        Mon, 14 Dec 2026 15:57:48 -0800 (PST)
X-Received: by 2002:a05:7300:a90d:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38a40781df8mr344392eec.5.1797292667153;
        Mon, 14 Dec 2026 15:57:47 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm365332eec.12.2026.12.14.15.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:57:46 -0800 (PST)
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
Subject: [PATCH net-next v4 1/7] net: phy: broadcom: Report failed ECD pairs as unspecified
Date: Mon, 14 Dec 2026 15:56:36 -0800
Message-ID: <20261214235642.3644989-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
References: <20261214235642.3644989-1-florian.fainelli@broadcom.com>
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

