Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755889;
	b=iBSr5DGqUY50LjHOyqHM6QK6Becwnwvo3QGIySLtznFLntf6pGyrm01rCrNKgCrO7zOp
	 W12HaCycpzES70xdZMsZcLgy+qTfRSWgpfZ9tRsYvMcs+f3vkokib/9q5XR/AP9dKFukW
	 cUfRhuFQO2j2GQGoxZ9JriwPlncfRqsot5phdbfVFW6zNx4DZ8WAbtGo0+tmBOzq40xd4
	 aIvTdMxL1XJBAmJrsnGEnLWTiLYIIFBDgYQxydzKmX9tAWhwfrpZ77grBXnNaWKQbdCTs
	 e/lIdesPw36S9xvpKlctYLpeRSwNMgIn6+ytA8TzBXjmMPC4zJWs1qBU4xwZdrsP0ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
	b=zTVmbcHoxi9LTtkq92cl1QRtfaGCjt676NqnrKIexbS6GfHqPgxhmveScV2BReld7LYT
	 Scwxacx7iMazlXFlbMXyctzr9wEZlY3JrQ6y7vzFxUj4uxTLWrqhcYjDd8c8vCD2OTHPX
	 dglWAlNxtrxyhMhj4p4d1kDr4/shd1nM0Cs7CNOprFVAunwwj8mryi5A+I6hNpStau5dz
	 XHXrLpBekmDp0fIdNl+DLCJx8Iyz7cLXxwZ/msKbsdKW1m+gyBV/Oho2RW7lwwZ2cDcMP
	 82qQCIYzXv6c8AJV8/g1/2gc90bG/52xwHJX4U33kAh6g1MEXOHqJWadKSJvJ62PHIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=zY1GQA+J;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377F460A381B
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377F460A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=zY1GQA+J
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f721f49a7eso797815ad.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755888; x=1798360688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
        b=zY1GQA+JuDSygMDw8aw5qhoIGZoKAXwrge3Cc0fYBqFHRO+A/1KWOEwH8kVnE64bdS
         zaDEVtPLTuIGG8l/WT03+Z+nHgnWtNRJ5E2meAkHJd6DM7I0vEp2mtlg63u5hLG6tX5D
         rWWbVZ5AwoudJfVtXMKCSkb95Qk5WTHZIq84hUufIVmBe/6Plkrt7IPp8R/vCFWX1Pfr
         xQwqdrEWtsGYJ9vccPihyX6I/JcCN7v3G5j0RKgaaPNR/OlS6rHgYpVA3pX+B935WPmf
         2Aj1Q0yBPcEwIZoqmcQdJrdfyg5pov/pzox5DQc47u9UsBrx0LKoX9/hFNE/qGcjGVgu
         N42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755888; x=1798360688;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
        b=zkfoGM5U7hywojDoqvfPkDDdgE7uKvveSGZcoVkwfJ/R/VWQ1ZwXm8nObkdLzAi4PT
         dPijYpfj0NQF5OVyHvE3Tl9ZPvXdPPh6Nhw4uiaWBHuVFRPOeSaGZCafkaBzFQHuDg5J
         I22dYE6Mtuf9xScXbqyrYeU8CBsH09peBXk8BHOflqR5il4x6BfEcMpxTowSOz23L08F
         LVti0btWznWLS86J8iJwEJuZtXys+feQKAoKxqz8xtwsdVo769vHU1MHFLOtWHPPbR/P
         eVN1YoVTSNHg2np4zjxyH4fsx5Z1j3MZJVjQoPy8jY0dW+DiSZCv1tbNQOQEE/97ueVb
         fdpg==
X-Forwarded-Encrypted: i=1; AL+hErE0UQ5NlbvG8py2Pfup7ogsvv5HSm5X1+25nn0HC9uBg8tvFzS1IyWH7/+E4c++E1w6A/p5Nsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/DV6T/8MyppPcPF0GJgnyFxURhMaWrtpXkwyHpuh7DLB/BXs2
	5Q1C7Oj1HeLoqe7zr4qVvAlfZjXYbAxjQA8qBAajurpLuukX0eviOvwepnnExInF974=
X-Gm-Gg: AZFdTZdmuAaRKbX1OverlyQt5imYuFqrI8OtRGYyhR3ISusxHIz8d6S8SNKUE5ifa/F
	PzNMcyvZSMLQ1CEkcZ84X62GhNwzLNkVcC0ustpkaO6O05b6DFh+ONYevWpgd/MrhvyGE3Cd2SS
	yAoNAJwb64AGvIg+yLbVzpnzQazW2j/weEr2bsFixs1ccGXEii7IyC6ZKvcDF3CVKLqlnY7vvjk
	4wmCzkbJhH6H7vVTKTuLl01ihnDXEYngW1RqNIQKgm24SrVsGnkKXMitueBFGLeQm9yhgPyHLfM
	L3IQfJ2IdOdCbB29nkIElMBC7KagwAt1JzqnklTmmH/ZRXhc4uWMA5m+Tsn1wyD2ydyPfTTbWg6
	aUgLLr1TaMRkBAxBrkVC37lDTQ3SMDF3kO2xJHD8I+u/HwotpXbZGbw5Nr0CQHH3WRDqvGMP1yw
	vtNEwXFJDAvkkXKW5LOezwfNguWHF4SMnFECFgc07cRe87aRDttgbnXOVixChQ21zwP2wMz3IJF
	cmvg6Ejx7dvXlCQkDPLOPwxwdM2K1aCYQ3DAZPpJBEwUJWlj3ccGdtgoERR+HTL68V54u/QzV/H
	KQB/ulIxwcm5uxqD5b1oEgjhIhzKOamc/ArpZNbdJsFrYAPe+w74TF3K9vb47JRuuT53PtBzvlM
	595SHfHupQKbjSKy6xkDXkGUhifu6dEzagWA=
X-Received: by 2002:a17:902:ec82:b0:2f7:2388:2d25 with SMTP id d9443c01a7336-2f723882eaemr3318095ad.48.1797755888500;
        Sun, 20 Dec 2026 00:38:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:07 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 08/11] net: ftgmac100: Remove obsolete ndo_poll_controller
Date: Sun, 20 Dec 2026 08:37:59 +0000
Message-ID: <20261220083800.1-9-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
2.98.0.rc2.307.g244b56dba8-goog

