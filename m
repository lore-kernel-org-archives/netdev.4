Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814616;
	b=wkGGNxrifgKT88GPuCwkqb1+KN94RprR3mjlkd+yo+6Y6vC3i6VpBvZnkxWMG6NHmeyJ
	 V1/ixNB8aL2zFob0f3nWZNTjWJJ11aOfunuxepdeo2HZ3RGDH+hQbli8JY2s4M8CqWzxI
	 Mlk74DytezFuk2bdDMK5t8dN6idXbBXmDGE0tCeYAhFRkdz1xtXss8tS1B0sjX6oPkC86
	 12g3ImByv9Ua9pZQQZ0gk/jkEe/+0/6aM0Al6QPfa109MnuR1vPHa25GUtyDDQModiuVi
	 Tawd7yvA4I7eTT76KM62xyb7a93aj7uaI56DBYv0YLLjg0ZLXgri+YdCoo3QYrYsccQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/yxgqUKnt73YqEPwzu7CN50dMUY2phieT1p5ZcmQOFY=;
	b=gYz4ScEpIzNw1sRCHyg9ftNTY2+9M9MxpTutHjQ2SDorHT3ClvTcjbincL71+SrZM6xZ
	 bWk+goQADGmXbqorUOZVMsB42va8/vUBxG+WmDW8ZkKpH0w0xbpKu2Az7bBFNAbb9SZDQ
	 YWzeXFm512JTQ+KF8OW2VhFo0Y/7ohy3EtmqgA02mdYrqb4BG85Ul4rpkZVfweu8gcoUO
	 3xFX0k/OnDSmTciZIq5uunOWG6A9VaWTYlVlzKhkL02XdFRcjMTzltk+bhgBzZhLyYMON
	 RpbqPEKmnzs760sF9DowxTRltq2s4O/EwTuTRHeNaFK7R43KDBs1eM8olBis8VkFUZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zomp.com;
	spf=pass smtp.mailfrom=zomp.com;
	dkim=pass header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b=OyD4kdO+;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8645606A685
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8645606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zomp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zomp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b=OyD4kdO+
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91f0274f88cso115509576d6.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=zomp.com; s=google; t=1798814615; x=1799419415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/yxgqUKnt73YqEPwzu7CN50dMUY2phieT1p5ZcmQOFY=;
        b=OyD4kdO+knw8vtBezzEC6WJ+nqsxAkFDnGeGZi7xZ41vRwRqmTarv/GinCzvBdaYE/
         ivFGsg8PZnC6ts+6//ibvug8FBIaK+yPAjHrX4kfr8ufHS3fh0CWsHQT0n6JJag0RMsl
         eKdPjidjXcWDnKGjaX9xhawV2NgsvTPa72elMmLPl67Dj9tToDkYgrlBpoyUx0YUhYhh
         lKB85aUSbP+rU/vDRdybYfUz3r7YXFnO3nOUFDzlx9WvSQD2NOZVa4A5QT+e86s/Z/VN
         c63QzPinKxQE0iT7J4rM7ABUabfRnt+aPxMjD+0kYgl/6VB/kl+wbCI1qazHeMnL38rh
         8Jww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798814615; x=1799419415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/yxgqUKnt73YqEPwzu7CN50dMUY2phieT1p5ZcmQOFY=;
        b=sA6+U5cJTNIDilZEaSP6EFAVmJWDFGDQJD9mluUIVihQyoeKoSNxCXHqMd/NxtuiLn
         pPeDVGxgupzIxz7zJvkmH/dQHUiRA/wf9i4jPFscMdPtnTUrrEPLZreBH9yA98RkU+VI
         UXALOtvIBsu6bTYFG2SJm/6zRP6sVuT8/MRZeecfUT79OIata9R4a31MUw4eHR34YpIv
         MCNBY/dyFZlLqNG8tH5/a2XMoO3sJfvSducay6vOrp7lzuPsR4Cyj8jHjri/2IIx9jku
         NjhL94C009SDXTnMwrTyHifmh8AkFvyCDkhS+n5hI9kL05CGajpcYqUTsXkvrlAQiAiO
         E6hA==
X-Gm-Message-State: AB4q+uEhusyFERJjTQGE4ZoNhoRiVoC+zElbeaeCLedPGow/hKWVVUxj
	Nv+58RAEw1oq32y8vZ5voJnL0adJqqMU2btKfC1rHH+Oj1dqc7pZ42Bp7PCy1scG0YuG+SLRO8O
	iQ/6jP8M=
X-Gm-Gg: AZFdTZcBm4AJB6k+LOXkrk/Oz8NSeAWKGymmNLxi+36WiLpbinVyldSh3A2Ce56MTxS
	k28oNNquQtr3JnT+2kHP1Ja6E4jf70gGooEtF7wJjwKU9ZXo0/YFkYBghP38/dF1dYtVoQiMWdt
	7smtd0uL+y+8/mkpfWn+kiYwGBib/Kq3qhQ5e8drjTFAawMn0ng8YkG6fK1SaGW03nyo6FvZvVz
	ZyH0WbrepwQov02pWboIggNvF0NMo3hRaS/xTP+AwhXme4OAVphjVuGWQ2Zf0hWp/YODdsrmqGR
	XHRzDM348HUIR3tQwwSkbnIOSlyD5oHRbd+Ki8J3C9Kf+Buj2HsealvjzfF5cEK7+TERjyng87H
	cASennbxP9jC6yoYlyPgkM+cUYxzOPR03xvMBoSJn9vr7AWu7NiI6s2dDlmNRhBlEH2XhreOUjF
	klYMajXoxODmE8kBvEAEXSqRBEE51f5WG1HBs8btoUIMYl+kMueCcPENLuzbEhLMEuquMDxFBji
	C8mvfTorMUu5iUcGpIF29zQjr2l3dANcegzGqmbzEkegN7D5PKHT9nT3x6FKp0WjwwfGCKutRjN
	UD0msoT/3MHHr7yOs8fyhGb31GPB/b3N0wzS6YPA4NwCYPJ1jEhOqgonoyIDh2OFzcxJf1/5WcX
	kWJIPCZDvuwWiob4pcbvqJl9IItdswFtIJ4f+6/VEdCJNxbI=
X-Received: by 2002:a05:6214:495:b0:926:8e43:1600 with SMTP id 6a1803df08f44-9268e431720mr234901466d6.35.1798814614989;
        Fri, 01 Jan 2027 06:43:34 -0800 (PST)
Received: from zompbox.tail109f3e.ts.net ([70.49.188.60])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm333690546d6.25.2027.01.01.06.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:43:34 -0800 (PST)
From: Victor Irzak <victor.irzak@zomp.com>
To: netdev@vger.kernel.org
Cc: linux@armlinux.org.uk,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Victor Irzak <victor.irzak@zomp.com>
Subject: [RFC PATCH net-next 1/2] net: phylink: factor out the interface change from ksettings_set
Date: Fri,  1 Jan 2027 09:42:58 -0500
Message-ID: <20270101144259.2064618-2-victor.irzak@zomp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101144259.2064618-1-victor.irzak@zomp.com>
References: <20270101144259.2064618-1-victor.irzak@zomp.com>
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

Move the link down, major configuration and link_config update that
phylink_ethtool_ksettings_set() does when the interface changes into
phylink_change_interface(), so that the next patch can use it.

No functional change.

This patch was prepared with the help of an AI coding assistant
(Claude, Anthropic); the submitter reviewed and tested it.

Signed-off-by: Victor Irzak <victor.irzak@zomp.com>
---
 drivers/net/phy/phylink.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 23a7479e37cc..3cb11a23ca4d 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1636,6 +1636,21 @@ void phylink_mac_interrupt(struct phylink *pl)
 }
 EXPORT_SYMBOL_GPL(phylink_mac_interrupt);
 
+/* Called with pl->state_mutex held */
+static void phylink_change_interface(struct phylink *pl,
+				     struct phylink_link_state *config)
+{
+	/* We need to force the link down, then change the interface */
+	if (pl->old_link_state) {
+		phylink_link_down(pl);
+		pl->old_link_state = false;
+	}
+	if (!test_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state))
+		phylink_major_config(pl, false, config);
+	pl->link_config.interface = config->interface;
+	linkmode_copy(pl->link_config.advertising, config->advertising);
+}
+
 static void phylink_resolve(struct work_struct *w)
 {
 	struct phylink *pl = container_of(w, struct phylink, resolve);
@@ -3350,16 +3365,7 @@ int phylink_ethtool_ksettings_set(struct phylink *pl,
 
 	if (pl->link_config.interface != config.interface) {
 		/* The interface changed, e.g. 1000base-X <-> 2500base-X */
-		/* We need to force the link down, then change the interface */
-		if (pl->old_link_state) {
-			phylink_link_down(pl);
-			pl->old_link_state = false;
-		}
-		if (!test_bit(PHYLINK_DISABLE_STOPPED,
-			      &pl->phylink_disable_state))
-			phylink_major_config(pl, false, &config);
-		pl->link_config.interface = config.interface;
-		linkmode_copy(pl->link_config.advertising, config.advertising);
+		phylink_change_interface(pl, &config);
 	} else if (!linkmode_equal(pl->link_config.advertising,
 				   config.advertising)) {
 		linkmode_copy(pl->link_config.advertising, config.advertising);
-- 
2.53.0

