Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636737;
	b=yNQrL3NAr0xiuqQMs9oI1Xzf7y3RLeBYAX59U9GLJhEjAb9uFQQG0QcD7I+OYJn5pYjj
	 VOJnzFmaXiQKw09sfib8QLkerpXkOBWvEJgqMN/WrMKxAvtYSnRQFf/MGbO1B6/Q5IoPe
	 lX8/s1HFPKvnfK4GF3xDvXeJUXdVrXSyjzgjSVP60cTgm9IYTQnrrUoJR6V3JIA1rOkY1
	 bfw0jQ/xEicllNC9Li2Fh70ptSnUaxYZhGyLe6R6EZopJGsBIP+jUp1DHDQnkYDB7AMXG
	 nLfMzSK032hSvfgoSKBTmlmHSw6QHSeXfmBrw+wDkx+ge5/mkWEr5fJN6ZWhzBx23+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YkmB2BmLnPgXF9DwUh8rIc9ypaGlfv6E02Ljv925Fe8=;
	b=StsI1WpH4BPZQaZ9QiFB4gVZ4zEYq3QQOHNffxxJWRWxPg0+Bt318fr3am1NMT3kIOJi
	 j1Aw5RqaRaJpYqvd50UW65nnbbd+gbrunxCEykUI2R1y3BVbWxMuNYwx1oECbZ8V8/wkC
	 ztE/o8Jo16H3XK7h82mOJ7cx0yseiwuYtfPEcLen+GWSK4Rn/gwC5BWr7fS96IBc8yI7+
	 y3SS2z1Drlx5HZByBqHqV03BepaCmQdSQyEvp2LEO0tEHxO/+DIBZHPYaHnLTmPmxmf1M
	 Dnc2sRMs87x3w3Zgfo//Jux3odA1ecW0nitPWivhoKveIQIWMyFeAEYwaK4R2k8ijkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ofRO3iBX;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0B6606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B0B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ofRO3iBX
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4ed6d69bdfaso4372217b6e.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:18:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798636736; x=1799241536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkmB2BmLnPgXF9DwUh8rIc9ypaGlfv6E02Ljv925Fe8=;
        b=ofRO3iBXxLGiIz2P4hGELcpieEBzrU+gSHSGJpj5gH3DL3kSXg5N67BITaSfsFBcsT
         gb+L8Meyoy1Ko+86MPlG3pah2dhslu8H7rbjjQ9QyNVUC5pqwrIu0rf7ZwI0DswewJ/Z
         RC4xHIiYkbmSQhcVklQ9CEJsOfSrP8JVhe3oWuvay6Q8Vr5gXs2VuBwrKQG3JDAWIxH+
         t8BHAxBKKVfajx71ivG+OtNQSjuL2SgZwS4M1Ot7gMHtc46pNIyEEyWGK+Ju8cnuioc6
         UQFzpP2DZHgCMq699GfY/gOavP87vL2Vr4sLiLsIQzVIOGKsuXW9xSLozV8gHv6KYllp
         cHTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636736; x=1799241536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkmB2BmLnPgXF9DwUh8rIc9ypaGlfv6E02Ljv925Fe8=;
        b=NfCTy03XjKUneDlp+o31Ek43kpiw6N4+S+dDjehA8SrSH3UA5a2Jxl03eH9hSS8tEC
         Bzhr8aASlUZxROV5Wu650hgvF0PKrkA2MfRqFolZ0ekV1FicKxppD5ue/dk9xR+DKdtH
         lXhbS/7b4z7J+a/PkZlQFkobsXBDf/8FK9uQ7BtgzLhPhy1yRyyyYYh9f4I4nfuq5yWv
         uEq+vQ9Tfk/V7BDV3/AjlHQPimwbEXjJrn2hByddDHKna5LJC4GQ+ngUu1D/R4PewXBu
         YkdtsUc0yoBSJKuL0aIw5VGn0iTKcT1ftXAp/UrzFIDdo+qTFA24fbSEcDmtv4GhrAi/
         7WkA==
X-Forwarded-Encrypted: i=1; AL+hErEwLVSczK/caK3B6sDIf5qJk9P4LOFhMSyLeFeqZhhbYlULPJRUQTkW30JzO0MRI9sAcnSBrrg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgQrOgWekpcZxuP0mJgrNWQn+/4M/QCLI375KuFDBpZTssm8oO
	54RaC0AcOFsc9MRL5a1J9CoFJFlExXf6uzPLFnVPcENmkwVVhvKPCI7LDXittVwm6/M=
X-Gm-Gg: AZFdTZfeiUdfrJ2aJmcM/ncJeQoF4gaTqOYMmR6TEpfAacD9vsoXouHwUJtDQw6PGSC
	s33Qwkz9jvJ0UWkr1NaODl5sc2SZcB17Gfvw7YHsPwC0sZ+Jr3snPVT4VfzopvXK4n0dF4S3xoA
	ymFfAh/dUnnwVshSExyLjj0/yxDT7LZs79CtkvSr6ACmHI8oRwFrNk8Y5xxnVihILxQzCntC5kx
	uMRfni+KBekU1Pc+Ap/7RlfgRd6rpJhuTwDT5Ahi2c6stfnlnDb0F/l5/iJNRIdjMO5EBkJZXkW
	+2TgyRSStG6IOFRuxYt9N36s+p6u6fS8cUK3x5hMwbFB6miOiNEBtDYBB8akq9yakbWwV4p5VLl
	SSLSHNTFmbIbVdKUy7HomtIa3a/pxh6uG0AM1sHJ2PSs0equfDt0dafQvvgAUP/LXqTke8AojEv
	WGXcTys7a/Ysx0Yz8ZUQ2qsIGjMopeV8t9QXbKmmcymFW1SORD96PC74QdNYuif7si5E1yTwgcZ
	2GHPdtlVOYSm4UveoQ1GG7EHCz4ifMJiW31NZkCu1mDQ+1PoP12hNuReAh5UeP2ud4MwgiMzgcB
	sBggI0ssmI7bhIUAw0owyrSyvH3J7hrlEMp5pKnR4niBDiNn3VVZ9LTYbnKmW7NcegIUAEV5JzG
	vwlhK
X-Received: by 2002:a05:6808:15a2:b0:4b9:e88f:89dd with SMTP id 5614622812f47-589a334e79amr23167765b6e.43.1798636735996;
        Wed, 30 Dec 2026 05:18:55 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm19120122b6e.10.2026.12.30.05.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:18:55 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Wells Lu <wellslutw@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Willem de Bruijn <willemb@google.com>,
	Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH net 1/4] net: sunplus: release the OF node references taken during probe
Date: Wed, 30 Dec 2026 15:18:25 +0200
Message-ID: <20261230131828.532340-2-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230131828.532340-1-ag@ffroot.co.za>
References: <20261230131828.532340-1-ag@ffroot.co.za>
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

spl2sw_probe() never releases the ethernet-ports node, nor the port
nodes that spl2sw_get_eth_child_node() returns with a reference held.
It also leaks the phy-handle nodes when it fails, for example on
-EPROBE_DEFER from the nvmem provider.

Release each port node once its properties have been read, the
ethernet-ports node after the port loop, and the phy-handle nodes on
the error paths.

Tested on Tibbo LTPP3G2 and Figment Design HW84 boards.

Fixes: fd3040b9394c ("net: ethernet: Add driver for Sunplus SP7021")
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 drivers/net/ethernet/sunplus/spl2sw_driver.c | 26 +++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/sunplus/spl2sw_driver.c b/drivers/net/ethernet/sunplus/spl2sw_driver.c
index b5ae950f6d5b..bb1e54094ef0 100644
--- a/drivers/net/ethernet/sunplus/spl2sw_driver.c
+++ b/drivers/net/ethernet/sunplus/spl2sw_driver.c
@@ -432,6 +432,7 @@ static int spl2sw_probe(struct platform_device *pdev)
 		if (of_get_phy_mode(port_np, &phy_mode)) {
 			dev_err(&pdev->dev, "Failed to get phy-mode property of port@%d!\n",
 				i);
+			of_node_put(port_np);
 			continue;
 		}
 
@@ -440,13 +441,16 @@ static int spl2sw_probe(struct platform_device *pdev)
 		if (!phy_np) {
 			dev_err(&pdev->dev, "Failed to get phy-handle property of port@%d!\n",
 				i);
+			of_node_put(port_np);
 			continue;
 		}
 
 		/* Get mac-address from nvmem. */
 		ret = spl2sw_nvmem_get_mac_address(&pdev->dev, port_np, mac_addr);
+		of_node_put(port_np);
 		if (ret == -EPROBE_DEFER) {
-			goto out_unregister_dev;
+			of_node_put(phy_np);
+			goto out_put_ports;
 		} else if (ret) {
 			dev_info(&pdev->dev, "Generate a random mac address!\n");
 			eth_random_addr(mac_addr);
@@ -454,8 +458,10 @@ static int spl2sw_probe(struct platform_device *pdev)
 
 		/* Initialize the net device. */
 		ret = spl2sw_init_netdev(pdev, mac_addr, &ndev);
-		if (ret)
-			goto out_unregister_dev;
+		if (ret) {
+			of_node_put(phy_np);
+			goto out_put_ports;
+		}
 
 		ndev->irq = irq;
 		comm->ndev[i] = ndev;
@@ -471,10 +477,11 @@ static int spl2sw_probe(struct platform_device *pdev)
 		/* Set MAC address */
 		ret = spl2sw_mac_addr_add(mac);
 		if (ret)
-			goto out_unregister_dev;
+			goto out_put_ports;
 
 		spl2sw_mac_rx_mode_set(mac);
 	}
+	of_node_put(eth_ports_np);
 
 	/* Find first valid net device. */
 	for (i = 0; i < MAX_NETDEV_NUM; i++) {
@@ -503,10 +510,17 @@ static int spl2sw_probe(struct platform_device *pdev)
 	napi_enable(&comm->tx_napi);
 	return 0;
 
+out_put_ports:
+	of_node_put(eth_ports_np);
+
 out_unregister_dev:
-	for (i = 0; i < MAX_NETDEV_NUM; i++)
-		if (comm->ndev[i])
+	for (i = 0; i < MAX_NETDEV_NUM; i++) {
+		if (comm->ndev[i]) {
+			mac = netdev_priv(comm->ndev[i]);
+			of_node_put(mac->phy_node);
 			unregister_netdev(comm->ndev[i]);
+		}
+	}
 
 out_free_mdio:
 	spl2sw_mdio_remove(comm);

base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.53.0

