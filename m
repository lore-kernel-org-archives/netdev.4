Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907084;
	b=Wn9LwD3cL4XBHkDNleFUiBzQxq17xHlmuio0hOs02Dau0cBgXbYsJqTF4nVwXniQ4CdI
	 XOrmerb1mLcf+vcttNC2nznAbA8ZJbrBT4Jy0/RARdNP3NZxikE7yu/tVdEhF8h64CtHd
	 7LoX4NEk6ZcZ67hcR1RD/AduLFomyUsgMQgzxhK3gh9BMsPzluN98ZbPmfPdvHW5EJ9LF
	 yk8wTgfGcxREnAhEyvInpg4SVOuXztg9NPJ7CKOPCCgzNWWqlDyWvfmyT5kIqaMtVIaPG
	 D6j9dC8J09tBnbYkGqFBI5DcXXVx6wFlTLV5OFqqgsdqQGXivhydxk1qAHnyae/WntQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WKbflB6IzZawsTEIazsMH+Pyd+tgrBI1Y1os9CFaaTk=;
	b=cvHr+ithts/lXWXRLe1Sg+sd/1soGrRf9ngKtZZSl6VP1nGW92262U0vwaAPpWEB9Okt
	 tgZ8a+NMaLMkZ09OVCiZURSF0a80jsNYIQixQZUYK6Q8WCVEEgM6aCxxmEz0IDrlCIipS
	 JMwZ74y1NxQCWE+cDd8GRt7o5aeIwdjhsvGWM/n93hGY32rMeZRzwRpNfXCD4qMsFyvfm
	 ET68KhUqAJzx/f9gDRtx8t/7KZ8JLBmNqTXJWh6A+EBi3EXGKbvU+ik+NZ0DBTlfiHKCL
	 SgBkfr4MH9nelg5HC83MnYUWV0l6I82rBYS8NMWIHj36l08GM3hSS2+AOyPZXKwRYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYgoNgST;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FBA606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65FBA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYgoNgST
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso5693265e9.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907083; x=1797511883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WKbflB6IzZawsTEIazsMH+Pyd+tgrBI1Y1os9CFaaTk=;
        b=cYgoNgSTrqDT9q1OrMyvkIJbLO8ntkNe/uPf9e832oOKY33yNZXoBE+jKalnuO0RKV
         HBpYjk4obcE/UqcnXFtz6dMsPofiBAmvH32z7XQ3g+NVz6JHYg1d1Doh7BZN8qgb/q1Q
         OgFeZ0n6cwWnlDJnG4nHKs/xyPPjQORkz9v06O6BKPH5I/uszGlv/Z3x144kZywhhNvY
         +V1Fp1vh9eNtjFvDB7j4azRJTpQ+czWPJ25xW06oaif85VtV+pv4NjkJpWkZKasg74YI
         r0mR9z/IKvSwepLejuSivX0MQHkLKQlHsGYgOPs6owwTKykojdRES9UcKvPF8rmIOV7l
         p9EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907083; x=1797511883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WKbflB6IzZawsTEIazsMH+Pyd+tgrBI1Y1os9CFaaTk=;
        b=GkYxq5CglJIoPKGQwFzUEgqLnIOj08HMPoNtF3A9JfxPX8mhft9aIjCEaYG8rUHx5r
         LQnwigB/Ld9lAZjDFzfw+EQep0pMrGKnKHamA+K4uvvdItPZSqOAZvNVBVHA/Tk98AVo
         H+2vg1NsBn3hFngWV38jR7scNgVYFLokVhISX0TWw1PTgbCVNKa3t2kOc77XYLXvGpW6
         MSMaaY4maoIIXjFgOrL+fUBNNhz4eJmes4af4MkyRzlnEDFds3QoEdkk1fFA4OeQd17B
         UHtPPftk0Zkqjq/ICch0Tuiju89g2qZbaL98lyzLVV4WW7p3xyFRzJUUgIdyjVaXbtPH
         N7+w==
X-Forwarded-Encrypted: i=1; AL+hErFAcnhI77sRyQYWMvsKrZ7EkHpb/vv/M8amhfwofPNkQ9CAZJjjjm7W+r2WJxhOan27bi+2Pek=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OSwgNt0sAlj5ouXftn3pserXGm2tKXRgTBhgs/54o+7F6b6FR
	NK8JbBZfKp2pgdc4RSCWlbIJaA3zuHOINaMaW4qzpvO5YeMMOpufRnuz
X-Gm-Gg: AZFdTZfOv+ifNR6kX6l2OHUQvh0cwIC0CbvadvVVm7PSHeuRapRN+bzy5GviUlXIr1w
	s28vP/5+wYfbi7kqVXnl3Z/6Q7U0ro83kVlqUouzt70We+2/NjSJU+643GciTVAGySux/r5SvhP
	W4kjk2B7jTxntbPZ0DiJ6g86bwdujEjCFXbyjlS/gIerRMwDNuLB5LKV9oomD9WvLr2hVvHaTLI
	ZGTh2kbCw5/6xQXao/s/xvJl0C9bz9WsaU4Wq70KjhwqTpctrru2Eq5LgHVRvaZxYiEBlz6Ag6A
	kL4CkYIfuSBbGWBjiBHr/7AK7bUCVLh4vEZVuiAGx8g6QHhdc6qP2N5LL//fYxktJO1nrfP1hWa
	Q6Q3SndGO+HWOI/CQ4Mg6f1WXl0RCzyzLdzwLeLNsfCbXPGTWCQT6Ptka69VsOrWsZscoG10v7Q
	eq/Jpytd3w3G7VM5IlB8mJkljXaF2dwgR5qXJZ5x/bRLT/BdCfuvGLRC5hewQou0wLjxAhbjxGL
	eqaFF+3kUXrHBSBSIjsBvzYFOxyrgad/QkpHwyNBWcit1Zz+0dHmx0zCyYOx6l4stvSGueDYG6l
	K1yQKPTE5jBTsW4bC9FeafY+AUcSsdRUzxrVcJBxhrVpRy06uDNBHtrgy9013tKfEp23A/Cw94f
	9nl+PuXDItzMceurbJrTMKKcUXFTjZLYS7Q==
X-Received: by 2002:a05:600c:138d:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bc0ed34bf1mr111295335e9.14.1796907082798;
        Thu, 10 Dec 2026 04:51:22 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm12881883f8f.45.2026.12.10.04.51.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:51:22 -0800 (PST)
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
Subject: [PATCH net v2] net: phylink: prevent PCS polling from restarting during stop
Date: Thu, 10 Dec 2026 13:51:10 +0100
Message-ID: <20261210125113.1109878-1-ansuelsmth@gmail.com>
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

Link replay can leave force_major_config set when another disable bit
prevents resolve from being queued.

If phylink_stop() runs before resolve consumes the force_major_config
flag, a resolve pass during stop can re-arm link_poll for a polling PCS
after the timer has been deleted. The timer can then outlive the phylink
instance.

Clear the pending force flag under state_mutex to synchronize with any
major configuration already in progress. Delete link_poll after
disabling resolve so the worker cannot re-arm it after deletion and
flush resolve again to complete any work queued by a timer callback racing
with resolve disablement.

Fixes: 96969b132bf1 ("net: phylink: introduce helpers for replaying link callbacks")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
Changes v2:
- Add second flush to address race condition with concurrent
  phylink_pcs_disable() or a subsequent phylink_start()

 drivers/net/phy/phylink.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 6f5af388210d..6b6c521f7b35 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2723,13 +2723,19 @@ void phylink_stop(struct phylink *pl)
 		sfp_upstream_stop(pl->sfp_bus);
 	if (pl->phydev)
 		phy_stop(pl->phydev);
-	timer_delete_sync(&pl->link_poll);
 	if (pl->link_irq) {
 		free_irq(pl->link_irq, pl);
 		pl->link_irq = 0;
 	}
 
+	/* Synchronize with any major config already in progress */
+	mutex_lock(&pl->state_mutex);
+	pl->force_major_config = false;
+	mutex_unlock(&pl->state_mutex);
+
 	phylink_run_resolve_and_disable(pl, PHYLINK_DISABLE_STOPPED);
+	timer_delete_sync(&pl->link_poll);
+	flush_work(&pl->resolve);
 
 	pl->pcs_state = PCS_STATE_DOWN;
 
-- 
2.55.0

