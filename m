Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003900;
	b=SGPDg9YoxmY9kPj4WFeHtwwoduwHjTygRu3YOKXT8ayEbU6BZf+QSb0VTwql5fUqrvGm
	 Ep8ErSrnn+t5DnOkVeNaH3e88geKFc/iVY+54rNk29lWCb3MwUbnZpvcGqK8amQzJCzJ8
	 0gainl1JOhUPiCAo6Rx/hR7bNS20aqwBZH7SamcRXh+fRk6nMMipvplGQREPlLLYwJ2jH
	 VkmwGXMU9N3BnegZXUnvxjrYy/1izSc2Zed8GcL6l/CybzphDCjyRSKnQkyK+wYD9Dxsl
	 r85zyWPU/xnNUfJy2EkrDaL3cxTfa1Gt9o2at1/A8DmFOwhH4MYgvY2p7wH1dUc6FnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HXWjTo7d951lQl96/fd8ZC0iDBbbPYqAEikCVLQ3JQs=;
	b=r81xcVmX24lZTy37ORaugVHXhy1rqOe4BHxM1LmHyJn6bj8H8b9YCudNayTmrHZ7/7x/
	 /TjTsiAjP3o4T2gXibLzlbDyfGzat8oBz6/yKhibVQLGIoMh2SbXVPJo2PM9455/FHZhY
	 Wr3RGwMhhEVtAoskHIQ9MWLA0nOYwUvY0AHGVse5+aOhg28YaC49+vnc1wMoFPvImtOHV
	 ++H9srfs/bQzRJwBzWNObGfDpY4xZUij0mQ1m/IZ6TGc9EQHFj8SNJ1AE2sgoh35BU0OK
	 E6SyAIMz8fbzbXyiV0YLdZQUullTBu3LrGE/jWwZFXeizJXhe/faMDLdj35BlsxZWBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLcDYXNg;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1440F606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1440F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLcDYXNg
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so3111075e9.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797003898; x=1797608698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HXWjTo7d951lQl96/fd8ZC0iDBbbPYqAEikCVLQ3JQs=;
        b=MLcDYXNgBh012tXTHdTbMiExw7qX07MqFwSIWB+yKbU9zJAG/FbzaTOeBpmTDIzHi8
         jP4IXXmkqlQbFWwON1prGdltTFU9iu/77eM3hUwPFOI6E5MaALIEvV5LUEVkw9Q1uwFI
         rucafH29/rx2nmTNsPfhG+MnKDfgaynj6gKB7eeckyHs7Fuwo6vO1LY+ix4jIxm4WkSU
         cwfm/rYzxdhoN0KpaPMHLGg4Hf45NYdzxmqXwzW+CJp7XTPgphhNxLtcDhrZ1RrKtKYT
         rAI+dxrwZMBDgtdsE6ncZwUqGgcVswt920yQQMUBYFdZiLQEunThQAZ4KlEdGxjBzYnq
         g4hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003898; x=1797608698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXWjTo7d951lQl96/fd8ZC0iDBbbPYqAEikCVLQ3JQs=;
        b=kO2YYhCpZEO9MmZzvntoTrjZgLufSpTwYlMfRwgE6uM+AGZBRB/G6UOqmc6wFlCTKK
         DK4J2rYBN5+eop4P1z9fbZ5c3gDKrCky/eYBVCO5v5fiWn8LqGhWgiB7rRWTExuhT+Xb
         SQCT0clnzVuO+b+ArotpAw2DeC5x6ZAOdYfUSx/GBng7AVA4oaelIKRr0JECuMTEZgLi
         VzUi9NLBWFyCoutyITwKJZun1sDGY++oNq8iRwt/dV9+8jp0WZCiYOdqFcrlZLUb4cpA
         siA8Tl97xl6emgik42qOdxSmfhxgn/+ZOMSzYskuLTti8ezDQiPXswg+1v9gNyBQydEn
         rVCg==
X-Forwarded-Encrypted: i=1; AL+hErE971JBWd2D1K8les5CDXF2M86V6MHp7cIpLe+pB/LljYnE6NKGi7mXisMPApbJ7jN2yqrNQps=@vger.kernel.org
X-Gm-Message-State: APuU4Z88RYp0x+08ANkqyCkUt8mjxFgxdjiB2IhmhekFbJfTZxW6DQwQ
	OrFvgOAS0IAbfpLg2zMW9CRWv0LaJI/UUL890LpQLujX0auWQAfk/CuX
X-Gm-Gg: AZFdTZcq82jjjX/sA+BCTXYc8vlhJx9Zy0OoErd1+YQfMcYJZ8Ii1WpMTmV/DoCb1Ht
	4DBeXi062MJJvJc/UptAtm4lmpG8mlZGbSJhNkdcSekGLw+wlUlmCMwqj2FK10w1s40UkSzUoos
	d9Mw+7+a7Dl9eRznagfoPQouuYc8QmMZQmzC3KV1zC/D1iEJwDi8ooavpt4l+1TeZBUJuZqtcwP
	iLBv9VU+AJ8aVI10HFyIZAoB+RPh5PQ8zYhOvT7wWNrbS5DUY58bYXf6nNBN6GQzVYu3LXdb961
	uoCfboLOShdQrUGYlI/0t52RROwbxZhr2qKcLYJ8ohOtcDpQmNGtjwRStu9cj9B+OTmHvIpvmSD
	TCQW6idWWdbPegcF79YmvfT81lEqXw6njK4UnWUQtbktg1It8IVI+3esRf0q2R4JQiZ234uSrBD
	rtpYbfSyl01OBY4ZS93UHt36w7iqpJIhFr1yj2MwgwBCUOvAyOw+cI2swRayW1kscO5KiBBnKkL
	pR57NhnEMmWuxBNmuJ4c5Z1tvj8OyM66zAzQUeww7sgWHg4s+LTLJfpvJN0EoeGJ5srWFOoiv8h
	yP1IhFBjEJV27hLPJ4Q9lDrBlnSRrR9J9VoylVfD1a1/m2b5Yo1WC29vXPHM+tiFGLuuoUxZZcu
	dAQ6t592oWdIO8SBfn3DpRZ1RgSeun82e0Q==
X-Received: by 2002:a05:600c:4e90:b0:4bc:2463:d83d with SMTP id 5b1f17b1804b1-4bc27a06ebamr59854005e9.15.1797003898424;
        Fri, 11 Dec 2026 07:44:58 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee10csm6099725f8f.3.2026.12.11.07.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:44:57 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	netdev@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net] net: phylink: do not request link replay when stopped
Date: Fri, 11 Dec 2026 16:44:39 +0100
Message-ID: <20261211154449.32216-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

phylink_replay_link_end() unconditionally sets force_major_config,
even when the phylink instance is stopped.

Since PHYLINK_DISABLE_STOPPED prevents resolve from being scheduled,
the flag may remain set and be consumed by a subsequent resolve
worker while phylink is still stopped, resulting in an unexpected
major configuration.

Do not request a forced major configuration when phylink is stopped.
The initial configuration will be performed by phylink_start() when
the instance is started again.

Fixes: 96969b132bf1 ("net: phylink: introduce helpers for replaying link callbacks")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 0b7ade1584df..5bef0ce867ac 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -4703,7 +4703,9 @@ void phylink_replay_link_end(struct phylink *pl)
 		 __func__))
 		return;
 
-	pl->force_major_config = true;
+	if (!test_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state))
+		pl->force_major_config = true;
+
 	phylink_enable_and_run_resolve(pl, PHYLINK_DISABLE_REPLAY);
 	flush_work(&pl->resolve);
 }
-- 
2.55.0

