Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681643;
	b=NMoXLMsWmo3CtH9L//aYh9uTm5mGunKFv34sTytVEbq4p39e9kcO2YYmPOuqorF9N+yf
	 ThrpQ/Ub7R5F4ggz4AdYUYq22/Beh8renERgdW+W5UIsI+O1/24KgW2Kvrs93CSRgEunV
	 M74KgtigUL19cE4p9XXxuqJIP3rDndHQl/cQzRvbaugI4w2wQmy7NSCY++3cqcsiqy3wT
	 u2RwRnXSX6H8vPNS8meaWCeLbDJ72jm2vMnzYmc6ryRfibyA2RuJqiM3gnMafWtvAfzcE
	 bZMTYeMzWzq82Kvicq99UUDnwocyPRN6WwqyeT/MDzDdBuM8rtb8Gx86Zjo6Z1EbBVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iL371uei23k1FyNA16sWd5WWwQmmpfm6fO7q1CzSTQA=;
	b=o7nOJeWTS/ob8m2b+GfkouJ2kiOE0UiMNvCBzAgKERlpw4zDNHMoAKqL0P5DgpDAFS0x
	 eRIh2Nvwi3v15h+UWk9D7CXAiXZpDFr6t+pckUgPKc4yyRJJoSCb/nZN+Xh4N9onW6UOe
	 JQ55YXMxnVn0E5VqDScry9nJ+ar4RV7PL+5IcPjvy91PPiRFepjq9twkqyVBC23/n0yuV
	 wv5LBBYIWHTYe2ooeqv/po+YUPDk24XLa7JewSvrQQsEiKzxHYsnMbUNQ+2da/BHYFK/6
	 WOyeJuQVg4HNb7IoLxPAIPOsRZJOT7pVzKBxKHOb5L14WDANlU6BU/GZnvHwZsVubxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emkhRsyq;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28AC606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D28AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emkhRsyq
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso24490535e9.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681641; x=1797286441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iL371uei23k1FyNA16sWd5WWwQmmpfm6fO7q1CzSTQA=;
        b=emkhRsyqjx1naKzM5tRkegnfUtBXNT4dS+GX5coUK3eCVvb8k36wwwFzFCljyqnymD
         dXW2OptFopfAcU+lMFQVUmYi38i0nntnkA0+m/zDvBcjxdOOByRFo+/6G4BCtNq99mYS
         L3L314cy2I151rZorYgfmjPtzpdvYprBLil54VBZR1JsVUKNBjlotmJOhppAxOn/8bgU
         U7wkRFR+R7lCX1AHKkMBHmw5jE/WUDMhlEAWdaIqDC6nnRGyMFKANY29BbsaxFvxGHAT
         VpqUGvmw0X0YI+YlJpWMJGmsbceHbKaF3E4o0y6AfalHw1IDg0TE0NWTTrQBhiNwkzUA
         6L8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681641; x=1797286441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iL371uei23k1FyNA16sWd5WWwQmmpfm6fO7q1CzSTQA=;
        b=0n2VuBqn2F0wlIYGgPdbd0n0PtoAkokXLCqcWTs3k1FxSBhi2iKNAd3r8+Jxh7EyOF
         nniKvOs+PqDfgIlKQ9VDu0X7snLgglp+NkTd4mX8G+cttTrSqLbgfVC8hH+y3kSa6oHi
         1pyroat3szVRNsZL0EH5YTCzS9YYtu4kAwGQfeGFm92OndU3y8n7WoJM/oUkAyPPQJUy
         /8DsdIVfS25byTx+bviFEfWocnnW/ywWtZSQB24rM5VlQ9x3Itsmc+fEpo9pSr93mYpL
         6A42uJ+bEEP+5ahJSG3qaBJSdJRCOOS5x1nis3ltaNMKqJcXzTKLG51VCRHNzTMxOKz+
         aECw==
X-Gm-Message-State: APuU4Z+3BCDi39G0J8LB80abtVfRJ5rGgffpN9+7kfuh+mcNGaX8FeRZ
	igcHoWA6DU4K6fX0NyZvdYMJSMcT5DJQOXBHg0hEC9sf2fajMQ5UT0V7quETlKYA
X-Gm-Gg: AZFdTZfWJwKBk03eKAe+BIjeY+0sU2ktTVe+wRhAVmyRReQfG7n74jzJRTyapdTDSDp
	fJppnczyxsLvwvBiqQ2jm5qNGgca0vjq1AXHJDa9gMr5LsGZ97PNNpx4b7IaBVaGRdD2GI06Z2o
	Bkyqn/BNd85UxcjLW15QEZgdyYf/1DGe/DnEfVqxJo8OOCnvbLGkyH+LX8L3IddKruMo+cJ5e+Y
	KruVsOzlXmHbBa0F8WBHaETjv9RGKHasB5tdySnWDa8rGKrBa/jaBBlFWGzHKXgWYfnvYHgpOGb
	eNNZdHv5nDb9vA4k0eIS+X1s5ns8mNystaX8K7X+qqpnTOhNiJcbZCHkt8N0KkBuc27QkxXs7xV
	5CF9gpgKpxFFFXat8ucjiMbl2fDxHekbE79GN7SWnMvSggJ2Umoqkp467rZOGm1+FFvHTU45CHF
	e6Fy+WkglkSPNsIWJJQ93ZHiEvIrvzOAofvoLj7RihfG/qnciSSQ3B2+dDEIiAkTVVVYJkHkUgg
	K4Vw61IsyPiSlOuA2yauD7yQ082mvtH6BqnXjPpMqxV8h9s0d68P1v5RkTJAg6ljklY8NjUPGH5
	3ZwZ6OVwQOMErEvF/9UhVrUhOQ==
X-Received: by 2002:a05:600c:3b04:b0:4bb:d968:7cd6 with SMTP id 5b1f17b1804b1-4bbeb8bc0cfmr240481775e9.8.1796681640954;
        Mon, 07 Dec 2026 14:14:00 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm20877065e9.9.2026.12.07.14.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:00 -0800 (PST)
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
Subject: [PATCH net-next 0/4] net: dsa: b53: BCM53134 reset GPIO and 2.5G IMP
Date: Mon,  7 Dec 2026 23:13:48 +0100
Message-ID: <20261207221352.64396-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On ASUS RT-AX56U (BCM6755) a BCM53134 switch is connected to the SoC
with 2.5G SGMII on the IMP port. The switch reset is a SoC GPIO.

Until now the IMP link only worked because CFE did set up the switch.
With these patches b53 can reset the switch from DT and set up the
IMP SerDes itself, like the vendor driver does.

Patch 2 changes the reset GPIO to logical values. The BCM47xx GPIO is
marked active low, so the behaviour there does not change. I could not
test BCM47xx, I have no such board.

Tested on RT-AX56U: switch reset by GPIO, 2.5G IMP link, ping and
flood ping on lan1 and lan4. The board DTS and the SoC side
(SYSTEMPORT driver) are sent separately.

Wadim Mueller (4):
  dt-bindings: net: dsa: brcm,b53: Add reset-gpios
  net: dsa: b53: Get reset GPIO from device tree
  net: dsa: b53: Allow 2.5G on BCM53134 IMP port
  net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

 .../devicetree/bindings/net/dsa/brcm,b53.yaml |  4 ++
 drivers/net/dsa/b53/b53_common.c              | 43 +++++++++++++++++--
 drivers/net/dsa/b53/b53_priv.h                |  8 +++-
 drivers/net/dsa/b53/b53_regs.h                |  7 +++
 4 files changed, 57 insertions(+), 5 deletions(-)


base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
-- 
2.56.1

