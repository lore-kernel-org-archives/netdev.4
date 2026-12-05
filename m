Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491364;
	b=IPtqcffbwF4WtErwC//P4XL9a9cfUfnWKD7hRwpNsG7xJM+NQ2QuoEpUF+seCkmkJO0W
	 JuaYWcUdkMp2cCkiWeEpM81zKRtKEaENc3Y99+rao4trTy+RO/9ZTm0JciwA02kQEdRz0
	 fpGRqSo2gjkRFh3ojJki7nbGyel7zpepptQeq9sIrcekjNSM43t8LjkMEPkHkFilMdpSh
	 YWncoTTIe0gIDtyb6xnvVO7TK2xALbxAVp9u2ppjLoRI8ctQnzRICbypWzVL5rjpYJAip
	 N4lVPhXtEixC1Js+OC/FsfbheIPbl7bc3F6rsIsd9CbhRU8CCDz8hEXShtcOpyHLH1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
	b=BrEwdz5+gSm11LxxPDlGqff3zASKS2eI63k3+hMbFK7EncxugN94188wHDFxqj462D6l
	 yMRy6HLoL1I/qJaeJjiExAM3s1Aa8NpXuSSraNDw3K3tn89PI1/adAuzMIa+/bM8vP1cq
	 dz0OP8KdCWEV5XCUXelueTRdkck9EPCqsDzuYob0B92u+YcqNovplNm7vg9WeiQ7Rx/Uy
	 scpDikx9+oW0/9UjpB/PkqfmrvTq+vsS473oG6WNOTlfxnSnPgKRTSInOywNqniLj78qV
	 Fe9nkkD0gu8ULMdFpbDgOyvXLBv8F0D0LnzfK0/oEblH46XygM8unuL7SRsy+wofcQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRS+sbXy;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1ED606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF1ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRS+sbXy
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so1316968a91.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491363; x=1797096163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
        b=QRS+sbXymoifG2y8AufidqRiW244bZFmjvFnA//AhNussbxLLG5PVDs1BUUH8B7EP+
         P94XrTHuLI0pNGRdgGqzvyjQt/lX/LeEEwWDqmt+yqqNZFR7xNrang0Ow3RlfE0/F9uQ
         qlh5N3Qkj0avPmhLc9mR4hjhdz/S4X7+Uabrq4UKbvIgbDdZKBmKlJYqXUFgSNFyh/fP
         O52TppBzBC/W8oaowkd7VIqTIMajpI7c/glGtsWxMup2pv08dcRtv8vvSVrEUkNHm/Ix
         Gnj6fcHBuSs/LEPudgCJ8NhXZYd5tMwFvvFgn7tE2OH9fEa9B7w9QuRzFHf971SUiNlw
         hPfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491363; x=1797096163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
        b=UOFz+5F6vBb+xaNyI+YC2gkwSwBXNDJXRv4wtRUZ0Q8weUqjxsLwvwLxSXUCm4Mbja
         M4JSQINn3Mu32guJ8ymwpInBq+UJzzYFnGyCFk6niXDVN9CUzhzUFDqMaFPNhsBxZ+RS
         TcGCX4JMPaNUFHK2YMxG9qv71k4hlK75amXzFx9NsWeysn9WJmV/I6tfq9rker90rmz3
         vK4qeIOQR5sR79AInX4D4WHtl5OX9oIyy8gyqCj1zc6Y0RNtqX6GXLgyOp6gRRyj6pWP
         XPqnDzF0NoJLRYOHllmQyr+2Yj5CiTHm1pqVV/D4D5JTvjSyT7Fd2tZ4sZg16Nh8N9/j
         ny6g==
X-Gm-Message-State: AB4q+uF4IDJ7lohwjBvMTcsLWsb1GE6hbswta8/GttrDZuKDVUM5ZSjt
	A07tGXF2oy3Ehwa8fuBjy4P/JnBw2kz858CM+nLjw+qM6DlxwFluOSXi
X-Gm-Gg: AZFdTZfpQuuib2zflj1Z5VbKedUEASDML0KEWJcohwcUS2MR0btC2EGdg0B3rg1LUnA
	SRj+ApcDTdVAVjZIceEA6mNcGMwQzesRV//oRVmFHDzwKs8CHI3W2tC0AHsz6+PGSY7i+IOQBcU
	V5A1fMOzYmDwptjmzIU3oZwzSqNRG4M/g+PgoJg5UpAGMYmUcpHC5CIeOOecZJ/6+8xnzXjaawg
	/ig5br3j7LRxYDYR98fQFyNPcdpFLzgBPOk+7KNVhljTetcXejpubUxYZ8hUF0W9uhVn4vBgDIe
	kP75IUWpPpMIAS3FVC914WnBpevXyX/K/2ccOw6LgJ8WW05gdCHHW3xeRjwRAkQ+pp1mO1YeYiK
	+sbnofB7watLu3y8jnE/tDderC0gXIbM6hsvpPcuIU9lsQEtRPvCpoqO/SaHpYYT9GxS5d2lFdj
	UW3x1IJEak+FZvLDI19jV7xNb0hQjplonQrSXfo9lHG88h6/nPzEP17beWvKcG8JsvVT7t+mnfV
	70S4nr77LQWpPVfduEXIOdNi5p+3jlw0JIjfxQ5rR8BxnpHtXVOSU8ZjE1qt7RRbD8Sb2tew+O0
	hELV4UfoMO+gI/Qr8cu8TQ4cn+hXebaIR2o61h7nIr+qE7gDUaD/dQZdqOGpJBMbZXg3EAR1bPJ
	J9QSm6C/JxKfnLhyJWqchWz2qeHVeGubmJv6pWVUhqnF2
X-Received: by 2002:a17:90a:e18d:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3b5e0653237mr5283185a91.18.1796491363304;
        Sat, 05 Dec 2026 09:22:43 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:43 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 05/13] dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints
Date: Sun,  6 Dec 2026 01:21:44 +0800
Message-ID: <20261205172152.3142989-6-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

RT5350/MT7628, under ralink,rt5350-eth, have no ethsys syscon and no
WED, and fewer clocks and resets. The binding still requires
mediatek,ethsys and at least two clocks and three resets, and allows
mediatek,wed.

Only require these for the MediaTek SoCs, and disallow mediatek,ethsys
and mediatek,wed for ralink,rt5350-eth.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 6bbd83c6aa..a7291852bf 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -31,11 +31,11 @@ properties:
     maxItems: 1
 
   clocks:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   clock-names:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   interrupts:
@@ -58,9 +58,11 @@ properties:
     maxItems: 1
 
   resets:
+    minItems: 1
     maxItems: 3
 
   reset-names:
+    minItems: 1
     items:
       - const: fe
       - const: gmac
@@ -442,12 +444,30 @@ allOf:
       properties:
         compatible:
           contains:
-            const: ralink,rt5350-eth
+            enum:
+              - ralink,rt5350-eth
     then:
       properties:
-        mediatek,wed:
+        mediatek,ethsys: false
+
+        mediatek,wed: false
+    else:
+      properties:
+        clocks:
           minItems: 2
 
+        clock-names:
+          minItems: 2
+
+        resets:
+          minItems: 3
+
+        reset-names:
+          minItems: 3
+
+      required:
+        - mediatek,ethsys
+
 patternProperties:
   "^mac@[0-2]$":
     type: object
@@ -473,7 +493,6 @@ required:
   - interrupts
   - clocks
   - clock-names
-  - mediatek,ethsys
 
 unevaluatedProperties: false
 
-- 
2.53.0

