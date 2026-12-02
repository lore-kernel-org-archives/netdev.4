Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204056;
	b=ectrLFn0gc6M+1vhsc1IqTY3R40vGpWqdX/N19P5AlXzL/mALrSuI7s6AoCCDvkY1+Pf
	 By7RgDMU8M+/rCuhubT6tQ9INwKGNP5h/5NwCEHt9G1RYoyKS3EVsxY5BE4rKfWIqaJq5
	 lhtP6aZJrfLrBAhJ8jn6CJGNkPPprBehVkA7hyRWs2woKqzFYsNhEJvEJJxAg70AqDIXh
	 TcWrrL9UHDUpgGhlN4TPIkw9YOxbzqGx9K9OYnUGur0r/vtZ05dUeS2BnS3dEfQ0cO9i9
	 yScBW4Xy27pd5gUy3HvDNynjl2tdcNXskZmS+ho97GWmi4ejsWnHZuwDG6EYXNSzGVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rxohATCYF4xHdORk1yWXcip1nWO5+8hgmJ0riylkRBM=;
	b=TWCzZgBQDZZK06eEhajcxy1XTnoUR42sj6LMkT/Yh4zZgoCVzIK4vNv6b3yMpcNLbtk8
	 o9C0goTG3wd8zixENhfLVNgLKZLeB/qXhTL0rqVEMU6spoms2qjYtn1qluT9NVY0oqH82
	 Wmcue5iSXn0CL68eTv17WrmrjQL6oDavIaJHU1myROMlIykZ9VxAfuZFKy9kt/c4RSgEv
	 9WmTlLrTqVIdmZxTkfPGNi+Ec2Trkw7U/CMGvgr63N1J1RIxCJP78BdkvKN+EYqvi7Ifg
	 IDtH1DhRBu0gMlVMCODELCG/gXvKFuHRHuJtUzdB2cC4G5X3WVzXz5zecFaiJ7/WKzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KK7JNYgL;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AD5606A33E
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06AD5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KK7JNYgL
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so161381995e9.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204054; x=1796808854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rxohATCYF4xHdORk1yWXcip1nWO5+8hgmJ0riylkRBM=;
        b=KK7JNYgLNngKPGiIE9k676QljVuuFCQeY9ikxNIWCYyl2RqEZNLX/LTqq1xWTS2UvD
         KW66KU9ckLuqE1JcsWqrLjFscdCqsp3fKSY32or0fHt0WI6eed2izjHD4WUKzaWHAUy4
         /dhpsDDCC+uxj8SXBAWvfZfkLQ93zjy6gck5Amsuh5EFze/MKhiMrN0ZO3OEiG9C8iDf
         Rn2IHfyDqnErvreUk3AjYON/x5DMVIUySw4qD3DJUuoi3yz9x4FavfZa73ThRpmYuiWp
         TxtVi4goXZWWRH2pARa54Ah3ooifBISnUoOArYJYZ2eJd9CwSwSfIBkY1h4k4L74bON7
         X0qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204054; x=1796808854;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rxohATCYF4xHdORk1yWXcip1nWO5+8hgmJ0riylkRBM=;
        b=djy7Os01Tsk0SdzcCo9GbWJPiU8stssGbSuRlviLc5ru5yuDB/ZL2meWDTI6zfEZHu
         jU1pog5evlFssuU7LH/IKk5quQ0U7Xde45JHVRG1NzRfg7MlDwV7iPgx2odQ37cfpOWI
         M2DRWzmg4ROn8+jtqxNzCP8EcLuR31qIENUFgI9zxUWJ8t7OqpBf2mQO1B/4KS3AeOBP
         bwrXoIC9TVffrFHT+f169hSVcnK9SW2vj12xkCx4hHnqmfWwdTX5H63uibknh+tUUXI5
         3C8+BvwF6/YigKNs2wyZlovANWU+Uh92sW7uvhSoHREJ1TY13EFIWDAje3yF+v+VEToC
         A8fA==
X-Forwarded-Encrypted: i=1; AL+hErFzNxYuOzv8NK9Nwgke6o8FJSS7SoctorZOQq2j+wJcU3DpSZnU6RGv7xmGGxel/hwHxmHTRrE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+sadV9F/CTz67cSj0an/Dar4kVs9uMkmwC9xL0vKnVBI6p+D8
	QtphcqOUBmrEvhWjd2gul+RSRegUNMtn/2Ml0i3afK8J72T1v+Nw1tJV
X-Gm-Gg: AZFdTZcNe+5pYhIWlZELGCLIAkrGneXXPOJhMQxLvuh1ek77yZV6shN4NnN9rCHiRTM
	bVghfPj725/V4cjXUK+jr+V6/byQafnlHw0E5yaFr2Q2lpL+GAOS2XfJgoOGYAj6lmWWBvsmxAq
	+9YC/sIoHfAckV8gCiSYnEMbHfjqS+jCne/8uBiTTzyNzv8FQOAl9TuWvQ/SsFPV5bZY+ZUJZij
	YQ8Ym5SGEZb+KqJu8iXKMTmPkxX6qOmCRCWEef2sAKu+KHinaCYyKB8RkPb+UovkEI2yHs/eNdK
	IpOttxukH/mKULU5WAjT+FFDJKgyR4maEGHwccs0xtWkOaC066g6mWGoLwkJjSyrdthCKMzxvgo
	URSjwytQbRpj7xGVvLR95PFys7ikk6kZE7DiRPE9iiN0gmJJ8i9uiwSaVVmtXP0y95RuNJp54Ok
	GC2ndZxCRYYBm75dR3tkTL/dq946vWvBOGN0gB95JMrFObpW4U7AdD8ZuRA4ixd4XZ68ZL3ICgp
	exNxS0EYr3ICOFrArk06BZg+I64l77uadds4I5HWe0hYUsf7Yhmb1d/PuMlTpx5wJvqmMmma7SB
	HZT6h6oVm2Yu+LufNHjdzO7d9SqqMDGvIw0uqBt3TeBpheabPzHfqNs7ZCAbKaVNLTCM91INt1T
	2pcRP4jlqhysly6hpnBK+VXYL29W3UoF+dX4FT7vZdB6ii/1u9AFVjdXLKLLErb3UGgQpGBNsIX
	Q=
X-Received: by 2002:a05:600c:37c6:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bb88812a84mr805903405e9.13.1796204054408;
        Wed, 02 Dec 2026 01:34:14 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:14 -0800 (PST)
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
Subject: [PATCH net-next v6 07/15] dt-bindings: net: dsa: renesas,rzn1-a5psw: Add RZ/T2H and RZ/N2H ETHSW support
Date: Wed,  2 Dec 2026 09:33:48 +0000
Message-ID: <20261202093357.15693-8-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Extend the A5PSW DSA binding to cover the ETHSW variant used on newer
Renesas RZ/T2H and RZ/N2H SoCs. ETHSW is derived from the A5PSW switch
found on RZ/N1 but differs in register layout, clocking and interrupt
topology, and exposes four ports in total (including the CPU/management
port) instead of five.

Update the schema to describe these differences by adding dedicated
compatible strings for RZ/T2H and RZ/N2H.

Use the RZ/T2H compatible string as the fallback for RZ/N2H, reflecting
that both SoCs integrate the same ETHSW IP.

Add myself as a co-maintainer of the binding to support ongoing work on
the ETHSW family across RZ/T2H and RZ/N2H devices.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-8-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Rebased the patch due to previous changes in the binding
  - Replaced the patternProperties expression for ethernet-ports
  - Set the maximum constraint for reg values on ethernet-ports
  - Restored the RB tag from Rob
v4: https://lore.kernel.org/all/20261104182105.1102555-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Restricted the reg property for ethernet-ports to maximum 3 for RZ/T2H
  - Added RB tag from Rob
v3: https://lore.kernel.org/all/20261014131906.990077-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added a restriction to disallow port@4
  - Updated commit message
v2: https://lore.kernel.org/all/20261001154326.754314-5-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added full names for SoCs
v1: https://lore.kernel.org/all/20251121113553.2955854-5-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 .../bindings/net/dsa/renesas,rzn1-a5psw.yaml  | 156 +++++++++++++++---
 1 file changed, 134 insertions(+), 22 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
index 30f25b06d62c..c08729136176 100644
--- a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
@@ -4,43 +4,108 @@
 $id: http://devicetree.org/schemas/net/dsa/renesas,rzn1-a5psw.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Renesas RZ/N1 Advanced 5 ports ethernet switch
+title: Renesas RZ/N1 A5PSW and RZ/T2H, RZ/N2H ETHSW Ethernet Switch
 
 maintainers:
   - Clément Léger <clement.leger@bootlin.com>
+  - Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
 
-description: |
-  The advanced 5 ports switch is present on the Renesas RZ/N1 SoC family and
-  handles 4 ports + 1 CPU management port.
+description: >
+  This binding describes the Ethernet switch IPs used on Renesas SoCs:
 
-allOf:
-  - $ref: dsa.yaml#/$defs/ethernet-ports
+  - The A5PSW (Advanced 5-Port Switch) found on the RZ/N1 family, which
+    provides 4 external ports and 1 CPU/management port.
+  - The ETHSW (Ethernet Switch) found on the RZ/T2H and RZ/N2H families,
+    which is derived from the A5PSW IP with some register layout
+    differences, additional timestamping support, and a total of 4 ports
+    including the CPU/management port.
 
 properties:
   compatible:
-    items:
-      - enum:
-          - renesas,r9a06g032-a5psw
-      - const: renesas,rzn1-a5psw
+    oneOf:
+      - items:
+          - enum:
+              - renesas,r9a06g032-a5psw
+          - const: renesas,rzn1-a5psw
+
+      - const: renesas,r9a09g077-ethsw
+
+      - items:
+          - const: renesas,r9a09g087-ethsw
+          - const: renesas,r9a09g077-ethsw
 
   reg:
     maxItems: 1
 
   interrupts:
-    items:
-      - description: Device Level Ring (DLR) interrupt
-      - description: Switch interrupt
-      - description: Parallel Redundancy Protocol (PRP) interrupt
-      - description: Integrated HUB module interrupt
-      - description: Receive Pattern Match interrupt
+    oneOf:
+      - items:
+          - description: Device Level Ring (DLR) interrupt
+          - description: Switch interrupt
+          - description: Parallel Redundancy Protocol (PRP) interrupt
+          - description: Integrated HUB module interrupt
+          - description: Receive Pattern Match interrupt
+
+      - items:
+          - description: Switch interrupt
+          - description: Device Level Ring (DLR) interrupt
+          - description: Parallel Redundancy Protocol (PRP) interrupt
+          - description: Integrated HUB module interrupt
+          - description: Receive Pattern Match interrupt 0
+          - description: Receive Pattern Match interrupt 1
+          - description: Receive Pattern Match interrupt 2
+          - description: Receive Pattern Match interrupt 3
+          - description: Receive Pattern Match interrupt 4
+          - description: Receive Pattern Match interrupt 5
+          - description: Receive Pattern Match interrupt 6
+          - description: Receive Pattern Match interrupt 7
+          - description: Receive Pattern Match interrupt 8
+          - description: Receive Pattern Match interrupt 9
+          - description: Receive Pattern Match interrupt 10
+          - description: Receive Pattern Match interrupt 11
+          - description: Switch timer pulse output interrupt 0
+          - description: Switch timer pulse output interrupt 1
+          - description: Switch timer pulse output interrupt 2
+          - description: Switch timer pulse output interrupt 3
+          - description: Switch TDMA timer output interrupt 0
+          - description: Switch TDMA timer output interrupt 1
+          - description: Switch TDMA timer output interrupt 2
+          - description: Switch TDMA timer output interrupt 3
 
   interrupt-names:
-    items:
-      - const: dlr
-      - const: switch
-      - const: prp
-      - const: hub
-      - const: ptrn
+    oneOf:
+      - items:
+          - const: dlr
+          - const: switch
+          - const: prp
+          - const: hub
+          - const: ptrn
+
+      - items:
+          - const: switch
+          - const: dlr
+          - const: prp
+          - const: hub
+          - const: ptrn0
+          - const: ptrn1
+          - const: ptrn2
+          - const: ptrn3
+          - const: ptrn4
+          - const: ptrn5
+          - const: ptrn6
+          - const: ptrn7
+          - const: ptrn8
+          - const: ptrn9
+          - const: ptrn10
+          - const: ptrn11
+          - const: tp0
+          - const: tp1
+          - const: tp2
+          - const: tp3
+          - const: tdma0
+          - const: tdma1
+          - const: tdma2
+          - const: tdma3
 
   power-domains:
     maxItems: 1
@@ -52,14 +117,21 @@ properties:
     unevaluatedProperties: false
 
   clocks:
+    minItems: 2
     items:
       - description: AHB clock used for the switch register interface
       - description: Switch system clock
+      - description: Timestamp clock
 
   clock-names:
+    minItems: 2
     items:
       - const: hclk
       - const: clk
+      - const: ts
+
+  resets:
+    maxItems: 1
 
   ethernet-ports:
     type: object
@@ -86,6 +158,46 @@ required:
   - clock-names
   - power-domains
   - ethernet-ports
+  - interrupts
+  - interrupt-names
+
+allOf:
+  - $ref: dsa.yaml#/$defs/ethernet-ports
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,r9a09g077-ethsw
+    then:
+      properties:
+        interrupts:
+          minItems: 24
+        interrupt-names:
+          minItems: 24
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+        ethernet-ports:
+          patternProperties:
+            "^(ethernet-)?port@":
+              properties:
+                reg:
+                  maximum: 3
+      required:
+        - resets
+    else:
+      properties:
+        interrupts:
+          maxItems: 5
+        interrupt-names:
+          maxItems: 5
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+        resets: false
 
 examples:
   - |
-- 
2.56.1

