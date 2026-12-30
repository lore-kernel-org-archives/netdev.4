Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644870;
	b=moCKdDkegrchilng2znwcGSX0hngUJYc/kTc6EZsoSx8Ok02jDmFeEn9R6SyLCkipyUV
	 gUcZ/i41KoN5bMOy3AwmQa01+ob1WZPXQAORI3kjcJdfddk2rITUwqMVf/4v5ZiruYlHo
	 RfsbHOEkj8ciQF67qSYg0W7FH9uMQPsGufV6iCnwvc3XLGngBp5hIO+/IsHNP+J1Q39nD
	 MNc5bHHvbY4zcqqD2k2rsmfYPXDVB1MlUHzoiCCa8XHfevkJDY+6IEr/t3UCGU8OqWezT
	 J+zVfL+AMzV3c/UVtfQHVnLE9sBCVfrff18Bv2w190ptgAkEYb6cwIuWCDZzkoQ0CNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jLZxfWzy+mU+KM986fcKgzHtUsFQWFPVu0TH0mMT0PA=;
	b=Svcog0bv70JH/NeiNwzztojEH8pK6zPMFe4l+8O4sGQDXeB/CRTnq5aviQrhU9kf0w9v
	 1RqABbvp3g4wXY3tWG5Pxmk9hEY0FX7C8n86iHxtxyDXCWpVWnHbtjTPETEo6BI63sLNN
	 O/OB31TOZrRE/3fg26gTFgWGQnJJX6Mw6lt0oQAdqRINvJGmu5aSfjKKY9AwMCAl3rxDT
	 O17XyhugkL5U4TPWkq3qqOO7N/oz1YFY696JZeQkZnxAisBF+9VEuW+b5uhz4C7KlpvE0
	 /kAilo+jVwYRFDB3iCMJfyO6mtEE8NaLA93XzgkkZpWeVYAGY141+cepQZx0a5pVZ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb3bPJJb;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62E2606A686
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62E2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb3bPJJb
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d387cb0a3so3358360eec.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644869; x=1799249669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jLZxfWzy+mU+KM986fcKgzHtUsFQWFPVu0TH0mMT0PA=;
        b=Qb3bPJJbb8tnBGiCYiyAFGRcJeUhwRFXyEp3+EMgHc3eghh+EO/RjWwmBqyuMPRyrV
         Sx7y0Vya3GqF0ikKBDIkVnCJLrT6E33AgEQUrZVMrq4qMwUqiQtUnbeSBG3oZGkQF5E5
         hmKCUQsgdqNn4YKrJDTXzs744rQNiVcvBC2Od2/hbOkgj+PhEfIRFL03Yi/ZOvTTppZy
         lsiJW7Xw4KEGTPktNXjIVlpDBfEYFUgsnSgc1hczC1EMGbQB9jq4B5Onmg994Tx1fr8H
         +4kQtQ1Wt999954NlSGQBq8Gcc8kPUzwvcwZjXzm8ZI4h9peGygur72gyhEfIY/Mr5RQ
         daEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644869; x=1799249669;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLZxfWzy+mU+KM986fcKgzHtUsFQWFPVu0TH0mMT0PA=;
        b=fkMuuxpTF1qktLwQ58tjymerDpr72DVwQ9mAOqhgZwTDu7jXMvUFUboXa6Jebq4Ikb
         aim+w+YSylpyRgVvgV84XgDj69YKE5QOjlYoUxXzPKWniP0TyEGKtR0io6XFQkoj1PFF
         DjKkYRIJSSBPfxlsAYkkgTKr98BHpx6m3E1m0p60irT+m/9ZQ2rXvVNXw2BYu4wdwXZR
         mgXl6WpgmOLwIpqABM/4+FTlNFZqsAVHo/v2XbS+Xjfg8UX1pCZ2H4tnHi8RXyuSZgLV
         vAZq03JzXWEIH49ot4tENZ1Bkwrlcfp9FzDjdguNFa1LZYy2tClXkPPd74NrKK42D+cq
         WdmQ==
X-Forwarded-Encrypted: i=1; AL+hErEZB16W+C2/9gbVL3FcGI1aE3GNQPzck3lBflqn7o1ntjQ0gtUEmAk9m+5NgVdCsoiVAOJbNFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsbZSMRVE+YWBuj3jGmm7t0QINOxupPVMc8id2r2z/+dR3cQHt
	n1mJzXrifqZ3qsy3wpdvakPnTBsJjVIa5qkZIKhXuWB7RUt9zs2bMdOX0G9yo4O4Hto=
X-Gm-Gg: AZFdTZfpb4S3MNYeIv3+FIwIgL3eb91LsH6nQALe48fIzJYzbd5oNy2jQY7a0p25d0C
	Rh1tmG50LRfbAjjx1beF5AnOGSF0u6up06f0WgmFBJmiC2PzHRlRs+FkLpoJqNvwZPFAVV9grpp
	2b6qXoRZ7FHrQA1eKIIB1LnAl84jsCqEZkIbcKjObfAH1RPOv7er19DapB0nsprqJiTqUsC+L6I
	Lsc6mV87MZub0ykjqIRuN0BYobx5lbO5mojTjbHgxxFvXjnGYMbCDV22CEfawxPAWSALOEAqHhv
	CjgepneGGoBsghEZCgYQk8UODS4FktDEGpG0Gu4XNKWDeAhetLSbFVjR888r/o3lQRClreog/Kv
	/D39bSWmUkBEq5hus6JrLOGK5u421XKOI2H16nuU1vkIwJwfxTee9JTlEuaTy02bwSuY7u4ua8a
	wLzQD9t/MFg5Yi1j4wpzumjBFMn1/ZZFQ3RIwDUzxUA5KA49ctUR/PQn/pKLa4kuwgjVwqETOJT
	xOxTRQGI+lVzxKF8zx6m5o8UxZqi07a71wTCQtwd/4mOcmf2dyLmu7spIDfuAzlB0uZP772Pdjz
	xAZOSLZ8DQe+a3cpn0X16LuVQkvkmPL9pVQ=
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr47079021eec.2.1798644868812;
        Wed, 30 Dec 2026 07:34:28 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm60205079eec.2.2026.12.30.07.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:34:28 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	=?UTF-8?q?Andreas=20F=C3=A4rber?= <afaerber@suse.de>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Cristian Ciocaltea <cristian.ciocaltea@gmail.com>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-actions@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: ethernet: actions: fix remove drvdata and teardown order
Date: Wed, 30 Dec 2026 23:34:21 +0800
Message-ID: <20261230153421.1756984-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

owl_emac_probe() stores struct net_device * via platform_set_drvdata(),
but owl_emac_remove() casts platform_get_drvdata() directly to
struct owl_emac_priv *. Since priv->netdev is at offset 0 of
struct owl_emac_priv, phy_disconnect(priv->netdev->phydev) dereferences
netdev->name as a pointer and netif_napi_del(&priv->napi) corrupts
struct net_device on every unbind.

In addition, owl_emac_probe() registers the interface with
devm_register_netdev() and requests an IRQF_SHARED interrupt before
enabling clocks and adding NAPI. As a result, owl_emac_remove() tears
down NAPI, disconnects the PHY, and runs cancel_work_sync() while the
netdev and IRQ are still live. devres then runs unregister_netdev()
after owl_emac_remove(), calling owl_emac_ndo_stop() on a deleted NAPI
and NULL netdev->phydev, while owl_emac_ndo_tx_timeout() or
owl_emac_poll() can re-queue mac_reset_task past cancel_work_sync().

Fix owl_emac_remove() to retrieve netdev and netdev_priv(netdev), use
explicit register_netdev()/unregister_netdev(), move devm_request_irq()
after netif_napi_add(), free the IRQ and disable mac_reset_task after
unregister_netdev() before disconnecting the PHY and deleting NAPI, and
serialize owl_emac_reset_task() under rtnl_lock() with a netif_running()
check.

Fixes: de6e0b198239 ("net: ethernet: actions: Add Actions Semi Owl Ethernet MAC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Based on netdev/net.git main (a522a9955927). Compile-tested on x86_64
  gcc 15.2.0 (CONFIG_COMPILE_TEST=y, CONFIG_OWL_EMAC=y, make W=1,
  0 warnings). Reproduced pre-fix general protection fault / KASAN
  crash in owl_emac_remove() and verified 10/10 clean iterations
  post-fix in QEMU with a DT-overlay harness; not tested on physical
  hardware.

 drivers/net/ethernet/actions/owl-emac.c | 46 ++++++++++++++++---------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/actions/owl-emac.c b/drivers/net/ethernet/actions/owl-emac.c
index b8f3040..c464acf 100644
--- a/drivers/net/ethernet/actions/owl-emac.c
+++ b/drivers/net/ethernet/actions/owl-emac.c
@@ -15,6 +15,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/reset.h>
+#include <linux/rtnetlink.h>
 
 #include "owl-emac.h"
 
@@ -1200,9 +1201,13 @@ static void owl_emac_reset_task(struct work_struct *work)
 
 	priv = container_of(work, struct owl_emac_priv, mac_reset_task);
 
-	netdev_dbg(priv->netdev, "resetting MAC\n");
-	owl_emac_disable(priv->netdev, false);
-	owl_emac_enable(priv->netdev, false);
+	rtnl_lock();
+	if (netif_running(priv->netdev)) {
+		netdev_dbg(priv->netdev, "resetting MAC\n");
+		owl_emac_disable(priv->netdev, false);
+		owl_emac_enable(priv->netdev, false);
+	}
+	rtnl_unlock();
 }
 
 static struct net_device_stats *
@@ -1508,13 +1513,6 @@ static int owl_emac_probe(struct platform_device *pdev)
 	if (netdev->irq < 0)
 		return netdev->irq;
 
-	ret = devm_request_irq(dev, netdev->irq, owl_emac_handle_irq,
-			       IRQF_SHARED, netdev->name, netdev);
-	if (ret) {
-		dev_err(dev, "failed to request irq: %d\n", netdev->irq);
-		return ret;
-	}
-
 	for (i = 0; i < OWL_EMAC_NCLKS; i++)
 		priv->clks[i].id = owl_emac_clk_names[i];
 
@@ -1566,23 +1564,37 @@ static int owl_emac_probe(struct platform_device *pdev)
 	netdev->ethtool_ops = &owl_emac_ethtool_ops;
 	netif_napi_add(netdev, &priv->napi, owl_emac_poll);
 
-	ret = devm_register_netdev(dev, netdev);
+	ret = devm_request_irq(dev, netdev->irq, owl_emac_handle_irq,
+			       IRQF_SHARED, netdev->name, netdev);
 	if (ret) {
-		netif_napi_del(&priv->napi);
-		phy_disconnect(netdev->phydev);
-		return ret;
+		dev_err(dev, "failed to request irq: %d\n", netdev->irq);
+		goto err_napi_del;
 	}
 
+	ret = register_netdev(netdev);
+	if (ret)
+		goto err_free_irq;
+
 	return 0;
+
+err_free_irq:
+	devm_free_irq(dev, netdev->irq, netdev);
+err_napi_del:
+	netif_napi_del(&priv->napi);
+	phy_disconnect(netdev->phydev);
+	return ret;
 }
 
 static void owl_emac_remove(struct platform_device *pdev)
 {
-	struct owl_emac_priv *priv = platform_get_drvdata(pdev);
+	struct net_device *netdev = platform_get_drvdata(pdev);
+	struct owl_emac_priv *priv = netdev_priv(netdev);
 
+	unregister_netdev(netdev);
+	devm_free_irq(&pdev->dev, netdev->irq, netdev);
+	disable_work_sync(&priv->mac_reset_task);
+	phy_disconnect(netdev->phydev);
 	netif_napi_del(&priv->napi);
-	phy_disconnect(priv->netdev->phydev);
-	cancel_work_sync(&priv->mac_reset_task);
 }
 
 static const struct of_device_id owl_emac_of_match[] = {
base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.53.0

