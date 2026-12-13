Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155131;
	b=n3WybdFEgxxRDUUDwqVn7px/zF+5GOm2Z9UxWj6YOMz/HDj93kWHxLISU1vjS4P8hsUk
	 YXIDJEXIz+Vh5UDni4QqdjcOKd9j1lc5w13Evo8AEdKj2Jr+8QqdKpWbMQWHl3OcBeRuq
	 I7q5/skj22JwqIsKGg2DdZaBKDQD2naPvrGlTrn1Qyd8DpXh/s9IELTifsD9aKePAPVug
	 Rec6GLxxwYgOwfw4R2jLOMxx9FcHuLLA3tpFONnH8HZyGk/cbamI4KCBLPdVOD9PDhjnf
	 mgMP+zgyCfoo6r6PWNJ699rushT2Qaa41/QlWxq7L3VWZGtQ9jjKuXZYyWmIgB889vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IY6YvaYtgN0f0sh1Mv/04gx7g8rmmMnlloJ7tiST0yI=;
	b=WaR5nFSl2/RJQkTzxm0ux4wY+gF9rbNraaMLgP0ByQQNy5YrdqJRKhV3xqmoVWDg6WRR
	 g91Oi0ffKizb0DFer36/sO/Ahh/50EULOTE9aN+L88YDXchubgfsIlccwpr7gviIDAzsb
	 2r3sjtVYshUOPdQnpQSZ1R7cp9o3CoKnLFNGkwr0scO8llCM5VT8QUv+hZmUmfhZNarBM
	 wqw8exwfOk6/avPLBSWy3cyDobdgbC/XK3o1ScWziAiMT3zwLO2+2TUSOMWF5gyiDwfMi
	 i3H7Igk54hCpWgDdT+PwDd4NKVscIxr+FlmAXmPHC4wbVxFsLY/iXoNf47kAQAvstJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Csuhw7Lo;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FD7606A32C
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 09:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FD7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Csuhw7Lo
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b402824d07so1548319a91.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155130; x=1797759930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IY6YvaYtgN0f0sh1Mv/04gx7g8rmmMnlloJ7tiST0yI=;
        b=Csuhw7Lo798+48O71b1fmA+ikRKvb2MBL/euQTgVVW1VHUGAJ+98snKgcWm5zaE8II
         u7z05QScu7upHz1Ba9bejZl0HTMxLzHORs5HzuP6EsI16CA33sztb/936aoc/F7iZhMW
         CVPAt44l/js3UfITd62ixofqRcl+CMnQpTSD9xIpqg0cCyQCqMpzW7Xa1k6irttC8ypj
         XLVLysPGPOc7jFIJFV+0U3oBtllmg1w84F7+lKSmV3GwLnU8CkFQ3QG2QcbJW+cEcHEi
         iDUVPa+HLEKy3HOmrwLE7LB9Gz0DmfIAbcXURkHWLblqLBJh9Znsn1VT+B/GuO/EOljz
         l5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155130; x=1797759930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IY6YvaYtgN0f0sh1Mv/04gx7g8rmmMnlloJ7tiST0yI=;
        b=T0LC1fIygz9hY0bNdEtkWD+79hGN7ueNSYzmzcch6wcmbrVzgAJJfn39ScJPDeHDaJ
         O7+rDnfBv5FTvu5BtE4mjve9QHux71mlXEWqade0XygM477t0Dd0u+6zhpFJ3gfV8qAx
         FSmZ0zCNNRHVTFQAIExd/5mctCuJmr0OGFymf15HF4DMm3DcZzCym7vEIf4ggTUr98Du
         bEpL1a6vN7JSnS8Tl1moscr1CBFB9kk+qMVbtWnsM/sYMQ9pr6disojXU2UoNusFK9LC
         C9F8/NK1iE1Pf0vRnCZ6rkuAV4P0huVeb3BSZxF/Vb7UcjBWIKE+wj0z1Pe4uga1ig2I
         d78A==
X-Gm-Message-State: AB4q+uH7vl6DhV8YKQRqOsD2MOz+ZIVcMt92PogyUz7mPn60AoyGwJ8f
	6N9LGt/1RW/Sr3fG54zgTaIPrUhD+zx2QABn3bQOt2WMleGOZ23B81A+d+4NaA==
X-Gm-Gg: AZFdTZeTxZ3RT7f1c0rlFu/EtGHDUb4voWJp9FlI2RLu45gTi2nmyYiuKmwbp8fbg0G
	QH5q6ZUWP51QOtH6SW/30CmtXIvrRmlkqp/E78edAPcL0RW60L4eaHD89kkkAUVeLYryT4//aC+
	qs3Da/r9dj42lmhLjaYHufnfdv7QA1UUDD8InUw9EsUlvkmkSaGHDbmyBPV7wL4OnoI3OBWBVz6
	H77Y1jMrIjNBJIDVMCk/MDqPeYXIuhAdaR19eaHCyNHpZJT55/4wA4zPslJqL+zrd8MGulIFQRu
	FPPgjDzgno0tpEri9MHT7Jme5XICFWmAAhXK50yya5eOw33dyV7iox4y9ZMyrO3hzH4Xi1OYiA4
	wdnqXtoF5pj931ZVCOZ/VuPLxtlW3wZOiN15NLlcaW/V5PYVtAa70WtoYmX84CyrlCLw1TMVgy2
	0DeUsfY6NI++9jUtYA84cdGbw7smSsa2UYcVWQrDnmDAXddcpdaHQrRLyG/vpvw5m4fXhKeBycg
	//3Q5HItwz6tZ5NiYF9oURCYEvJLDhrE2u/zkgSyKwIS60p26JvQUCnN/1hG5z2SIX9QP8uJS2f
	RJRVBoHFy3U0glSHFSDcKRJT+P0IyCiF7ED/k7WPN6vtsAMtccT+sWwZ
X-Received: by 2002:a17:90b:1a91:b0:3b0:97b8:d6b7 with SMTP id 98e67ed59e1d1-3b8e068050emr2923384a91.42.1797155129973;
        Sun, 13 Dec 2026 01:45:29 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm11482150a91.6.2026.12.13.01.45.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:45:29 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v8 6/6] net: dsa: motorcomm: Reject bridge changes that break redirect rules
Date: Sun, 13 Dec 2026 17:44:39 +0800
Message-ID: <20261213094446.1963274-7-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213094446.1963274-1-mmyangfl@gmail.com>
References: <20261213094446.1963274-1-mmyangfl@gmail.com>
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
index cbfdf57fd768..43714b7a2c68 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1544,9 +1544,65 @@ yt921x_dsa_port_pre_bridge_flags(struct dsa_switch *ds, int port,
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
 
@@ -1594,13 +1650,36 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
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

