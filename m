Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491401;
	b=uj3vR/81HHek6e4vVkJ+63IAuNmYN1hCzICIJerGfj+KYXSEkXLsDuUJ5p3THyJnt/Qs
	 i65byG6b+67X7ejSZdnh3ofJ7msqfgnSYt47LudljvwTQoz/brOoz9qRChYzo7/8GeM4h
	 AqYv1hW2t5tR63/ZtEQGpU1oYd658NJZSQOe2rT4bQFWsQwflO9G5OA+Az7gvJ1ShQHXU
	 8N+A9GJtWFUIyTzGXNhTybDqxTZiGSHm3H18w8vDs5JiFoO7f8vMmze4mppO89klQ40A1
	 0emeVq5pozeOiXUmtRThYZ0MXYmZ/E1nWKFhGd5lEia+PRqbVsS7OsMjhZ0jP9ZjmQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
	b=ZllbrWbDJG4wG/StVy7fzUXCZVJMvhPnubgGu6Wiva2EqJb6SLAcycE/KqtrEBkyOK+3
	 us01epMy1R+nXOPioIhsMcVqcz8jnZQHry0r8L8Fh81g1kvbk2tzPdc79D3yirrHCxu8t
	 hn96kN0ednEqGGJUOqFCvHAQ54ux9f0qdZz9uZWi4hQzo7B3sd8aAQbo4N1SUEBAmrTiQ
	 eDY7743v2VVUWILE927a2KNzLNdgEN07zWzl7Pt81ifngysPI7Hh6/ZEjAALKbNR/bQch
	 4L6V/9BZ9Mn06hl1sAuS8kijyztkFHWWL3Jy2rEPdpk6mooANVkHJmVRdbq9wZWhJOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m52OVagw;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CCC606A337
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CCC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m52OVagw
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso1124951a91.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491400; x=1797096200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
        b=m52OVagwna9HCw5uX/QtxkMDf46ov5OoZ0bsU/W2VenAmy4Xbk2GxRVJZejDJhX/Bx
         jACclhbDj4nbSnu2YqmCD1/UeIH74IW8GU87v8izFx24XBDaJyCF7wJPpwcghFBIr87S
         IO9tf/cxnnEjtAhxYGLwyvnEsB0x0JJXnE2Pyt8K/kHREh1K6ndltiZgTZy2Gcodh8Ai
         Fsc5phmFFNA6YrZqDflV5BLyAuvdV2/rY+K4cVUej3tAqrNZDhusl1NUKz8X3wN1pQjG
         pJViC2/Z7EOHVg/454HCOO2jeqgzhBFydZwQKQcfNvk3Ww3OL6/X8eMr0JFJGNvlYqGM
         xnIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491400; x=1797096200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
        b=ZzDZgIP0ISAk5kHtdbL7ZD/TM6436UWQlPXz+Bu4eIO98D3UTQjQPCLWQ1pJjw4+5Q
         2XvfhwF4Xgp59XbrwZLtpKY95nQCZknTi3/llrPpu/17epvonRqcnq+bEttfNVJK3A3o
         cwuUfqqv0TmuEpD+bGz66VJLoVIciQh714J6kq4gR6zAI4AeZpVXJki0Cp40DI2Hoc+A
         oU9dQvmG7zu4QnMyN50LTSTVo6Dww6WCOBVdea3lMNutr5XaDwSulqavNc5O3efF6xRL
         GkbkbJZ2T5YLYLmovA6lkA9GzUIyTwd3BBz00GedX+elVa66Yv0bi04/FFjvBW/1hix1
         IcbQ==
X-Gm-Message-State: AB4q+uGuLXyHNiyL49hAh6iKeQN2crgdYV+SxcHn97LwYIv22/jqtBg0
	6KHiNgQ52rSb/710mXsjRnz8ftEqVcIpLgJJLVNi39IroAwI3MtKnXpZ
X-Gm-Gg: AZFdTZe9vopMtcyDQxMIkptlv7E46t8gBH7zCRrYRa+Rfp5CSLwxjA/sfgcD/F8mXmj
	uXORs4bW9EJRK+F4gWN0O395C2tPwuCEPSn4GZrFPOx0V7+mA/EtHGpka1jaEiokHxrvWIdLVUw
	hIa01KtMoY1pcclEwaNkW2rAG43IQMUb0uaK1xWTPIwcWBTffbNmtG/5sPaGSsBbjV3UKl/bX03
	HfgsGCLsxcc4i3UAblzlo7g4PcS5cXhyuYIWUuSTElWGh/nulqUzKuIsn3fG2MuU4W7ApXgBGDM
	aW8aSYggiSIqJWaBL57g+tacSLYxVrtqsINl3c5tr5liW0S55+psaX6NXK3hYTa7872yK++oAT0
	UvAxSGtx7Q/s+/FwwH/sZugwLWSrNFrAgyEiG9fUuFNLI4cNeNUEvDvQT0xFmPwD1YVD4vEBGXH
	qPnRqZ+FPTDl8JFoa8AL9XJ6V9TwzWLHxexBu6Vh28voeS3JtFs6XFgzDAuRieyrqpw6tTHX0Ck
	4kV01Ru6mod9T4OmK6Fg4au95D7bTir8QryJnSqtF0ALsPd1PTsQaXrLaZ920SZVlNIm9Vad2Vc
	oscmDBYl75KmeGvNGDIJr/L56H37a5utjNa+ks6ZLMc9jbqr+drhTxET0Jd74fJp5KG362mN5gc
	89GtWNpRMpF22AFof1+vcLC4QmSf8TdKc/uWhupm/gjqxhGU36FRUmdrMcztmYyOzvac=
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr5361194a91.18.1796491400206;
        Sat, 05 Dec 2026 09:23:20 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:19 -0800 (PST)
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
Subject: [PATCH net-next 12/13] dt-bindings: net: mediatek,net: add ralink,rt3050-eth
Date: Sun,  6 Dec 2026 01:21:51 +0800
Message-ID: <20261205172152.3142989-13-hjf3108@gmail.com>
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

RT3050, RT3052, RT3350 and RT3352 have the RT3883 frame engine with a
single GMAC, which is wired to the embedded switch. Like RT3883, it has
a single interrupt, clock and reset, and no ethsys syscon or WED.

Add ralink,rt3050-eth.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/devicetree/bindings/net/mediatek,net.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 97eb4229de..ff228da558 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -26,6 +26,7 @@ properties:
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
       - ralink,rt2880-eth
+      - ralink,rt3050-eth
       - ralink,rt3883-eth
       - ralink,rt5350-eth
 
@@ -448,6 +449,7 @@ allOf:
           contains:
             enum:
               - ralink,rt2880-eth
+              - ralink,rt3050-eth
               - ralink,rt3883-eth
     then:
       properties:
@@ -479,6 +481,7 @@ allOf:
           contains:
             enum:
               - ralink,rt2880-eth
+              - ralink,rt3050-eth
               - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
-- 
2.53.0

