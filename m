Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906117;
	b=ljPu3LvES29mMRR0fUwWj4218sY9YhRp8f1NdCyWWZQdRM1Hvkg327QXwwGjun4WhGu1
	 SxeZM/zeJkFsfg2Vwfljv9tOnUG1aOfTFv6ox/YD0/VO1iICem4M0urGvP7wnBQ5BcoSu
	 DaD6DM5GzP7yxekyoeyw+BQCbtt9npeI6YKec2sd/zvBLu1Z4dQAmYb5VR/hubESQqBov
	 qrxWiUlag9SJ+j4HM7GhDuQj7GzF0mWate0DV5yNSKwCsVF/ULh44aKqcT3Zj2Gt1xzxx
	 mQQwz7Nyo0jGP1B0+uJBoAJ6fGM+AdLvqhxEF7Tabk5yD91EGV/QPyA4eUA0WJyFdrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
	b=FEkTlzCMAiprJ5W92F6u/NEBqeQgl4v3XOLF2+4Besi8T+6V5Ddlw7OQmUq6nQxFgNbF
	 nBxEqvCTnhxCCwMet2dDxpcnSBYUuc86sQ+9YT5FL7E4A2JwnMOV8kboS/OzU3HUA1flT
	 dJ4hOdeuOsWrcBZ3OeENzH5aZ8hE/UfgM6nf1RkMldpu8KO+ES4LXrLaiLT6J4y0Nb1rg
	 f+ucHw3cYhhvJXxLURQh3F8LNumvHex8r5gpqcr3znFWvtGfm/G4wE43vACLNXqcvxffe
	 2gapz+eE0rLt25N4g5lUIxCOUwxuAC8jIlEr2JZyX6fYXHW9cM++kh8xHVe9m8ZBj1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TycuAUg5;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2D460A262B
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2D460A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TycuAUg5
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1718091f8f.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906115; x=1797510915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=TycuAUg5Zc/RPMJJa3OntZzeQRzTtmcqMxqgM1cJ6LCBjEPQohTW8hvNEnloi/hFs8
         XIRC0jasjdqQ8j4cOe3g4FUo/B8mat4+VAYMfQWd0M77Qk+xxUu90ly6C1gAmjoIu73k
         FjCQMd5P8PAcDy4NywWHxuwgzDxa2vR9hWJ89BDlryrfjk7Asu841aHMMbh1Ho6D4EiT
         MKmxZYXITEgqh5l7i4CD5Iki4YgutJKIM5HV9NnrhAHI5hsHI3hxIt+KPTdCzWr0YMBr
         Ad35T0coOnIlzvCyVOuNdMPaqeWNpql8EHKwrxdeYm16FW5sCynVdNLlkFQ2OQKVEXS7
         leZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906115; x=1797510915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=KsB7ViTi/zRiUP9WbFp+hJcCIGj3p4AOA7zhgwf/4zE7DVtv0GsZBDQa4DhaFZFXM3
         WNh/T6BLHbe7UlGUhg8utGJ0LRq4ZSJLAQ5uwAXfA7hjNiGxcr9Wa2CdL27TkDB9CMWR
         T0VtGU951GjpBY7quASFcPOyfhMy/rOmDl3ZARPuBtfWJkfrsI/8mOQNpfrDb1lHzMEK
         +bjcIE4jfxufBpOEGF0N8MhpAH3M9QPxDIEvGnysgw3XjceZhPYy09nGnHSbjTxDK32f
         HjkH1nPYzaTr7HaI9c/K8xkOiwBsmdnriTucSzIGZcaLnyp6A9R98xNgyQeEY+IdZD7a
         b8Yw==
X-Forwarded-Encrypted: i=1; AL+hErFcKAIoaOawvCbnNOOFfeAlBJEkY93Oo9jnrPRhlkt8bISMFO0KkpZsIk31hi8dTmXuOd73wow=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdDMEF8tdTbwJH4w6/ylQpQUAwknpS41JJBH+QK+QD64iZFnhH
	z6NIh/a51z2XhBOx/tsGA296u3uwFfOOUh06uDy9Tgb6pjqyKdxnMNL9
X-Gm-Gg: AZFdTZdgztkvylHc2kviH4Lx60PXEIWYyLtpNnfyHLtpQAyNxQzduYt1Hu3p7Z15b9T
	hipHYLA0Y5S0k9SqY91IBbst+KoYi0P4DVLXxWR+e4kuDfcDzNZVJwasetiKE0d45kNsrGG+OT0
	J4a/haB6hs1Gauf+ceHcSZyRT4fE++R//5ain5HlrkcVWBrxi7MriOxNPMiGo8927CULPDPXdx0
	7hq+aLVeG/8574mT+z8R8cgKVXZfOmPAbr8698v4Sf9jZzBP3+OdgYiHaoxU8tr6N4h6JRu+LEM
	5A65k+AcaqGp3M4Rzkjt6EwiAJm++193zZRtVysLkEr3h6U4a+FL09OE86XarsldKuDy2vwGxle
	7R/Cueeww1+JbSiMyR75piztJFXjqXGDb0Ha0X0hGex8cNCkTJQ1do0rV0NCZ69SCx4mIYYZ39q
	XpfVmW8dsKNGRBBS3aVXphGXQ0+vACCB58RzfJmIX+McG1hkHE6js6CNc/fs92Un5NwnUM2a9TI
	mCRpnFmew4MlY4QU633XJfOgKEw4exmy84Ht9uFutZEvc4YPMboA+JMuOadnPaRVwMR++tJ4Dqe
	fhPMljNTsH5FiUud11zxHFFkxAPqOLljNO5trrBT1xQLAp6uWipmlAoQlC4MDG7NDAeJp+CjPTz
	Z/kShn5/lRW0jhIG8AAc0KL8SnhMkJMxT7w==
X-Received: by 2002:a05:6000:2586:b0:4dd:f59c:d5af with SMTP id ffacd0b85a97d-4e04cd878a3mr9913558f8f.48.1796906115067;
        Thu, 10 Dec 2026 04:35:15 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:14 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH RESEND net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Thu, 10 Dec 2026 13:34:38 +0100
Message-ID: <20261210123444.1105789-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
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

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..ee75f6acc2a8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10036,6 +10036,15 @@ F:	include/uapi/linux/if_bridge.h
 F:	include/linux/netfilter_bridge/
 F:	net/bridge/
 
+ETHERNET PCS SUBSYSTEM
+M:	Christian Marangi <ansuelsmth@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/networking/pcs.rst
+F:	drivers/net/pcs/pcs.c
+F:	include/linux/pcs/pcs-provider.h
+F:	include/linux/pcs/pcs.h
+
 ETHERNET PHY LIBRARY
 M:	Andrew Lunn <andrew@lunn.ch>
 M:	Heiner Kallweit <hkallweit1@gmail.com>
-- 
2.55.0

