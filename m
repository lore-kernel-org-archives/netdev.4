Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964785;
	b=gSO2aVFtwS2JJbMM/k4u2WCJ9z8zzEMrCXg2I7/9tfdYiDJk/T+RkWuVKd+ehVhiVtnA
	 2VuLtMrbXlzf9Pqp/EuJ7fQpT3yev34e5C4gWdlGY9LAnub1gVxqGd4ACcmRTIliSqqWy
	 x122PFlXfic6yNpojKHzB5EW3djWFfT7O9sBwOixrEj/1GjoPu5QPyBrvCqvMB+HiyYXm
	 h8t8HJNmPMk+EeqtfRTE2GXGnFWWAAp3j+pXSgf7n1rvq557R5usL5J1yw3ejt1NFHWmh
	 ztfJhnYRuU4g5XcDrv9265YOxFM2bnvkMdfoMAKIPTTRud/KURMFrz4PDQ0GlEUyZww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=0R6qSBO1Zre9wLtjHA+Hf0m7Cf+SSFp/nCuLaUnyaZs=;
	b=X1S9aHSZJ/WjvuS6LfsrSVfVASqoaCnztvsLypGpLwSKZcHFNW21QRA8NGIUaE+moE7e
	 e+ugmDxvoIOXKQa7832h/plH0R28e0sL5OKzBIUeaLJFL16EE/TEzUNfUIAbSzHqTBzMn
	 rx8Up2PZBxswkr+2WZjbfUQZ2gYKeVlNNPQQLG49674n504irtyP+4WUNO4ymAFhC1Bes
	 NMBIWcAMKyoKgzX/3KHSsWwatvmDddqyYH5hscNIsSE1UZMLNYsBG0pEW3YkfdRa+MMZ+
	 qFP41JZhYoquuWcQX79ZwBWuDVIBMzpOOQr7S3qKg8B0G8YkUXY01mXfOpjx3ZNAuJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTwg84qM;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBC3606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABBC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTwg84qM
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso144195a91.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964784; x=1797569584; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0R6qSBO1Zre9wLtjHA+Hf0m7Cf+SSFp/nCuLaUnyaZs=;
        b=OTwg84qMdnYlc1LST5Di+y8wyjWxJmJQBY8UFQiBzuXQWnkp9jcIBOk0UuU02lJ8Yi
         PiFQm/Ldt924IO4BJPmxw5HDlIIozWG/W178wL60P97kvHffZONu6d6JvPEC44wTmmdw
         J6zjjlKJETjsqgwCegDSW3YhoybtTldYFG0hcn7O9N8ITYVv1bl5smVMLC/l3kf3bs8K
         nPbXl0B389ltJWWee+htQEj1ZLVD3JEgDwkPYP+kKaQEnDRX8BpnKRnbSfBFDt2irbs1
         cngF4DLj6VDOsgtfOSI3DjOGlCnP3acgN6e2vcSQZgBzStcS7EjSxqZaG2oH1dS7y1nn
         Q39w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964784; x=1797569584;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0R6qSBO1Zre9wLtjHA+Hf0m7Cf+SSFp/nCuLaUnyaZs=;
        b=GsBRneqfUWI1+1u5S1RJW0d4nzy3uco0c20bikpMgrBrEAu2Q2YF8VieLn5E9SuChh
         w0v3fwF3EVEuVDK36AU3DIVgI0mSSstsEkCa+aFbm0yJ444Z39cImeTqa7GnQpRvBmxs
         +nBwwBM7fHtsGfB6qREM0+CYMRO6T/RcEvQxgu+pV6FxAWL3QMSTaIgpgFeOwvDV5YZz
         QNfYq+7Y4KqkoLM1w1mvreYWjwPIvUUcZRu9klSn1K6kOQIvkI5S4c+Y7qQPT0Xe+SAG
         Y1xOBh4sI0vXJoC/S9fdUAuFw060LSvZnMKn+Cp9uJOpK2gg7rjMdYv1M677YevmremO
         Ypmw==
X-Forwarded-Encrypted: i=1; AL+hErH5nr2aFcq48UiUhvpbrXK9NWwJhDZ6W/PWs9jXhEmk0YZc2AyZfuThtgPwh/WQNU/Kegz2h0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuTJiX70bxJUnlRBpfVKiAmqw3+02Cd7YlfkyS081NmN4x9XLb
	u+avg7Nmm3GyvpeRHZ6zsDhntQQOlcjXX4x3zSScn8GqrgMVq417nrYSfI89kaEE
X-Gm-Gg: AZFdTZejxe196O5EgUCawiCu/OpHgTbTYZYhhUZH2ME+deJI6SUDVuBdqPEoGLNnhYH
	QpMb4YkyTx1RDqe/ELvG8m0rmeTePJjnFR0GEKK/6Zi0U61phJAMGNVPMcpqEGwrvOzvyj6Zgcc
	FTEDXkFZBBSk4XzGyrKfuO140SH+2ghoFJSV5+NOY7T7Ri1dHGp8pUNl3kYKfuGeBeif75GIQmu
	LunK3Besu0CVZOY5zMGRv188gyl77mDSAvuAA2MsQH/DDj6exJgfdm2i9H9OFTDKSAmuLHBCDVf
	v9LIILcLYchlz0Qir+fOZplJw0xHa+nLHMl9l3vn3eV+mPRo66Nc/nGEcU639AbEtiy1P86M2G/
	KNzbXRdiA65JX2aZfKhdLP6Opr/xpjW2ecr4oCNo0MIwfR6hLXSc6skjVFPGn7aXRCtNscuhbgU
	OPX9D6OIHMWvCCed7zfJgXCnws05f1Irnw1EJV9caSLaQRvJI07BlgsoBCvLkZSbI5A8kAipAM0
	HlXHmIIN0tt4NOri03AcwWJF5SaJDyzIHFxTZxnvWDGAMm/Ey5tjfbRuTK8azTWGqbQYT1pYuJi
	W+ip/PRzGZZFDwLHLa4F0efu8V9zyJj+kGXNY/Ry
X-Received: by 2002:a17:90b:3892:b0:3b8:529b:b730 with SMTP id 98e67ed59e1d1-3b8c27fd96cmr380286a91.10.1796964783908;
        Thu, 10 Dec 2026 20:53:03 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1b8c9e4sm704222b3a.16.2026.12.10.20.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:53:02 -0800 (PST)
Subject: [PATCH net v2] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
From: Alex Guo <alexguo1023@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Daniel Golle <daniel@makrotopia.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
Date: Fri, 11 Dec 2026 04:52:55 +0000
Message-ID: <179696477524.2232737.1081229942572447236@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

mtk_add_mac() allocates a net_device and returns -EPROBE_DEFER from
of_get_ethdev_address() without freeing it, unlike its other error exits,
which go through the free_netdev label. In addition, mtk_probe() jumps to
err_deinit_hw when mtk_add_mac() fails, which is below err_free_dev, so
the net_devices of MACs added by earlier loop iterations are never freed.
This happens on every probe deferral, for example when the nvmem cell
with the MAC address is not ready yet.

Freeing those net_devices is not enough on its own:

- Each MAC registers a netdevice notifier embedded in its private area,
  but only mtk_unreg_dev() unregisters it. The other probe failures that
  jump to err_free_dev (IRQ requests, mtk_mdio_init(), which can also
  return -EPROBE_DEFER) skip mtk_unreg_dev(), so mtk_free_dev() frees
  net_devices whose notifier is still on the netdev chain.
- Each MAC has a phylink that points into its net_device and may be
  registered as the upstream of an SFP bus, but the driver never calls
  phylink_destroy(). Once the net_device is freed, a later SFP event
  would write to the freed memory through the stale phylink.

Make the -EPROBE_DEFER exit use the free_netdev label, and clear
eth->netdev[id] and eth->mac[id] there so that the device is not freed a
second time. Move the notifier unregistration from mtk_unreg_dev() into
mtk_free_dev() and destroy the phylink there, so that every path that
frees the net_devices, including mtk_remove() through mtk_cleanup(),
does both first. In mtk_probe(), jump to err_free_dev when mtk_add_mac()
fails.

Fixes: 1d6d537dc55d ("net: ethernet: mtk_eth_soc: handle probe deferral")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Destroy each MAC's phylink before freeing its net_device; v1 started
      freeing the earlier net_devices while their phylink, possibly bound
      to an SFP bus, stayed alive (Sashiko review).
    - Unregister the netdevice notifiers in mtk_free_dev(), so the other
      probe failures that jump to err_free_dev also drop them (Sashiko
      review). mtk_add_mac() failures now jump to err_free_dev instead of
      err_unreg_netdev.
    - v1: https://lore.kernel.org/r/179665778498.1183099.8246812044237467973@gmail.com
    
    Similar fixes:
      603ea5e7ffa7 net: ethernet: mtk_eth_soc: fix memory leak in error path (mtk_probe() error labels fixed for a resource not released on failure)
      8110437e5961 net: ethernet: mtk_eth_soc: fix resource leak in error path (same driver, same class of leak)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 21abeccfe094..fcb727b76b6b 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4483,8 +4483,14 @@ static int mtk_free_dev(struct mtk_eth *eth)
 	int i;
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
+		struct mtk_mac *mac;
+
 		if (!eth->netdev[i])
 			continue;
+		mac = netdev_priv(eth->netdev[i]);
+		if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA))
+			unregister_netdevice_notifier(&mac->device_notifier);
+		phylink_destroy(mac->phylink);
 		free_netdev(eth->netdev[i]);
 	}
 
@@ -4502,12 +4508,8 @@ static int mtk_unreg_dev(struct mtk_eth *eth)
 	int i;
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		struct mtk_mac *mac;
 		if (!eth->netdev[i])
 			continue;
-		mac = netdev_priv(eth->netdev[i]);
-		if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA))
-			unregister_netdevice_notifier(&mac->device_notifier);
 
 		if (eth->netdev[i]->reg_state != NETREG_REGISTERED)
 			continue;
@@ -4867,7 +4869,7 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 	err = of_get_ethdev_address(mac->of_node, eth->netdev[id]);
 	if (err == -EPROBE_DEFER)
-		return err;
+		goto free_netdev;
 
 	if (err) {
 		/* If the mac address is invalid, use random mac address */
@@ -5026,6 +5028,8 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 free_netdev:
 	free_netdev(eth->netdev[id]);
+	eth->netdev[id] = NULL;
+	eth->mac[id] = NULL;
 	return err;
 }
 
@@ -5288,7 +5292,7 @@ static int mtk_probe(struct platform_device *pdev)
 		err = mtk_add_mac(eth, mac_np);
 		if (err) {
 			of_node_put(mac_np);
-			goto err_deinit_hw;
+			goto err_free_dev;
 		}
 	}
 
@@ -5391,7 +5395,6 @@ static int mtk_probe(struct platform_device *pdev)
 	mtk_mdio_cleanup(eth);
 err_free_dev:
 	mtk_free_dev(eth);
-err_deinit_hw:
 	mtk_hw_deinit(eth);
 err_wed_exit:
 	mtk_wed_exit();
-- 
2.43.0

