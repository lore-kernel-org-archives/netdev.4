Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002219;
	b=H89OjgI7uM4cmMZWtwejgRPtb3e92AKzQ2HiaTiSUnu0cxha0Qe1dB9J+fAkBne08zle
	 eDYr9T7o5FNIE8UOnDy1trV0JnrmXQ2ebvYtT3mm/IarfLKnALlWG07tjhnirJCbgmXbc
	 OaScQX5mk/ci2EwhzXtWsiEntesnHit3pxmPK7rf6J7Kz8MKkTas3mJ2yH1tXB/L/9LaU
	 +8XK5h1Ldngsm4Ac4DOzXpK/dm+djrMmErSSVd8q44w1OaPs2QSAG4jN9uAyvmwYwp7rt
	 3ZRpVyGPrj9TrgI3Y3e6+xyzXxbFWy8XIxJoAtqVdZtu9iAVrok3ouay4HEFPiIKDfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002219;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TZXxkVXZTOFbnCNPiy6ws/MamDxJtm2w9eWA0/yYjvg=;
	b=kCkznaKPYCtMlT09xfALYPMD5s7rqXSwW/HGvfT6Sbz+fkIZQJjkDyIvjCF+6pSFdAt2
	 FVtaG4x9ASJ+uFrFkEy2b+rkfxvntOKVIjzYo1AmVSK0Zwd94Yn3Ai/7GA/rB9ZfGd8A7
	 WDwE+awF1hI4DsmwolA7XZAe3DOe7mnU2SoTGHFEeoSm7W8GcIhU06KRoeSIVnG/Royx2
	 MayybaeuXfFKLSoz93AKERzVk541kM97i9McY4jKQgN8xoljzETRThoPSOB4MFnmgzKap
	 Mqlch/gGtRe9nxDDbjwbWoL30KG/xjOA2bQZbQUXzFnDFdrmof19Y0wqtmJryt6nygQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=vu3WutAZ;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3626606A33B;
	Mon, 30 Nov 2026 01:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3626606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=vu3WutAZ
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 1D41C42A36;
	Mon, 30 Nov 2026 12:30:11 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796002211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TZXxkVXZTOFbnCNPiy6ws/MamDxJtm2w9eWA0/yYjvg=;
	b=vu3WutAZeKjwUbMYQ/AlzwecWNG9jfczfHPFGHUFmyeet2VHSd8CJk3vH9kZYwkwy1AiK4
	s2YvAyZgr8ZRXhjIbIEFFoaxDGSG7cvofWp4tzyC208nm9Xy5LDG2YHiomitBhwLs18JBw
	hnw9V9/1L7zqYkE5yA5qTGNObnUQCc0fVyFTMYhAVi23Z+IRJhxCY3E6k5FHZCLS4A9Edr
	jccdc8u3yzJ/XUJTxNGXBYMwDaNXShsyu67VWgdgyisxF0IGCTdXc4ySpxAdGQS0oEjqsH
	9ka+8oc13OmEpVPJDW5c9tsOMy4ff3AGNn+QA0OGJ7VjxZ42dmGpgVq3jDu3GQ==
X-GPT-Reason: This email is classified as legitimate personal/technical
	correspondence. The sender (alastair@d-silva.org) perfectly matches
	the intended mailbox (alastair@d-silva.org), and the content is
	a technical software patch related to hardware drivers (dt-bindings,
	net: allwinner). There are no phishing indicators, no suspicious
	links, no urgency tactics, and the "Assisted-by: LLM" tag suggests
	a developer workflow rather than a scam.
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
Subject: [PATCH v2 1/7] dt-bindings: net: allwinner,sun8i-a83t-emac: Add allwinner,rgmii-clk-ext
Date: Mon, 30 Nov 2026 12:29:56 +1100
Message-ID: <20261130013002.3513695-2-alastair@d-silva.org>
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

Boards such as the Orange Pi 4 Pro wire the external PHY's 125 MHz
CLK_OUT to the MAC's RGMII TX clock input rather than using the MAC's
internal GMII TX clock, and stall on 1 Gbps TX unless the glue register
selects external GMII clocking.

Add the boolean allwinner,rgmii-clk-ext property so boards can select
the external RGMII TX clock while preserving internal GMII clocking as
the default.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
index fa28df89b48e..7ff467dbeab9 100644
--- a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
+++ b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
@@ -104,6 +104,12 @@ properties:
     description:
       Internal RGMII PHY RX clock delay chain value in ps.
 
+  allwinner,rgmii-clk-ext:
+    type: boolean
+    description:
+      Use the external 125 MHz RGMII TX clock provided by the PHY instead
+      of the internal MAC GMII clock.
+
 required:
   - compatible
   - reg
-- 
2.53.0

