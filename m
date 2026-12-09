Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789373;
	b=cH+LfowCdWthjFJ9ArH24lw6u/oGVwASv0M3ffH1d+qSNHTCOGbV99Obaeo22k8gYF2D
	 J0yLP6cP6fiFAJFRXBO4FPuWzUJwi7ndf6vfS1kxYfEOq+EFxv4woKTI0fW0EwOpakuls
	 81C7jf9mLCfwRMlk4XoLJXLny/03WQIGiP4QXGJkg6PAOxthpq461klox7Ltbg54ElFUR
	 w2CaguKDxN8ljg5mXEXoaYUx/VAR5WM6S5mFhaiSIqkuv9Lzr5LMedlQaIgOYoCJhA6Jb
	 c3tF3bWdnKOo4Py2r8jKM0AWGxxaOrhYb0zcJpgC09rcEEpFOOsd+3fKNVQf8CoHpPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789373;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=IMx+q2h0medM9HOvbm/goZF3irreriUFWPgaj8u0Z48=;
	b=xn93seIaXLOEAfNi2KeW4x5E9UmBscuHk5QCInl77omNyjQcmPf6NjCzp9rUlIEkxm+I
	 eAv+TMQnwG8NLQEJ16uh7z93N6ZCXidfml3wiUremGEjoBwQG2mTrPZql7tKmiExphp0o
	 s9o6IXlOTfwZ5Pzqe/XHkD3o/5PN9snbYeu+xrsyBUxqmE54oxuOYf0//tOUwkUBmf2rF
	 Og6rMC00ASe+s7r/kHYstXGSmvt2FA4LYhhmhGlB1bCXMDf2WjBfdm8dSaL0INzi52Cnx
	 WGCfMfuN7PBYtgedWHO/bbIwgeQBuawB6iXsKjw53ufCenGQcEVksaWSJNisaQRVYPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="M8V/O9+V";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B836606A336;
	Wed,  9 Dec 2026 04:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B836606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=M8V/O9+V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789371;
	bh=WzlxVwWllpokAdROtY1RV67bPIrnSqzDKvPhoRhO04M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=M8V/O9+VdS8CxHrUBOJxkpDLui/qGPvcM7UX92+pJCYiMRZ+OJBc/uhf0Ked8CRl7
	 izX7dIg/jkSLUftgqMzLLKnWNXY4LUnBig8O99htrkMZARpFTpwQttL8UPUuSp1si1
	 D+eB54nHsWDtZ3K0Lu67m3RNNniGEtfU/thSI6I3z5CFyqSO4eTQ9SH15txLQAVYMn
	 OPB386TnMgcJ0/3vQM0XkMClNtct9fRNBfjLQUwMvTSvDler3G2X/M6I3ll238k6VQ
	 7c1BJ/p84cNgph9nyzafMHYr0uMC4air8Nq4R01sbRUPZK2TyX3mOTW2yRb17ZqOkK
	 wP40TzxH21gMg==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1536417E0A07;
	Wed, 09 Dec 2026 05:09:31 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:19 +0200
Subject: [PATCH net-next 18/23] net: phy: as21xxx: Add Aeonsemi AS22xxx
 support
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
Message-Id: <20261209-as21xxx-gen2-v1-18-f38c790f65bb@collabora.com>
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

The AS22xxx is the next Aeonsemi 10G PHY generation.  It shares the
firmware loading sequence, the IPC transport and the link and status
readback with the AS21xxx.  However, it differs from the AS21xxx in a
few ways:

- Exposes the generic PHY ID 0x7500 0x94a1 instead of 0x7500 0x9410.
- Keeps exposing that ID once the firmware is running instead of
  switching to a model specific one.
- Supports 10BASE-T, but still without half duplex capabilities.
- Doesn't require the PTP clock to be enabled, but the DPC FSM has to be
  cycled for the DPC configuration to take effect.

Since there is no model entry to hand the PHY over to, add a
keeps_generic_phy_id field to the driver data so that the entry loading
the firmware also drives the PHY, and implement the AS22xxx specific
.post_fw_setup callback.

As the AS22xxx gives no indication of whether the firmware is already
running, the firmware is loaded again each time the PHY is matched, e.g.
on module reload or driver unbind/rebind.  Reloading the firmware on a
PHY that is already running has been verified to be harmless.

LED support via the IPC SET_LED command is added in a follow-up patch.
Until then, the LED callbacks return -EOPNOTSUPP on AS22xxx, as no LED
backend is provided.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/Kconfig   |  8 +++--
 drivers/net/phy/as21xxx.c | 90 +++++++++++++++++++++++++++++++++++++++++------
 2 files changed, 85 insertions(+), 13 deletions(-)

diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
index 4ca48b793f3c..29f67d42cdbe 100644
--- a/drivers/net/phy/Kconfig
+++ b/drivers/net/phy/Kconfig
@@ -79,16 +79,18 @@ config SFP
 comment "MII PHY device drivers"
 
 config AS21XXX_PHY
-	tristate "Aeonsemi AS21xxx PHYs"
+	tristate "Aeonsemi AS21xxx and AS22xxx PHYs"
 	help
-	  Currently supports the Aeonsemi AS21xxx PHY.
+	  Currently supports the Aeonsemi AS21xxx and AS22xxx PHYs.
 
 	  These are 10G C45 PHYs that all require a generic firmware.
 
 	  Supported PHYs are AS21011JB1, AS21011PB1, AS21010JB1, AS21010PB1,
 	  AS21511JB1, AS21511PB1, AS21510JB1, AS21510PB1, AS21210JB1 and
 	  AS21210PB1, which all register with the PHY ID 0x7500 0x9410
-	  before the firmware is loaded.
+	  before the firmware is loaded, and the AS22xxx family that registers
+	  with the PHY ID 0x7500 0x94a1 both before and after the firmware
+	  is loaded.
 
 config AIR_AN8801_PHY
 	tristate "Airoha AN8801 Gigabit PHY"
diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index ca91db4925ce..35b9a39c236f 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -111,6 +111,11 @@
 #define IPC_CFG_PARAM_DIRECT_SDS_RESTART_AN 0x10
 #define IPC_CFG_PARAM_DIRECT_TEMP_MON	0x11
 #define IPC_CFG_PARAM_DIRECT_WOL	0x12
+#define IPC_CFG_PARAM_DIRECT_DPC_FSM_START 0x14
+
+/* Argument of IPC_CFG_PARAM_DIRECT_DPC_FSM_START */
+#define IPC_DPC_FSM_START_DISABLE	0x0
+#define IPC_DPC_FSM_START_ENABLE	0x1
 
 /* Sub command of IPC_CFG_PARAM_DIRECT_CU_AN */
 #define IPC_CU_AN_RESTART		0xa
@@ -137,6 +142,9 @@
 #define AEON_IPC_DATA_NUM_REGISTERS	8
 #define AEON_IPC_DATA_MAX		(AEON_IPC_DATA_NUM_REGISTERS * sizeof(u16))
 
+/* Time for DPC FSM to settle after being stopped */
+#define AEON_DPC_FSM_DELAY_US		20000
+
 #define AEON_BOOT_ADDR			0x1000
 #define AEON_CPU_BOOT_ADDR		0x2000
 #define AEON_CPU_CTRL_FW_LOAD		(BIT(4) | BIT(2) | BIT(1) | BIT(0))
@@ -207,7 +215,12 @@ struct aeon_priv {
  *
  * @is_generic_phy_id: Set on the driver entry matching the generic PHY ID the
  *	device exposes before its firmware is loaded. Such an entry loads the
- *	firmware and never claims the PHY, the model specific entry does.
+ *	firmware and may or may not claim the PHY, see @keeps_generic_phy_id.
+ * @keeps_generic_phy_id: Set when the PHY keeps exposing the generic ID once
+ *	the firmware booted. Such a generation is driven by the very same
+ *	driver entry that loads the firmware, while a generation clearing this
+ *	switches to a model specific PHY ID and is handed over to the matching
+ *	model entry.
  * @override_modes: 10/100/1000BASE-T link modes advertised by the firmware,
  *	which cannot be reliably read from the hardware.
  * @num_override_modes: Number of entries in @override_modes.
@@ -217,6 +230,7 @@ struct aeon_priv {
  */
 struct aeon_phy_data {
 	bool is_generic_phy_id;
+	bool keeps_generic_phy_id;
 	const int *override_modes;
 	int num_override_modes;
 	const struct aeon_led_ops *led_ops;
@@ -1305,7 +1319,13 @@ static int aeon_match_phy_device(struct phy_device *phydev,
 	if (!data->is_generic_phy_id)
 		return 1;
 
-	/* Allocate temp priv and load the firmware */
+	/* Allocate temp priv and load the firmware.
+	 *
+	 * A generation keeping the generic PHY ID gives no indication of
+	 * whether the firmware is already running, so it is loaded again
+	 * every time the PHY is matched, e.g. on bus scan, module reload or
+	 * driver rebind. Reloading a running firmware is harmless.
+	 */
 	priv = kzalloc_obj(*priv);
 	if (!priv)
 		return -ENOMEM;
@@ -1328,16 +1348,19 @@ static int aeon_match_phy_device(struct phy_device *phydev,
 	mutex_destroy(&priv->ipc_lock);
 	kfree(priv);
 
-	/* Return can either be 0 or a negative error code.
-	 * Returning 0 here means THIS is NOT a suitable PHY.
+	if (ret)
+		return ret;
+
+	/* A generation that keeps exposing the generic PHY ID once the
+	 * firmware is running has no model specific entry to hand over to,
+	 * so claim the PHY with the entry that just loaded the firmware.
 	 *
-	 * For the specific case of the generic Aeonsemi PHY ID that
-	 * needs the firmware the be loaded first to have a correct PHY ID,
-	 * this is OK as a matching PHY ID will be found right after.
-	 * This relies on the driver probe order where the first PHY driver
-	 * probed is the generic one.
+	 * Otherwise report that THIS is NOT a suitable PHY. This is OK as the
+	 * PHY now exposes its model specific PHY ID, so a matching PHY ID will
+	 * be found right after. This relies on the driver probe order where
+	 * the first PHY driver probed is the generic one.
 	 */
-	return ret;
+	return data->keeps_generic_phy_id;
 }
 
 static const int as21xxx_override_modes[] = {
@@ -1466,6 +1489,52 @@ static const struct aeon_phy_data as21xxx_model_data = {
 	.post_fw_setup = as21xxx_post_fw_setup,
 };
 
+static int as22xxx_dpc_fsm_start(struct phy_device *phydev, bool enable)
+{
+	u16 data[3];
+
+	data[0] = IPC_CFG_PARAM_DIRECT;
+	data[1] = IPC_CFG_PARAM_DIRECT_DPC_FSM_START;
+	data[2] = enable ? IPC_DPC_FSM_START_ENABLE : IPC_DPC_FSM_START_DISABLE;
+
+	return aeon_ipc_send_msg(phydev, IPC_CMD_CFG_PARAM, data,
+				 sizeof(data), NULL);
+}
+
+static int as22xxx_post_fw_setup(struct phy_device *phydev)
+{
+	int ret;
+
+	ret = aeon_dpc_ra_enable(phydev);
+	if (ret)
+		return ret;
+
+	/* The DPC FSM has to be cycled for the DPC configuration above to be
+	 * taken into account.
+	 */
+	ret = as22xxx_dpc_fsm_start(phydev, false);
+	if (ret)
+		return ret;
+
+	usleep_range(AEON_DPC_FSM_DELAY_US, AEON_DPC_FSM_DELAY_US + 5000);
+
+	return as22xxx_dpc_fsm_start(phydev, true);
+}
+
+static const int as22xxx_override_modes[] = {
+	ETHTOOL_LINK_MODE_10baseT_Full_BIT,
+	ETHTOOL_LINK_MODE_100baseT_Full_BIT,
+	ETHTOOL_LINK_MODE_1000baseT_Full_BIT,
+};
+
+static const struct aeon_phy_data as22xxx_data = {
+	.is_generic_phy_id = true,
+	.keeps_generic_phy_id = true,
+	.override_modes = as22xxx_override_modes,
+	.num_override_modes = ARRAY_SIZE(as22xxx_override_modes),
+	.post_fw_setup = as22xxx_post_fw_setup,
+};
+
 /* AS21xxx Model Legend
  * AS21x1xxB1
  *     ^ ^^
@@ -1511,6 +1580,7 @@ static struct phy_driver aeon_drivers[] = {
 	AEON_PHY_DRIVER(0x75009472, AS21510PB1, &as21xxx_model_data),
 	AEON_PHY_DRIVER(0x75009482, AS21210JB1, &as21xxx_model_data),
 	AEON_PHY_DRIVER(0x75009492, AS21210PB1, &as21xxx_model_data),
+	AEON_PHY_DRIVER(0x750094a1, AS22xxx,    &as22xxx_data),
 };
 module_phy_driver(aeon_drivers);
 

-- 
2.56.0

