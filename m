Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491369;
	b=dNmFuxixbYh5WLh16+CeGYNLRLUDCXAXN2B18psRGi7YDj5ePkMcvTs0hpHGGQsgPegF
	 lOzV0dKDhHeF8t1srCQgA+xQrD6Fjty+srMxY0W97bNVf1gSOG3NAT3Q2I+Byv3ndSuf4
	 NjkCpRiOhQ5HnTu1uO00KG+vPV6CG5T/7aymfp7XmvV7KEUSYWDuLcYLxzvGrCjFWR14+
	 A3zdrZHFFTBfQ9Fo7PHy/tZT7ZOjioSABeR3YAsZLgsH3hxs+Xc0104RCMPnV7hQyc2b1
	 c96pTwEuBAWC60+To6uM9ezQ8I/kGu9O1k1RtHlMO6w7Mty9AvJCalltn9zfqwMu6Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7j8baFEx/ZAqTtUcAigR5Wg2gPu2iILMOfrxN8yJSpc=;
	b=JTuYqzmFlz2PTVCv25Gw5P7/sS15ZT9gZf+m/R10b7C+iSnbcN/WNHPwugJBq/wdN6vC
	 u8prk8EG6aHNeaz6dCqv1onz0c8YTwWEG1Td12EQ8JwbG+QumrOFL5WWTbDHb2A2JaXTM
	 xDKe/jWmoFwcP9WzarpeTb2BSCuUHF9JI+x1yKMVmnzkscNxVgNeUTHZmjjExAFExR6Rb
	 Z10mEf6pQus20e+KZ4JvMz67Ypo7DQfWbVtw8NtoBvgoYkvU+CX3phqmeUXwn5+0vVMc6
	 FOIJv9V34IJMlArSuo58l/WIUS1s22ALpTsmZlQDvIdR83MBW8cD3arYfpUR2o0ypHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6cj6hqh;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202CB606A332
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202CB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6cj6hqh
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1319511a91.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491368; x=1797096168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7j8baFEx/ZAqTtUcAigR5Wg2gPu2iILMOfrxN8yJSpc=;
        b=x6cj6hqhSSESoUkcXmDC7cDEr+I7XYKjjp8tAn3GJukB5bZ6jYu3oC3baCctz/U2tf
         tO8CDnM3AcnkyAM+2s3KhVWFRJekvcriIXWHFiEt2UWyoNAG61mKDhjL2tOITHIku4bZ
         Mo4j1J49kTgOHKuqyRxOvaWHg+8aUrsjNvDTFcNw9gF8kpYaT3NQufHV1WVL6ZnyQqJL
         YhEgCYpltMSLWpMLh9iUSuFc+PhlCffhTTRZv9MwO6/bCCMAyZPWLUFpu1gIEZMWNcE0
         2Wx2QxBgBWDM+MrwDOFCAnP1R/4j3D+Dzffs3xsRE16nj96449cKNCFVeK8QOcCcFste
         hYtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491368; x=1797096168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7j8baFEx/ZAqTtUcAigR5Wg2gPu2iILMOfrxN8yJSpc=;
        b=s/v5OBVIKGjSZBc/kV4O2hixZfxwmqKK7FfQz2tIvBArE3IJcTmvZz6CR0DO2exxfZ
         l/Z+9nkWo6+7ZL+loDPA/eF8lpWbNWr84cTjqfdTMZvsG03ilaY8S/ti8yuGa4Harps6
         uyd2dkLsb0v3cVMW6gPH/A0Sg1UKbbzZT4Ymlqtf2YheFUUoCyLaDqwgFbb7fGYJxmpH
         It1+VFgx5pO6vs+Rc72K70kxlZ58Y8bggLUBnu0EXrttF/nASI00GPZV8sCYoYgBGoKo
         D9KfJhU+VZYNAE+dgeoOq4uW/z2g+2ZbxQMnMttn6GmuH4B6X4KCN3VFyYaZQx0GriPQ
         nVlw==
X-Gm-Message-State: AB4q+uHXHVz1lZWRwOCCQEgLg62G3qIb3HA06Q3OeMnWqlu2YwZUYRX+
	UJQH5dGysM7C8v7SWs82CeCIHGBTc/Tm96u9Jc1LaMP14PMlhlvVHaHt
X-Gm-Gg: AZFdTZeg+Z4UbdIa+auulldk4KAlKUT+tByzqTJvbirIJIunovMe50bvWeizasFEHKB
	oGpss2o8rWiPsl8p2OT6+8r5Z3ch3Kg8PMIUdmB4/XPrmAqJaqqN4jPEGMP7TGyo87aulVHOnL1
	szdcW7X01XThBNOqOV+IZEGkChUgQ23mOVWlec6ZTt70M03i0cwH/59u27Xbc3mxGvK8Du6hoPc
	+WkfFNRgsMYrNLKFiHIrTPgntzWur3WI6URt3Vz/xD+pKE0sAngH6BHkh9J5udf1X+m6PhVaiX3
	CzjGOIxZLPkEkDc1t+kIolE6gf9kvE9nvFz1Kuw45VxBz+ZA3myBqt4hOwcjcd7fHCMQVoKLxdE
	O2sysf+WPgGTDatze0cJMZZbHTdipDDd8rqS2sg9vEdvCJCA9s0rG6lCjGFXBVGJTA2utAw4xVZ
	D0LX2bDCiKhA9ZYoBLht37EsMpefzzbnxiwOKF+bgxGBj3T/ZoO28CMKbKezx41SEVh0kvk8Fmf
	FsZ9+P6zelRWW7l5PNMHT0LuZP7JbZMgMLNGlTC8gtojFGTRVy2zGC/gm9cjglQZaeyxBxdyH++
	j3KvvJg7EcSK1KA3eq5IB6OAo3NQqEXIK4JoQq9sD1KrjKyahT/8cK3fOhmGcJ9IWslEreSk07U
	nIicT0mNgunwjtK4BPnjLYzvWrv+jSWP8X1KymyxsZYhw
X-Received: by 2002:a17:90b:4a06:b0:3b4:d22:8601 with SMTP id 98e67ed59e1d1-3b5e063ed41mr5536825a91.23.1796491368537;
        Sat, 05 Dec 2026 09:22:48 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:48 -0800 (PST)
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
Subject: [PATCH net-next 06/13] dt-bindings: net: mediatek,net: add ralink,rt3883-eth
Date: Sun,  6 Dec 2026 01:21:45 +0800
Message-ID: <20261205172152.3142989-7-hjf3108@gmail.com>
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

The RT3883 frame engine is the older Ralink one. It has a single
interrupt, clock and reset, and like the rt5350 one, no ethsys syscon
and no WED.

Add ralink,rt3883-eth to the Ralink compatibles, with these limits.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index a7291852bf..5c3ec3b3a4 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -25,6 +25,7 @@ properties:
       - mediatek,mt7981-eth
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
+      - ralink,rt3883-eth
       - ralink,rt5350-eth
 
   reg:
@@ -440,11 +441,41 @@ allOf:
         mediatek,wed:
           minItems: 2
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: ralink,rt3883-eth
+    then:
+      properties:
+        interrupts:
+          maxItems: 1
+
+        interrupt-names:
+          maxItems: 1
+
+        clocks:
+          maxItems: 1
+
+        clock-names:
+          items:
+            - const: fe
+
+        resets:
+          maxItems: 1
+
+        reset-names:
+          maxItems: 1
+
+      required:
+        - resets
+
   - if:
       properties:
         compatible:
           contains:
             enum:
+              - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
       properties:
-- 
2.53.0

