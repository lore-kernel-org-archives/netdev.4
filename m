Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517186;
	b=INxdgagm9HEYfA0Nx0L5LtpRzEcJBzeB7DFyU2n07HFqec9jQaXgS45zmtIM29mOApww
	 64BsY8x+pCvMJ+mR3YTKuBanueIDNLzMKHA7574awzQJflfPXALCMbYSl36tHFpqckRk4
	 8RE3n69knPrtOgWNFYsx9iSm+B7kM+c85lq1FT1pF5WysrLCZpTzS+8RQwEqbmXCEbUJt
	 nIa6ewC6kZyF9OJz/Yu5ShInc/kWqisMXGnp1JA+CdhKJaGVaJdPeJ8uadrK6qJPcY5Th
	 SUG7qt4+vwLeGYPFpjHsbarP+0+RkhAxQAiqT2z0XTr63hRWbei2go/AHhSKTLIiang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517186;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Rqz+LG5RcZeQjxCee1hWg4q8Pvor9F563xu4jzPmfpI=;
	b=HZeHUSBBPMe9WqRQqqZ+HbnV3Hgg2JkZyNOXYHGDX1js0mbiTu6MYmQ27HkDM4SzH59M
	 KOLJviPgwSHOTTHJVIVSvkRu0sopKzavp0TwJDAcOwzetnSBZwO8lDwEHXvubQoXsgM9S
	 09npWPLAEAo7TWj7/1XkI53+8m03GnJkLHqLbeAgI62eToq7gFwATcc2/jjhrFVYfiXWY
	 CKR6/FMzdIw67L6l4cdXnRu3ohpUONr22LCodTJZUPvKeFI1hwrzAOvYAK3c+h37NVoMt
	 lANJaNPhIie3azzo01hy6nsEXC8TL2lPMcWndz2xxYTkwIlWJqwLdMvq+L7YpViQspw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3891E606A323;
	Thu, 17 Dec 2026 14:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3891E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xeAjf-000000005uP-48Sy;
	Thu, 17 Dec 2026 14:19:44 +0000
Date: Thu, 17 Dec 2026 14:19:41 +0000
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
Subject: [PATCH net-next 1/4] dt-bindings: net: pse-pd: skyworks,si3474: add
 interrupts
Message-ID: <a19ffa423789977f8ab22a425a39d30970f95a5b.1797515533.git.daniel@makrotopia.org>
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

The Si3474 has a single open-drain INTb output that signals events
from either of its two quads. Describe it so a board can wire it to
a GPIO and let the driver react to over-current faults and power
state changes.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 .../devicetree/bindings/net/pse-pd/skyworks,si3474.yaml      | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml b/Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml
index edd36a43a387c..fb74732b3acda 100644
--- a/Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml
+++ b/Documentation/devicetree/bindings/net/pse-pd/skyworks,si3474.yaml
@@ -25,6 +25,11 @@ properties:
       - const: main
       - const: secondary
 
+  interrupts:
+    maxItems: 1
+    description: INTb output, asserted low by an unserved event in either
+      quad.
+
   channels:
     description: The Si3474 is a single-chip PoE PSE controller managing
       8 physical power delivery channels. Internally, it's structured
-- 
2.56.1
