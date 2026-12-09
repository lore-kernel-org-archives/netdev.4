Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789375;
	b=pGxEAgidvUPPcexk3KyqLnUNbzhzv43GXNW5X5QeAitMPa+Qt89dX7yJGP5XTtDkQCzp
	 yutLX59yHQwLxYn/ChszFwQqWhaYKtxcn+A+kVV9UyBuGcYyGDcuOk86sKn+ClfZrkOgj
	 rI0naL3BCpbl7ieueq3DafDZaJRbZMbBifH0Qj+NtJz/2F1Oxw5ETSN5ZRK29p285v93F
	 ctQL7PUOox9TLnHsHF0fEdRtVbCs1aQ360KDpV9FOiA5v6aN6t0Smwarqs7Pyaa5OM11Q
	 9MmoGTB7X8z7PN7J4BBt0JIFx1hWfdPJZhWkTiPjrBmTHq+KMJVAyWrQgTHSEg0NdGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789375;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=4kx/9hWyxVh2Gt2iKOwLr1e0b2uOsqKR7cw7SZV9JAU=;
	b=Fb6nTMLCH/I6L1CzYH4qLWpIXqtOZ2dEmsOOTTQ7HTaYDNImsXDBU0ix8SU41eMlHKud
	 zCB1Qx9OFv2Kf60ceF7nty06IdZ7IUS17ca7OAL0+yx/rCcrqfwsZp79iWOcWLJR86fkZ
	 7rQXYVNSe7/xPKUxMnzO6qvS7l9cw86XKWr22Padc7sYnOZObcvCtXY3ApwNbWfQQ/zDf
	 QMYUv1KkPzLbrm1oVr2U5vodt6V7RXmbKUTSR9yWD13ypa4A6bsRaPkUXkilDedcPCkib
	 OB1QXt4dFcjR0dxG2Y4gcwdJpKWqbAxYl/HDZLcyekfcPr8VUmfk9z4Eh0y2FFdaAbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=H7i9hcuk;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE46606A33E;
	Wed,  9 Dec 2026 04:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE46606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=H7i9hcuk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789373;
	bh=N/HffusvRRHh+hMxb21GurxkKt4k9fpyA06IOdGugTg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=H7i9hcukk6dA7TrvtMPjPaMPkQ19WbUNGoyk/+1ud8lrQaAMBztMbGmFaa2Fj1im6
	 MI02grAK50Tfze4faM8hnCZR1UkqVYqmpUJ9rQ5Juh7mw9EHiXZO3yhEWxwuOfyTyG
	 9OnEoS1kjwW4pYRboZAIldbjOgnGmp1qj2YelxAAw/Re+2r7Slz5ny8uvJixYVpXb5
	 sskODNDTmY34Wqm8/ct8fLgpNP3tZuw17kUiqTbCt5THAOWttcIoDv3Ogzd4/sYuoY
	 XM0jo4cvOU9VZG9JBlIniFsEzcVf7GOI+XNC3uyq8SYWCDmvtD9ZfBn0wkZHFNwS81
	 QQGv6KA8GaK1Q==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 67C3B17E0883;
	Wed, 09 Dec 2026 05:09:33 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:22 +0200
Subject: [PATCH net-next 21/23] net: phy: as21xxx: Support reversed MDI
 pair routing on AS22xxx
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
Message-Id: <20261209-as21xxx-gen2-v1-21-f38c790f65bb@collabora.com>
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

The AS22xxx can swap the mapping of the MDI Transmit/Receive Data pairs,
so that a board can route them to the magnetics in the reverse order and
avoid crossing the traces.

The PHY cannot detect this, as it is decided by the board, and its
Auto-MDI/MDI-X support does not compensate for it: MDI-X exchanges
TRD[0] with TRD[1] (and TRD[2] with TRD[3]), whereas the reverse routing
exchanges TRD[0] with TRD[3] and TRD[1] with TRD[2].

Ask the firmware for the order described by the common DT property
enet-phy-pair-order.  The mapping is only applied when auto-negotiation
runs, but as the firmware leaves it disabled once loaded, the first
.config_aneg() call always enables and restarts it.  A device tree not
describing the order keeps whatever the firmware defaults to, while a
malformed or out-of-range value fails the PHY setup.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 52 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 7b098460c7ad..97e6cc86ecb5 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -120,6 +120,7 @@
 /* Sub command of IPC_CFG_PARAM_DIRECT_CU_AN */
 #define IPC_CU_AN_RESTART		0xa
 #define IPC_CU_AN_TOP_SPD		0xc
+#define IPC_CU_AN_TRD_SWAP		0xe
 
 /* Argument of IPC_CU_AN_TOP_SPD */
 #define IPC_CU_AN_TOP_SPD_10		BIT(1)
@@ -129,6 +130,10 @@
 #define IPC_CU_AN_TOP_SPD_5000		BIT(5)
 #define IPC_CU_AN_TOP_SPD_10000		BIT(6)
 
+/* Argument of IPC_CU_AN_TRD_SWAP */
+#define IPC_CU_AN_TRD_SWAP_KEEP		0x0
+#define IPC_CU_AN_TRD_SWAP_OVERRIDE	0x1
+
 /* Sub command of CMD_TEMP_MON */
 #define IPC_CMD_TEMP_MON_GET		0x4
 
@@ -1675,11 +1680,58 @@ static int as22xxx_dpc_fsm_start(struct phy_device *phydev, bool enable)
 				 sizeof(data), NULL);
 }
 
+static int as22xxx_set_trd_swap(struct phy_device *phydev, bool swapped)
+{
+	u16 data[5];
+
+	data[0] = IPC_CFG_PARAM_DIRECT;
+	data[1] = IPC_CFG_PARAM_DIRECT_CU_AN;
+	data[2] = IPC_CU_AN_TRD_SWAP;
+	data[3] = IPC_CU_AN_TRD_SWAP_OVERRIDE;
+	data[4] = swapped;
+
+	return aeon_ipc_send_msg(phydev, IPC_CMD_CFG_PARAM, data,
+				 sizeof(data), NULL);
+}
+
+static int as22xxx_config_pair_order(struct phy_device *phydev)
+{
+	struct device_node *np = phydev->mdio.dev.of_node;
+	u32 order;
+	int ret;
+
+	ret = of_property_read_u32(np, "enet-phy-pair-order", &order);
+
+	/* Keep the mapping the firmware defaults to when not described */
+	if (ret == -EINVAL)
+		return 0;
+
+	if (ret || order > 1) {
+		if (!ret)
+			ret = -EINVAL;
+
+		phydev_err(phydev, "Failed to get enet-phy-pair-order: %d\n", ret);
+		return ret;
+	}
+
+	/* The reverse order exchanges TRD[0]<->TRD[3] and TRD[1]<->TRD[2],
+	 * which Auto-MDI/MDI-X cannot produce. The firmware only applies the
+	 * mapping when autoneg runs. As it leaves autoneg disabled once loaded,
+	 * the first aeon_config_aneg() call always enables and restarts it, so
+	 * there is no need to do it here.
+	 */
+	return as22xxx_set_trd_swap(phydev, order);
+}
+
 static int as22xxx_post_fw_setup(struct phy_device *phydev)
 {
 	struct aeon_priv *priv = phydev->priv;
 	int ret;
 
+	ret = as22xxx_config_pair_order(phydev);
+	if (ret)
+		return ret;
+
 	/* The IPC gives no way to read the LED configuration back, so push a
 	 * known one to make sure the shadow copy matches the hardware.
 	 *

-- 
2.56.0

