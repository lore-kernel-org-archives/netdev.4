Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511137;
	b=AiQhrSEunzCop3jD7Tce/ZiCy2uRezbEorET/KaFXj26LefwwWReCQy7SSTvAg+bOq5N
	 OBnP8wKp1WXDX+lW4CSIvdzRFzdUZaUHoG80VcCOon4BJyD45IOEfpT1+Gum1sSDIhgpX
	 Hnm6/Z0LWGtlpS+nX3LxdSgxv4QsxQWeoyyDphbvwX1lnB9UIJNvHt6+xhDYxbO+FfOlW
	 entovNJfl3bI/Yh7uI1AI22hkgKrdj5V9y0BF9mPQdVCQJ6g1X1aAjYx/RuewErzcHYhm
	 /Rr8ehE1Wdtlu1jcymxqAq2UCfmhSmiwggjNFbvXBv2LMCQmP76plyk3EE/Q5SAexNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
	b=swK9CSyyxAKOTbAtPxIeTgZq6EZCHbeok17uMtRpLoSXDmnX+0ByY3qGPBmR5fxUcPMl
	 nzF+1NxS1F54ViwS8wkbPCTjK/7J9ozKf1oV81xoKHS2HhJvTifo3v3kK8vQsNLkurdhA
	 0aYZrl8GmiF253vQo1mRjzPxKEu1sOqj0CfDq6GekKZxU/D8nuKkWVzc52BdJQns8qpVo
	 aKuMY8GOdhX1LAu2g6/fjPTxTck8psZ3XzsnfkqGcgJ7NqdMy8hxZ8/uI6wRuhAWneDLq
	 vCqE3xjXtiR1fkdKnJ2/9Rw66/4NRRosIB3OnCSDWMrg1A1FOr/XBaCNuhVc9cIJADw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=babYIVZj;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6A7606A334
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 22:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B6A7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=babYIVZj
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1197270f8f.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 14:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796511135; x=1797115935; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
        b=babYIVZjVTr3jztIPqQI2BqKXMTQ2KNn/chorSvv5n4e3lHS76A7B4eZ43TqtyCsSB
         S2EqtpUDbv/G9cAyFsBOnpghfWU2WkC0QNqjfC4brxjfZTuoXX3vqZBPG9LfY4QQ5NKw
         uujwJdNKK8WqCYF1kdTL5l8bhIKO3UPWOCRDzRkfnUgZsmH84lxZ+hEOD0fk8+5XnRdd
         1gA2LJXl/tYvDoqmiKNoPRGVzZR7Aw42bMmDkgGyMEFhjBxO423Luoh9Df4JYLPznZaN
         WZrzrKBYZ9SvlSAstk0wn2UhLxeJXNDQtltPxJoDJBpGToEQnQdNGYvP06LfiX29HKN4
         uQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511135; x=1797115935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
        b=vmsm1/W2cJSnvNqH96jbxxHaPEx0rpAwzL/phIfNnE2z1o0+IR403LPIrZF8P8z8c6
         oO4WDFfOz3SW89cVMhfjWvePK4YoTjN0/RU8XTQ5Ji7t+NnTI6DNQ6YqCq+HCQrnKkSJ
         zgYzSsGN9qUzHPYEipn6oZGDkrK5KIOcJJApcXol+P3IAys+y61GhH/H+WOedmrLa3+F
         iN/oxYU5d5OVL6Mu3jlaQebtv9o/qYmSvGnVIalyy/VakqOEeyfhcGZRTfxIS5I8H810
         A42CNX+FTASdaOIHc08sBZ/dlQiCEuAePZokJ4TlX9+wpOGerbza0TNpq40T+tNhQhwc
         UhhA==
X-Forwarded-Encrypted: i=1; AL+hErFOAwx95iuuqXhXB0bA/lh0/So7iB7CgVwoW2nDFYuPklSrckzm46xOA1jeuieAlJ7w8NGPXNE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XZcmlTYT+/4O51Ft/9gPCqh8KByWyelwevzSiNTiIxC/s78eM
	VbhfdakAHTR7nexP7f9mul45h9nD8K/++orE980grGAO7Wvt8xqLLSJ7OqoWOQg0DA==
X-Gm-Gg: AZFdTZcZ/bYSzf4fkOU6q1hLiqnPGwqe0aF50w3Dd/Tw86nEcT0b2BGVfluhBxaaQOp
	rTCZR4renx/boWZPftmKnA2bqAehl0X/dcFdQSCh/jSQN4f+SVm8AQMfwaUz1M4Rou0VxdqxAi9
	RvEDQDvPUS78DKA6NNvaYyn5xpi8kq1ax9ubWhYACHq3p9od27UCTR2xDeL+vtUxlIaZl363iVs
	NXLA/jdKCwKO0BruZ8lcv/Jb4OiFxWTAzMTlpWX0iwRE5a9PuORpQWZ7usvIf4sTvjze7D4MlV6
	/GFGiL7T10h5Ns4gw7rGxZD4NfFnWFheMUhzyMcOYZ/ExLY2zI9b5TAT5c0abKtrsLKfwfD9eWu
	JbSvrTITchVv+d9Z8zG0idvWDTvn7jYAnehBb262SfXsyBRXpieEqNa0Rt0BjO51IXUr0Dp2CF4
	6MC3bBF+k51YXmQkoFVlDnTHv1kUhyDzDRS0vCTITxsXtSWeEC+LMCCdUqeZrRqMIQvFoRZsDTS
	G/NPxeWqDm05rY4x6cLos0OBG3pTB6dxovoNGjfprUh5J/cPbyCt4Ins0uJAp8PuLbKwWrLAiUe
	DYO1sfABikFnyktmfd1MMm+5DZUTiWzTOJCOax9AzFGE9lTRO5t8+pdeQifFZWgFf9U34J4W
X-Received: by 2002:a05:600c:3556:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bbeb8cb001mr125428325e9.16.1796511134585;
        Sat, 05 Dec 2026 14:52:14 -0800 (PST)
Received: from [127.0.0.2] (5073F89B.static.ziggozakelijk.nl. [80.115.248.155])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm163082845e9.2.2026.12.05.14.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:52:14 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Sat, 05 Dec 2026 23:51:38 +0100
Subject: [PATCH net-next 1/5] dt-bindings: reset: add HPE GXP reset
 controller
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
Message-Id: <20261205-umac-v1-1-0796aa6e51c7@9elements.com>
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
In-Reply-To: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1545;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=VFaa/Xy8B8aRmXvyNvBJnj+osyfLKgrRHbfYJguuQqU=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrFJWU3dR/ui+0otpmPJQINWd6c0FXzr+ziHIGv
 sjl42wlDgOJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxSVlAAKCRBimpLMgN6T
 y4JFEACAIeSO6jlqKaXpD/xDgoK2BZlsDh80+n1NZogs1p0BunqS2kqwJ+LCkRIkTTHYRZWCwLi
 py86JovMtvysK4CSfwvR5v3QMAQ4Dw2KMUp+ycQsRrR/ou8/DwhW57PbCdNm+B7cmGRWu5VOtRf
 mf/MF/iGdc2eA1Sjp2DDvoDQhd/VxyEZQ9Yd5FXVuf5fFQr9LBUclv6GHULBtm1UUxGC/473zuz
 CXdZywqknWWWBRNuMge+96w0I+G4wLIlRTgILYxFK/DIBi5k6Me1H8bujsum9f8Qlm7t3/iyUOP
 ks9zLq+0+QnjTraBvvUHcyOX1c+i4T8uHNBgmcdbyWlAROpRyJwhooDeLbGATMciLwOHrAL1dnY
 5sCHqHV2MmRgJX50xnMILwjzoQo/2uuiiL76dgRMlMrMLkYwDuKoQAC3aOJMHBcy4Zam/Uft9SO
 gESdKXbyazLD/F5XkqTYdVkWinQ1mYJKgipZeABZO5gkgFYO5TUn13NysJ7YthTS2lmG3+3og0d
 doghLa0cKKVCizWBRYYNJR49JQWLanszQBBktRaelkgtY3s8lmzLhfyQvHRlRrfzyY8m9tcPF7t
 P8a+HoEPBI1BwtrN0vv4B0BpdW/zLBnfv4L12gdPVh/RmvbYINGzCWdf5TP8zBMgYfrvN4mt25G
 jYFOetpwXh76ZeA==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add bindings for the HPE GXP SoC reset controller. Consists
of a single register which holds one reset line per bit. A
line is asserted while its bit is set.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
new file mode 100644
index 000000000000..715e26f8fe41
--- /dev/null
+++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
@@ -0,0 +1,40 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HPE GXP Reset controller
+
+maintainers:
+  - Michal Gorlas <michal.gorlas@9elements.com>
+
+description: |
+  Reset controller of the HPE GXP SoC. The register holds one reset
+  line per bit. A line is asserted while the bit is set.
+
+properties:
+  compatible:
+    const: hpe,gxp-reset
+
+  reg:
+    maxItems: 1
+
+  '#reset-cells':
+    const: 1
+    description: Bit number of the reset line.
+
+required:
+  - compatible
+  - reg
+  - '#reset-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    reset-controller@c00000c0 {
+        compatible = "hpe,gxp-reset";
+        reg = <0xc00000c0 0x4>;
+        #reset-cells = <1>;
+    };

-- 
2.56.0

