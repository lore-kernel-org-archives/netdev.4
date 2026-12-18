Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584224;
	b=prD+xj3hwxAe4srgbpmeT3IMZDQDRaPAwhvzDXHRmAPIsbFz2y+kgrtbDnvT0SNAqhSw
	 HHwzn6TIO6msUhwannOT16JCGtxQMT+xpx4CLi6v6aKpRG2Q0d2okljUo5js0LwuhOP5T
	 VrL4XcT8hInBG8XGr2K+QEgK9a8p1nMNNLA3/wESHCuzIS3C+rJCf9J133uEtKaNRMV9o
	 4di8nkcRMK5f/DuvUUYyXjo5X2SOh4MoU8cZUcuWTtMq5vNQ4WUJc9vYRVYCW37WpjZBl
	 eLRioqPuJaPu7TFe0MB3Su8IxW6DEOV1da0Jpl0mVVUopYUQCydw9h5QRZR67jbeQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LCxc8adwutbuMlpGCIg4Y0S+GvuX5QPQTRzQscOtm7o=;
	b=N73fQkccs4ZnkoIbHxab1yG2A1Ji8XDotFCX6vY1ugane2tpmgdWL7NrVjYkgZdZBKmf
	 CUSdnAsKES+LEwnrsKA+dKl4x4sOEnel1RDYk8qK9Q67QyI8g32ipXZYq/1Ok885bFhrb
	 FX8iY695mfVGiyVjslV9V4zjumj3wwnhJQ8Y6kPJLsngrhNh+J96ODSKcaPheuYvCprew
	 D79WqFDXjB3WWC5Pd6kROiRBE0ysb7FBXSQAd2YyS3IIh5V8v7peMcs3lpVCNGcJbeEDw
	 wJdguMoH4VrLgo9vcUNlCyThgRyf5o3zGWcpoRoInr9XcmnBo5G3BNfbor7wqyKBg2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=PUP4UXsW;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A8560A3808
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A8560A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=PUP4UXsW
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1525052a1so712129a12.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584223; x=1798189023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCxc8adwutbuMlpGCIg4Y0S+GvuX5QPQTRzQscOtm7o=;
        b=PUP4UXsWUcvBMl0cr+oU8K3xfbpyShklXuloXFU9XN/wrcwg9PRl46w1U68zRFUQwy
         yC/FSOb7xkMyeGqXv67m2UZPRIP8oQhyzOMykdRltBujZwb/ECEEl3c6GWxJKxolJoSq
         jTWAYINSA8mJ0ppZs9TWC9aL7KjYh2/jF4i0Ugr4cAcFrd7eAJhFgBgcgUxlXPJmKyj3
         dyk31OE6xUKz2daxwak8XnZjhDqKZ8VGHuADFfDEw6mJTaCa2DSh072EPWAL0Ymyuksk
         2JqTOigwE9/CNve6u2lz+zk5yOJ5P2/HE8roaewO+oJTNnU+jOB+RgS/FPXU0stISQAc
         C6sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584223; x=1798189023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LCxc8adwutbuMlpGCIg4Y0S+GvuX5QPQTRzQscOtm7o=;
        b=sFcawDOgRvXHjjcpvIhPPF8jHi35YbPHdKg0PZY7i53pVDIx9/agGpqUd9Zx05/+IU
         BHQmDhzztFK9nwx+C0DsZ9nSccqifnKHtPsAhS/XLVNga/a2SnUC8daEXirNGi2jkfvE
         e+W4/iCYCcgweGxdsc/sEl5jpbkdpu9oSg4tzZSl1GQuKDSMaBtIOsTszsY1hTMOk+sY
         psLmPRdA1d/0cR2YhPOPdwAuQtRwLH8S+jsno6wViOQC9CcRf7dY78K0MjKeGtqxx9j6
         MLQ3Mtfs5xoyZl/5+g7LVDIbP2Pueml3lHrg9YsOUT2qIELURqH0CbZjYivQQ9+AVnJ5
         XPww==
X-Gm-Message-State: AB4q+uEbj3GJ4t/BVrEUCfx7DtNeUjIXruHQOcgVcApyMZSp7oEqLq4m
	ICYc4Y+W7ShHkwVlW2PqDCMw4k7GLn10pNugKLHkYbIH+FEsZKFD4zIdeTyUr3qyM3c=
X-Gm-Gg: AZFdTZeRl5dr/gbEc95ABq1xQapXxqxMeazxHpbEM/WWIjWqX4MQX/w3GS+JjEn+iK9
	en1PeZWFytqxftNwr+mrCHGMiSN3t8BcmuWaq/8afFcB2qFGv4L6Syix+BJWN2DlefoVP8ihfBW
	mdL0FRDxQDQs6AL8txPppZLfozKxptRd6ZpjJIKHSAC+PaL1owEyNsQ/+2bB977LnbRcW3zOmmE
	f6pmz+mcbTHIDuwssJGa7NPuDIUaFDSiJ9fCHB7pIFp1IINaN+PZLSU8noMYGlU5WyTlVLerQQW
	a+Dthpo1BfOpgxWCwtEKbbOnuO6c2H1dwhrKpgFplyAgeGpAW4j62y01eRA1PgBcLjO6yCHJI+r
	RBMEQogkEA63jSu9K5rEds8GWB3OxjVcEfnuUZjUbtrHw9nNVVd0gDhfep5jLWYhpruG9UtSdUz
	KTXLFVCMX6eqIQBoRcJbkb5I0EfBlJZaqbEuluyQVhEOfv8DeGHH/MyQn3CdwNdX5UNA88TmITt
	XZDeoABf1pKtJoYeP6Ph/SfTqyu/5WTiDLfvNb4DLsxhJE4XMAKsrExJEgRkgaYyFaUjx6uHzgj
	nAEiWTNG7yM3bWSJiyNnJo4N8i98wAfJW3SsNG6xvqUlTTAVPXAFBU3RE+7BNLS3Lw50gFDNqcs
	xinHqDbaGhzFAarn/CvJMsfHRrywBdeK5Jh8aXfHaOFv5KM0gG+eA5wq2
X-Received: by 2002:a05:6a20:4305:b0:424:d3d7:11cc with SMTP id adf61e73a8af0-42b441eb1f9mr1331956637.20.1797584223493;
        Fri, 18 Dec 2026 00:57:03 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:57:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 08/13] net: ftgmac100: Remove obsolete ndo_poll_controller
Date: Fri, 18 Dec 2026 08:56:51 +0000
Message-ID: <20261218085656.3904602-9-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218085656.3904602-1-william@wkennington.com>
References: <20261218085656.3904602-1-william@wkennington.com>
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

netpoll_poll_dev() already drives all registered NAPI instances via
poll_napi() (which serializes against napi_disable() through
NAPI_STATE_NPSVC). Implementing .ndo_poll_controller by calling
ftgmac100_interrupt() directly is obsolete for NAPI drivers and can
invoke the interrupt handler outside normal IRQ serialization while
also ignoring budget == 0 semantics.

Remove ftgmac100_poll_controller() and .ndo_poll_controller, convert
the RX loop in ftgmac100_poll() from do-while to while, and guard
need_mac_restart on budget > 0 so netpoll's budget == 0 calls only
clean TX completions without polling RX or restarting the MAC.

Fixes: 030d9828703e ("ftgmac100: Add netpoll support")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 0801fade5ec29..41b6a5e5e4dc6 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1320,15 +1320,17 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
 		ftgmac100_tx_complete(priv);
 
 	/* Handle RX packets */
-	do {
+	while (work_done < budget) {
 		more = ftgmac100_rx_packet(priv, &work_done);
-	} while (more && work_done < budget);
+		if (!more)
+			break;
+	}
 
 
 	/* The interrupt is telling us to kick the MAC back to life
 	 * after an RX overflow
 	 */
-	if (unlikely(priv->need_mac_restart)) {
+	if (budget && unlikely(priv->need_mac_restart)) {
 		ftgmac100_start_hw(priv);
 		priv->need_mac_restart = false;
 
@@ -1725,17 +1727,6 @@ static int ftgmac100_set_features(struct net_device *netdev,
 	return 0;
 }
 
-#ifdef CONFIG_NET_POLL_CONTROLLER
-static void ftgmac100_poll_controller(struct net_device *netdev)
-{
-	unsigned long flags;
-
-	local_irq_save(flags);
-	ftgmac100_interrupt(netdev->irq, netdev);
-	local_irq_restore(flags);
-}
-#endif
-
 static const struct net_device_ops ftgmac100_netdev_ops = {
 	.ndo_open		= ftgmac100_open,
 	.ndo_stop		= ftgmac100_stop,
@@ -1746,9 +1737,6 @@ static const struct net_device_ops ftgmac100_netdev_ops = {
 	.ndo_tx_timeout		= ftgmac100_tx_timeout,
 	.ndo_set_rx_mode	= ftgmac100_set_rx_mode,
 	.ndo_set_features	= ftgmac100_set_features,
-#ifdef CONFIG_NET_POLL_CONTROLLER
-	.ndo_poll_controller	= ftgmac100_poll_controller,
-#endif
 	.ndo_vlan_rx_add_vid	= ncsi_vlan_rx_add_vid,
 	.ndo_vlan_rx_kill_vid	= ncsi_vlan_rx_kill_vid,
 };
-- 
2.98.0.rc1.299.g237ac43ce3-goog

