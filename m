Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992289;
	b=VJqn9LNdgD1f1Qcjs4PC5X7WF96fAKp/OET2b3yA9EWdaNnRazZTspWx2JA0UiU5Hybo
	 PF3VSMNTr8ZOK440WKtgW8dYetQ+3AUzxBfgGerIAlke+lz64od92ARtMF4pi27yKcG8V
	 o7tQlvHE9O9C+MbQlJbQcbnn1XorbpG9n0EIxM1uKZlyCLxhqi/3MB4ljSj+qhwH8gsCB
	 Mz9EZW6KGi2eovLVyKiqGBONE+XY+GdtZ/f2o82EopGa4QbH/KPeqfE7kIM1ZX0h2VSn2
	 fhpkermvRMeE2aKxAlCn8WwGKWdVQurLT6qmt0RjuLJ4VAyKLuu9Cow1v18J/nahZpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DoQXPbHpkD43yzsJNIkfPpHJVprj/ENzT0pGyirEdsI=;
	b=WE+VYcL9vF/Q8xlJMFfeTAg9KwBH1XlA4vzzuYyTHhLJCSAK/mxhiEVdZARd0q6qP4H0
	 BSiofSt9JueUUqxYkN5xJFa5PiGIeb2m5bq2qfQ3BjHa+wuKCzwsovPpjtjhMcC4qq0eq
	 WE5eJrUwE26QyrNdKkTLhY+P+OV32PToZPWsgrd+HDD0C4xpkZKbF6VFC+9l+//pCKXS8
	 qwZe0+Yo6SUkgCK7EDSS8kQA9y3FAq8kOEgPuCyZST3DZEvpBJSKby2ptG4s7hVBjN6+Q
	 K/+00E9Y+DKGb8qiMjztC8OeCU1ysDP5+eN+MtmptXjh6K6XHunHTL/Dcz4IV3r0qfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=59dOlkSA;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BAF606A331
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BAF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=59dOlkSA
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso408164f8f.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796992286; x=1797597086; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DoQXPbHpkD43yzsJNIkfPpHJVprj/ENzT0pGyirEdsI=;
        b=59dOlkSAwysUJ/+1JR2AC9hX3akQWegRLDrp9J5qnhjOzV22Kbcgm73RSUjHMbE5/k
         eNsanpmbi+sk5I+kx7ngKRPfvgzzoXI20H4AvQOSGF6ikvvw6Bbtz+PjDCnlIYOXkmXE
         VU7RcBljSdXXoG27nyhA3B6w8z/yHWEWETTDs9+LBEiY8ibUiU0Ama30Ns0EmPZxZfa0
         +X+ACdAAMqVji0mvFP2/18hJ9+IDgTsPf2Py6a4yn8equ+GL9Md22z169bnx4QIlzri5
         RakVyLSrt+/YGWfMkTIcHjS4d6ZJ2XFcYi/NM2yrEqMejjp1IJo2ouTQ0oaXAksE78G7
         PLpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992286; x=1797597086;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DoQXPbHpkD43yzsJNIkfPpHJVprj/ENzT0pGyirEdsI=;
        b=PTUMVTHUHMvIYMsgqZOWQxjkUaoGtjLC5aW6RAmLaGFTvZ3JZQxDkZFiwu17CgnENw
         oZ3s7N0ynSNkyt07zj6TWB+x57DjCnE7VD0e08Bx5IBimcDKJ3DM2R9Ahf33LcAZH0uu
         b8uzQTVNt/Y76Qu4pQdIXbGTv2umJBBw5bUTAn+heAJAAVBTYnft4LDnZgddeNBfDh0i
         Wl5leJo/8LS8vV5B6x2aCzHlMR/Ui1jetwNNXD5kdFK3D+S279kTP5PmpszHl8YFqgvS
         V2e3li/rA30FavJE/4uXpPiIRvlH5WE50SISthxXsZHdVkvzETs9WWTrSs+yhoqiXFXG
         Kjkw==
X-Forwarded-Encrypted: i=1; AL+hErFTXNyXcS5W6PJ26MTH/uWGE2HzglUZGdn8PXYK33BMnzC+YnBMEBZ5ZTG1ctBKlfDSfDCjMmc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4QVZPxkPt/SGQkiFPhSASOnOdwzC3DzyqBRuoy3Iv9pWS6dTT
	HQiwcfO0btLDT2fnYsi8cp6hmhbSrI1sZr1h+O7gGgDZyS9cFp6hQWkvFyUlKe4AC1c=
X-Gm-Gg: AZFdTZdpFUw1uJoV/bxm3OtQokhhjpwE6E/7ZpLpVLDZ03KZN0Ecqm15BC1FN2oLKri
	pN7sIocdlvzAw/AQlriZjW37jxFn9qS7J5KIa9x5TnF0Ywby3d1ubLfqOJ9IIjXXmd/fDjBZGUH
	0fyFdOAD40RzSYoJ400qJPdK1U93vwkHwRevrWP1N86yT0WaFOI49GFefvNAllQ/YNn7l7yjMzf
	HM5hAZanMrjqJtc+3SC1Pkmqm6y4yTVnidUx7wgQDu08J8tZ+IFBgEAKIonzYFKvIJfytG7piMi
	J0OPGYqIxDW+cVPRm376IJxa1xOVMNqOf6KAcfyIf+R3Zhez0y+c8QaY8I+mKg8sTuiav8oIIGx
	uNCEFJFQuazBWjiURH9d5D6JrfjtxjK6uc4jTfLIY7EoPptfboIEmEPvUBSIwXmqBxhMTGU8gw/
	bw6Vm2PHBZGqwnoTXZJwRQdk4DxkKqJX/Yj4W2gouj0cXrS05kW70jc0knrv2W7/HJgOYtVPA2I
	+M0hMguGS1WKA37+77Od74xWj5FEZJbFKVWRAEwagPNHrhGuv7tBoUDFQvYnDccpsL0gQlRIpWw
	0tFQOdxI/VvBFQDIgq0yJ+ZgmnPKtRPHic8lU9uvQyhdU9ChVpmpgotyKBojFbOOP0DG2Ze3zYI
	EcesJ+YncPQiph3QGB9obDlC/Kd5vpA==
X-Received: by 2002:a5d:5888:0:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4e3409496e8mr4468173f8f.56.1796992286484;
        Fri, 11 Dec 2026 04:31:26 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430ba3eesm5099356f8f.59.2026.12.11.04.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:31:26 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 16:31:08 +0400
Subject: [PATCH net v3] net: stmmac: dwmac-rk: Stop the DMA on shutdown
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
Message-Id: <20261211-rk-dwmac-shutdown-v3-1-0e4fe3cf0bbe@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33Nyw7CIBAF0F8xrMXwqDR15X8YFxQGiw/aAKWap
 v8urTHRxLi8kzvnjiiAtxDQbjUiD8kG27oc+HqFVCPdCbDVOSNGmKCMVNhfsB5uUuHQ9FG3g8O
 8VpIUhCizpSj/dR6MvS/mATmI6Pg6hr4+g4qzNtcaG2LrH8tyokv5z0iimGIgohacVkJzszdX2
 3XgN++FxD4MSn4ZLBslZQoMl1Upim9jmqYnKf4Y5g8BAAA=
X-Change-ID: 20261209-rk-dwmac-shutdown-3bca0400cf51
To: Heiko Stuebner <heiko@sntech.de>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Roger Chen <roger.chen@rock-chips.com>
Cc: linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, stable@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6689; i=alchark@flipper.net;
 h=from:subject:message-id; bh=dHGIwf+IlHnh5mzNUjUk+GKGcR7cbELlMobyxiC9qBs=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLvxWZdVSwojU79WPMP5U1C3k/ZvPMfPVrpcm3zr0tX
 zUN7rP/7ZjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCqDYoZGSZv3fP4km+70EzuTL7/k/N4WbJy+iW8n0ReFu3rufDvYQMjw6rzybP
 3+cRFrfSdvNZOY6FNo0izpHhyZKxiWcD3xSxnWQE=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Close a running interface on shutdown, so that the DMA stops before
kexec hands its memory to the next kernel. The Rockchip glue driver has
no .shutdown callback and nothing else on the platform bus stops the
controller: received frames otherwise keep landing in buffers the old
kernel had posted, until the next kernel probes the device and resets
it. Put the shutdown logic in a helper in the platform code, so that the
other platform glue drivers can adopt it as they get tested.

Don't rely on userspace taking the interface down first: "kexec -e" from
kexec-tools does, unless given --no-ifdown, but "systemctl kexec" issues
the reboot syscall itself since systemd v261, as do initramfs loaders.
On an RK3576 board with the link up and LAN traffic flowing, the next
kernel then fails to unpack its initramfs ("ZSTD-compressed data is
corrupt") or oopses later, with frames sent after the handover found in
its memory.

Leave an interface armed for Wake-on-LAN, by the MAC or by the PHY,
alone on power-off, as closing it detaches the PHY and asserts its
reset, while a running DMA is harmless once the power is cut. Check for
it under RTNL, as ethtool can still change it while devices shut down.

Drop a pending adapter reset, as its dev_open() would runtime-resume the
device after shutdown.

Cc: stable@vger.kernel.org
Fixes: 7ad269ea1a2b ("GMAC: add driver for Rockchip RK3288 SoCs integrated GMAC")
Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Testing: on an RK3576 board. To make the problem visible, kexec with
--no-ifdown while another host sends frames to an unused unicast address
and the old kernel's interface is in promiscuous mode, then scan the new
kernel's RAM through /proc/kcore for frames sent after the old kernel
printed "Bye!". Without the fix, the next kernel failed to unpack its
initramfs, hung before mounting the root filesystem or oopsed, and the
scan found such frames in pages the old receive ring had posted. With
it, 3 of 3 kexecs booted with no such frames.

The Wake-on-LAN exception on power-off is there because dev_close()
ends in phy_detach(), which asserts the PHY reset: a board waking from
power-off through its PHY would lose that, while a running DMA does no
harm once the power is cut.

The other platform glue drivers will follow through net-next, once this
reaches it.
---
Changes in v3:
- Use the helper in dwmac-rk only, leaving the other glue drivers to a
  follow-up through net-next (Maxime)
- Point Fixes: back at the dwmac-rk driver
- Leave an interface alone on power-off when its PHY handles
  Wake-on-LAN too, and check for that under RTNL (Sashiko)
- Drop a pending adapter reset on shutdown (Sashiko)
- Mention "systemctl kexec" in the commit message, as systemd issues the
  reboot syscall itself since v261
- Link to v2: https://patch.msgid.link/20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net

Changes in v2:
- Move the shutdown hook into a stmmac_pltfr_shutdown() helper and use
  it in every platform glue driver, calling it from the dwmac-sun8i
  shutdown callback too (Maxime)
- Leave an interface armed for Wake-on-LAN alone on power-off
- Point Fixes: at the original driver, which every platform glue
  inherits the problem from
- Link to v1: https://patch.msgid.link/20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c     |  1 +
 .../net/ethernet/stmicro/stmmac/stmmac_platform.c  | 30 ++++++++++++++++++++++
 .../net/ethernet/stmicro/stmmac/stmmac_platform.h  |  1 +
 3 files changed, 32 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index 01fec12aa16a..1bb4833964b1 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
@@ -1813,6 +1813,7 @@ MODULE_DEVICE_TABLE(of, rk_gmac_dwmac_match);
 
 static struct platform_driver rk_gmac_dwmac_driver = {
 	.probe  = rk_gmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "rk_gmac-dwmac",
 		.pm		= &stmmac_simple_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
index fc5c62b77588..8a997331898a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
@@ -17,6 +17,7 @@
 #include <linux/of_net.h>
 #include <linux/of_mdio.h>
 #include <linux/phy.h>
+#include <linux/rtnetlink.h>
 
 #include "stmmac.h"
 #include "stmmac_platform.h"
@@ -913,6 +914,35 @@ void stmmac_pltfr_remove(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_GPL(stmmac_pltfr_remove);
 
+/**
+ * stmmac_pltfr_shutdown
+ * @pdev: pointer to the platform device
+ * Description: Closes a running interface, so that the DMA stops before
+ * kexec hands its buffers to the next kernel. Leaves an interface armed for
+ * Wake-on-LAN alone on power-off.
+ */
+void stmmac_pltfr_shutdown(struct platform_device *pdev)
+{
+	struct net_device *ndev = platform_get_drvdata(pdev);
+	struct stmmac_priv *priv = netdev_priv(ndev);
+
+	rtnl_lock();
+	if (system_state == SYSTEM_POWER_OFF &&
+	    (ndev->ethtool->wol_enabled || device_may_wakeup(&pdev->dev))) {
+		rtnl_unlock();
+		return;
+	}
+
+	netif_device_detach(ndev);
+	if (netif_running(ndev))
+		dev_close(ndev);
+	clear_bit(STMMAC_RESET_REQUESTED, &priv->state);
+	rtnl_unlock();
+
+	cancel_work_sync(&priv->service_task);
+}
+EXPORT_SYMBOL_GPL(stmmac_pltfr_shutdown);
+
 static int stmmac_bus_clks_config(struct stmmac_priv *priv, bool enabled)
 {
 	struct plat_stmmacenet_data *plat_dat = priv->plat;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h
index 6e6561e29d6e..6da0f0d403d8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h
@@ -27,6 +27,7 @@ int devm_stmmac_pltfr_probe(struct platform_device *pdev,
 			    struct plat_stmmacenet_data *plat,
 			    struct stmmac_resources *res);
 void stmmac_pltfr_remove(struct platform_device *pdev);
+void stmmac_pltfr_shutdown(struct platform_device *pdev);
 extern const struct dev_pm_ops stmmac_pltfr_pm_ops;
 
 static inline void *get_stmmac_bsp_priv(struct device *dev)

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-rk-dwmac-shutdown-3bca0400cf51

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

