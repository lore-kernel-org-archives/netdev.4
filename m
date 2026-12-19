Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663717;
	b=Kzz7jdOPq53SlSq1OAMH6Dtl3kjFLTO8KlnPFOfcdagXnpncqocbMbLHEMc4uzdCWudJ
	 SWSB+/ZioA1tf3koRz8es56psX5YvxiOt9SsASu6oJWirO96l78GaD0zucuzBpCogQW3i
	 TV2p8PJbMzMXPwAayyJOon+Pe0cKELb78+SZOoNOZpRh8plwPjZztne7Iq0qLr1myE0qM
	 09s38fCwzYwIOafDrhikqU3m/YUj18YSzbmMVe8wOtmdHHYU50s1Lv0EImggjhuYk4L9F
	 ccPUMEk71nur2J17GJq3QCP+UlFYafkFeNs4gd0TR5DIUFeIA7yzL1Y1+tM9HmniO+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
	b=yKE7JY1eSNUpCKDLEas7I0u8/Np/0W2Ya4yQbkopfTB59tbEXXusafQIR8Fm7GK8uAGA
	 KpvkIb68ze4rQjk/sPHNmhxDLqUprWUTrAGFoK93ovikIsYBFq3EJir2+aOr2r8RSI+Fj
	 1btMnZb0STik6ndPqUYgQImOxpMMqV7fPhAOQXTPqvQw3Y9UoWCIrjoYiCRJhPNIyOXHe
	 UiZCX5En5Mv8SkEPgfuPl9HMy/wAWi38kw4HS2mp+TgTFqpxvJgZtRRoYQlzOVy0//6Qv
	 zWEwUXG0uPXDqIEBt9rLe90sSVwGoAzxgzVsA7G3uNSPsoBd1qMImMMZfvTQqAUKTqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=E94guGXF;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057DD60A380F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 057DD60A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=E94guGXF
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f533bc59c2so18125935ad.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663716; x=1798268516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
        b=E94guGXF+GVsJOGoPXCr86ScO0fe5scUswKLTQCzqyR36d14lc+I4RyZVWK79Dvljq
         9OXRft+sGl5pjQ3IjLB825F+6NFdkbZTDEVcOeI7eOkHN0+IsJMz/C/E7zv1JNAkPfsf
         E83zaB2nATFt75f2WDW/RuaGMq3GoWETjK45lnmlS54nZd7RNS5skAyoPjD4ULj7ksae
         UR9Ji3uBKht9HqyGTIFuaUqLTPixu2TfDagTI1hPtuw3Y67NheiMizLV7U1k3o9UWN+C
         OiQRLw3PGbgMMrxbmA8r9durn7BSKwDuQOxBedi3Qprfc9Cv8QvVjAqaOF4HL77AIkmf
         KAPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663716; x=1798268516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJn82vtN861SnfTDNWbdzFPG5wVvX0unocdynZbZ8a8=;
        b=TbsdBuX5c/XNpxsAv3oieDQtaSEpmhlRx+r+648959JEuHBWMjqaGtMH91NT+dMmW8
         Jv5SdHqvJB+2qPUy5Id1Qqq6VGIW6sfTZF5BZHB4zleI9iP4AdrxUGXt2Y5FMXTqzAKT
         B6qhlChxZmcxs+pOb8Y3uiTo+ujYnDtt+2MF93+jmaLbvIdYAXYw80Gh1FFHr4eYVFWm
         bMvjEe5sOCwZSAyNy1ugYHYbCg8T1WdkpXGVUJ8RIfxPAaEAq4DGXmCGYou3S7uzaWe0
         /iRw1LaphKAi8PAG3A2dygjj8aHE89ghDWrDpZLZgG/TKnJA4ynie4/oUwTDyP46pDI1
         7WVg==
X-Gm-Message-State: AB4q+uEJrFzKwuEV/+TAZY0ICnAY55IXilwLxq7YHmw2xj83MqDLcj00
	y5CFeSuTsT76BTa4BkrtYb8vPnpiJd0OWh/2dgS9mS3j8wtgnYkm1XZUJ0IrW4ZXP1s=
X-Gm-Gg: AZFdTZdszPx+JJuUoQaOI7OhjSWfkLRk+IraNcMfflafs1ucJkKCdI/EDSIf9boq/D8
	DUxuRiK9aRn0IxNk/lLhLRK63gO9i6am0S9ftHRJsrKI03ML1yU/BI93GLtlcU/Lz1aBCkFUwAp
	3PbxxDr3aYsdiXkvojUEzPObAgnHWcP8ECTp6QB6mAEBiLx/Yx9QFewdVxDQo2fGZkZ8OpoaodU
	qJ6h+TkyyfeKU4avbPGmRWLnpm/AYlJ1eZeCzoIwEpudfsviAYyHqghdp11G+sYILTk6JIDRJML
	nvvitHjhh6CIkOgGbvZCJvbBFOMsLhB22SlNgA9rW5mksL6XQJkm0krV/OgE4rwDSxXafvIsVuY
	v7mNpOjixH75vGW1tvhZ/hUCdVQ5mvLoAJ7itP1F9rE4LLL0GoBesqD+3fb0aPxqn87eEHY9AoS
	CqaPqxdOTfDl7qsDhBNlH1i+JJRLNcOQs4deSyiL7hiQtq55/28zqQgGBXQ9SsvPaLYHL96xVnj
	8hj34xfWPtOw23HEwu4bVCU3Xq0VnEdNaay3uhWBDk+jiFwz93JRjhUz/IbLGL2KEIuAgcecOOd
	jT5KeJsNzCr+g9LuBZB5JoJ36wz5Lk4mQ9Jsry310sxfMrlEO8MiIw+qli/cq62kqvqB4A1Aozr
	0TPrdIXxBdKUTzo/d3DVKjS45Z2TZPW3nC1rL
X-Received: by 2002:a17:903:13cf:b0:2f5:63ca:fd98 with SMTP id d9443c01a7336-2f58cfdad9bmr6264455ad.65.1797663716456;
        Fri, 18 Dec 2026 23:01:56 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:56 -0800 (PST)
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
Subject: [PATCH net v2 08/13] net: ftgmac100: Remove obsolete ndo_poll_controller
Date: Sat, 19 Dec 2026 07:01:42 +0000
Message-ID: <20261219070147.2228631-9-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261219070147.2228631-1-william@wkennington.com>
References: <20261219070147.2228631-1-william@wkennington.com>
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
2.98.0.rc2.307.g244b56dba8-goog

