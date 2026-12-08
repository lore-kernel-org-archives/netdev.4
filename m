Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702442;
	b=bofk1gWr4MYZLgcWMFeqQEtD7LTzMAB0/DQCT0Dgd3kN2YmK+VIocqidfgFjovd0v/69
	 ZZdYJ3c612O85iQGYvZpqHypH9C5/lZZIraTNDwvnmHOQW4MqoEm/JtNClqKnpT1OP2zV
	 Ut96QOOGO1WMeFC0JJMGAUjOcC10oiaHUEYCf4hfeNS9Ziqr3gEnx3Lmd1twBW7cfNJbr
	 ygGeXm0OcpbnNCc7bW8Dl0s1GPuPPtYeWhVZtTREzlmQqn4GUY49SXlMGA7MZ02GE4PNj
	 1Qf3ppSKuxTRnWPJLpPYk4lN5dOoQiP8At0QMyOId3c1Gxogtv8qUMpwmj5I1miUqrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o5lL8ghDipEIdAoajljVxDrvYKUgbu4zu/S4VrZOCyU=;
	b=hXaAkkwY3M9nqLoOjK8K/jAZgXcwMO6k56ep3KlchFD38/w3PkXGBk2TGvIt6CJw/V8y
	 Cae+rZBb+oAeRWIaqXWQoYdcK6VfBMy6vKn40VQjPWBMpmFfgU7CgAQuYq9yoLpOh9hvU
	 dwusN+E6+p5JGONExHqAaMxNdSip/Rqz9eovwLfy8qlpBPzYeUR59E6bZNYhdBhGHIJSP
	 T+nerdl2oMSGQzfFSFzxJHjgQZuIt0VZ9LFUkKLLLVUgItupn6QYXu8wZ+oobgmhE8+hc
	 KdDx1etHztruCSet96SB0CS3ROnmOxEG9EHEbVGNvHD311Skn5BBNuGSpd+/Eb78VAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMZfaZ7q;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23793606A333
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23793606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMZfaZ7q
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1a4443407so22650685ad.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702441; x=1797307241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5lL8ghDipEIdAoajljVxDrvYKUgbu4zu/S4VrZOCyU=;
        b=mMZfaZ7q0JKOXfana46g2RmXfBjg2Qj5bksgnP/xI1f+37NZ65Q/Wv3k6HteOpYBgf
         Mj3YVv8ckQivrsM4cm7UEWJRzYe5vOAQt571z0jYNkKROZ9jRnfOKMv4066BT/luYmU7
         7+i5yQ8OTB/AROgXdME8bOsD7iDg/FiR2/uaRhYlyduurnOAOG8okpzlcTvQzQwhjlL9
         iTeV/+aCeNX+oDOcILxnmO5vYWb+xmTrwCih6OPie9xuQI1YuokAAiYiFd8hM/P92hJ1
         jenpvh6onISxAqvaFHvL+DL7Xa2Eyn6zRkSHSczORAzQujXVrGfAbLkK6HrD1OrPHX0p
         gUVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702441; x=1797307241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o5lL8ghDipEIdAoajljVxDrvYKUgbu4zu/S4VrZOCyU=;
        b=mGZ+P8hZAO200TX8wDUIm4uxXkQzOZZTeJTttbKHYFNkvCeFsE/5ruGWGJoloM4nqG
         2mK8qlGm8xvi4R3UhRiTvRFFH4HwBQpuAjLMHmahwPtkVMZued3LbcaeWejjuulyh2Qz
         cvl46ro7T0HpT4Wf8FSsfUmeusoMHk7otFNUPYeUTlPIsB10Um8tsi50gnX4nlI5YCtR
         ZOTL++CSpfycADIHiwbOnLDUiMEyIYZeLsFFIcXJJIeNceUhox4IjGxaE1KCSSBXtcuB
         c54WLbpkoQnKxCRfox6hkHPW9Ba0MkhhXWXr/FYQIiWIdiqmLps3yQvnd4wKYa0w9kv+
         J+hw==
X-Forwarded-Encrypted: i=1; AL+hErFJvxOd7sAURFaIDxQwlTtPVBROJCSI2Tyda48h151t832QRfWUzhz+H616+eb0AVa0GEKTIZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0cafNiLLJcplEIDZBvT+gJhN0j7RwoCLCYFwR89IdCi+yZ2wy
	1pvLiivKiw+AGaNer4IDPZbjBsHG/Bg6Tgt4moU+crQCmTjyarFZLjvv
X-Gm-Gg: AZFdTZdyUg1M4hNqAdeM342wEdjEmyWmEIeRs2B4U1gxycFMd2xiK92z0uoWZpQap00
	eAJ6Adv+oA2tvo0GOdfxwOEl2mwGtsrCOOe1ugEaG8ZXpQUK0V9EJ4qZGftRH5Iq9jjUn/jhVwz
	F0x33A1lIupTTnHXXVUZVUmt9/L9gCiG0aYxFHwlbttp75YXWhaYfmPSu1090vthNfg0jKsvfqV
	gJWkt4TJrJoi+MFS1xIsfXnWCC758GP+NgM01bsbFetAOMi4z8Lp/dkO0hVEpKaVTzSMzorMhDY
	McmY1tAAj/qgvJj9OSPX5FNvOXrSQ4YdmiiYpIgXCD6aq6HTLW5VvqJdRwWQxJ1HD7afKqzML2X
	bgRY/QleYDXjrrFQdZ9V3A/Ld7RczAPR9Y3PSVEoWVf9ht5hN6vV6cdxn58bXqD+h7GBiXgT/AA
	3OATjCFJCBFevoCzo0c6qg0NdQkOK5TBr+D6AjmgLd9ACOSj9gSCg9nusbDgBhPKeIm35bHnLar
	bPgu7VsuITl/0/QvIuIzYxdTLxfac7G/m6HMKrVGh77BQloum9FM8ggCdx7Qo6jAJuFu3Ie6Ovm
	PwmIB/+jeo7eQ0j+bNFbeYVAdoyfnVL1xysx1BOxYjPIbUy5ZY1JK7rFe8tiWJc55zDZOA==
X-Received: by 2002:a17:903:2305:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f1ba139e0amr126462915ad.15.1796702441412;
        Mon, 07 Dec 2026 20:00:41 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm59216925ad.39.2026.12.07.20.00.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 20:00:41 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net 1/2] net: sfp: disable state-machine work before releasing GPIOs
Date: Tue,  8 Dec 2026 12:00:10 +0800
Message-ID: <20261208040011.12500-2-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208040011.12500-1-enderaoelyther@gmail.com>
References: <20261208040011.12500-1-enderaoelyther@gmail.com>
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
struct sfp.

Register a devres action after acquiring the GPIOs and before requesting
the IRQs. This stops work after IRQ teardown while the GPIOs still
belong to the driver. Disable and drain timeout, then poll, before
stopping hwmon work. Use the same helper at shutdown.

Found by AI review. Tested in QEMU with a mock SFP and hooks for delay
and fault injection. Probe unwind no longer triggered KASAN and polling
stopped at shutdown. No kselftests were run.

Fixes: 73970055450e ("sfp: add SFP module support")
Fixes: 139d3a212a1f ("net: sfp: allow modules with slow diagnostics to probe")
Fixes: f3c9a666b285 ("net: sfp: soft status and control support")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Backports before v6.10 need an alternative to disable_delayed_work_sync().

 drivers/net/phy/sfp.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index 85e57a16bb52..2314da90059a 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -3277,14 +3277,20 @@ static struct sfp *sfp_alloc(struct device *dev)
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
@@ -3355,6 +3361,11 @@ static int sfp_probe(struct platform_device *pdev)
 				return PTR_ERR(sfp->gpio[i]);
 		}
 
+	/* Stop work after IRQ teardown, before releasing the GPIOs. */
+	err = devm_add_action_or_reset(sfp->dev, sfp_stop_work, sfp);
+	if (err < 0)
+		return err;
+
 	sfp->state_hw_mask = SFP_F_PRESENT;
 	sfp->state_hw_drive = SFP_F_TX_DISABLE;
 
@@ -3498,8 +3509,7 @@ static void sfp_shutdown(struct platform_device *pdev)
 		devm_free_irq(sfp->dev, sfp->gpio_irq[i], sfp);
 	}
 
-	cancel_delayed_work_sync(&sfp->poll);
-	cancel_delayed_work_sync(&sfp->timeout);
+	sfp_stop_work(sfp);
 }
 
 static struct platform_driver sfp_driver = {
-- 
2.56.1

