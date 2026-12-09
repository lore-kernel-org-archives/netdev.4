Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814445;
	b=tdlynuOrIprUQHacFciT29A31EY2VAqpigCCASWfIi0C9+zH3lnb7wEH/j2r2cfilG54
	 mXwnPkyOPuDlvq7hg+b5D+pSFaMRY/EbFtiNcSMTdcNMn34EHtbmeUkMrolmvOKJeYpfx
	 XaxaKWKw8KlkbIUJy3dpLZUZTbfCri2xqqGUlPnvNGkzyXJ36C8pO9Mq6k/tt1BKSGLlh
	 D1RXn2lF++wUZXB/bY1uealx3itRVkSD2eaJjamkm2RybGbUQR4rfdNGHLD+4XXiQ7Luc
	 R8jHzymneTduKbaqez4tdcj5UBQGCx7qFl5BGj+M2VwdiZIaezVJlX2BaHXHMKcALhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=2ssq7vPxq1GrVasSv4AYQjmhWMePtv7iyXqQGDfjHMs=;
	b=E/jPOTi4M0gf6yPiepM3lc4I7GUqrvO1lPAkU/epyh1Zo9eqHP8+zn1HwxoowwF1bs92
	 sdRtfjFSxuvOvGhSvzLPVgE5ghNJJiCj4l9PVlfV0QibrGwHXNDBQaEBuYusOjz3LMJjP
	 xg98r0cspA/fjQILSXWZT+MEJ0Xex2XEVZPR5HwuzICoNeC+iAYQtfeSm4geKUC/vBDDo
	 8ufeXlpJnvPBp08qOL6QIyKgCr2DtQ+sVKGJKSM3iUK9fqWNOmRcoxDPM4IL7JGPbtvmD
	 8lpc/rv7TX+9hVja15QcjovR7lXkfhku52FQPZBoXVJL4IgCqI6EUis/QvfECXwI+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=cgpN+FzB;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED94606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED94606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=cgpN+FzB
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso6508415e9.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 03:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796814443; x=1797419243; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2ssq7vPxq1GrVasSv4AYQjmhWMePtv7iyXqQGDfjHMs=;
        b=cgpN+FzBS3C+Zb86+S6qkDT/x5n1NPAnS5yh0WTTGHyaPVlnxJLWBFYVAA+ARk6qww
         gilpbc0Y6Bp6vBA+P4q2Ya0qfqFEoYrlBUxYTFRQ/qyi88pDNCDFwnUAfdGvS8h4r7IN
         I2dwhhNFyHbZ3Xpop9SYVSS2JPN8koapl39NVaycZh1sS4x5TwB+044bBZwcymi1f2g6
         rSwxF9OBLBRViCdpOVGhkmF3h1dKxwanEJp0iDLJCcY9UYStR5sWIVeh4QT7nXLMG3Na
         RTu8YjKzyvoCJraqTuyVzhf4wQIrz6kg7G76oqqQ55vHdRZLW/vslKvNe9Qbo3BDGiMM
         kIdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814443; x=1797419243;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2ssq7vPxq1GrVasSv4AYQjmhWMePtv7iyXqQGDfjHMs=;
        b=X+CXTWPnolP1J/Zlzi22wHz8c7Mia/UsJBinSrKRsSTAwOGt9X/P93EI0sRsssJOqI
         hP/QHIY+lZiRehmt4kAp8A1kcv7XgDWrffn5MuQyHy7FFbfIygivTl1qOZjmxDshn+Cu
         HiRhTumAEeLksTFthGD9KVcJGWeNxs0tN5jog+4aGmIAkQB2aYpE0CU3c9+8XOOl6Xk+
         MD8p9Dzcqvs7J0dKhFYG/CxYVZ6AozvwmQ0PMGhfxDLscg2ht+1Bfz7JdNfXkhXcyg8i
         jZF7ZfeRfTGnJ/6zrWXHlDVNZFF8hYBpWDyJIXRsVVrVWM0MOomgMBWPblrFv7fwN1+9
         ly6g==
X-Forwarded-Encrypted: i=1; AL+hErHbUJerhsnZoJ9i3RounvuByyb8C3ONkZx5/cxoTjDyAmwXZS0HmUZrGwRsW9JmFZOilkkEFP0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+urxCm+G80wThcdT1EGpzX4FALQA0FveCfdDIrRtStHSpQxpzn
	M6H0UC+ku18OifnKDCbYEC/p6nOovwyV4OsN+C/xUSAISdvAy9uT5dfWt1IPilWE+us=
X-Gm-Gg: AZFdTZfqgrCktJhh3KSPcyiJubb4wsmfKZxShevr5YI/XZt2McNR+0i95NfaCkVO0E9
	i76wleOjq2rehPcUIzGO45hAxe35qGf1VHg0u7WqhTXj0RHwePjZJpIckr8qrW1evrLo8t7erwI
	4QJ+jV74xL08WgCRcD/W9RS2BS0gCNPbjHbgbf+Js3+QCFcT6MesNORsv4gZnMcU+W7TMYQRzm8
	b3qnO1gjrZyDw2UTfTVUUpLrpbs/EngTN7ZOe9ASxOZ10eXlUhbUtuN0/9MHjMT9pHhnUT43M9W
	aYOFkHKNHCcuz2t/wvXASiOkDdreyJ2hzCogPM4R7YKhlJGIHEK+iWV5LmMNC72zKsJANYUOjI9
	1f6QKtFeIUx6och44b44vAt5JU+UO8Xt78XY2PAQTfUVylTPLWxKMVEhDlUsTEcyZvNpZhtRvC9
	UOjy0iUyS0ruj/ltxOpdPfXXeRiheRq7LZFDrXzjdPhMVdxGIl//tQ5XpU+xeegFKWCDEXL54C8
	RVMNmGsTuhPFrpC5srPxQMKM2VEcaEI+kO7m/9qGNxbgxFuaIsXdlb7k/Y1LfmsDJxSkH3C4+BA
	ru67ajQn1LlfLbwLTlfNvJFusCp43CoNIWQ1tcKXxw3X9+vy816+lwqONy/Y1z+/xkwnBHFFXKR
	OBIYFIx/x
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bc0ed3d200mr47121135e9.22.1796814443077;
        Wed, 09 Dec 2026 03:07:23 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed0bfd8sm41355325e9.0.2026.12.09.03.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:07:22 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 09 Dec 2026 15:07:10 +0400
Subject: [PATCH net] net: stmmac: dwmac-rk: Stop the DMA on shutdown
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
Message-Id: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAwAf2Xk2UBap6C/Ij50aeai2EnTucHYv
 1v18Q7uVjDJKgbnZoUsbzUdUwW3a4CHkG6CGiuDJ390nk6YHxjnZ2C0YSpxnBPuOw7UEnF/cFC
 7V5Zel9/zAkkKXP/Spu4uXL432LYPaKVTtHoAAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2788; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ZgxTrm8zyNro6BKk9TjF4rhMrEAQjeMHTn0s4HAgISQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLmqVyvD7z895dr02rFO6oO1/cLPVRuzPfOlbsQUTl0
 aiv+/dt6JjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCqFxgy/HeZatnEYTtnYv/67utVLvr+WV7XN9Uv5qzX+qruuHjX+zUMf7jDq2b
 6FLUvm8k43XWZtD+7WeGBaIXw2NyqjR84T5zbxQEA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Close a running interface on shutdown, so that the GMAC stops its
receive DMA before kexec hands its memory to the next kernel. Do it in
the glue driver, as it lacks a .shutdown callback and nothing else on
the platform bus stops the controller: received frames otherwise keep
landing in buffers the old kernel had posted, until the next kernel
probes the GMAC and resets it.

Don't rely on userspace taking the interface down first, as kexec-tools
does by default but not with --no-ifdown, nor an initramfs loader that
issues the kexec syscalls itself: on an RK3576 board with the link up
and LAN traffic flowing, the next kernel then fails to unpack its
initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
frames sent after the handover found in its memory.

Cc: stable@vger.kernel.org
Fixes: 7ad269ea1a2b ("GMAC: add driver for Rockchip RK3288 SoCs integrated GMAC")
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index 01fec12aa16a..8cdcad7887e3 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
@@ -14,9 +14,11 @@
 #include <linux/phy.h>
 #include <linux/of_net.h>
 #include <linux/module.h>
+#include <linux/netdevice.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
+#include <linux/rtnetlink.h>
 #include <linux/delay.h>
 #include <linux/mfd/syscon.h>
 #include <linux/regmap.h>
@@ -1789,6 +1791,18 @@ static int rk_gmac_probe(struct platform_device *pdev)
 	return devm_stmmac_pltfr_probe(pdev, plat_dat, &stmmac_res);
 }
 
+static void rk_gmac_shutdown(struct platform_device *pdev)
+{
+	struct net_device *ndev = platform_get_drvdata(pdev);
+
+	/* Stop the DMA before kexec hands its buffers to the next kernel */
+	rtnl_lock();
+	netif_device_detach(ndev);
+	if (netif_running(ndev))
+		dev_close(ndev);
+	rtnl_unlock();
+}
+
 static const struct of_device_id rk_gmac_dwmac_match[] = {
 	{ .compatible = "rockchip,px30-gmac",	.data = &px30_ops   },
 	{ .compatible = "rockchip,rk3128-gmac", .data = &rk3128_ops },
@@ -1813,6 +1827,7 @@ MODULE_DEVICE_TABLE(of, rk_gmac_dwmac_match);
 
 static struct platform_driver rk_gmac_dwmac_driver = {
 	.probe  = rk_gmac_probe,
+	.shutdown = rk_gmac_shutdown,
 	.driver = {
 		.name           = "rk_gmac-dwmac",
 		.pm		= &stmmac_simple_pm_ops,

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-rk-dwmac-shutdown-3bca0400cf51

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

