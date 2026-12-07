Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610267;
	b=b1TmpRu6Z3KGOvoDWS5IEizSsycyOVPmHRbzzhP0FfM0+ob9Y0LljrtcB+uNP/cUk/Bt
	 oz+MLnGovoTsEiOgkK7C82SCKkIUm1r5tIFPk8Y/3O9pX+X0lAfJ2rVDDHlD7YCCpBnlE
	 wCkMKhDuu+rs6BSn4W6+SO7MYuLgGEmw2HWBubSEvVzYQD5hcc/pysQWnqoAEKEi6Zpfy
	 J55AwqNP90UIAY2nhJIjm7bQa/mjJ21/+2ZU0DEQoMnuJwzZExJpmTj0xSGqQsNtnlzYq
	 LEKxNPE/fTQsCQISKVI/1yM+jyIgr1kqiUGBlVy4XSR+oirbHvEoL+mnZOUK4s2lHFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nTFxguyKJnOWYFhzUJH1eSozcShr9L66sgSQ7EY5e38=;
	b=TmflurMPu4g8uxTwz39zm8mQqtViI0/oFXJ5GGgN42EoxurQQ4H1ZcRlLXrtSKBz5frg
	 rNZbvvkuBB5cc/ppMTvaZSvYpYNqNgkXt8i/Z3QVmq+s5+SsQfnz1Zk0d3T7QJWg6sKnx
	 ntFN2/L80A65/4t9TgRTcbPgNeU5ZrzrYaVJGA1WXfT2jOcf9eKZ/9t4r6lNWgwIf8VEZ
	 gTE5O7bISV5P5wJjII+O+JaXSY+h2evXccTPdJoiIUxfEFI+gBU9TlzrUKzFy2NZYneg+
	 K+LG46aVyBzOLG0THWQXaiJhIJrFR2FIDOi5GZtC0ftwqsg3JnLdx30I5HZTgtHPpSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1Bgrtvs;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831FA606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831FA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1Bgrtvs
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1a4443407so15194835ad.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 18:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610267; x=1797215067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTFxguyKJnOWYFhzUJH1eSozcShr9L66sgSQ7EY5e38=;
        b=e1BgrtvseVLf9ukgZFGzBA3A150Q8tAFiEr4o99/6XposLX33WigGQjWFOqkSwqsoj
         l5UyPprpoYv74b1ww4BdEEZ7wHlrLh/g2o1KC7u4OHGBdNRku5A/39IFcbao1lBF4jlW
         s/EnVVg76sZdPm1NA1AENB5gP3C4KH6B/2Z9MWgOYsw6t2WFyFqtomf+Ks6ugxjS24sj
         7+D2tHKxUdjrHBILwk+O8syIn+v2h9EsHqmIEZG3drEANFe6PyGCZ9FkzSbV/25B8SVJ
         daR9/on0AGj9wFEPD/ZTrR0LhHgH3WnHnsLyY/vZE11xfzlI4QqTUZy9wVl7fETMsi7R
         1u2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610267; x=1797215067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTFxguyKJnOWYFhzUJH1eSozcShr9L66sgSQ7EY5e38=;
        b=x5A5xNLjy/ImFin/de2cV0kCdslvXaXBZOM9tqLWArsBy+rceZ9zRmhiEGXKJDD5XU
         HjK6EgdtHs0J+tsCXUNpscl6gPnbj7mLUFiBI5M+7l1QYh4AX1/1McTy+GGz/ICD5Qxi
         +rDa3Xb8BAnJWW9tDAS1lHTOBIS2RBiyo3uvKhBYB46tOrmLBIsu5CVsCrIZvPcPZSf4
         oGvN4hnPcAdoYunvuHJ1R2PulM++etQmun4Z9ZVb0DH/yLJ7z8sdiS3CLJbMsWgHq4E8
         iHcZaZjt9j7vnsxDPIW1Rsg7XrPxeM0nEniy18VJ13Ua6AGobUI8BC+ud5WNJsLMy++1
         I2Mg==
X-Gm-Message-State: AB4q+uEW2X+z3u9T5qAXcNd3TmYRugivI954Vmb9ciHoYJcwJBd0D4FP
	NxW66Ax3PBoxZlqH/VB4XICRNu/6/mw6Ngch2HH1uJxoQ2oAiRyLDAQgogc183zS
X-Gm-Gg: AZFdTZfxh8NJX8wZ9UiUwQ7NRT+ukNYZlHv2Q0qfRzhiVH/U0yzX0PHzpbC6iIWFQcv
	PZnqQd04FVm8cpZbxiXFYzeHlYsS44UHb6m5uXlxSsEQbH4X4JnDbQ9PJaYS7pFpiZD/iPVGzll
	Ba6MQ3QuaTQ7BU39bz1PPqZtc1X/tveiBoLaz6RZsYfGQFusOFbYnd4GGyUlAj8kGloqWTYrf1N
	+9QPfl9ph1Ti9Ze+B177Go/nnC8qLCi6U+6NrZRLI1HSyvFhdVz4p1oeoF5nZcsrNRlI638W5kn
	cD5mrnnws1A0vTgpMlMGu9jsMCrYOjl2MzMfVCi4L9Bz0yy2R1nYmsiKGuxZCRmWEKjxrAcBr6E
	ij/1mgHmDAbppmKT49+nPcWFWHeSEjF5cjlkYNgwxAq94xV0KQGVP6Oc+H4YrlIYE/5Relg3mFz
	+Act0UZyVHxvB4BUehSrWIWXIgclUygM0SGvNMRYARVjqiTBSnp/En7enQ+NOrI6IShNwkc1cVl
	t52RPVYA7eddrZahOrKTBuJJ8v6VTCcTIRuW0nq2t9quV5z+pqgfAxeIKd+1BhRFqcZt+dNfIUw
	QOrrpL/qlglwjcYY7CjZwvO537w5uKEO83/C5vbih2d3GPTNZwOVOu8=
X-Received: by 2002:a17:902:e847:b0:2ef:e0f6:b8f2 with SMTP id d9443c01a7336-2f1ba2323c5mr114484705ad.51.1796610266534;
        Sun, 06 Dec 2026 18:24:26 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0e3sm40003505ad.33.2026.12.06.18.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:24:26 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next v6 5/7] net: dsa: motorcomm: Reject bridge changes that break redirect rules
Date: Mon,  7 Dec 2026 10:23:54 +0800
Message-ID: <20261207022358.37700-6-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207022358.37700-1-mmyangfl@gmail.com>
References: <20261207022358.37700-1-mmyangfl@gmail.com>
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
 drivers/net/dsa/motorcomm/chip.c | 62 ++++++++++++++++++++++++++++++++
 drivers/net/dsa/motorcomm/chip.h |  1 +
 drivers/net/dsa/motorcomm/tc.c   | 36 ++++++++++++++-----
 3 files changed, 91 insertions(+), 8 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 0fdef7d2c11d..0bc03ead8d36 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1533,9 +1533,55 @@ yt921x_dsa_port_pre_bridge_flags(struct dsa_switch *ds, int port,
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
 
@@ -1583,13 +1629,29 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 			    struct netlink_ext_ack *extack)
 {
 	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	u16 isolation_mask;
 	int res;
 
 	if (dsa_is_cpu_port(ds, port))
 		return 0;
 
 	mutex_lock(&priv->reg_lock);
+
+	isolation_mask = yt921x_isolation_calc_port(priv, port);
+	for (int i = 0; i < YT921X_PORT_NUM; i++) {
+		if (!priv->ports[port].acl_dst_cnts[i] ||
+		    !(isolation_mask & BIT(i)))
+			continue;
+
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Cannot join the bridge while there are redirect rules");
+		res = -EOPNOTSUPP;
+		goto end;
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

