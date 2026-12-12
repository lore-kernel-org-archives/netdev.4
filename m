Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099182;
	b=rToV1f20QOmEwpfRgjVBWOjrKnCmXzob8D/bpCQuswHAPnWEZSGjPI+n3CwSpYLKE1ys
	 UrynfC8fL4uut4mE6oT3IofLzJw8oKnlB0fbKcvEGbGmNuOmrF+GOCJ0ynYhC/sQC/Qz9
	 8PIWcoQQz1KxK+ptSKq2XmQ3QhglWgMkIkR9lg/JrIDMzrtv86dnX+LK8SAjdmr1H6V/M
	 9QgodH09BmIUhZ/TQ6eLrokj0TfgOiVSg5GrOYQMXQQMsc5PHmCiSIUc9P/sMb6DONiWy
	 vzxRKGV6MYlOhJORxtwlUtsPhEocSXNV5qF8eSNzDmNJ+QOh4CyPPR7F8h/01glpK5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ncxAqTSbGni9085EIbytMEJ4d+BgBlxrPBZlsDOAlrQ=;
	b=PxjUdWUKsIXlzZgvmGRtiyb7J7X6wy19aQwMw+GBOA/Lf8ZsPk4CkbCYrcUTeYREz59y
	 PJKLUbPeZZykJcS310PJgpTDlGDf7Hut2tpkZCg/qMDbqFn+ZyKNhiTB3272BeMqirwh7
	 nV2F13ffqblx2mSsXTXmwigciqxjI46Nwv0DM/hLPKsnkLExeZnObtesSsDd9wwWLddCn
	 19XRrrKlHkwEykfIxpogO90q2kDjB4BUG1F+GciPyXejibYUDE3LZC/k6yD0gFqUHX0wO
	 kEE6Fb4AffVWW5OSrUmFU8Zl22v9Ub0Oh6Kzq1ApUurHhnp1bbL7ph01X6bkQlO5SyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tobZPEkY;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFD1606A329
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BFD1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tobZPEkY
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso1455773f8f.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 10:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099181; x=1797703981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncxAqTSbGni9085EIbytMEJ4d+BgBlxrPBZlsDOAlrQ=;
        b=tobZPEkYUjjTjISg75okPOKD+XxtdNrSiLmPXB7dWpgMscZu6pPAGUHZwr8r0uyAdO
         7PIPuWJRpP4M3ZwccZIT5EW0dn/mbjJiJ5qugtO3ZvC7KN1svn5NR9CByHhK7edcETL6
         KXztLY3riU3zDLxcCCfNMKnFOHH5pURcqmEUEDUe+AzH1mPuzYiv33J4L3nz1SCYYLqi
         RlOJ4mdLPK2NQNdTXqDsjggyrb+/0Jc76Rge4v8vEAlSG7kS77bgefEuGCHJ65tHsyaD
         jntKy+PS+cnIc6BLtGO1u5ps79U8iVjGDEn0C9EOYbleqHYZZVumN8eFCxa/G6cK4JV4
         Pe/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099181; x=1797703981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncxAqTSbGni9085EIbytMEJ4d+BgBlxrPBZlsDOAlrQ=;
        b=UNvcuBOCfQhBzk7Omu5bmnes9bGa9w5kaSdvnDQkRwaK8lt2hhvGs7+lFafNFyvVV8
         U+KcwskPYaKSus9IqxGDShUtVpIgrUNeXiCH2wWqCIQPA9LBM6TP7ls7qkSPexajv5oW
         t1LPO5i3MNxLO7IClPomGpRWefwqOnvJfAbCXz3lqb6xiR88g8cH0lSa4kzBfh8ZYh++
         HRxXryoFGQcTlcT3i28f9aOGB5wH0E1+/RcaZt+ZgbV0VK8irOVrlYU1Fv+Px3m//4aT
         hOWbRIXXq8PGn6J/czQxz4kzYXdnzMfU98emTFmeRRQ1RoWdRg7vXxNFWWo3PbUJDsMb
         1f4w==
X-Forwarded-Encrypted: i=1; AL+hErGVL0iBEMyuodDnuCXzn+nheyiThU6VRt/t0Hvekp+Ae/BJ3ofGSOV7vW3Q2gSew+7zsnNrWno=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKxoQQ/2o24BRLbtVI9RZbaR+/LhbA1IpNEVNCxBivGFYklyZl
	WIz/KTQy30wHPT4HcVv3DyQ0JAXwbhbtOh0+5rrO8REy+o0cm1a12urS
X-Gm-Gg: AZFdTZdH2ux3BpGi0DgPJo84Mo1CZmYm5wFCv3FVPPDxqJuSk8eOUbBrSvo/tw/Ulqs
	JF5vQBGr13JrhmVvP8N+KCWg6mqMOd85mSf+8TlrYqag/YMded1cPXiPq4HPrqpXF18gANRVPdZ
	q2dAfaiXVfe0yJ/j2M+EaH+aXfv92e4X9ZL5byRvAm9S+qIhaGf0cuE4CMlYUdDWTFGrOFzS5P9
	lCcsoyBT5RBrwC7Ltuyb8ubJYdQXKaBiqroT7zdJjXF6eFQPvmQYbyTgBRgJcZXyr3tataCMGkD
	F0fEYRdv8WE0bj8lDKJRSHSXZLYl9JxfZbyHpujHAaiiHkJlH4cnZLwN1J+xeNn+xSIeQ30ypfe
	nhzduGfQyo2lscxjLnaXPvEmF9TGOWEo+lu3LUz859vPCEGyhW43tOJnmKP8rvZNGiHlV4xv/Iy
	TWStby3uk/4TsdQkbL3CBCxzmz/S+X3Ab3OLkWb6g6XsadsYWzU+L3D4s6RmOR33V+DXUfXlj00
	64cvsqEcIZY5PAphiRxfXypf0vqj8H41I4U9FVR0zpr9pXkn82wMmPBKf+mQZgoLOS0Gspytvsi
	MFwHrEWH53Am11y0aCeRl0Zt7Xi1cfo15Fx58+rwY/NFW742QfFLJRqwhu3npzaQHg4gvD1Ubo2
	ogOY+8xT7PW4AF4Na++aO2fnyEggL96dekg==
X-Received: by 2002:a05:6000:2c0a:b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4e558ccabefmr2351768f8f.33.1797099180822;
        Sat, 12 Dec 2026 10:13:00 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e341e7a178sm13921394f8f.22.2026.12.12.10.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:13:00 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net 2/2] net: phylink: honor the disable state during link replay
Date: Sat, 12 Dec 2026 19:12:39 +0100
Message-ID: <20261212181250.1371335-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261212181250.1371335-1-ansuelsmth@gmail.com>
References: <20261212181250.1371335-1-ansuelsmth@gmail.com>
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

When another disable bit remains set, phylink_replay_link_end() can
leave force_major_config pending without scheduling resolve. Work
already queued can consume the flag while resolution is disabled, or
the flag can survive MAC WoL resume and trigger a second configuration.

Use the same disable-state check for link resolution and forced
configuration. Keep replay pending while the SFP link is disabled so
the resolve queued by SFP link-up can apply it.

Clear pending replay on MAC WoL suspend and skip new requests while
suspended, since resume already reconfigures the MAC and PCS.

Fixes: 96969b132bf1 ("net: phylink: introduce helpers for replaying link callbacks")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index de47facca843..27afaeafc61b 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1624,6 +1624,7 @@ static void phylink_resolve(struct work_struct *w)
 	bool retrigger = false;
 	struct phy_device *phy;
 	bool cur_link_state;
+	bool disabled;
 
 	mutex_lock(&pl->phydev_mutex);
 	phy = pl->phydev;
@@ -1632,7 +1633,8 @@ static void phylink_resolve(struct work_struct *w)
 	mutex_lock(&pl->state_mutex);
 	cur_link_state = phylink_link_is_up(pl);
 
-	if (pl->phylink_disable_state) {
+	disabled = pl->phylink_disable_state;
+	if (disabled) {
 		pl->link_failed = false;
 		link_state = pl->link_config;
 		link_state.link = false;
@@ -1701,7 +1703,7 @@ static void phylink_resolve(struct work_struct *w)
 		phylink_apply_manual_flow(pl, &link_state);
 
 	if ((mac_config && link_state.interface != pl->link_config.interface) ||
-	    pl->force_major_config) {
+	    (!disabled && pl->force_major_config)) {
 		/* The interface has changed or a forced major configuration
 		 * was requested, so force the link down and then reconfigure.
 		 */
@@ -2829,6 +2831,9 @@ void phylink_suspend(struct phylink *pl, bool mac_wol)
 		/* Stop the resolver bringing the link up */
 		__set_bit(PHYLINK_DISABLE_MAC_WOL, &pl->phylink_disable_state);
 
+		/* Resume reapplies the MAC and PCS configuration. */
+		pl->force_major_config = false;
+
 		pl->suspend_link_up = phylink_link_is_up(pl);
 		if (pl->suspend_link_up) {
 			/* Disable the carrier, to prevent transmit timeouts,
@@ -4629,6 +4634,8 @@ EXPORT_SYMBOL_GPL(phylink_replay_link_begin);
  * Both the own driver's mac_config() and mac_link_up() methods, as well as the
  * pcs_config() and pcs_link_up() method of the split PCS (if any), are called.
  *
+ * Replay is deferred while the SFP link is disabled.
+ *
  * This is similar to phylink_start(), except it does not alter the state of
  * the phylib PHY.
  *
@@ -4644,8 +4651,13 @@ void phylink_replay_link_end(struct phylink *pl)
 		 "phylink_replay_link_end() called without a prior phylink_replay_link_begin()\n"))
 		return;
 
-	pl->force_major_config = true;
+	mutex_lock(&pl->state_mutex);
+	if (!test_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state) &&
+	    !test_bit(PHYLINK_DISABLE_MAC_WOL, &pl->phylink_disable_state))
+		pl->force_major_config = true;
+
 	phylink_enable_and_run_resolve(pl, PHYLINK_DISABLE_REPLAY);
+	mutex_unlock(&pl->state_mutex);
 	flush_work(&pl->resolve);
 }
 EXPORT_SYMBOL_GPL(phylink_replay_link_end);
-- 
2.55.0

