Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642650;
	b=PZ/4wS1tQfsni0RgYjaz29v6di5O0voO3gg0fiJ4Ij3sn+EtfXy/WScaPH6w3tyD6nrp
	 Wai8PwWSuNYDCz6FqjiaHV7zkAiWsb2/sc9nvDOF/oWGqQwYA+URAuRYQddjEoUVXLd0l
	 T9sP8A66ZKzohdigdxhpxtPN3xvPa1Ni2L+SWu5AeRw0LFoI11/MKoFZo9eCp49x4tJGW
	 10DlRBR+FpSSagZonHtzt9mPXYYp1DCkzcP3Gi+C9BeS9eeTbC+zeu+wmJmWtQ2GbFCgw
	 1BArnwA3VUIziex1rPQMnX81zeFofSsa4Th/fLD6PjTHdSSe1fq+fuNSgA4LsiGS1sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642650;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=yafGho6Qq/iIOoCS7dF3XeImYyZ9P7iVJ0qnZ9iLxD4=;
	b=jClOvtN+68Yf2HUmDZWjClsCy109jowB/z8tySh6lDiITnv0dTtv01owxIVJTbFLQzCb
	 voqtPjMHseB/GKw7zYCTkFOrSnCcRx+naDRObNkUDgg7OGZn1GMF6VelA+6SKNv4ybm6F
	 CHEss6U2s5KaYJCFpdqY1By7vkLXPwIgwiW6NT0wOYs8OsQKzLzywUFjKMUmYode6LiEG
	 cL7Q6U+726IYzq3bqAc2luPkHE1nXuXw2hYfJksy/bgVM+Xmj+fgkdnDqk9zoAvaIb9/m
	 Kp6Q8d5SHNpSKvVusMWaRz6fVEK++M8i7MmHDXmb2m4Zo0hHujyzo20SN+n6PL07Suw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=gkx+MS2c;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8691B606A683;
	Wed, 30 Dec 2026 14:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8691B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=gkx+MS2c
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E3C311037D9;
	Wed, 30 Dec 2026 15:57:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798642636; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=yafGho6Qq/iIOoCS7dF3XeImYyZ9P7iVJ0qnZ9iLxD4=;
	b=gkx+MS2cLhLUyQbcE1Xyr+Zoj9luXOz1Nu3A0L6HPhHmxf/Xy/+BA4rl470PUAe8hveG72
	O0XhjUVTtQ9wux1PGt2s7XbK0QFaYZwttiveTrbWVAO5hJcZ5kAoP9yd1bLXssI2qysRJM
	KgQla/rsteyyb+yu2w2vQSlz9051UlU2BTgZhi2TrQjKDbQwEX1vMdsc2aq8EsYj6ZXKrb
	BkLEQdk2PaXey3PV+1sW9rvQ6iWmt8x5BmQhkbMod3VlXNXKh88zu41BLlc9yINfkn9/fq
	nKlq64QNrGg11eP+o4MVlb34AZxtjVusT6pbFQ9ME8Qh9qOoPFrcnmldVzLaYw==
From: Marek Vasut <marex@nabladev.com>
To: netdev@vger.kernel.org
Cc: Marek Vasut <marex@nabladev.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew@lunn.ch>,
	Clark Wang <xiaoning.wang@nxp.com>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	UNGLinuxDriver@microchip.com,
	Vladimir Oltean <olteanv@gmail.com>,
	Wei Fang <wei.fang@nxp.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional MDIO clock
Date: Wed, 30 Dec 2026 15:56:59 +0100
Message-ID: <20261230145707.213850-1-marex@nabladev.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Document optional MDIO reference clock and clock-frequency property
which allows configuring of the MDIO bus MDC clock from DT.

Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: Clark Wang <xiaoning.wang@nxp.com>
Cc: Claudiu Manoil <claudiu.manoil@nxp.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>
Cc: UNGLinuxDriver@microchip.com
Cc: Vladimir Oltean <olteanv@gmail.com>
Cc: Wei Fang <wei.fang@nxp.com>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: netdev@vger.kernel.org
---
V2: New patch
---
 .../devicetree/bindings/net/dsa/nxp,netc-switch.yaml  | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml b/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
index 1b35e4cbd0490..8dd39cee9e030 100644
--- a/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
@@ -30,6 +30,17 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    items:
+      - description: MDIO reference clock.
+
+  clock-names:
+    items:
+      - const: ref
+
+  clock-frequency:
+    description: MDIO MDC output frequency.
+
   dsa,member:
     description: >
       The property indicates DSA cluster and switch index. For NETC switch,
-- 
2.53.0

