Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002228;
	b=f94YCWl2m3qVep1PQRXlauuXO3wWnYZ3K9cMxZzMfuR3iK5k4qLxy+gGpc3HBuiyfhfR
	 Gj37578oKmKGzoZIvWsEfOxaOaCvShnLDZPMyS6wjA5G6ygq4Ck2yqYp7qOPIwX8lPsHR
	 QrEPXgAueccu0ZBLA3coVnvSS0LUy0SeySFHmCWvZJTYSRf6243XVYQZue9yRHPvKiKuA
	 SKUPyfQZoTUSVKFKGzVfra0rr21LR17ULvJBArtecheI5pfn/bacLw6zlT4NvQQGzQ5cq
	 ec7YV3nl1tKL8b5DNFSVZq1SyqSN6YNS/QsqWY9O0FMlls/DamLE/1beSesuuPI33DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002228;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MA5x3PHY/2tsJdcpsk2dSqOmTriXkHFwFYAAHbLRrDw=;
	b=FxLubQ1mgHL4dNeDNXOPulbtj5oZrxdjzRYzhgvkzZPkJetXYhRDJj/INJyY0Co96WiW
	 WisY7C0cvUgni/IhEcE3YNuT36djPLr5T4Rnwocsr0gtK+W59FIA+kJXNyK1U59LRcMYh
	 z9qLzE1bAm560iPw0n++tNSTEIkizGl0+4ZxHn1kwNqgbeopp1BwDH4UGJUPx2YMVEsjj
	 2EDZReK05fJvT00FgTgBIKbscEa/bt4Tg0PF/f15teRneCkOJGNmElbdPteiW8/Xvtswf
	 2WHM6jYoshfEdKhPsyBJd1vbkd7LeYPzpA9Wkw/utzzB8wfMeuhCfxZAj5wmZV3X+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=QANpcQFo;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACB5606A32C;
	Mon, 30 Nov 2026 01:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACB5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=QANpcQFo
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5E11145857;
	Mon, 30 Nov 2026 12:30:17 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796002217;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MA5x3PHY/2tsJdcpsk2dSqOmTriXkHFwFYAAHbLRrDw=;
	b=QANpcQFoJEuD1bwlIw/2ltzpEgrHXovT+gut1rF6O/pI2ymDU88Xsnwgg2JAfiaYMem64n
	2Iq9tXBJw9Pl8cNPWg3bomqHliKiIH8YZV7zVrqtuTdwQzahzhHogy2RWu3QTwstPN+XKX
	L22/zvVGJTDQbyxgVf6fj6peX1VrthXxWB+5+dCXIfVn02KiSOi78nF/znR1ae2s/Re8XA
	zyvC1T0ZyFJdU7ToCc4G1lMDPm5TyYuR5gkNGRN3iaxWA30/+SUpETNC4c9XK6WOtwRfpe
	dNf6XlFAJWEMefqaG2Ux2KK+UWvUjXLaTsNgeuLeqgXyCA62VN8Mhz94YDOGwg==
X-GPT-Reason: This email is classified as legitimate personal/professional
	correspondence. The sender (alastair@d-silva.org) exactly matches
	the intended recipient mailbox (alastair@d-silva.org), and the
	content is a technical software patch related to hardware drivers
	(Allwinner A733 SoC). There are no phishing indicators, no external
	links, no sense of urgency, and the technical subject matter is
	consistent with a developer's workflow.
From: Alastair D'Silva <alastair@d-silva.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 2/7] dt-bindings: net: allwinner,sun8i-a83t-emac: Add A733 MSI-Lite0 clocks
Date: Mon, 30 Nov 2026 12:29:57 +1100
Message-ID: <20261130013002.3513695-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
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

On the Allwinner A733 SoC, GMAC0 sits behind the shared MSI-Lite0 bus
fabric, which is gated by ahb-msi-lite0 and mbus-msi-lite0. Without
consumers holding references to these gates, clk_disable_unused() shuts
down the shared fabric and breaks GMAC0 link-up and DMA.

Allow ahb-msi-lite0 and mbus-msi-lite0 as additional clocks on
allwinner,sun60i-a733-gmac210 so masters behind MSI-Lite0 can reference
them directly instead of marking the clocks critical in the CCU driver.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml  | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
index 7ff467dbeab9..28ca217157fe 100644
--- a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
+++ b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
@@ -71,7 +71,7 @@ properties:
 
   clocks:
     minItems: 1
-    maxItems: 3
+    maxItems: 5
 
   clock-names:
     minItems: 1
@@ -79,6 +79,8 @@ properties:
       - const: stmmaceth
       - const: mbus
       - const: ptp_ref
+      - const: ahb-msi-lite0
+      - const: mbus-msi-lite0
 
   phy-supply:
     description: PHY regulator
@@ -335,8 +337,10 @@ allOf:
           minItems: 4
         clocks:
           minItems: 3
+          maxItems: 5
         clock-names:
           minItems: 3
+          maxItems: 5
         resets:
           minItems: 2
         reset-names:
-- 
2.53.0

