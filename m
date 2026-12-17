Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528247;
	b=Y4eawj0ABeSRPaoIyRzvZg18tN8T+9mnjhjxT1Q7AxLoJj60WdrJsUN+D0TqUYMtYCHa
	 e137h2FVFi3C96qm0D79ERWe8ojemzWkHYmX5QQD/m7bywB9Nl7k1AAdS83ZSecUdMjnq
	 k29yquWy6tNg8ybkMPOcO53hc8d4Reqrqx9rokUAC5hlsyXmlO3R2ruEtsOnhIWZJN0t4
	 MMBc9ycZimAyNd+PpCA9eSjInrmk0JiwTGjS1BNbLAtMGDO9TVglQJGw3AXYOiFEzOZ/L
	 O9Ielg84sgnsnFLDxvEX4Kmrc7ZlKr7mjiuLU65sq/dAaguSmCPL5v0fjlMKpUBlE/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IMFdCe5KUFwcbMq+2r/UDZ6yoFY8EkHdgZ2lsD3umW8=;
	b=hebmPoEx9WT+tm/ZQLJrLHYV3CprIlH5Y4m7xxFmnhPdQk5LnCxItPF2ztmRmYydZjxE
	 YfWR0M3wSN4BgZl2/6aZNej2TaLRFpAk9hxffl8wtR8cZmpBsdmYZ+a00lYQv6FeBaCLV
	 xDpULllMxzEDP08JyR7t8Tu8YSE8qU0wCcQdlY3vKnLzXu9tzS6ZAuPHzgA8/EGG3y44c
	 RdRqsPYpJQ/LxJt5sLafmwozePGjA9uQI4GAlg5t8dGNTpVIwoC6jtXD9uvbueJdVtoiu
	 Nz4uAVN/X3WLn69oXOwjW5yZP2Vo+UTKlSNyfjKEKrs3A5MeW+ntmBlCECLPpzDQkSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Nublv0g9;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7B9606A692
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF7B9606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Nublv0g9
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so8424595e9.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528243; x=1798133043; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMFdCe5KUFwcbMq+2r/UDZ6yoFY8EkHdgZ2lsD3umW8=;
        b=Nublv0g9b8wg8lhoIZE1zkkD4mdRnHWvPT0dvZ6uJN9icTqQGybamT0uBuctkYZA3S
         DhSWi/AfmhJ8VIcFUMUBEjkYxIbgY94nykQpzr69z4I7lNaGsn+3twfukZ7JfetR37pb
         blLHns2RyrZKHtVeCo0CA/sW5gwmqfRN6isZKudhUdXpk0ZT31w4LRq8cnjHgPeYoj03
         +LD3ReSATEuCWIbcd1fyxtAgkpSYduuR0H6ZsuKjTLn8G8t46TOIYMb/766zH0KIqI0Z
         zWM5Uf8SPkvkoNjfZYaNcElkotGgaTIlrep1OBM+0KYeroSfYR0RkY5/P6UBG59gTGpl
         46aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528243; x=1798133043;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMFdCe5KUFwcbMq+2r/UDZ6yoFY8EkHdgZ2lsD3umW8=;
        b=CTuQT8PjuS3m07u+kbiRxZxOAdoOycmgpRoicAIqJvZiQn02Ch29aoTxvTdTR865Yr
         xVBnuzWJiR/Jim0H92KryitH3DGIbGgKIHs3xZ15VszOF3K8lBxWC4A8aKxBmYDTAT9r
         ghCGqU1FPaZD0KCe/xzmyvzMxZtvW5NyOjYYzs5cmgrAuXmGZEZKUszvKh+wCOgSOX+y
         eosGAelOt2QTJrK1Y4zEddtJtuEJSPq+qdbYnHOjHp9QmthYBjSi/FmSyQObwXF1QbaS
         RqF4ush/4qUVYcwYIhUgk9U9RyYeeD7amoFlKk8HJ7N8Ii8zXtGaBjdK5+7uQIaESf/O
         C2kw==
X-Forwarded-Encrypted: i=1; AL+hErFtSHTIZJri2TyYp6Psze6J1wQNj4PUK0t+Tzz4OcGOUzxH0aRnrwPiT+ZAGMP/YSSIRg8ugh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsjnpIGE5CXbnvmVSIWpA6TFwPHxuvLTypAQ6TIWcxcK6BF+nZ
	nKw1dDugKp0f3TRX6gQU9IaZZpsD/mcwmaaFOsaZFE+bLFv9eRcAbGBRJvdYsQFBfQ==
X-Gm-Gg: AZFdTZdzo9G53xh6yzOm2i4Wu0Wj6JLQTj9EYRNS03eqOMutlsFQcEiQCs3PIJDAKMK
	thjqGjlY7GUjzL1O5YpnKksCUWKwMUG4t40c7abmvPGeTV7JbRIlljBlIgG2n9ACtXBD92cW2P6
	syvWcYb11e/HZT6U0MLwxqGxOx8b3oEpM3f1P8x85nFi+Q3TF3wTBQEcnhcOlXhN01BaL6TXjz/
	xLVNeG4JoCkshbG7Bw5qQUt5i+wU2PpskHDJVD8LyCmi+bTJhk8ekCsy0QA/1Iu/cL6Gel9SQQZ
	WCb9o7+oLcFK8InUX7Df4kvmbh3PGCok2iNcOfu5GuHAVwerna1e3veNBof32ZdwBES8Y2selTy
	qjFJ7DKpPlLm0ATeYORYRAmThvNBWF+wEEjFyzLTyo9SQjCivQXEhGLQtRvjiE1RpVt/arRbN4v
	YceuTb5rdA2Vwbo8EUqu6MwVThrAWQLYyR+LiPpQiwEERC+BsuHOa2G2U2cGeU0doVX9XKwd0mG
	vSdK6qmReeB8aUGf/JcOrg5tzQzr74KoCSzu0B/MrU9IHhLkcb9ey72Xh6Rek24hRM1EqXFye72
	bnW0xmv4HK8hSJ6dEt+rxEt+EzH4bB3tZYw8wKV5jlR740vi/mvIukJVL4mg
X-Received: by 2002:a05:600c:5397:b0:4bd:980f:53c0 with SMTP id 5b1f17b1804b1-4bd9e0d589fmr42681735e9.26.1797528243335;
        Thu, 17 Dec 2026 09:24:03 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:03 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:36 +0100
Subject: [PATCH net-next v4 1/6] dt-bindings: reset: add HPE GXP reset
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
Message-Id: <20261217-umac-v4-1-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
In-Reply-To: <20261217-umac-v4-0-5b09ed224277@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Po-Yu Chuang <ratbert@faraday-tech.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1617;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=2vymrweYYqssmaWrZsZxGrsTkR13twRcRwSpxxa1oHQ=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqkeLE1xjFB1kd2tYZZSShFWTx1vkeZdQCSx
 UB8U6D61KGJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQapAAKCRBimpLMgN6T
 yzWbD/4+dRW8dlAIIZgFZQqeDJ/v4+QlCwfrh8cevPNgGQcyP97oIjFcxZJSLX/Qa2vCA/hM27a
 XB8XLcUbfgoDq9wwECx6DKM+eGh5HsnH+9QeaauOv0s4irBtl22CgNwic4BxnN2Uy0INuaRvG0d
 7ioWS1BKnt5tYnjhcQdOpbH4oKli0ezPNdL7dDwi9gmOFZV2FGDQnoZNLJ5PDBC9BWhaj8xOC11
 smDZsFrWZRB/0YkuP112gn2I5DEeBdVojBkDOkKmmhSqohzXUloM6kGmMbc9a1GySM/RTNbYX4v
 ATs38whu6m3dESD3rANbUEgzQFVsZ1STr3Z1n1Ojooz+5Croa4XQlAwHa1rubG50wlOmJFVsaGE
 Jfr4Pf70PcgOjIj0eP2yABK8+MY6jwMX3nkWYWGHaerYARagbVeNQA+h/X6MXiDbC1NTC/1kfJU
 nuBvi/NSZKzonmJxXsLNIyG/fRBdKKuOLFwtOyzzN5hrpcRtvQ4pMgh1bNhl8QCm1vpoWFR4GKi
 ocJ0YzBtGYwMZeiI0LN8ZhLOi/KfIwP+0VygEs19kBz5MW5r4cOFLlOK5XxFObxA1/Fb0YxfYqP
 s5VwSQSrrcpNFdQfzzAR1AzWG+cZnCUlzDoKFvXNpi4lhH87pyPgFqyEnmSZro8mzNaZsztg13E
 rvf0HtnqODtdgHQ==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add bindings for the HPE GXP SoC reset controller. Consists
of a single register which holds one reset line per bit. A
line is asserted while its bit is set. The reset controller
is a standalone device on AHB bus of the GXP SoC.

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
2.56.1

