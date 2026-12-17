Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530985;
	b=RA7x9G8NfTsQ5dvh9kmaUwjrzxqhjZspL3B0ik/9AykolWShdY8LczZz6hKcNFcHghs6
	 o9ZfetdAcyvTNnf1p/pZ8TaBKWwr/MOWexOGKO9DNGMrjqWJgm+No5U1aDOCxZKXGsnXP
	 FAqBC31Ip8AKZW2QItWfL7lqNLMIQ4hnmQqIReQbbdwrLSdSRrGTvFrb5V+AjKhNIa9Os
	 /q2VT0118GUEA+jnTMOc7cIwmUpu/4zdaeMLAboT4noWt1P0l5wvhYioykqCZK9yQLDKC
	 KXRfGEfsQHLrNuU+iKnjtKph7zkVfp2lKrq1ci2OVjCCOleuISAImhliP0SNjS6uIjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LHIUxfdeVjOvHX1yNwz4DcPHDW/4g9mSG34FbohmIXc=;
	b=jeRm8F7WK3fftqFHV6l81os/U3N5KMQP9NV0aFjQcf/gGUnhy0kkLSniuqq912rKdZfl
	 CeFVKLbYUX+CHyTRdXDRFWVsHIx93fUzbYl0lOEYOV4RhMRVwJBYoi/YirHxjlKlPM0gN
	 v1IesgyM2h8FMImh7ccoLIGUgyBqz3aMF9CGNHMG6Doq7VS9q0/QRxL8EGwP57qpESXWc
	 6/GJ0/CBHYd2gMBg1vak3Cf8RDHsdEuvJocKbeoUzSG9RpOhtUWZLpi9kyJBlxPVKnoUY
	 RjcLKb0WdOkFlJ5Ch6i1aB0HUaU+VV0bfWamVaVciULJsZW9Qd1pkb+6mV9VMcEzX/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S52ZQxTU;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8909C606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8909C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S52ZQxTU
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dfe501002eso698799b3a.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530985; x=1798135785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHIUxfdeVjOvHX1yNwz4DcPHDW/4g9mSG34FbohmIXc=;
        b=S52ZQxTUEPpNU/8hT48DxD7dYQrrc3mNK7MbzAPBtleZdskanwz2QHokPIdBcRkiPy
         vJbAdq8coaXtrPZ4Xhskd89LcWOZ69lZIoj3pqUFqOP5gJslhn9fvn3p0iD3Xt+AYvXT
         KtNALOhww/fbUsh9NpyOINGXGwtWsY/wXVmSl1ZnaeLIlA/frQg0gsaHdNj6luH1PytP
         4T749XqfzlyZyuiZLBtoDPH/7oNgdUV5tBVbtL2BKDG3dlERR51dC3wmqX3ngVlgigEx
         oc0uzIijGPpQ4LkFRCyVtlugd/v2GWJEA7cp79mJXKDr9YkqwQsuiVRfY31/noZ04gIc
         1f6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530985; x=1798135785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LHIUxfdeVjOvHX1yNwz4DcPHDW/4g9mSG34FbohmIXc=;
        b=djXyFpQkYzDxy5+ieDWZngZMtUb7r4Y5emjsKbAXXJm/r9rkTFSFs6wwtd1xCJcQWT
         L8X5jChAmw6jD0wRgKKg/IToKegBjasBXCJZqz6rVuvCYIzIqpdF7H2U/tPxQ0tMS4Xd
         9rP5BJCFFQREOsWw+U07q0Vwj1B8AsYeakbh+F5J5v/TETSkZd9s7eXJWORvkqbX/AsV
         uDhq/llDkmD4Jjo+J1FzSb2dCIQQ5Qs+7znerXDAqATSGC8iAEaZiPqmG2n0rx3jlCh3
         TwZet+SkM69dkCT5AupqiBKmP+zpevN82DTOXgjc464cMHy+8OLnjwJnsu+nEUpAI16F
         dfjA==
X-Gm-Message-State: AB4q+uHOoha3o42DMK5x8tgpIYdgtx3ZiWxXhZP19XYBOBy9EAiNpFwt
	uhlXDZ/UIa+UCj39ojjhjwdy8M6t1irOg5dzMKqVOPMVzoCyJkqsGjireDlacg==
X-Gm-Gg: AZFdTZced+D6fzcyOt4kCJSOTiD19u0JWi/0fj4ias4f36Q3ZCMe1BLjO7j7ANz1HKh
	aos1tQv17UlNWq7cQh+YUGRJfK8oWAwOegXnKYQ6t3v4KSA6eft6pIYbFvTGjwi9Ch3eJ8r0VQ1
	AIt3pfdEqot0bfR+HrrDQz9zTrj0Jc8HOjwhD6Q85w+6hVGIVXCKIR52lA/D+1+3dZwsHiavzTP
	kuyfQflmeHxmib+Ajo4bBC/kBE8sVY1UOsys3dufaGfelMPFbZaLx3YNqUAfbPFIof4mwnly49R
	6I4wsBpOE4BDou5MLFzzrYhXy4Z9ncU+UPUtKFjpbNZV4n1FOWvvpE29zAR0gRdcUCc1ignsnQc
	W3n8OzlzdREJjegYpRxSZvLQ7LayUMofKffSusyYD8MC1tCK3jv41W+erwQOVaqQuz8IKBaGwkv
	02uxJUFtCul7b/I2mbgJ4yP+z0z/7Gfst+Lxg2+8ZcqFvVRJmp0TJ0kRbf8PRh8xaolJzI3mIU+
	Kb9t7FZnn6xT9qpbswWd45Z+tQ7fshRvyaRAaqSWHjzdOTpHk1Qo6Y0GveHZPpsYVwbnVT9U+3r
	obSxM6En8Tk+jMPkoxoiofmzRA5xCVsPOZmkoC8AKrUMP6hR1SjoMOhHMhW+b5gyhEpESgqtjFy
	w3Q==
X-Received: by 2002:a17:90b:5307:b0:3b0:97b8:d6b7 with SMTP id 98e67ed59e1d1-3b96ffdae7emr2098384a91.42.1797530984617;
        Thu, 17 Dec 2026 10:09:44 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm16872041a91.0.2026.12.17.10.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:09:44 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v9 6/6] net: dsa: motorcomm: Reject bridge changes that break redirect rules
Date: Fri, 18 Dec 2026 02:09:13 +0800
Message-ID: <20261217180916.3472398-7-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217180916.3472398-1-mmyangfl@gmail.com>
References: <20261217180916.3472398-1-mmyangfl@gmail.com>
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
 drivers/net/dsa/motorcomm/chip.c | 79 ++++++++++++++++++++++++++++++++
 drivers/net/dsa/motorcomm/chip.h |  1 +
 drivers/net/dsa/motorcomm/tc.c   | 36 +++++++++++----
 3 files changed, 108 insertions(+), 8 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index ad65c877c39d..10bd2d9067a5 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1547,9 +1547,65 @@ yt921x_dsa_port_pre_bridge_flags(struct dsa_switch *ds, int port,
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
+	dp = dsa_to_port(ds, port);
+
+	if ((flags.mask & BR_HAIRPIN_MODE) && !(flags.val & BR_HAIRPIN_MODE)) {
+		unsigned long lag_mask;
+		unsigned int o;
+		unsigned int i;
+
+		lag_mask = dp->lag ? dsa_lag_ports(ds, dp->lag) : BIT(port);
+
+		for_each_set_bit(o, &lag_mask, YT921X_PORT_NUM)
+			for_each_set_bit(i, &lag_mask, YT921X_PORT_NUM)
+				if (priv->ports[o].acl_dst_cnts[i]) {
+					NL_SET_ERR_MSG_MOD(extack,
+							   "Cannot disable hairpin mode while there are hairpin redirect rules");
+					return -EINVAL;
+				}
+	}
+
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
+			if (!(ports_mask & BIT(i)))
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
 
@@ -1597,13 +1653,36 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 			    struct netlink_ext_ack *extack)
 {
 	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	struct dsa_port *dp = dsa_to_port(ds, port);
+	unsigned long lag_mask;
+	u16 isolation_mask;
+	unsigned int o;
 	int res;
 
 	if (dsa_is_cpu_port(ds, port))
 		return 0;
 
+	lag_mask = dp->lag ? dsa_lag_ports(ds, dp->lag) : BIT(port);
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
index 90fc5c513f81..23b7777ad43a 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1408,7 +1408,8 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
-	unsigned long m;
+	unsigned long srcs;
+	unsigned long dsts;
 	unsigned int o;
 	u32 ctrl;
 	int res;
@@ -1427,9 +1428,17 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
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
@@ -1471,6 +1480,8 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
+	unsigned long srcs;
+	unsigned long dsts;
 	unsigned long m;
 	unsigned int o;
 	u32 ctrl;
@@ -1544,8 +1555,8 @@ yt921x_acl_add(struct yt921x_priv *priv,
 
 	/* Activate ACL if needed */
 	ctrl = 0;
-	m = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, ruleext->r.entries[0].key[1]);
-	for_each_set_bit(o, &m, YT921X_PORT_NUM)
+	srcs = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M, aclrule->entries[0].key[1]);
+	for_each_set_bit(o, &srcs, YT921X_PORT_NUM)
 		if (!priv->ports[o].acl_cnt)
 			ctrl |= YT921X_ACL_PORT_PORTn(o);
 	if (ctrl) {
@@ -1564,9 +1575,18 @@ yt921x_acl_add(struct yt921x_priv *priv,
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

