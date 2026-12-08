Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747579;
	b=BxllVyPdQsYHWKbNKpGCy4hZBREi1QgYhYlu24hpOnZO+QezK3V256riIyYPH5jbElgF
	 htl1p8qI9Qsw+seUO8LsZ9w6Bgp8TErYgA/6BxJRk1CkvzYvCAi3tLCpySfxa4CLd8wUq
	 Y7UokVw5MEIUayxPjAX3CfnVRTGzXIw0FvrWCERiRPysgr/C62jvU2jR4qVbn3H6yunqj
	 JO0vsa8hveNv7D+vWbUJpSoNykqzhhT9SsDZ1n/vJynSMaMhxX4xPJoKcah2pDBDVLphE
	 XNnw5krRVUF9TuM7Jn6tpJdnwB9PBK57UaSu33XlpPTjuS8gkK1kCjjkjyFzEpDhfsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lJrX3NM6TLqSyXq+uCrKrSTeN0ojFaO3xJLz/AkIWRY=;
	b=08Z6Zmf333B2HNA3PzOOuI6By3Fwd+I8VOQSzPtnHQdCPxtGJ8ZRdU1xgOKMJTN4/Bky
	 9vlV9gL1KC3G/Thvse966c0RLIqlnbXeLOveDKNxca++JhBlGOQLzRML8gFtRjIN7v0gu
	 EW8Hiz+CVgy0I89V2J0mgrBx8/ZZ0MvfK1I33aT7G86//I17vJY1aU26sA/78wyEPwmmb
	 MrSMHrxPDCeO2PPnNOcl4k4hbgbhXNomy+Boum8i5WRNzgX2gDEnx4BjhcdqtV7QtnrMH
	 Bn2X9rEupDsmbRBhZRv+fS1AGI5kKFGaUI9SRMz70d+2yxEUGpYr1iv4AuTd2iwp4BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyFXZ3FJ;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0710F606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0710F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyFXZ3FJ
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so2200439a91.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747578; x=1797352378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lJrX3NM6TLqSyXq+uCrKrSTeN0ojFaO3xJLz/AkIWRY=;
        b=RyFXZ3FJBI1DqFUxWTDponr/AKFgcBw5CJuwrUt/lmQkGOeG+WfRUbox1zEFv8YqBC
         ITW9ueu3HZuEabACehzahy9XBNE7k6VX/RGf79ub1aT+sUEgtMXHIkQzxvHFjIrGkRm9
         y5Zg6k+i8f8CUkkkNfKeuel45fWpREqLXT8AOsiitt9r9OKWs7k83KoemX/SNX6HYjBh
         zF1QbG2PxhhIIvYa6rINz0uQVBNQrf3kTCo0F0yyfYZML8sQzw8o84zrSrgiQw5rjmZ5
         Hc9ZdSPnWOvWaFeTY0SnGHiZiDu4mNSmUeU99EauXhorHDFBDz1bMzgqFoLJ/wy1Xh2V
         SiRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747578; x=1797352378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lJrX3NM6TLqSyXq+uCrKrSTeN0ojFaO3xJLz/AkIWRY=;
        b=Z1iLIMQDG5dwNzoPMPqkBbb1RzRAvbl4yYHWLEQ7KC7u8lKCx486620xhzQ4rKFIZ7
         MmovIS3HnK4GxN5pGpobS7eMlfonXEWsyeTYeYmKtlX9u6epKqgryqLsefG9ZLzUPLfx
         6XZQfa7+xZE5u5wOpDYPBlfgBaLKdnbHLvrfatJooouZtMqCHMSNpmxOVcQ9++cOU0zN
         sRXm8XgWU45KnuCsxYsGmIGA2+HZ4iSP23bAYgZVOi/f62snk3+SN2dCVSAcMdl1evPW
         luY56Q26XW2NlW1UQmnvK26zWQDs0D+/RD77SIY//94TsgxioH82KYp+Ac8PZ4uIEaRZ
         uJEQ==
X-Forwarded-Encrypted: i=1; AL+hErGxOHGe7VPgYiDS0AyfsKjghSyfbyLrwUutub4EI7BqabbYEx0l0R2bkFtGdMKOzsF7iSRv1u0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpySZi/8bC/CSLNmLme/awMV/gLHGYfPWOOuexUgxKi4Fs/9pI
	5BfbERuvHlqj/ajbHrFcm0Y9VRDr69+BJnsSghqrne/R+EVYxe10LCHP
X-Gm-Gg: AZFdTZdv25FD9d8aoHJU2kEX26enMO5Q2CADVbVl2o8y/SOUKSBOjx0lnvrpSxZrSWa
	pjnFKn4OgOWTIwRfO6AjG1yWPs20MbXtRvY/H7DzTQ7ANRGwe/3AZ8i270QCBjDKZLudIVQpmG/
	F9gE4Y75HSJ4alzrZ06UZiQrYAMYqNaePKKsQb4VkCiJlD2OwogtOK2GQS/lvbiRdtNyKGTIT9i
	8gTGnxC3H4MZKqW+zEFEsC68WDwSM0sYSEqpmwQKKY6GsgBqmaGtxh8fz4i3b1GV2ckQYS83PUV
	kX8NgnFbdqBBJbFVwgDskk/xpZLqAHGbz1c+/LXZVZ1ayddpXKyfLOxC4UrQfA9J3948K/iKSFO
	N9iyLCEt8C//xsiDrPwE/X4Xz/LEx+KdpfL2QY1ltCdJm29e0PuQhBrUb+sMNbFmI4/LmfCe5yM
	hv9Hbv5zJcO/cQQ4XkWwNVHJW5d7z5SD9dN+FE1zzYoYfwOQcyqjSci8UlvvboJko4cX3V7qB+8
	w9bRvQ5tEtncAxcso1X06SKzSmjz+oPtS6S7FCwfj+rf1BfsCQKLGqga29lGdpM7XH1s1qxDBpO
	jeRUXfog1moRnpJCu071JFABzGzAWT0cS5qbUPRB2+FsNqSxVtTh0jZKMl+8uy2y6C5hnQ==
X-Received: by 2002:a17:90b:2d8d:b0:3ad:4a8b:c6fd with SMTP id 98e67ed59e1d1-3b86f39c677mr90161a91.28.1796747578240;
        Tue, 08 Dec 2026 08:32:58 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f7e1ea3sm2036779a91.3.2026.12.08.08.32.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:32:57 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 1/2] net: sfp: disable state-machine work before releasing GPIOs
Date: Wed,  9 Dec 2026 00:32:28 +0800
Message-ID: <20261208163229.47942-2-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208163229.47942-1-enderaoelyther@gmail.com>
References: <20261208163229.47942-1-enderaoelyther@gmail.com>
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

On driver unbind, sfp_remove() sends SFP_E_REMOVE, but a socket with
need_poll set keeps polling. Devres releases the GPIO descriptors before
it runs sfp_cleanup(). A poll in that interval can read a GPIO the
driver has already released.

At shutdown, sfp_shutdown() frees the IRQs and cancels poll before
timeout. It leaves the module state machine active and does not drain
hwmon_probe. A running timeout can queue poll again or start hwmon work
that runs after shutdown.

If probe fails after module insertion has advanced beyond T_SERIAL, a
running timeout can also requeue poll or hwmon_probe after sfp_cleanup()
has cancelled them. Either can then run after sfp_cleanup() frees
struct sfp. Only an allocation failure can fail probe that late.

Register a devres action after acquiring the GPIOs and before requesting
the IRQs. This stops work after IRQ teardown while the GPIOs still
belong to the driver. Disable and drain timeout, then poll, before
stopping hwmon work. Use the same helper at shutdown.

Found by an AI code review agent; not seen on real hardware. Tested
only in QEMU with a mock SFP and two test-only hooks: one holds the
timeout work while it runs, the other fails sfp_register_socket().
Probe unwind no longer triggered KASAN and polling stopped at shutdown.
No kselftests were run.

Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
v2:
  - retarget to net-next, drop the Fixes: and Cc: stable tags (Andrew Lunn)
  - describe the trigger conditions and the test hooks
v1: https://lore.kernel.org/netdev/20261208040011.12500-2-enderaoelyther@gmail.com/

 drivers/net/phy/sfp.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index 915156743701..d8685de8e236 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -3281,14 +3281,20 @@ static struct sfp *sfp_alloc(struct device *dev)
 	return sfp;
 }
 
-static void sfp_cleanup(void *data)
+static void sfp_stop_work(void *data)
 {
 	struct sfp *sfp = data;
 
+	/* Timeout and polling can queue each other. */
+	disable_delayed_work_sync(&sfp->timeout);
+	disable_delayed_work_sync(&sfp->poll);
 	sfp_hwmon_exit(sfp);
+}
+
+static void sfp_cleanup(void *data)
+{
+	struct sfp *sfp = data;
 
-	cancel_delayed_work_sync(&sfp->poll);
-	cancel_delayed_work_sync(&sfp->timeout);
 	if (sfp->i2c_mii) {
 		mdiobus_unregister(sfp->i2c_mii);
 		mdiobus_free(sfp->i2c_mii);
@@ -3359,6 +3365,11 @@ static int sfp_probe(struct platform_device *pdev)
 				return PTR_ERR(sfp->gpio[i]);
 		}
 
+	/* Stop work after IRQ teardown, before releasing the GPIOs. */
+	err = devm_add_action_or_reset(sfp->dev, sfp_stop_work, sfp);
+	if (err < 0)
+		return err;
+
 	sfp->state_hw_mask = SFP_F_PRESENT;
 	sfp->state_hw_drive = SFP_F_TX_DISABLE;
 
@@ -3502,8 +3513,7 @@ static void sfp_shutdown(struct platform_device *pdev)
 		devm_free_irq(sfp->dev, sfp->gpio_irq[i], sfp);
 	}
 
-	cancel_delayed_work_sync(&sfp->poll);
-	cancel_delayed_work_sync(&sfp->timeout);
+	sfp_stop_work(sfp);
 }
 
 static struct platform_driver sfp_driver = {
-- 
2.56.1

