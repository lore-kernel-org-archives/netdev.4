Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852159;
	b=v2jgW7iHl11ABKeRKwznYEioK2kWC2mfOPfTPH/psSBmwtZYeq+PtOibd8fC13NBhGYq
	 Xcwg5FCU+lA5LjZomQc+8+Qtj/0Kt16GJqB34Z/qRUzhazRZztj/FnWQ3WcX13+3tBVsM
	 SqkJqVPlAiT86Tuw5JALHpGR8Djr8bWyr9qDY4EEazNM/re0i/swAqWzfbakMMdvt9p41
	 TKsPBRSGrJZkbh+WiY3D7CVwRlPIKbLBDF7FQwboDhSQhEuAkUJInUzKHrwCbO+T/2u0k
	 pvq8zvswm2TEPhxxk4CBlH5NmRtW/yRJwKbGTg8Yy8awS+TixqDtLMTC7CZI4UjanaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
	b=38JrMmddy4WK+rL8oM9LthKzbLxT7CA6Exi4Qg/+LqVWZcQsVUmu1zch6l818lWi0gYU
	 0cz1v8nXJgfetOs64cWElnea6BOQyFZWMcMBpc7VI2Q+9JC6g7k+zVBlXuB6jkMjRyELI
	 wBQ9yfHL1zf6ZQJ5K9TN7iwu2+hyfe+Iqs2byi3Y5VkugCjQPwtl0M+cf+Fxopo2/Yj+w
	 37aeYuXktvZTsjWaLItodaZPgQqXmXnEP5Nin8tCnsFKgDIbP21GeWqCEAWwZzT+CSLPo
	 nCtmDF3lqycUi+mKar61pYejjOWwoZebikY6i0/LRqU5SWvAYKo/MAeAbcKKtPMoPeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIkM4Qup;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95CD606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 21:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D95CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIkM4Qup
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5273da69b9so218730366b.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 13:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852157; x=1797456957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
        b=FIkM4QupkZb9us2KsALft8t+AWnrSrWnAqVOy72qVcKGmqhKQi6PBR9YVOTxy9tDVv
         0SqfeVXRhy1QajJG/0pbrQH/EmuaFk68DF+yLtv3LpqHvcPYH6xEbZ6hqj1Iu0cbA08s
         ibXUVqOwgX7aTa2KZIj26Qtfy32NeYW5BRRVwg6gy40qFDrhVbsGtPHs3/VLlyoiVdc8
         oKvr98SW3Fyv9Pj3DUTN1n4bx0cFw9YaBzhb2e5cFYp75lOy9Ql5/ARyuxnSZfcC38Uy
         dpg8T4ZWBO5st+tQdkDbvMz7g2aYMkhD02abzwIzzgIyKBERRm0Inyn8oLKl4stGgfdx
         ecnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852157; x=1797456957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
        b=ZhzDUsHeGgBSr8XTa2AZvuiVPzlDvv4cH7ooaPo1OfP1LO5qY7Vb4+7j3WfoonluBw
         1q9tmzkMmOikymm+DmP6ENdyHJ/CMzoAQUCwRgXu69oRMgzdd3S1e+yB8meEiDtNYBWr
         otzsdR4zQl8QqgZ+IiifbOJ67+Ob0HEz1yKCbnqqvuuspYWgVq4ZglBZSZB2o6Mnm4qx
         cro7wxp8VhX3MBB5ZqZn8YJtEbuKpHfkECwJ3C67xuOtbuRAWGMdhfV/BpLaUBzGVkja
         BCKGnv3tjTVOuyAhvpYvGNXpU9BXa+Eau3TibrsVlXLSPOYb2Kr7JIdHFp2zRnnuj/e0
         ON0A==
X-Gm-Message-State: AB4q+uHBpMvpXWdQsFVOJ0qf4EOjDEFe/oa6OlitGRqZsOlkn+PuRlS3
	jRo5mir8INESn2iCUapB5vXFGDmle3KHrL786xzbg/trVzHyCyMra4PGCQxOePwd
X-Gm-Gg: AZFdTZcC9QjQRoeKNaakahX/MoCsRRrAqgjqPmF2wLmd7PtzzoqUqKoUEBjMLhT68xc
	azwyareRH72XIC+AC/9Ll8UrKSvryFcNN7n9Mu0QHuo6Y8mvVJ8dDRMk1f+CVUdeM7Zt7G0UIeB
	uwLB3Ycm0wMG4UpKRTIP/8SUSubA9WeYUf5XBGNV9SfU70qzTYzsRpYJvbQCfVnKWaqWWutj/ri
	B4WQUeGv9r7sPBqkuZnj7G1NthicN8CCvFWNBemQ9tJl2RdE2cbuALs1meqxrzaTHHcdH9EZsUV
	eptdgk/KK0Oinn1Z5YhX4xmZ5uBpha85HIiQR93Pb7CcdbylAuhQzf3J4ynwv/YxR9xsFeopTdu
	CGYbpM9h2B2u7yJuvqM1F8hLNCo4tzDUvkhc9KWsmsldOn6aUhZ4JdgCb5s+RdLItMzl0U9rDOI
	3YHePRiKAqvCcmGCSlVpfihvhQ9VwXvou0pRgMdVi/wvKqwGLDljpC9RfAVGr4yqJ7Gly5iLwUF
	OTzn/IAbsi664WGgMVigwgg/KbNCV0F52Iayj5703ehHW/eZyFzmZ38k/Lfvrp0sHA6AR/hK0ot
	tdALp8JitGlJs9BlLYJu64eQTzYzGRARMrYqQU3ImASe1Ac=
X-Received: by 2002:a17:907:7917:b0:c51:3bfa:8d3b with SMTP id a640c23a62f3a-c55966c361amr305786966b.37.1796852157218;
        Wed, 09 Dec 2026 13:35:57 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c51eb9sm111699766b.62.2026.12.09.13.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:35:56 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v2 1/4] dt-bindings: net: dsa: brcm,b53: Add reset-gpios
Date: Wed,  9 Dec 2026 22:35:37 +0100
Message-ID: <20261209213540.409737-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209213540.409737-1-wafgo01@gmail.com>
References: <20261209213540.409737-1-wafgo01@gmail.com>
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

Some boards wire the switch reset to a SoC GPIO, for example the
BCM53134 on ASUS RT-AX56U. Allow to describe it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
index fbab3a1a8d3e..4526c7e5bdca 100644
--- a/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/brcm,b53.yaml
@@ -72,6 +72,10 @@ properties:
       which contains phy control registers
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  reset-gpios:
+    description: GPIO to reset the switch
+    maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.56.1

