Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681645;
	b=AR+88JRC+0f4VQC8HZHPMzLZ6nPu4tTh6jWsAcu2SU2EykqACVJpZMjGu6ASltISNcAp
	 qEczBzDJYSTN5wMsByANhM4M20X7x57zeFlH7XDLA5CyRvrZU4tdZisMhLj1h6JbO0I0W
	 KaqDEwVtCUaG70g6iaQQlc3uptlouRxgd0xF5IZbWDIYF2uWcB3MrPlUo+PkhEJdbmBdc
	 d5JaqbHg3l3LAyRoD5pIB7PEMxjIN4sjsiHfe16r2efh3uXCti8ILA8g5QHLKTHE7yenV
	 AwMdhU6bnqIz21FHqo9Dc5sCbMz7pidHbPaQORxfs0Wd8Cyc2thj6EBvFiufAyzqNRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
	b=2WHvkIDo3+UkCxLYvw4QFwZvS+OYDYm9XfvIvatnXT0MjpMK5C6sXtFSjpq1Dso/tqxO
	 6Xd1bJZteOA3bie086NjQdWmfNOpfsQhcPkVeIqVTb7Hg5gFhAk6Q5BQyx0n6yC5s1y+Z
	 iU1OpF+1s9Y1ZXF3MFpLyf2CW4R5PU9XqNCdwAh62aZP73cOgm5TPk8kpoVOCROuyUzAP
	 aTAqXDnMJxoYcJVAkoQ0TxoC2RjtomEtowJzuTQJFFf7HHHmQg3QhIGpmP9BxQgeV/yml
	 ltjE6csMQDmpqRP/0CCJxCnJ1D2vZPsOCZ5tMAi10E5H+YTHNWLEfWsswV4g1vSl6og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRFFerfM;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEDFD606A689
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEDFD606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRFFerfM
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49412eb1474so2165304f8f.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681643; x=1797286443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
        b=sRFFerfMbeUEs3LgBdORw5M/y0GF2aChCl0jSKnLzZxF+WxTyChdqkakVBqE1sASHB
         T9wHFJhRYvLW68yPLd5wtpZ+RYt7aSO/2I8F4G5/m0dpLDs9N7Kc6olve7zP7uCOEBgW
         n4aF2l2r9UqYMBTLb65/Q4lfihXK87R1Xv0/KKyhLsc4H99LjAUyyzfhczXtMyFAWZQk
         IIZ7kWAZZH/LLhwTbe5uCA2/Z7iZIAqrGsI0Hoz1nds+a47DVuerY6S4771chizysTH7
         ONTS+IB8ehv3KmIuGVbMlbVUSx2JUGmyMVtrxDX3haiG4bujPix/tm4j/izk9OpErm9N
         /FqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681643; x=1797286443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cDjPb91iCjm9BiVFeKH46lGjgKCwc/jzQZblhl+9u64=;
        b=FgwB71U76UOJ7dY500NnyMDzvlc8pmUL8mcKXyledQw8PQkKtAPrVI+fbr4jNrP1Di
         Lx2/oBIpMDc6Qc+iLohX6JvbKZQxfncc8VfVPcZhNjpsbJvnggZnV73TxBnv2jCvgLhN
         ytZOXK+2k03Fppv8GOPgIZh1fZRnwJhn5PYr5J4Sz7Zx94Q9AcXkzNTkTkoAK5AaHRC3
         2REn9Oj9JqD3YWjtw1e1RBS8DNotm+ggcqV3JNEEiTuE0tgfLKwrJokSO7h/UoDcrlud
         qko8B9J7UISC8shl+CXO9s0mE2Jny7BfdN6Qk7h6/tAP/Jk/CYCb7QKfsNyN4XwlEzdu
         /hQA==
X-Gm-Message-State: AB4q+uEE2KwY2nNGAnUsg8/2qPdFaM0oy5p36j69LRsEqGLvXdtItIPc
	phcSTgYsvP1OfG9TnM0V8FmxLNNmRMDxUCoSZ5jRIur9YDNOhmnneqrC+Ityuxgh
X-Gm-Gg: AZFdTZe54SLaR4ORJaL/iHBRFnAxljJIGRGafTiJYz6MOV/VL0aI3vGbtdIR62j0Khb
	zslOfpPdn+my4jNUgnDRnLAtF527O382CaVJ7FGnZvOr7WLhUL66QwmReMiuhWikvM+b+qHgbG9
	oHZQDY7oaQElOMTWq6nCCZri6amkrWSkMr++LID6DTNkzoSiBOfYGqS0kdscuHnPQvT6Y6y2/km
	CyJE8XnEgZU5qhReu/1CBpRTwifSYIJ3jSBbALfqGtyfWFOuA90O0JJYGIZKAL+xMbRwmDGG6Rn
	YMqKylQEwvvIGIg0YZPMT0sYck/cD9kBwJ+0hRRVE1c4fmtj5uO/h8S3MLGUId5P6TnEiI8q2It
	8G2Am7qRmXt7dAcyelYirxanIP/xEPKDM+o9QydQ5KZfglxWuhXcAdJYSHcJmOQUXEa6R+7pk1Q
	HAlkJ75HR4yKseeVziCzKW7a6exjNeDcuaw3uOIH4eS8H8gCtFm6w08mdaCqyc1Xsp7RW7jss+r
	6x2uXU04C+DIMQvrTkKkmY56yLR9nnyyjo9wzFpYctKqHUrAbtoQ9GwKeVdPhWO8cEeWfUzm5o7
	WL4G7bhvfpT7d+Toc8eaZrURElCFCrV36BGjDvZjFV0t+Vq8
X-Received: by 2002:adf:e19a:0:b0:4bc:9b4e:62a0 with SMTP id ffacd0b85a97d-4d1ea4b2cbemr23263056f8f.32.1796681643235;
        Mon, 07 Dec 2026 14:14:03 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm27191356f8f.43.2026.12.07.14.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:02 -0800 (PST)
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
Subject: [PATCH net-next 1/4] dt-bindings: net: dsa: brcm,b53: Add reset-gpios
Date: Mon,  7 Dec 2026 23:13:49 +0100
Message-ID: <20261207221352.64396-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207221352.64396-1-wafgo01@gmail.com>
References: <20261207221352.64396-1-wafgo01@gmail.com>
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

