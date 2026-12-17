Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517210;
	b=sVlopJEFxXbNCaT/cUMsu/n0H39Orlme5S/e8jPwcfVHxFBVngg0UoHxlMNMw9ulspEK
	 GRq9w7LXF1Xg4DEFPhecSgG0o02LlOcH9xWn1AjDWff8kJ8UrZvTRlYbJXiQ0aSuIbb3M
	 RH0Fmw4yalZDI3+3mZLBfTUXee+hoODtjkOwezusvJvp1RjBekJ6eZCI2rDb5oik5Uzat
	 UUPlzUiWiG62CVJ1fcJQh573iN1Op3sqbuxl8ML66DLrNjwv81YFKXOz1X9CUrQbsP4Ph
	 DX7winR48OTmJFXFZ5sV9buNb21emEDQUPjixxN3C3PAOMaokgmjKWjy7tV6aBYPPcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517210;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zfK4JX1g0YOvoS1dDtGVPd0g16tdjCor3EnoD2bxEEE=;
	b=U77a9wilejCrKfsMoEQSH1gmirUw9keiQaCQRG60BghAP2uGmedocczUFXUCg97rAHtO
	 WX494VAtmrP5aDvtU9g10cALXj0sNlvdRqzxBx/SoqeXnyxzgM6x7dkuMNFCRpKE2rcTV
	 LYv9FJTCuztfCQWCgaoKyidt4EVxCmUDaU8MzGh83GEM/32TL7hFGoMdVp3i+Q/j+24fa
	 E7b/xrVN4nCcElWRbUUjtI560QodRkttSbQhWqPaFvFRaUTDqPha2k2edWzTVg72MSHTe
	 l5ZCOXaxrSCalPeErECDeWXzT2PWn34tSTCK2b9b9HMdiTGTtETNiPKH+Nz4WvQskgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E11606A31D;
	Thu, 17 Dec 2026 14:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xeAk4-000000005vH-05of;
	Thu, 17 Dec 2026 14:20:08 +0000
Date: Thu, 17 Dec 2026 14:20:05 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Piotr Kubik <piotr.kubik@adtran.com>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: Chad Monroe <chad.monroe@adtran.com>,
	Piotr Kubik <piotr.kubik@adtran.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH net-next 3/4] dt-bindings: net: pse-pd: skyworks,si3474: add
 reset-gpios
Message-ID: <cca466f42cdeaacf00ad6a4df0a0ef93123377d0.1797515533.git.daniel@makrotopia.org>
References: <cover.1797515533.git.daniel@makrotopia.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797515533.git.daniel@makrotopia.org>

The Si3474 has an active-low RESETb input that boards may connect to a
GPIO. A hard reset is the only way to bring the controller back to its
power-up state, as it otherwise keeps its port configuration across a
host reboot. Document it as reset-gpios.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 .../devicetree/bindings/net/pse-pd/skyworks,si3474.yaml       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml b/Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml
index fb74732b3acda..3e3fc94f65c41 100644
--- a/Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml
+++ b/Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml
@@ -30,6 +30,10 @@ properties:
     description: INTb output, asserted low by an unserved event in either
       quad.
 
+  reset-gpios:
+    maxItems: 1
+    description: RESETb input, resets both quads to their power-up state.
+
   channels:
     description: The Si3474 is a single-chip PoE PSE controller managing
       8 physical power delivery channels. Internally, it's structured
-- 
2.56.1
