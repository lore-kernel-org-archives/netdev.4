Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204055;
	b=U5C67FhdO0ZGCYqNsl8mgw2FEfElODBcnHEeAWjQypbY56mwwQsY6NCMs1UfM4wQtquL
	 DvDT40d0gZeX30jl/akZ9sOvP28ZJdmeIrA9HQffTxPjndA3B7ySJMq+qJxnRgA3TvlK1
	 cEYjc83phoLnmqanUWMdxXBFSl14WaoXq3O22prqLYpjlS1wG70irZCXnt+hrwr6G7aM3
	 IH7ujuzw9GA6V+e1i9yWT0yQSpIxnN8hS7dYmT9idA7p647AwPBWqt2RJfyIpBVNkk62H
	 QyGm1KCpJdX4W4YXDsjwaLnx7gxmX3eGgYeGN0aZY+0WqGHg3IxIF/7uk5bzZnYslEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T7sM0RdLOcJQy5PctRGL/dOotq7KymYV0M1F/XyephU=;
	b=XHfGgYzHWmt9tL4DdQ21EoqNHeOFkMS8f3+irjURcEtoygHNY1BXmgSuxFxd69HXhceu
	 sX9+55pLjEWLtLZnGcbl3el8uVkeUTaEoMXsDd179aIbcAIXiLArI4uYyqNIjb0hYsSg1
	 WHFXsDFXw0rttrKIgNMXVmPkVcy5cMevghebjsPfYIKw4CUKWVtg9ULlWJ02DTflwWVkE
	 fpiYMQTsaome/VXCoEc8YIzGD05fPfKxDZtdSvUMDMwavxwhCsoTEucSYFp5GUa2m35lD
	 JGjFiEJUNcvwsEU8Uv3p4h1uI/wuVuEMaRQNI31iSZP+nHEd4ZhxJN/xyUgK13Njeig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4mi6eyQ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E43B606A695
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E43B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4mi6eyQ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8556072f8f.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204053; x=1796808853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T7sM0RdLOcJQy5PctRGL/dOotq7KymYV0M1F/XyephU=;
        b=r4mi6eyQ0j/Ll6lEvRZo1ChIF/nWnERAEfDJWfzuD1IRUJHfeV+xrkDEcbzlg5e81N
         f+oSpSDF8mrdTQFA7aDGDx2nIaYKlIvg/mdcE5/pb26SWmK9dtemDCHPMvO5AHhAMxD9
         bPIqvaIVyGywMjgqWop8O3mgTeLMO/Hay0LQHTA7+UP4tdk9fPdCEIk/KmWYwMSOucth
         ZVOo2OQJNEQWUSozkRh2Vj50wdoUYPVtnR0CGmFAgkjb9OF60B6sL8M8bhX+2aN5nNSt
         Q+1hMbQaQCZNjUMiwe5kHb060DTfpSwDArWQuvDBU1aKtspwOIX7xNpJGhk0TWqqo7Pa
         yT/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204053; x=1796808853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T7sM0RdLOcJQy5PctRGL/dOotq7KymYV0M1F/XyephU=;
        b=i3l8Bali1jp4xN34Ijr0NCJXbC4djkP6Zz/fpjY9Q68ReGlmlYma3ygnq7IDwFhLBm
         9ryOvnyDt6JIZts90CWpHFP7Tt3iDT3nTahNYz5ABoibAdcRI2Wgb1JZ8gZ+Jn2TbnNi
         2uYFLnGot589gXVn/sFY745jQwpNdTtqlSwv0TQgWxK+c4vFHwIu6xbNVH+nFUpltOxJ
         DWe/4dj0PbRJhu8fXwPUrB1BOPzaNeKG9QYnzuK1du5vkGjytbspgIhqRz6zGACIiFpM
         Ce93RJHgxy3diiZSQXKxkH5vJVfrGk/xkLmkHvfmahmRmoZRFoeim2wsN8xUw4maghtD
         gL+w==
X-Forwarded-Encrypted: i=1; AL+hErEPR3NWE+/TTEFBtRMYiaSQK+DxXeyh7QZ1CtpJ/5OU0ltfK7jH+s5UeX4J828r6EN/Y9K84BI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8R1E/w3qhDsWWOp+G5so0BX26P4TjxSX/JSqLStZXGQl+NkeMq
	ys3JN7O227ycSsxQXwoH6NNSg3K+wmimeWTPOdzbfvNYw4wjYv6AHtTB
X-Gm-Gg: AZFdTZe7UEUNoMEvYp93dDepSrTur/JOVSM1evIZcgu9lQAZaBGjfsW7fnhuGOhm6im
	uCnwBZV2n9ePAdAsSdKYO3rppSUJzDOT2bl+wPYfJcOnlLw9kjtDgWU5ZOBDqlxaxnTmSqNHj5p
	jPe4iZXwy6WfUXRNc6bVkEjbv+qgTIHP7C7tJjNfuYBVbmsbgx9be5EzIUcxiwFuCpwobOTnQBo
	eW6qnOVkOyABC72I3RbQhDaORbtrdoi7Vhfmvymz7NOtqZc18smNkLrqoQLpBmlOzcfFYCCSPxF
	7MlcP2syStKRm/DzWYitB8AIshH5Xb4F4pFW2c4TuSEYJg2tDAbOMixjuovhfpOVoTGGO/6hHth
	dRSoRcDtHMKOR8WUsisoanW2Ta2SFE+/lF73duUOQJuSQ04+YVgOFO2MxWQM3drp5ZWlUVQz1Ph
	3degnbEJCUvEntFg6BDHeJfM9Br/ulMKXVWupzPaLst/eYBHdgIsPXwEaIRNHxf8obrBorV/wWz
	CL3aH4mwL7p9gBTtppA4v85abZcE9NndT8AvJqpIoJEhZohF8iVOFWf7qpLVw4CO8abmDgPqIwT
	iJUvIGY+kRQL88wfYKun5RwuiIUJVUvRXwv906w4c26k14ssxTBiSP9G0eMjB061MV2JF6ryrre
	skGl8uYV4+e8dg6yUcfixBJ2w+Fp6vI2bPmAV6VgcmKX3DVzrhLJ7cMPQraJD81TBBJN03CO4Xg
	4=
X-Received: by 2002:a05:6000:2913:b0:4a8:7115:fa08 with SMTP id ffacd0b85a97d-4abb0f3c202mr80636503f8f.13.1796204052699;
        Wed, 02 Dec 2026 01:34:12 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:12 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 05/15] dt-bindings: net: dsa: renesas,rzn1-a5psw: Reject the "ports" node
Date: Wed,  2 Dec 2026 09:33:46 +0000
Message-ID: <20261202093357.15693-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

dsa.yaml accepts either a "ports" or an "ethernet-ports" property. A
devicetree using "ports" therefore passes validation.

Replace the top-level unevaluatedProperties with additionalProperties
to reject the unsupported "ports". Also explicitly declare dsa,member
to keep existing devicetrees validating.

Also Add ethernet-ports to the required list.

Existing in-tree device trees use ethernet-ports, so they are unaffected.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added RB tag
v4: https://lore.kernel.org/all/20261104182105.1102555-5-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 .../devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml      | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
index fab6aa6237e9..9c477ceb170b 100644
--- a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
@@ -45,6 +45,8 @@ properties:
   power-domains:
     maxItems: 1
 
+  dsa,member: true
+
   mdio:
     $ref: /schemas/net/mdio.yaml#
     unevaluatedProperties: false
@@ -73,7 +75,7 @@ properties:
               phandle pointing to a PCS sub-node compatible with
               renesas,rzn1-miic.yaml#
 
-unevaluatedProperties: false
+additionalProperties: false
 
 required:
   - compatible
@@ -81,6 +83,7 @@ required:
   - clocks
   - clock-names
   - power-domains
+  - ethernet-ports
 
 examples:
   - |
-- 
2.56.1

