Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789376;
	b=atTWV8hJR868ce7sPzN6aB1kah3G+nBV/9n+NO/xVk4ryWJEqRVZfV8cBV5Gs/lEdh9s
	 jYgENN2HRtMY2c4oNK7WIy04sRdl7BpyqYOGhnGNVcJi5F1kvHyp4w+xmXfyf3WXXNTya
	 0mJgfAaGngfKJ9AbIiefOPKjzHg7T2qm35h8k6EMgchl34K55ZnUY9qnETfOLKb50jc1m
	 7IdRYmzAGNtU+sTV1D4ErW8YbEbHSJdc5FbVeWslaB55MKP+ldSnbPrkkqWxw7GhEF2J2
	 1RxVu338/YHVZ0V2WtNtyMtQ5u5Ygjhb9g9KnsYpUyFxmavHEoj1jvp7g5qo1LvyINg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789376;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=LUcK4glsAtgD3lwQb/YIrjm34QXzCdqzg27gorGzlso=;
	b=xnIgETuY8WrgI66cCu22HLry6HByQE0BK65uS+CRVzWgQD2CK92yrJj0wif92kXf1eT6
	 7Mn/6sedlM4X9ybqS+IgXahpklv49cT5AJ72g55OxNmgAo0NuJFZ6TgwHD6I5FO5ThiPX
	 pHO2b5PbfAraz2NiD1WrAVQutASJARMLBbhXbZ6lTeQdOMpjxjU/mhwRbMAXWhLr/AtYV
	 SW2/vN4+cnXydzyD6cw2CwZhcQzAmYOf93Ljktm5OTdFzv5xc9LnxPYbXKBC0rnr1oGqL
	 uTnkfMy671oqzZChKYOTcwhmPyIsQoTwDLwt/p9aUjWpoaFFhLUk55r22WE0r7eLikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=E3LbgX3v;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CA7606A338;
	Wed,  9 Dec 2026 04:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6CA7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=E3LbgX3v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789374;
	bh=i1ZNUqDkXxL/J2298pogVbq+TN7oa1SgO79yQuuY5MU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=E3LbgX3v3yyDclY5jimQjw7ew1HPOP/+7jyJaCM3Mqu+lXSCoIcbVDnsetS3VPF6r
	 t6Ar2PmR5nGTnbr3a5lQ+izkNAxZaS1ArOFQR9yMADqoht3KmtwvFvIO/JfSiIVOlJ
	 PZRLOVAXJSZtmS2gJet3xy6+mcbyTYHmD66SUUOgAImSeykzAyzUAYc92YGqAoCApG
	 1NfdI+mE/F43aV9yfoLhoDl84bLcIo9ntQixMru506aZ55hNJa7P2IC8ELd4N158oa
	 ls0Q58pQfgB3qKGA15aT2oq+jxFrqpL5/yMj9kxHS8R3G+Msfh6WciE2lVfkZ6QRU4
	 p2WsPSPkwaGJA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3571A17E0FC9;
	Wed, 09 Dec 2026 05:09:34 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:23 +0200
Subject: [PATCH RFC net-next 22/23] net: phy: Add PHY_DETACH_NO_HW_RESET
 flag
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-as21xxx-gen2-v1-22-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
In-Reply-To: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@collabora.com, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Asserting the GPIO reset line on some PHYs wipes out previously loaded
firmware.  Since phy_detach() unconditionally asserts this reset, it may
erase the firmware on detach even when that's not desired.

Introduce a new flag PHY_DETACH_NO_HW_RESET to let such PHYs skip the
GPIO reset in phy_detach(), while still resetting normally on removal or
probe failure.

Co-developed-by: Christian Marangi <ansuelsmth@gmail.com>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/phy_device.c | 8 ++++++--
 include/linux/phy.h          | 1 +
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 60440b62e6c7..dbbb64dbbedf 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -1885,8 +1885,12 @@ static void phy_detach_internal(struct phy_device *phydev, bool notify_bus)
 		phydev->is_genphy_driven = 0;
 	}
 
-	/* Assert the reset signal */
-	phy_device_reset(phydev, 1);
+	/* Assert the reset signal, unless PHY_DETACH_NO_HW_RESET is active in
+	 * the normal (non-error) detach path, i.e. where notify_bus is enabled.
+	 */
+	if (!notify_bus || !phydev->drv ||
+	    !(phydev->drv->flags & PHY_DETACH_NO_HW_RESET))
+		phy_device_reset(phydev, 1);
 
 	/*
 	 * The phydev might go away on the put_device() below, so avoid
diff --git a/include/linux/phy.h b/include/linux/phy.h
index 1e68f7db8e90..783c93c1025a 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -65,6 +65,7 @@ extern const int phy_basic_ports_array[3];
 #define PHY_POLL_CABLE_TEST	0x00000004
 #define PHY_ALWAYS_CALL_SUSPEND	0x00000008
 #define PHY_BROKEN_FORCED	0x00000010
+#define PHY_DETACH_NO_HW_RESET	0x00000020
 #define MDIO_DEVICE_IS_PHY	0x80000000
 
 /**

-- 
2.56.0

