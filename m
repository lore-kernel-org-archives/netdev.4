Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.88.81.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103724;
	b=pe3UqOgXCPdVF09APZpMJqaL3Gff0zFPttuvFbc5N4wQGNRlIoLDALuAYi7u5tv3ryWb
	 mEwe95tCRzl2KQBvUttE+N9VOobG70AtuGIMzqTQ6jctZYHxYm3irwKzSsoE9iaY4hBdS
	 0ONZ3pXJ4qmGnwTVqhGcqI+xcFWO1IvzGAXTGeE/isd7d8YPLjAgNeew4t1pGJcshtnLY
	 zReg41O+2eiP2e0sWdezyvi4RrgTqgJ8qT9rgy4HeVqx6nuc/vXUx9toaYOTQGUgclh0a
	 gUtf/yWltCu/vZYjflLD8fIzpqZigaj/bSe2sIFiHm9KQ0gfeWKywXx6OnWaJLmUVGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103724;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=84KvovpmAqqndaT3O4VA/1Rz1adIbIpJApjbLjdKGBQ=;
	b=lIT26TWC3GDZVBlpVuWxuCKpL10nJVyWUd6g/lVGaWr9AUiOIhGPY9GlXnmybo3Vf4Ns
	 YZhdyaT3GUccTSJfPrv5KQkJwDgrxUsnUjW2EZskUHXEvlmDYk0u+HpuqeRHeZ2zorUqd
	 a7GcKmy3RUYJwcJi1mcJ0lqTL/FL1Pc8nqHgpb3UZA3iiTGL6hGQ7zoe/Fn8/jNul+yTm
	 HVYL+EKX8uoqZEpgnH8i2BM2WXmgY6N6mi7pvmOfxL2ybK/Y/SjfrsDLL8hWP7CG4NolF
	 Fqr34DI7B8IithOF6KmsC7p/muinp/kYUvyUijLmw8K1rhEp7Lc6UIOXs3gGcRbYysQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VWPAV7ct;
	arc=none smtp.remote-ip=47.88.81.195
Received: from mail-m81195.netease.com (mail-m81195.netease.com [47.88.81.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63CB606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 09:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D63CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VWPAV7ct
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 721d5e2ee;
	Thu, 24 Dec 2026 17:15:11 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>
Cc: linux-rockchip@lists.infradead.org,
	netdev@vger.kernel.org,
	Marius Dinu <marius@psihoexpert.ro>,
	Heiko Stuebner <heiko@sntech.de>,
	Coia Prant <coiaprant@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
Date: Thu, 24 Dec 2026 17:15:01 +0800
Message-Id: <20261224091501.1182434-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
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
X-HM-Tid: 0aa2a755400d03a4kunmcafc8623b5b1d
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHx1LVk4YGR9JHkoaH0gfGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pOTE5VSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=VWPAV7ct0kzU1hnkBMDN7wCzTSzOJqNXzhn1M+1bSa6dYjmT54FVSKqbab8FjfBh99D/10gwTEy18O8QIVJAETi+rlwZKBLlt+J8keyQ6/nU6zvJ4aVUh4lPI8Ev9io5PyTAe9scL9VGMVVuRw+zj/qtGCcN/mnnLqCV/F4CK40=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=84KvovpmAqqndaT3O4VA/1Rz1adIbIpJApjbLjdKGBQ=;
	h=date:mime-version:subject:message-id:from;

PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
PM_GENERIC_DOMAINS_OF.

RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends on
HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead of
PSCI. All devices with power-domains then fail to attach to a domain and
fail probe when CONFIG_MODULES=n:

  rockchip-rga ff920000.rga: ignoring dependency for device,
  assuming no driver
  ...
  panfrost ffa30000.gpu: ignoring dependency for device,
  assuming no driver

Make PCS_XPCS_ROCKCHIP depend on PM_GENERIC_DOMAINS instead of selecting
it. Since select ignores dependencies, only select PCS_XPCS_ROCKCHIP from
DWMAC_ROCKCHIP when the dependency is met, and provide a stub for
xpcs_rk_create() so DWMAC_ROCKCHIP still builds on RK3288 without the XPCS
driver. RK356x already gets PM_GENERIC_DOMAINS from ROCKCHIP_PM_DOMAINS.

Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
Reported-by: Marius Dinu <marius@psihoexpert.ro>
Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
Tested-by: Marius Dinu <marius@psihoexpert.ro>
Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

 drivers/net/ethernet/stmicro/stmmac/Kconfig | 2 +-
 drivers/net/pcs/Kconfig                     | 2 +-
 include/linux/pcs/pcs-xpcs-rk.h             | 9 +++++++++
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
index c3346b686999..b87f3516128f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
+++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
@@ -170,7 +170,7 @@ config DWMAC_ROCKCHIP
 	default ARCH_ROCKCHIP
 	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
 	select MFD_SYSCON
-	select PCS_XPCS_ROCKCHIP
+	select PCS_XPCS_ROCKCHIP if PM_GENERIC_DOMAINS || COMPILE_TEST
 	help
 	  Support for Ethernet controller on Rockchip RK3288 SoC.
 
diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
index 108d47257bee..da06b0a11f97 100644
--- a/drivers/net/pcs/Kconfig
+++ b/drivers/net/pcs/Kconfig
@@ -26,8 +26,8 @@ config PCS_XPCS_PLATFORM
 config PCS_XPCS_ROCKCHIP
 	tristate "Rockchip XPCS controller support"
 	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
+	depends on PM_GENERIC_DOMAINS || COMPILE_TEST
 	select GENERIC_PHY
-	select PM_GENERIC_DOMAINS if PM
 	help
 	  Support for XPCS controller on Rockchip RK356x SoC.
 
diff --git a/include/linux/pcs/pcs-xpcs-rk.h b/include/linux/pcs/pcs-xpcs-rk.h
index e3ca3d51f7c7..34f421a76ebd 100644
--- a/include/linux/pcs/pcs-xpcs-rk.h
+++ b/include/linux/pcs/pcs-xpcs-rk.h
@@ -3,9 +3,18 @@
 #define __LINUX_PCS_XPCS_ROCKCHIP_H
 
 #include <linux/device.h>
+#include <linux/err.h>
 #include <linux/of.h>
 #include <linux/pcs/pcs-xpcs.h>
 
+#if IS_ENABLED(CONFIG_PCS_XPCS_ROCKCHIP)
 struct dw_xpcs *xpcs_rk_create(struct device *dev, struct device_node *pcs, int port);
+#else
+static inline struct dw_xpcs *xpcs_rk_create(struct device *dev,
+					     struct device_node *pcs, int port)
+{
+	return ERR_PTR(-ENODEV);
+}
+#endif
 
 #endif /* __LINUX_PCS_XPCS_ROCKCHIP_H */
-- 
2.25.1

