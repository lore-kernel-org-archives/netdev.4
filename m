Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167446;
	b=339A8YD17urJ2IHg/XTOOigvC7coymc/7+P3vQD1/Q11Ddx67vYhnkAZy0MVpubZzRR7
	 41uRt8N+jtr62LqSReZCMSFKfoQrxNl55m4qP7PKqAg1r3jELKA6njOHKAG5TMjfEXw+o
	 5An+0kOCQXgO99iHWX0pdOmaOOwCr6UU3zatKsOxfxJkCXJHtXev2RHwrNw4plu7ckY5k
	 Dpz42/XgV62HmVf+bDbwBAlp8Tmg/E4x5Lm5GjxDsL/59LQLaDhvanKsWin5hPsnGxzbr
	 QRCQg81vRtTafEYto+VaB63jEpyGZAG0UW9ft5Mf4RKvShMvUvtxVKnTY3nhjoABJhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WNrV/XAquRUL+a1nIdv1SG31j5q44uKSL6vJzxg+a0o=;
	b=fm5gbqVb7d7j+exAHXrIL9OXEY1UevMsph8/4hpiyB6JeWwBfzdQlFWk0Sb+V5pUJh8/
	 rWDJ+/0QX9m88im4Mypj4fk9CxKDLJizIDzOpq7NFjm4yoXAOCLg49TaYG/w0sOQcjVMv
	 XAcndBK54oPuP8Fyy/lD1IJozGK6kPE/L+9k4ctZPG2kJnjpParbUEED++3J8Enu+fkTz
	 oj8lKWkCMc4UmYkwx608wcA5NGJbU+Zrag9V7E9bjIbXcHBWiJhg5Kou+gY6JZfveQcp2
	 gNA0wuusWIysIPiPfFlqt0GHDJa/dHXsya+p533cJ5y9fhAXf2Ocv4JAaLBByv3RefA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvWtWoaW;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF735606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF735606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvWtWoaW
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab8092b33so5219982eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 18:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167445; x=1798772245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WNrV/XAquRUL+a1nIdv1SG31j5q44uKSL6vJzxg+a0o=;
        b=XvWtWoaWdTO26g7lJm5knGyFt4mKc9C2DNme9PlvctL07SHm2RIm+C7qAHTu0mnkfH
         3fZjiFrHAtZ16L5ywUw7/71TwTW/adICc6ANeA4BuSo8Sybu8kVm9gHZoJR2peQsmAtr
         VogVojT1a1YNnT0iLtAc6EO5DUmVUhKbbXY5cxkwttDV8bOV5TohxTtKJhqXju67qaIJ
         1Xubo66vpXoOag4vp01GEys4QyBtUD/oZh4FvpMMtnKSe4kLCiGDTqq8IrS7XsI3ZIMb
         zPYnOcZsszjvGiQ8zu3yEXsWPz+MC4baZO7i/ZavhFC0J/XJx6bvD9/lYhsI8JZoxB1Y
         1Vkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167445; x=1798772245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNrV/XAquRUL+a1nIdv1SG31j5q44uKSL6vJzxg+a0o=;
        b=wzL0PUNLCnH9RDriu93zlkfxC2jkgiMx9QIrCr0ZXtGbzL3EMNQNTOD7e6ric2w6Bw
         aIxH0g3eG6gTL68ZPhk+Zi192Onr4UbRe7/B4MKx43qV1vR4bfexoDd9ZZfVyd2NHpah
         by+1TeAVk+BfXk8oBCBZVHnuPqcjUYxR29/BHnyIyTwLbVXnz875HSGPr1+EpI2NAP+n
         qymdR6WujGgovTqZYFAOS9mmcermihjROL8novSjFgkvsnsoUKzx3Nf1XpwyB0Pk8cps
         yPIXNYZhrqm86/oJdriQ9GlOVy6LG1Jrr/PNDykh1ElCNV5QRnDWnRC4O20mD1tZsgRj
         tdFg==
X-Gm-Message-State: AB4q+uE2KfBYICXfe9v6TaJAE9SSIxllzxS4D+YUc+20wEoiA8ih+kQu
	CZcapnncS9+CpC97E1DZwHgoDUyWRBKmfudVBoEfJSxicp/6sWoLaq3B
X-Gm-Gg: AZFdTZd3EVWJBA0fPjaZNvvK1eGvZyHrJrj9JBiH6ukOChcshklMhXG7i9e3+6LsfZu
	aa1JypX3HhtRX/K3qZ39ZZUquIn/WH+zpDfa+YNu2rCCNfBgeRItUEUhqIV/hBkShWC507Iyfp+
	hEnO8UgnNloB1d8at3yAYhZ3YQMKTJNJvQAgU4DMF/gGSIfYc+nZwvwUd5JW8BetoylWEvHR22x
	aWD1XkBiX6oMvef7TTdKJ13Tdxl+ViKjb3fkzlXRkmuvErsQoHJZkQLVlmZEZjp85JQ/g2QX8zt
	0TEXDKHpkTK0Clno6Sn39YgWvtFSU5bXRsSA+8kSr7ha4cxcuptbGx0Ip9Urq9cXUcndZ6lwZhn
	ZdX+HhoPLXgeG+OnQUHVrBnf/f0fEYshDA2Ag2l5JcHakWWACSthfS3hfzl5DvxejDTJJyg/8S8
	RiS71TKHVHOgblA0BhQI1/tjYp/SiBkxOwtOw8sn1P05o4oZxVQoGIjzwoTBGb9UYDXKyeHxyQt
	CZwM54m+sFsWKSmL+7NkNaIFUpKgigAP37yJCNIkgx0yJS+YPP4/iNOekPIZZNjytP8LUdhqGsq
	uzT9gxkqpIWEQOK1KsPQE1mJjOsjUZPy60qAqaMcvpuGArqjTxA0Q7w=
X-Received: by 2002:a05:7300:8c2c:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-38b278e3623mr13458752eec.19.1798167444798;
        Thu, 24 Dec 2026 18:57:24 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm11324537eec.20.2026.12.24.18.57.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:57:24 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH net] net: airoha: ppe: filter shared GDM port MTU by PPE
Date: Thu, 24 Dec 2026 18:57:17 -0800
Message-ID: <20261225025717.103336-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

airoha_ppe_set_xmit_frame_size() aggregates the maximum MTU across all
running net_devices attached to a GDM port and writes the result only
to the calling device's REG_PPE_MTU(ppe_id, index). When a single GDM
port hosts both LAN and WAN net_devices and PPE1 is enabled, LAN
devices use PPE0 while WAN devices use PPE1, so aggregating across all
port->devs[] leaks a WAN interface's MTU into PPE0 (or vice versa), and
a WAN/LAN role swap (via airoha_enable_qos_for_gdm34() /
airoha_disable_qos_for_gdm34()) leaves the vacated PPE instance stale.

Snapshot airoha_ppe_is_enabled(eth, 1) once, track the maximum running
MTU per mapped PPE instance across port->devs[], and update every
enabled PPE instance's MTU register for that port. When PPE1 is
disabled, all running devices still map to and update PPE0 together.

Spotted by code inspection while auditing Airoha AN7581 PPE offload;
compile-tested against net with aarch64 GCC 15.3.0 -Werror and
hardware-verified on an Airoha AN7581 board (Gemtek XR1710G, Linux
6.18.68) by reading REG_PPE_MTU(0/1, index) across GDM1/GDM2/GDM4 MTU
updates, confirming both PPE0 and PPE1 registers stay initialized and
isolated.

Fixes: a7c6debfec17 ("net: airoha: fix max receive size configuration")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_ppe.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index e1f7a90..f055df7 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -104,8 +104,10 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 {
 	struct airoha_gdm_port *port = dev->port;
 	struct airoha_eth *eth = dev->eth;
-	int i, ppe_id, index;
-	u32 len = 0;
+	bool ppe1_en = airoha_ppe_is_enabled(eth, 1);
+	int index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
+	u32 len[2] = {};
+	int i, ppe_id;
 
 	for (i = 0; i < ARRAY_SIZE(port->devs); i++) {
 		struct airoha_gdm_dev *d = port->devs[i];
@@ -115,16 +117,18 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 			continue;
 
 		netdev = netdev_from_priv(d);
-		if (netif_running(netdev))
-			len = max_t(u32, len, netdev->mtu);
+		if (!netif_running(netdev))
+			continue;
+
+		ppe_id = !airoha_is_lan_gdm_dev(d) && ppe1_en;
+		len[ppe_id] = max_t(u32, len[ppe_id], netdev->mtu);
 	}
-	len += VLAN_ETH_HLEN;
 
-	ppe_id = !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
-	index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
-	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
-		      FP_EGRESS_MTU_MASK(index),
-		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
+	for (ppe_id = 0; ppe_id <= ppe1_en; ppe_id++)
+		airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
+			      FP_EGRESS_MTU_MASK(index),
+			      __field_prep(FP_EGRESS_MTU_MASK(index),
+					   len[ppe_id] + VLAN_ETH_HLEN));
 }
 
 static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
-- 
2.43.0

