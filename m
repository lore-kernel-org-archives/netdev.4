Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312295;
	b=Rv8zPydfNF9dClxUv6xk92imrWmIPBybRGHKrQ2NNY7oYzqcMv+Sv8ykpQVswYFutD8a
	 olrwwK5PZrGccANcUp+jvjeQaaxc7kEJR1KdR2LmQLGM0Dit9VLtE+VeMgnJ2AUCzbTyI
	 w6zp4gGhuyYmrST4nJSuGUyjJZId2/Mbep1vBR7hrQeZbBF9+giwVw2x7bLX+zhSOJFA1
	 yEucz16Fk+HgMSpCNkUnXxLGCgZcr0bQBJbzUlHZ5K3kLOGVQ4F0pPE56u59Y4H1u18/V
	 C9NoBg/8ISp9Vg8BwfzhG4Ryi69WtgqA5jDEx2zolwE5NT/2ylqQkya21GuhCFfjT4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mxp7oOxg0WfrIGKIMp8PKfDMdy4EKyLk5gziocOsmUo=;
	b=OZcyUsQKYuW6kKQQYBIxg7yq2J7jWgz3fxo8f6x8eKtOSaJR6u55jfC+kC0YNxRPJ+Iy
	 HyfOfQlEA58IsyfxNhjDO2w22pPcKqs3XSWJISLNVPhxApji55ncGQyPc2N3pwIf36t8r
	 5HQH5DL2F3awFEbi/pj43htOQnS1qYTPlmBK8undBGCFfQKaRIXx5+cgtk6HQ258tc4JM
	 QQ2ItIhH/flk+I3jDX0yo1Z2deXyqTJcdF4qfBVpzm2gliYfUComLLOGgmPPl84Qw3kyS
	 VQJr/2cgN4NA27YnuCDIw8G1jy9RR1WEBsX07y8dZOIp42pVp+JSD+o7YmDad2HDtGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUTktrxi;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A405606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A405606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUTktrxi
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so520233f8f.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 11:11:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312293; x=1798917093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mxp7oOxg0WfrIGKIMp8PKfDMdy4EKyLk5gziocOsmUo=;
        b=AUTktrxitS9KyUJrdWM768XYyNFz3UWexTuQLTOR04RZlV3HG49OvZSxFI4cas/Z9w
         G5CaywQjCHYX7uGcpEjEs4hfD/oigM6idc2PKeGV3OLECEmOQsNMb85xxk9eIwmVDI75
         BWNVOCXN+bsjQXG6U5DPkhc/i2XF9W2oiCcOR30gPd7l7wkNNgNjSA5xvOTu46LAmrkd
         VJoxdkYcR6v/TlPFtDg16Rpf4N4iAQOSYfWlJFMe3w4Xo23ezHsZ9LL+TiT46h5DQ/nr
         WBF44pJAxBgGgsA5eIAjhv7ASW7uJu87cB0IgoDD00a7oqlDrtjDP/Fy9IwMSX4orVOo
         F2eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312293; x=1798917093;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mxp7oOxg0WfrIGKIMp8PKfDMdy4EKyLk5gziocOsmUo=;
        b=VY276NUHVALNAQcJ0l5mUJWCQkhM3m3D7kM3WoiRgr4XjgTapGhuSmjNFBZrKGurQm
         eJUCUeTTRm2bI2sWU5aTwGUzAGKZmO9OBV2LlAgSy6kMNH8V58Gflb06eKQxbjGGX0fk
         p1K74zQcFqagayIGhZrwPfD1qmzumSeMxrgkfh6TrjDQ5U/KZuYdwkpcWozuXdienR1C
         JN6dz0SENaHBHgRub/g5UI4r+ZNS7OorSq1GlyFlNMdaeSGxCB9uPNS/4wkEpYFPmT0c
         arssyQ1i1uxb17rgy8BAC+55orMlrstiS41WwTMukAC4HAE3T8TJ+WXlDAHTK4e7v2JV
         sziA==
X-Gm-Message-State: AB4q+uFoGmH8HsSXCgBQRoyatC1cMTD11fcgD6xjNWeurn3XN7qyzaie
	msUfaAzI+Jy1lsiMy+ZkoVkaiT5kNptiL8LHe0bMIXmVJdUZaV4xC83/
X-Gm-Gg: AZFdTZc9CZb19vAHS8wJyMn+kd0APy6eYUdLQkXEb/nU7qtgBKPhEWEQnqwHeLGqcmo
	jOes2nFJkAIYYGFpJn5mD73nS9yi0dtEXt06NavZht4Uecn0rU00WGOEy5XfV2NIAU5rdUdEwnz
	uExh1iUiR5vfhhGP1BY2YqyxDs3/onoJLnRR+XeWMVROCfx0MoLFJL84/9MtK1NhjFPVQ9fLqcV
	LD07KKcsSFo+Kd5HlO6qs8h7mbUqnYDZqmtUq53LQMvyz4D2rGi8tkI4K5k7ievUoe4vrpd46WY
	EbPQHoK9gRODh/ZqUXS/qY0Fib9PNZpKgYcVy0mZ0WHoWxdmmwpg5wNf6uHP+795vMGgehcAavn
	xI5kgZkkYwhfyC0rzEETWRll/bHBkcFoniRsR73YGhYfL5H/jY953saCsrV7AlTiYvZPwHPFlz7
	4s6lfrlVkDo+9f0opI7NOash0FPl9MdC2eOlGRrLtNdVDd8Jgq18WFxh3g6bb4zie/dp3UJPFHi
	qJAN+NFHXKWO5/yoiQ9Eh8hg51aZF7zmqa0FWYpTlUTzcWgAy2T22iaIeeIXTafUydBHqvow35C
	Ki4Q63t5s3IYVVc33qk35XTQfuLx+jfD3NCf8fY7dXoDMah6
X-Received: by 2002:a5d:59c2:0:b0:4ba:a47a:f21d with SMTP id ffacd0b85a97d-4effb797346mr24758963f8f.1.1798312293395;
        Sat, 26 Dec 2026 11:11:33 -0800 (PST)
Received: from pop-os.. ([89.28.56.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm46998061f8f.12.2026.12.26.11.11.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:11:32 -0800 (PST)
From: Albu Victor-Marian <albu.victor.m@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>,
	Albu Victor-Marian <albu.victor.m@gmail.com>
Subject: [PATCH net-next] net: natsemi: handle closing a suspended device in netdev_close()
Date: Sat, 26 Dec 2026 21:10:08 +0200
Message-ID: <20261226191008.298169-1-albu.victor.m@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Closing a suspended/detached device (!netif_device_present(dev)) in
netdev_close() calls napi_disable() a second time (deadlock) and
touches MMIO registers after natsemi_suspend() already stopped the
device.

Return early after freeing the IRQ/ring and stopping the carrier and
queue. Keep np->hands_off set until natsemi_resume() clears it when
!netif_running(dev), so callbacks like set_rx_mode() stay off the
suspended hardware.

Drop the FIXME: natsemi_suspend() already applies the same WOLCmd and
ClkRun settings, so there is no need to wake the NIC on close.

Signed-off-by: Albu Victor-Marian <albu.victor.m@gmail.com>
---
Notes:
- Compile-tested on x86_64 with W=1 (default config and with SUSPEND
  and HIBERNATION disabled); checkpatch.pl --strict is clean.
  Not runtime-tested due to lack of DP8381x hardware.
 drivers/net/ethernet/natsemi/natsemi.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/natsemi/natsemi.c b/drivers/net/ethernet/natsemi/natsemi.c
index 35a63b78880be..816cf3b69cc78 100644
--- a/drivers/net/ethernet/natsemi/natsemi.c
+++ b/drivers/net/ethernet/natsemi/natsemi.c
@@ -3160,6 +3160,19 @@ static int netdev_close(struct net_device *dev)
 	struct netdev_private *np = netdev_priv(dev);
 	const int irq = np->pci_dev->irq;
 
+	if (!netif_device_present(dev)) {
+		/* Device is detached/suspended; natsemi_suspend() already
+		 * stopped NAPI, timer, interrupts, and Rx/Tx, drained the
+		 * rings, and applied WOL settings. Keep np->hands_off set
+		 * until natsemi_resume() clears it.
+		 */
+		free_irq(irq, dev);
+		netif_carrier_off(dev);
+		netif_stop_queue(dev);
+		free_ring(dev);
+		return 0;
+	}
+
 	if (netif_msg_ifdown(np))
 		printk(KERN_DEBUG
 			"%s: Shutting down ethercard, status was %#04x.\n",
@@ -3172,13 +3185,6 @@ static int netdev_close(struct net_device *dev)
 
 	napi_disable(&np->napi);
 
-	/*
-	 * FIXME: what if someone tries to close a device
-	 * that is suspended?
-	 * Should we reenable the nic to switch to
-	 * the final WOL settings?
-	 */
-
 	timer_delete_sync(&np->timer);
 	disable_irq(irq);
 	spin_lock_irq(&np->lock);
@@ -3346,6 +3352,11 @@ static int __maybe_unused natsemi_resume(struct device *dev_d)
 		enable_irq(irq);
 
 		mod_timer(&np->timer, round_jiffies(jiffies + 1*HZ));
+	} else {
+		/* Device may have been closed while suspended. */
+		spin_lock_irq(&np->lock);
+		np->hands_off = 0;
+		spin_unlock_irq(&np->lock);
 	}
 	netif_device_attach(dev);
 out:
-- 
2.43.0

