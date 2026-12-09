Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789374;
	b=f0dUk1Ac+qQFgP1ftI9VDkkAd7XiK39hfl7BaDTh2x9eaG/DpHaHcfQ1JxqXOsjbmKiH
	 tIsLxxmiaIg6AVcvizO0jU1CFAMc8RzEo98gcD4LHTtpvYMAXuZgf+VTWBHwdkDC081Mn
	 peLb07IgDVCV/92Mkq6JuW0F5RH78qYTQUjD+C6RG+90tR28U/n5kiHpqGFHCy50XMvfR
	 iMMXlogfpm5MP6ZIQMruOJK8F6F81Vmm+MgE9HvLJastgmJDdrXZiaChDHBoD7ns7pC+x
	 86zIGPxg+C2GSNR2BJrd5R+mFVyZ4sX9sAU3v+OIMnYq1C5pXIybzY9joBg8QRwOgHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789374;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=k/fvIYU9iTiS+XkXY4OCXWsmJqg4WBmMQTJVhykysAg=;
	b=eGR70m0MkS+RA8Af4c2pmWWmg1JDlSBNyQAdgPDJkQJsoQr//DBcNs0tNKmN5cNNkm+X
	 DC4v6D3FsNM7kbQSu0WpFmiiGDZjsbz/TsSmJkIECKp9p/8+JApQB5UUorxqB4+wA2E9n
	 Znuen3RCzjR7bWmV8R+9hiUq6NG409/r7y29w8KMsD5NLToYI1OL7QZUi3In99nKf5bPt
	 a4jaA50MRNqKq5+BgrfLmSn5lcwc1yTdjrR1fgqThVjjEsOIuceW+bs3OWc42HXO8IT9x
	 4mQzVtBnQZ2qVhYkZFMjGUT+SbSN2eThg/tL6ML5b6Xu+5luIP19E62hDAOg1yZ+XfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OL733frV;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFFA606A69F;
	Wed,  9 Dec 2026 04:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFFA606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OL733frV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789372;
	bh=V+YUhDSkhzQeT687iBL5G3ZSEd6ZMGbQOhiClK9C+Xg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=OL733frVk8c+gbIl2yVs+Ft9ZTo8q7fm5ISglNInAPygwlgYtx6qVL0XYzV96aNox
	 T7U4d3fSpd45GRLlCL+3UYUMSHHk6tGDnZScMvw5LQblYXwjPkC15epwQbxxuMumj4
	 VmS6e1tzisTv1bF1WUirYSDO3GQeQvPBO9nzL00H0XgTV92cU6oRT803bROCRPZhDv
	 So+9z9Hwp1uPKDx0nMJRAf6uIZFHxFHnWmgmTevW1y4HRwN24xnsTIz2OvyYXjpbBl
	 CHtPXsLQWxHRcJOIp1cXoZOKC6F8SOv4DNQTGN93SXoY9xP8MJo7veYaE/ilSCuvJL
	 X4NNc8xeiqbBw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9E6E717E005A;
	Wed, 09 Dec 2026 05:09:32 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:21 +0200
Subject: [PATCH net-next 20/23] dt-bindings: net: aeonsemi,as21xxx: Allow
 describing the MDI pair order
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-as21xxx-gen2-v1-20-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
In-Reply-To: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@collabora.com, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

The AS22xxx can swap the mapping of the MDI Transmit/Receive Data pairs,
which lets a board route them to the magnetics in the reverse order and
avoid crossing the traces.

The PHY cannot detect this, as it is decided by the board, and its
Auto-MDI/MDI-X support does not compensate for it: that only swaps
TRD[0] with TRD[1], the pairs auto-negotiation and 100BASE-TX run on,
while the reverse routing also exchanges TRD[2] and TRD[3].  Leaving it
undescribed on such a board drives the auto-negotiation pulses onto pins
the link partner does not listen to, and no link is established at any
speed.

This is what the common enet-phy-pair-order property describes, so allow
it for the AS22xxx family instead of adding a vendor specific one.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 .../devicetree/bindings/net/aeonsemi,as21xxx.yaml  | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/aeonsemi,as21xxx.yaml b/Documentation/devicetree/bindings/net/aeonsemi,as21xxx.yaml
index 14f4cc96b357..781f33d34785 100644
--- a/Documentation/devicetree/bindings/net/aeonsemi,as21xxx.yaml
+++ b/Documentation/devicetree/bindings/net/aeonsemi,as21xxx.yaml
@@ -42,6 +42,16 @@ description: |
 
 allOf:
   - $ref: ethernet-phy.yaml#
+  # The MDI pair mapping can only be configured on the AS22xxx family
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: ethernet-phy-id7500.94a1
+    then:
+      properties:
+        enet-phy-pair-order: false
 
 select:
   properties:
@@ -128,3 +138,17 @@ examples:
             };
         };
     };
+  - |
+    mdio {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        ethernet-phy@1e {
+            compatible = "ethernet-phy-id7500.94a1",
+                         "ethernet-phy-ieee802.3-c45";
+
+            reg = <30>;
+            firmware-name = "as22x1x_fw.bin";
+            enet-phy-pair-order = <1>;
+        };
+    };

-- 
2.56.0

