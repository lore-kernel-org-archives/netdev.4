Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025083;
	b=dqDperfgauEl5GMuzFuxOifUbi0kqkaJe7WuUK6H3xLoKMNkqknFEWg1rLSN6+XWLGD0
	 bSfMfqf6JdYlQZDF/TULWA+ef/EIb/05+SLP1TEIqlHL1g3t0UGeF7+mHVpREa+WfAl2h
	 obrl4cKQYOdU3sv6yA17APOXEtGExbodKYNkIwBjJH9vKrcow6w1LWrl9cXw1xJ0eJ2SK
	 4naNzOB2jKtqzy4/i+iN4hBn4VoOmurJD28KKbpGLFNhS1LPTiVH+UVTMnUQd+kftJEdE
	 T/4ja3s4aP3Frn+tCX7PPr7VxSRxD9fgxxVE9H+o4/iLWJHzJmJ4ONml8lhnKNomd2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tsWXysHAMa0fP5u01HaaFTVtCwmh7BFsJkE94WxHpuc=;
	b=Q/bMiPo2kuHO6Tt/TKbFkaKtCnnhria1hvWjRyNNFVI74MfIQyRfL3MWDihXSLBQqiBd
	 Wq1sJtC7q/8dcbBGxmup922xspHJ9NZ3hOEBrwhHL8RoU/klTFkgSge0kHB8Cl49+3edE
	 v2a6gUoGzVd3m1iNRlGveGkbkS5U1T074z6TmvgjJCnKrc4FaLTolMvlZIchHogVzOlJc
	 jbuWdHlVDL1edTjG6tCpxP9NWchEbsCpiYrcWOn1XeG53fCn3/smGjEZY5oG0wDREneLn
	 AUcp0W5yuQF4ezY/n2wXkv1IG/fy6QOLeInI6kM/8CONaOaLTg2RGQJgFkFq7NYafkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWVpDK6H;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD1A606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD1A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWVpDK6H
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso422912a12.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025082; x=1797629882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tsWXysHAMa0fP5u01HaaFTVtCwmh7BFsJkE94WxHpuc=;
        b=dWVpDK6HYoLvTsOnyP/occxXxBL5llMxXrv+DREbuVdMbO5pZ1Z88kt20hbdRbxDh1
         r7Pccn2AG1tX8Lgj/sM/FQVkgKNqVlGlVvMB41pPRcZewpHY09Ba7R14Zv3BUKLGhUN1
         gpjw7KB7GZEvPnw9dcKFQpyAR9f2E2EDF2oUpK4JLYtb3W42o0p8grcTA7OuAbdD7Tib
         Q5QXEYLt0JfnaKpO1k4tfJH0xzFWgbSZMuRArD6QECjrNh6csM2NwDZz+GWGNbTuS8h0
         8GksVCI4hvpU5/naVmlKWqcgi42BhVxi8kdtQtMboHjXlWmZClbOvzncew2wTb55RCoU
         8Sbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025082; x=1797629882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tsWXysHAMa0fP5u01HaaFTVtCwmh7BFsJkE94WxHpuc=;
        b=lpnnvXFYFyv2K8ourDf5TG3ECKbH8Rnu4Xjtgv5P3gdJcRC/pyKbNPSykbs82+anmj
         LXh7vJOHtJq+9NPM4UmSCxuCMhyfGi/fgvIQUlHHFMHS8MbUscYFHdUQHz8/oMa/y2us
         1fr5x9Y8fWOXCexOotfzPu2ep9GFaf15uXY7fNVWFdPYyQ3o6rjEBSPdCq6aXCBje39F
         JUBINIR81kS4ZXBk3V0ta6uYXvxxdFtJjKMN2k4gvFVJFHOmruABz1Wpgr5nuDJI3/Ri
         blAr5MuOuN26nfVCOgNIHvxqt5atuh1gLVOMQN9ZjvcS8kgsv5yUSCVEFrlig/06qe9B
         7SXg==
X-Gm-Message-State: AB4q+uFP44Q5OB0pG8t02g7feVb6T4OhYrXe9433dENS0EFbTAmOQdXG
	FaSPTpW8vC7RySzifE83ZTcAfw33Vj/umFbT0AM5SeWSNXXdPJRXfIibUzOGlA==
X-Gm-Gg: AZFdTZf2XIfKJK7K5k/Xth/xeRinZr4VTyHjhnQeQQA3/aeazPW2SDn9WjMtZsnUlg9
	AMCIleRjCMNR2is2JjPQ93GcKMNsgOrTF4LHcUpGal/omoxbhhPP9/Qgz1D2uTcUplnLm4P4zx5
	rEp7wpojNvco/7StQNSPIJDcagmagbuIcC646IXV6IpSnbCHf0OQ7CTS+jqWQG2CTqAzZmOVfpq
	2o58glZ30lAS2xVxP0QUu/sxon2TKrQSzUyGYGOiaHdNLB/c2CX0rGofAeWksB66FapviiUa2/l
	eVF7Q99r3yXoT1CLmyXqSaLz8aUH/DR4I0wjHMcAU6jLHYQc71iXea71q63Wi4OAmCbuz3hKMPj
	hDRsHlzLmBGl61jWGSszf8oY2qk96pzYijW2M732AaMCsO50vlS0EnCHCCcTPKfQeZSJDgqKnuc
	T4Buxf1ic35HaaiYvDf7M0VDXo9pbfUPBGUaX+MDKCBZNJyaY83qIv9EemrJRcM7n7FMnW6xgda
	3q4BoYG/Zl+St+50308R2hd5uTHwvOLeraJLyN0h0Zc03YZWL9Jy+10IDcJKQxgTYF7FX+beMTF
	4iGD6JiMjB6rklHt0QvZd4+T3w2cSItZcnAQdWFfIISepL+YyCg8cAIGaA==
X-Received: by 2002:a17:90b:4c0b:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b8ba6e2759mr3013655a91.12.1797025081952;
        Fri, 11 Dec 2026 13:38:01 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm5346969a91.16.2026.12.11.13.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:38:01 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v7 6/6] net: dsa: motorcomm: Reject bridge changes that break redirect rules
Date: Sat, 12 Dec 2026 05:37:24 +0800
Message-ID: <20261211213729.1433287-7-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211213729.1433287-1-mmyangfl@gmail.com>
References: <20261211213729.1433287-1-mmyangfl@gmail.com>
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

Bridge join or flag changes rewrite the isolation masks, so a reachable
redirect rule may be blocked by port isolation.

Reject such changes based on bookkeeping counters:
.port_pre_bridge_flags() is atomic.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 74 ++++++++++++++++++++++++++++++++
 drivers/net/dsa/motorcomm/chip.h |  1 +
 drivers/net/dsa/motorcomm/tc.c   | 36 ++++++++++++----
 3 files changed, 103 insertions(+), 8 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index c92051c2717f..4e5ce7a947bd 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1541,9 +1541,55 @@ yt921x_dsa_port_pre_bridge_flags(struct dsa_switch *ds, int port,
 				 struct switchdev_brport_flags flags,
 				 struct netlink_ext_ack *extack)
 {
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct yt921x_port *pp = &priv->ports[port];
+	struct net_device *brport;
+	struct net_device *bdev;
+	struct dsa_port *dp;
+	u32 ports_mask;
+
 	if (flags.mask & ~(BR_HAIRPIN_MODE | BR_LEARNING | BR_FLOOD |
 			   BR_MCAST_FLOOD | BR_ISOLATED))
 		return -EINVAL;
+
+	if ((flags.mask & BR_HAIRPIN_MODE) && !(flags.val & BR_HAIRPIN_MODE) &&
+	    pp->acl_dst_cnts[port]) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Cannot disable hairpin mode while there are hairpin redirect rules");
+		return -EINVAL;
+	}
+
+	dp = dsa_to_port(ds, port);
+	bdev = dsa_port_bridge_dev_get(dp);
+	if (!bdev)
+		return 0;
+	brport = dsa_port_to_bridge_port(dp);
+	ports_mask = dsa_bridge_ports(ds, bdev);
+
+	if ((flags.mask & BR_ISOLATED) && (flags.val & BR_ISOLATED)) {
+		struct dsa_port *other_dp;
+
+		dsa_switch_for_each_user_port(other_dp, ds) {
+			struct net_device *other_brport;
+			int i = other_dp->index;
+
+			if (i == port || !(ports_mask & BIT(i)))
+				continue;
+			if (!pp->acl_dst_cnts[i] &&
+			    !priv->ports[i].acl_dst_cnts[port])
+				continue;
+
+			other_brport = dsa_port_to_bridge_port(other_dp);
+			if (other_brport != brport &&
+			    !br_port_flag_is_set(other_brport, BR_ISOLATED))
+				continue;
+
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Cannot isolate port while there are redirect rules");
+			return -EINVAL;
+		}
+	}
+
 	return 0;
 }
 
@@ -1591,13 +1637,41 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 			    struct netlink_ext_ack *extack)
 {
 	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct dsa_port *dp = dsa_to_port(ds, port);
+	struct dsa_port *other_dp;
+	unsigned long lag_mask;
+	u16 isolation_mask;
+	unsigned int o;
 	int res;
 
 	if (dsa_is_cpu_port(ds, port))
 		return 0;
 
+	lag_mask = BIT(port);
+	if (dp->lag)
+		dsa_lag_foreach_port(other_dp, ds->dst, dp->lag)
+			if (other_dp->ds == ds)
+				lag_mask |= BIT(other_dp->index);
+
 	mutex_lock(&priv->reg_lock);
+
+	isolation_mask = yt921x_isolation_calc_port(priv, port);
+	for_each_set_bit(o, &lag_mask, YT921X_PORT_NUM) {
+		for (unsigned int i = 0; i < YT921X_PORT_NUM; i++) {
+			if (!priv->ports[o].acl_dst_cnts[i] ||
+			    !(isolation_mask & BIT(i)))
+				continue;
+
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Cannot join the bridge while there are redirect rules");
+			res = -EINVAL;
+			goto end;
+		}
+	}
+
 	res = yt921x_bridge_join(priv, port);
+
+end:
 	mutex_unlock(&priv->reg_lock);
 
 	return res;
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index 749fe12fa852..4085a3c52f20 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -459,6 +459,7 @@ struct yt921x_port {
 	bool inband:1;
 
 	unsigned short acl_cnt;
+	unsigned short acl_dst_cnts[YT921X_PORT_NUM];
 
 #if IS_ENABLED(CONFIG_NET_DSA_YT921X_LEDS)
 	unsigned char led_duty;
diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index 597a986026d5..b4c531ea9664 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1404,7 +1404,8 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
-	unsigned long m;
+	unsigned long srcs;
+	unsigned long dsts;
 	unsigned int o;
 	u32 ctrl;
 	int res;
@@ -1423,9 +1424,17 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	ret = yt921x_acl_commit(priv, entid, aclrule->mask);
 	/* the kernel never rolls back on failure */
 
-	m = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, aclrule->entries[0].key[1]);
-	for_each_set_bit(o, &m, YT921X_PORT_NUM) {
+	srcs = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, aclrule->entries[0].key[1]);
+	dsts = FIELD_GET(YT921X_ACL_ACTc_FWD_REDIR_DPORTS_M,
+			 aclrule->action[2]);
+	for_each_set_bit(o, &srcs, YT921X_PORT_NUM) {
 		struct yt921x_port *pp = &priv->ports[o];
+		unsigned int i;
+
+		if (!aclrule->sw_assisted)
+			for_each_set_bit(i, &dsts, YT921X_PORT_NUM)
+				if (!WARN_ON(!pp->acl_dst_cnts[i]))
+					pp->acl_dst_cnts[i]--;
 
 		if (!WARN_ON(!pp->acl_cnt)) {
 			pp->acl_cnt--;
@@ -1467,6 +1476,8 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
+	unsigned long srcs;
+	unsigned long dsts;
 	unsigned long m;
 	unsigned int o;
 	u32 ctrl;
@@ -1540,8 +1551,8 @@ yt921x_acl_add(struct yt921x_priv *priv,
 
 	/* Activate ACL if needed */
 	ctrl = 0;
-	m = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, ruleext->r.entries[0].key[1]);
-	for_each_set_bit(o, &m, YT921X_PORT_NUM)
+	srcs = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, aclrule->entries[0].key[1]);
+	for_each_set_bit(o, &srcs, YT921X_PORT_NUM)
 		if (!priv->ports[o].acl_cnt)
 			ctrl |= YT921X_ACL_PORT_PORTn(o);
 	if (ctrl) {
@@ -1560,9 +1571,18 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	}
 
 	/* Bookkeeping */
-	m = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, ruleext->r.entries[0].key[1]);
-	for_each_set_bit(o, &m, YT921X_PORT_NUM)
-		priv->ports[o].acl_cnt++;
+	dsts = FIELD_GET(YT921X_ACL_ACTc_FWD_REDIR_DPORTS_M,
+			 aclrule->action[2]);
+	for_each_set_bit(o, &srcs, YT921X_PORT_NUM) {
+		struct yt921x_port *pp = &priv->ports[o];
+		unsigned int i;
+
+		pp->acl_cnt++;
+
+		if (!aclrule->sw_assisted)
+			for_each_set_bit(i, &dsts, YT921X_PORT_NUM)
+				pp->acl_dst_cnts[i]++;
+	}
 
 	if (meterid < YT921X_METER_NUM)
 		set_bit(meterid, priv->meters_map);
-- 
2.53.0

