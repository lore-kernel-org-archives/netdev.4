Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653113;
	b=tUYNPKz1g5vQhMHw/uQAxAIp5Xr1oqnFQEDSfbZvlicXU+HyeQ6uivuQ8/Xz8uX3BfKR
	 pUTHgJMeZehB+QlFnoVSvULQdpJItuWRcxJ88NqXwYlW4UoQk4a/L0h1A9MP1j33jwDlW
	 Z+5D1C2l/wjUo1a6kjfgBUPI56K1Rtvb5+07rqCGwMQjEO4FWdKiu3XiUDgwOpGcRu1aQ
	 IF0AweZtwzCQlCP++sTG46TbdC/8IQjASN4jMJbN+2WxAb0InPHAPZ8ZdZnjE/bv0O2Rp
	 xoWuFQLh1lxlTsXbFRkrfQrcWkE6hKUKrkfPcjoOoqsc9w5Ljzpb3NUVdRzrHoxJzwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b4vXhY+NNHv7obbscqxPlJLRtcvz6pcf1AO3UJ7k+BU=;
	b=KlRRmJ4ELsv6qlQyGvm7S9VXmACnSsqOmt6ySi6mq4QOPEiNHDPuxaUyrk0dZJh/rhVo
	 wxVf90rdXQAPSA6XaxV87slsxbl58AI9mnWOPAZ12kzlVxvPnSKgQH3fvgAY/Kjt9vL8A
	 HUvXu7uKD3v3R+TBAEVwLYPevCtCnuVjA1FjH70fEGTaUDGMvEeeAqbufEvwECEsVXLhy
	 NUYxiAUzEhEzjv4kdIFHTZkMdpOXA1yQhw8uyEThewJACGPBMwlWFKiF49I2aJNcCtWak
	 Mc9ZvQsjJBlEJmCqGClbiOYqZtNQPfvsVmCBH7GgtNZFypREoZtwSg/4Hu86SR+aRdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trP1vtyG;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB997606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB997606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trP1vtyG
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so3056558a91.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653112; x=1799257912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b4vXhY+NNHv7obbscqxPlJLRtcvz6pcf1AO3UJ7k+BU=;
        b=trP1vtyGBxz2NWl2/3RjQwvLy0cnF8SSqryQ+gZxuc0vWgzTN1Mf1l8CvuSUYmn7/q
         1YTZxYFfhZIzG6WKzAjrC0te0fNeqjI8TXHK0RwLVoPZK6b8B2wsJ/Gcsl920u6CW8TF
         q9tgaAuYrVrncx7TC7B6ZIKG2F1Zyk9VHnrNqZbSvEdRkdSJ4uAxC1ctZrpN9xB9xsrL
         joQYbzWhbOCbUIcn3dsiO2JniMTjZLv/MxGZBKCrg+eKUmPGIHahCTZiNqX4R/SrQV0F
         SFL8UNYalkX5oyXxDDRiDxLlnW3fQCxJDgXiQxwNHACeHMXAS4agpflD3GuT3AD+Aw9z
         st9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653112; x=1799257912;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b4vXhY+NNHv7obbscqxPlJLRtcvz6pcf1AO3UJ7k+BU=;
        b=BvwC96c3d39E4mJSeKRBIvu7XLZT0G57e8bNe3c57LpGWhzzHG34CWtW8lETbodSyO
         /EU13CuGYNd2tPI9moTM+BNaXT7GajCDq9Tgr6sg5fZOO0wCNILCXWWjmbvUgdngwI6p
         GINi/U0XUKL3DIQmbLy9ebXJZd89v6UNxxkyzuliudH/k5/g6YpqL/JIO8SCAHku5OZS
         t0nlk2Mo4ky1F5x+FnszEdEdMAE5BsbOgmf4ZbzLhSBecpP5kY2ZSB/EWKm+ZHt1CJNE
         DT2rIb2VwCNDFGaMwDa1FCTtTifG42qMDjc5qXHd4IboCrMwafVwzPejle3ZclD41fcP
         mQnw==
X-Forwarded-Encrypted: i=1; AL+hErF5EzftaIgiXxPAXvJa+5FGrl0TngemwNEDD0/Ct5iQ8X8ASk9ufJ3erq/K5ZUEGe3AiW/7n2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uERvkofcAFtvNDQE5YJ1deDdw0kMtaHqVRxW0fAlAgLfTUjZ16M
	gPrmGe4pc6jBImVzBmJTxrC9yCihWtDfuTP36tYsNufTQUYt3ePJJjj4
X-Gm-Gg: AZFdTZd7IA7RbswPG/hPPZc1VLVAzSkAf+SAReU4vjDu8jqab4++BrR84g4IT+Sx5JH
	Pmngs2PxlnYr6tY6W5Gr9O9eLxv3we5D7j5rVy24dCGSdm8QWAqPm049rjMmnWGgxI66ZqXUcrt
	cVxJKdquy8yt+xVdMRNdzDfs5iYajcvONc7lK2DCCP3KyCTCGeNWA7YDDurAffwN3Q5Uhdsz/kk
	GydvTUSduQJKBPAYW4GeWPBmPsUZs7QivfvUg+e87XJ424WqFxqj7AL3DHt2nC6xtTGuY+X5onG
	C0lZuYIQ9ZJAPHb91+XvDvv2BhFgjDPEUrRWNKdY6hPoz4gBJQn3u5wrJrEL/oUPk+d9RKOzqnD
	3Lp8F5A19YMJ8dSD3qxQTEEOGV+7u9NssAm1F2LOSZVochmzw8aR2EA5jcOk+eonL0L9jOjW8q1
	gJ37VyWvdjVBUvfQskR59YjFBFzgFBzEvtbGRh2QdvxDcpJ75iPFSjHg4CRNTWWTjJB9Zk2CpJ+
	eO2n9h5KyCYsFmrzZyd1E/R+knfccrTiBOEkK0nadk2Le6s9ENW7XjXwv5WYyZQeyoM7PvBSe5f
	yD80smqdahoFYJbzcZDu9e9n6kmypliT5ak=
X-Received: by 2002:a17:90b:3bc3:b0:3b9:b547:abc6 with SMTP id 98e67ed59e1d1-3bbbb486d1bmr21483320a91.13.1798653112065;
        Wed, 30 Dec 2026 09:51:52 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm13439551a91.3.2026.12.30.09.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:51:51 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Stefan Schmidt <stefan@datenfreihafen.org>,
	Alexander Aring <alex.aring@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Fan Wu <fanwu01@zju.edu.cn>,
	Hui Peng <benquike@gmail.com>,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ieee802154: cc2520: disable fifop_irqwork on probe failure
Date: Thu, 31 Dec 2026 01:51:45 +0800
Message-ID: <20261230175145.1826928-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

cc2520_probe() registers the devm-managed cc2520_fifop_isr() handler
before requesting the SFD IRQ and calling cc2520_register(). On
failure, the err_hw_init path only calls flush_work(&priv->fifop_irqwork)
before mutex_destroy(&priv->buffer_mutex) and returning.

Because the devm-managed FIFOP IRQ remains active until
devres_release_all() runs after cc2520_probe() returns,
cc2520_fifop_isr() can fire after flush_work() returns and re-queue
priv->fifop_irqwork. The worker then runs after buffer_mutex is
destroyed and priv and priv->buf are freed by devres, causing a
use-after-free.

Use disable_work_sync(&priv->fifop_irqwork) in err_hw_init, matching
cc2520_remove(). priv->fifop_irqwork is initialized before any jump to
err_hw_init, so disabling it is safe on all error paths.

Fixes: 0da6bc8cc341 ("ieee802154: cc2520: adds driver for TI CC2520 radio")
Cc: stable@vger.kernel.org # v6.10+
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_IEEE802154_CC2520=y/m,
  make W=1, 0 warnings). Reproduced pre-fix KASAN slab-use-after-free
  (assign_work / move_linked_works) and verified 10/10 clean iterations
  post-fix in QEMU with a mocked SPI/GPIO harness; not tested on
  physical hardware.

 drivers/net/ieee802154/cc2520.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ieee802154/cc2520.c b/drivers/net/ieee802154/cc2520.c
index 6d1e24b..49b7017 100644
--- a/drivers/net/ieee802154/cc2520.c
+++ b/drivers/net/ieee802154/cc2520.c
@@ -1153,7 +1153,7 @@ static int cc2520_probe(struct spi_device *spi)
 	return 0;
 
 err_hw_init:
-	flush_work(&priv->fifop_irqwork);
+	disable_work_sync(&priv->fifop_irqwork);
 	mutex_destroy(&priv->buffer_mutex);
 	return ret;
 }
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

