Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491390;
	b=lPgmmjbOomtIrKglZopMFHA/Sff/wdbYIidILD+t09Id/TfY+YFG4f1BuJzhGrcIvt/Q
	 1QwwpUREDVhXSkdC0tqSbrCNrVYAgn258aqjc8Mgqcwbm6PLZzXiPCcoJgq1eyoaTBj2K
	 X46BQeBHSDv6vS5by0wjgdljv/x1TBXF98j6wIU4U3EihxuQ5E5IrP+ck6wf7Uhutj2Hg
	 /6et5sO/4u8WdSwfCAV1YGk+EQxiyRqZFgs/hqafNpS20cShODvnIkWwDtqqybIlybSyz
	 U4X9tFJHoN6SU8roemzLStegmq9WFC6ZK3qKhSimo2ltB8fvzA0muVh+3OcYVfAgTJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
	b=w/vqF3NAKHVuVSkceKRUQ95axta5UnbYWTf3nApQ9/RFPnf91UIHvd8GKeG2gMDU3/lo
	 4YHDBI6DV9i7VUhq0/1ji/rwAGoNVYwU/DKWCyZs55Fh6vIVfj8POyHLD306sTRQPP0dE
	 lUNXyPI23EkQZTgBfAvcaCHWeARNVGw+XPBF30KKnQ6jTL+FfAHrGC/3Gunqkk8ix/arA
	 x0uzNw8CDfHKvwekeQWx6F507bhQvgMXFsGewzWP4NSwmOKQEFyCB9dYTmO0Ugo54kU8f
	 KgtYYDQBii2pLL056gy89HJ2D+8j0gCIelLufbgNHUupnhtWHZS+d7eW5FDtXcLnfew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgD3b5HW;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B8C606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B8C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgD3b5HW
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b413997581so1289813a91.2
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491390; x=1797096190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
        b=OgD3b5HWsYe7+X3bWGm0LFTBDUpVeKDuJVfqJwiu3FhT792xiESkHPUY8oSgaJm4U3
         Z74OHgzw6k9o3l/x4J0xqni2eiXGNuKssXJT0ktFDDFokGOyNqV2D7AZ6F7l9fI5LvrZ
         d0poXGtIU4ihIbwp5+rs5el2F5J7z1DsL+g3t9tbMVJR8gnrxXOQYioao9jxXBv/46Z7
         1p9oF4iNZq8STpocX4EDdvTrXQce5cxTHcoEzTnPf/ptC41QGehbOg+riabw2AdJvOXu
         FR0WOuqFVSltpGz1plcjtYXRI63xhwmbdpP8jIZx2RIhSa1WIGzfqbVB4ajKtUOFxTtf
         XE4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491390; x=1797096190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
        b=pOFIaS1VER8Kk4MfIAuX7KSCXgJYfb3V8kupB5+1wbYn63VRe4h8JkA+sOvC3hL8wC
         AjmtNhjDwOWNSopRia5pw9uaBKYvW+9HaL77hghCrJeakJ6AfbVb51Z5VQIivJKWCFjN
         AbicwI/maSJE5Jxf0OU35IMJzQH9Zy0cm+ho1ysJqNP2UkPckI+5P2HscmzjosSZsrNe
         Lfr7kGUvAI8uZ6uIcK5AtPGFZ959eUqnqqeMXmOLtXIOBArdtK2b0uX4tXeYuUl+VemL
         l+R7jNwrtjRUPrCnsczMf+sYRHg92O9fFIbMLmk3tMD5yWr2zSbJxhzCdtTWx41LsN8/
         bLFA==
X-Gm-Message-State: AB4q+uFdyOYnr+MQRuF0bjgySqoNcEveh3h7MS6R5KaPlAbOH4r/p7Yr
	8x7XG7sJ9PO2uRBO0ivTgN8J0fegnAzG8A8FGdPJlwsMppFO88xnzcx5
X-Gm-Gg: AZFdTZcWunhNxJ6ipQwzHtmU0VPUgoiRZtAsejsPQZlOscT/k+1JL+NtmqJ6MTmt9ow
	NZ0Vj4FZkwBRE2SLZuJj1ut4A3ptpxsHSV5db6lrnSNXNmECl7GIBzLVQ1098/S+JK7zEJqxsms
	n+1NSfC/BXd1QPDKgjK2AWavrBkoBf5WYZJM32VVrQl5WC9YOKwQUHOU2eMe0JkcR8448YOmCJa
	sLe90q72BgIx4xv52bl4bv82nQwTYelE4UxY467aq5orZrTPDmvC/iF+c6WE+IiLy6XfFewak2X
	wcKAhUEsikrueIHig6p5PGT4rued5APQHMNzA8LBrsN4S12ATqMFB86VVujo4wVKARYfziyajwS
	UE2hZUb5fj7ZN1I6Nd7uoQ1dA+mYwEimnUr9TDJ2bpHo9QkFJN4Np0gQ5Fd/siffjmxWJEWzq1K
	2/Gm3Pj690JT75RC6X/5e8sfPjULdR2phjOP/2qo+tKhFFeIoZOXEp1fuu3Yt5hpVKjcaA/AFrl
	Xj+/u3VC4vlmtoplx3krkcA5OnBHRfL3xtc89UGYxVn23Dccv8eB0iK6InWem4l0rnUac0RZzl4
	nUGxYHnx7/+KgHSnzbIXwVEB4XgwXzT9aJJ3wz7WrQBnURwg7jeTI6/y2FjrKRZIfXCFW5aBaAp
	uSntM/7o4UVbmGjidu+dtT9UsCQtgfJS/A1wPZChFppt2
X-Received: by 2002:a17:90b:2d0b:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b5e0624366mr4969182a91.18.1796491389894;
        Sat, 05 Dec 2026 09:23:09 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:09 -0800 (PST)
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
Subject: [PATCH net-next 10/13] dt-bindings: net: mediatek,net: add ralink,rt2880-eth
Date: Sun,  6 Dec 2026 01:21:49 +0800
Message-ID: <20261205172152.3142989-11-hjf3108@gmail.com>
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

The RT2880 frame engine is the one RT3883 has, with a single GMAC. It
also has a single interrupt, clock and reset, and no ethsys syscon or
WED.

Add ralink,rt2880-eth with the RT3883 limits.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/devicetree/bindings/net/mediatek,net.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 5c3ec3b3a4..97eb4229de 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -25,6 +25,7 @@ properties:
       - mediatek,mt7981-eth
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
+      - ralink,rt2880-eth
       - ralink,rt3883-eth
       - ralink,rt5350-eth
 
@@ -445,7 +446,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: ralink,rt3883-eth
+            enum:
+              - ralink,rt2880-eth
+              - ralink,rt3883-eth
     then:
       properties:
         interrupts:
@@ -475,6 +478,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - ralink,rt2880-eth
               - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
-- 
2.53.0

