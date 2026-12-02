Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204055;
	b=vYFO67b1znTS9sbOrTdGMypxt3S96C3usxCzcosICo2VyIXoMmvJkdfiRKqaetrDxWwN
	 l44nneQEeVBGrUam0O1/a9kPehet9txGLepb9xmD25PfkjD9qP8/KeIlU7C/MIDkxFyqf
	 clmXVjY4LASD8fdUlJt6M8r8RN39ANUpJxY3pmmYHM3ZX4bv8VSETpL7t0Pte1PR4maZ2
	 PIEzUGGZop6uxU4iJ4qwIRGRVg7aTBCAlsjB/RoFlCzyg77WDZudB+rYT6ir9bVVwiCkT
	 +4oww4NxROr5ISvB8ZoUXnShb7Yh6dQRkAWQHE/P6D/Szz4hBvtLppaVAfHcW+x8vkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6+A2m804+JpOlp4bJ4I7VgW6SOTPgTrFeZEl88sW1/A=;
	b=hyBMa4uYAW+UIaGlgxejUSmRom+fYA4Gz2V/iqLN2YPW6yScfQECtruqxR7w1yjFJ27z
	 zyAKmp6xtIfB9AJyYYdSNg3GeNsR1RfZ3uk3/A3IiOZ10Yey3O0QB8vj85zmCe72kYlrW
	 HsJKN0uqhjML+IfOi3fCOyQLTeSgkFy058nKRH7b+mL2ffA4j/fgb/lttteo5QyeWOXHK
	 h2LXG/jslzF5p2bHud3HtF/s+Y2HYqVUkot4bRftBn8rVL231MnyD0vzN3B9aKo7fS2gE
	 2qFxi9iMy9ph6gvAbzcmTsqlyUZ4YujZ5b1pXMw/rX2OWBy6mftwxeJUizZig3iOlBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ptdpy29j;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791A8606A68B
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791A8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ptdpy29j
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so107293795e9.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 01:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204054; x=1796808854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+A2m804+JpOlp4bJ4I7VgW6SOTPgTrFeZEl88sW1/A=;
        b=Ptdpy29jITVS1wJw9H6+Nma/a/HPKktTWhlNKpy8Zt7Z8WrmKt8f4xl/05bEbchJZJ
         Wsrebt1AZzgM/bfQtBchuNPKLA2Md53Pg+/Pi/mb7iRjNMv6plzfMbgzXlGxsEUYbVRm
         0mNSr+M5fUs3QwgMU/CZPpTczSg6nIciWnOgIZnYJ7BkaDuEyHfkMD2BnFRfFMySs+Ih
         IciVCcEUiV8ONGzHqcEFUvEUZJI98CzzZ3dsr6COY8uSFUKjR0qHqGfz8Elcfmq0aBDr
         f05a/R7r6F6sfmGaIoQPGW/4xMSyJEiMRb6HdQy8GxBKMZABuXWsSohieYvzryQNNBPv
         rpwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204054; x=1796808854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6+A2m804+JpOlp4bJ4I7VgW6SOTPgTrFeZEl88sW1/A=;
        b=M/xDvEp4TNwoQfuexqqDJpNSXHzlcQcJzukVkR1ciIgdKSJoI1CdIoo+Air6Ud8ej2
         KKmtEHu3LQ8e9w0b63u8xHLsSHLIFQXBZ+qd2SHCZpk5ghKTC+GdiorTawIMlktijH3M
         zRf2Z7RAwAvHnjxoFAVXPVUK0PYov17YzFaJ3wmsLYoVLEGfuH5WMJ1H0SD16yOdqN3w
         t9IRS7uO5lF0F1WchueeKBrvd2fBZDELUeaWvbnLPrCO2ytQFhm92X85c9i384KI55DO
         hVoMPH1xyMzTAsEmgBOj7gXlH/1UTn0thbw2CZpCIyAD7+/DF9+I8cES9AeRCDajWVHE
         Q8OA==
X-Forwarded-Encrypted: i=1; AL+hErFVVHH6jCIB8gxEA31bAldzc9LSmkFJ36FFRagn49ZnxbFu47do5NgLgzWucvXME06EsWhpNDA=@vger.kernel.org
X-Gm-Message-State: APuU4Z//MV/Lbu0PzqSaMNPXdMg8MSSJJ2HOvcNNyolo740WXuNXq67j
	e5Q7nzvSBvhTb0genAloUGlU3FGVohz9Dts10r2Kwi5sdmnFFpGvaIlo
X-Gm-Gg: AZFdTZehx+AAxafw0VDGlqrChrOUDhTtMqpFo7LQQkLyn3Zi9tjPDmBWo5wp1amQd8v
	HK0kYgyXuwk6zgBNf5RrnqgAq3lB+S/tlELfKe7f90AZZwVQombYXJzpqPbjbUm5KVolN4BK0y9
	t2atHM4f6lcTsp26znw192GYueohaVxE8PSKylhuNKDyf9myOkX9bDHTXd/df5SUVXtoBbAnBxt
	JYbi/0wshuGtomye9jZXYbzftSTkjxq+rSV+kxAgeDQfNO059JMPXfkZKLGyZfNetSfmKQgfKnC
	9ivsn3tyigE7/1f3NN/mDz44ZzwyeYtm9uJtwjcokwNQn7RFRb0xe8bl2naOk6INP1zbswEHmoe
	8iVIKRnjyR5KP+7R1mIzgjyqEYU3mSRlFPxBr+XE5+/cH7bHvGzxtxUuZTRTfIpXx4rFzKpCUst
	MUV28fz6D56Zvkj5FqWW0ft9V+6MQIVaookBTvfU5apREWLk0fncR+GIJzogn4C/vDu203SMA7+
	vytlN/yrDzFnhGcYejNVDWtj9c1QoK44wd9V/dVSjmcBt10PVoFZ6Z0XqkNqFyJkMIGIKmTNZgJ
	UMhjuRDP+YqDOGMpRKwFTmozwbwnvVPNqEOhe2jkoOTGulYTqckNgS0vo/ULFTRxW3ReyiSYV7x
	NucJGlrnk1BxUGD3ZK/J25kEEmqtVmES1sZVDh5aab1k2rKRkbVh8re86TLh84NCAr3RMB0PbI7
	g=
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bba5f20897mr422443025e9.26.1796204053671;
        Wed, 02 Dec 2026 01:34:13 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:13 -0800 (PST)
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
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH net-next v6 06/15] dt-bindings: net: dsa: renesas,rzn1-a5psw: Limit port reg values
Date: Wed,  2 Dec 2026 09:33:47 +0000
Message-ID: <20261202093357.15693-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The A5PSW has four external ports and a CPU management port, using
port numbers from 0 to 4.

Previously, the patternProperties expression only matched port nodes
with unit addresses from 0 to 4. This allowed port nodes with other
unit addresses to bypass the port-specific schema constraints.

Update the pattern to match all port nodes and limit their reg values
to a maximum of 4. This ensures the constraint is applied regardless
of the unit address.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
v6:
  - Added reviewed-by tag
v5: https://lore.kernel.org/all/20261120002549.1908299-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 .../devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml       | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
index 9c477ceb170b..30f25b06d62c 100644
--- a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
@@ -65,10 +65,12 @@ properties:
     type: object
     additionalProperties: true
     patternProperties:
-      "^(ethernet-)?port@[0-4]$":
+      "^(ethernet-)?port@":
         type: object
         additionalProperties: true
         properties:
+          reg:
+            maximum: 4
           pcs-handle:
             maxItems: 1
             description:
-- 
2.56.1

