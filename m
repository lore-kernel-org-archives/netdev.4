Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.220.189.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931542;
	b=RprLUigtJl7NQ3xLzB7/Mbvz4IMwr+VAFAWRGCbYife0eXlxjTxVNR3ygZAGmffQMmCw
	 UefEcBGK6DUujhzmF1imPRyrvovNGxawMilU9AEUNIB4Qu5GkhVQlAxhy22Jkqge2v5PF
	 wCAkrp+2ZIRMZ6tuWTFmU/fMLWuTjSOlNJsGqaac3dGYLltFKdtI8kQst7lLX1+llwNT3
	 B9B01ME5yjtKHB8JJBvKgAO8XRY24OvD3tGbtqPoB1tkfLi4d5nlO4/nManjJT9iU3J+s
	 /EWecKajNCt/9aiSsS/9KdCa60DccKGxXgQrX17V1rQ6VDj0sdFCU+SNUssBcf+SLpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931542;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-UID:X-Rspamd-UID;
	bh=RSfElcFrUtW/S9Nuj6i8j/t315sKnS+tZiMwLIbMbp8=;
	b=uC9TG/CtQaxZbI4exQVei2Bw8H/B9fWy5ZmjduyknprSwirTKcE/DeT4oA1ehNSQ+iHk
	 uUCcdf8TnzpyohxSxd5G0kv8f9b3LKOuUeHm2cz4PvCUNUpkgTdwPxMj6lE1CoAZwoLvH
	 To8Gc3mXhe86844BikBDjs7xCQvP3P8cxg8mhllATRVOmoun/4SSOnfwNxZZT8z0PPZen
	 k/YnmcOJ/b/i8kcR3oXvC42Zu+2rbChK+Z9Qll7nqEpLxZq7QHMAQozqdVnteydR3hHuG
	 4cRvQ50AWWG3otUD14rxwG3OhwJ28KX3e+5jZi4GC0Pc1ccB2kmVFfLB0vj2URF2/5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tk154.de;
	spf=pass smtp.mailfrom=tk154.de;
	dkim=pass header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=SW1Q78fz;
	arc=none smtp.remote-ip=85.220.189.106
Received: from smtp10.goneo.de (smtp10.goneo.de [85.220.189.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D1C606A33F;
	Thu, 10 Dec 2026 19:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D1C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tk154.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tk154.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tk154.de header.i=@tk154.de header.a=rsa-sha256 header.s=DKIM001 header.b=SW1Q78fz
Received: from hub2.goneo.de (hub2.goneo.de [IPv6:2001:1640:5::8:53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by smtp10.goneo.de (Postfix) with ESMTPS id E0E04240091;
	Thu, 10 Dec 2026 20:38:53 +0100 (CET)
Received: from hub2.goneo.de (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPS id 16D12240268;
	Thu, 10 Dec 2026 20:38:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tk154.de; s=DKIM001;
	t=1796931532;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RSfElcFrUtW/S9Nuj6i8j/t315sKnS+tZiMwLIbMbp8=;
	b=SW1Q78fzqW1eDZ7HGKkJBjzWreLz2OapU44zC7IKKipErltNtkLVx7UJVcpOlc5vKmjivL
	aSo5AfMFGKskfs4vpt7rv3AfIkf6yXzD/sWzMORmerjXkQhqvXiHcbXA7wV2aHjS9plbaO
	wKrxT7ozpRXSAWj96IqXULvu1kcLDwI59oJwsM9OYaFYhBq2T8j7o4bRH5cAL/3mhRwgbO
	9yp6rgXmLF/YlFetsls25qfbqbG7sIKnx+u6ZANHx7GYTW/71OxfvX1lpJfufV64kPRlM5
	OWqs70nt0tNHfoyT2+4pMWkV/DRZidZ/PCRZeaFl8lY7IPyh+fNoVFPo5NAvVA==
Received: from CASE (unknown [195.37.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hub2.goneo.de (Postfix) with ESMTPSA id 5116324023F;
	Thu, 10 Dec 2026 20:38:51 +0100 (CET)
From: Til Kaiser <mail@tk154.de>
To: netdev@vger.kernel.org
Cc: Luo Jie <jie.luo@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lei Wei <quic_leiwei@quicinc.com>,
	Suruchi Agarwal <quic_suruchia@quicinc.com>,
	Pavithra R <quic_pavir@quicinc.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Til Kaiser <mail@tk154.de>
Subject: [PATCH net-next v3 2/8] docs: networking: Document IPQ5332 as a supported SoC
Date: Thu, 10 Dec 2026 20:38:17 +0100
Message-ID: <20261210193823.1419650-3-mail@tk154.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210193823.1419650-1-mail@tk154.de>
References: <20261210193823.1419650-1-mail@tk154.de>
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
X-Rspamd-UID: 5df3d4
X-Rspamd-UID: 63c2b7

List IPQ5332 among the supported PPE SoCs and describe its hardware
layout. The PPE runs at 200 MHz and has two front panel ports, two MACs,
two UNIPHY instances and the EDMA FIFO for host CPU communication.

Signed-off-by: Til Kaiser <mail@tk154.de>
---
 .../device_drivers/ethernet/qualcomm/ppe/ppe.rst     | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/Documentation/networking/device_drivers/ethernet/qualcomm/ppe/ppe.rst b/Documentation/networking/device_drivers/ethernet/qualcomm/ppe/ppe.rst
index 04c48cec66d5..00a6dc7ce1eb 100644
--- a/Documentation/networking/device_drivers/ethernet/qualcomm/ppe/ppe.rst
+++ b/Documentation/networking/device_drivers/ethernet/qualcomm/ppe/ppe.rst
@@ -96,6 +96,10 @@ The port wrapper provides connections from the 6 GMAC/XGMACS to UNIPHY (PCS) sup
 various modes such as SGMII/QSGMII/PSGMII/USXGMII/10G-BASER. There are 3 UNIPHY (PCS)
 instances supported on the IPQ9574.
 
+IPQ5332 uses the same PPE architecture with two front panel ports and two UNIPHY
+(PCS) instances. Its Ethernet datapath has a CPU port (port0) and two GMAC/XGMAC
+ports (port1 and port2).
+
 Ethernet DMA is used to transmit and receive packets between the Ethernet subsystem
 and ARM host CPU.
 
@@ -118,6 +122,8 @@ PPE driver:
     through the UNIPHY PCS block. Each MAC block includes the GMAC and XGMAC blocks and
     the switch port can select to use GMAC or XMAC through a MUX selection according to
     the external PHY's capability.
+    IPQ5332 has two MACs (MAC0 and MAC1), connected to switch ports port1 and
+    port2 through two UNIPHY instances.
 - EDMA (Ethernet DMA)
     The Ethernet DMA is used to transmit and receive Ethernet packets between the PPE
     ports and the ARM cores.
@@ -164,7 +170,7 @@ CPU code counters and queue counters.
 PPE Driver Supported SoCs
 =========================
 
-The PPE driver supports the following IPQ SoC:
+The PPE driver supports the following IPQ SoCs:
 
 - IPQ9574
     The PPE runs at a clock rate of 353 MHz. The switch core has 6 front panel
@@ -175,6 +181,10 @@ The PPE driver supports the following IPQ SoC:
     375 MHz. It supports 3 front panel ports (port1 to port3) with MAC0 to MAC2,
     and only the EDMA FIFO interface (port0) for the host CPU communication. The
     EIP FIFO and port4 to port6 are not available.
+- IPQ5332
+    The PPE runs at a clock rate of 200 MHz. It supports 2 front panel ports
+    (port1 and port2) with MAC0 and MAC1, and the EDMA FIFO interface (port0)
+    for the host CPU communication.
 
 
 Enabling the Driver
-- 
2.56.1

