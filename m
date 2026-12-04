Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379208;
	b=gVxWoHLgxoKDTs1EMm5EEDC3O2GzosCe6s6Z6SnEnudlfCNtVVFNH23M+4U626dBNLuy
	 P4QBqdWz5lrCDkU7dGGrpApTODkpOQUHAuIt4zIvQJ8XrB8EaV/7TAjc5jSRzoUl0zzeD
	 v8JCso3Hf7oePOxCymeKtsDvDByL2wWn+jNULg+itHYHc2A/ZtrIvjOe5oig5kcVDkkjW
	 VQBMLawcgUcmaLVDN+q50uY33qTa8vM+Ld66eNigu9iP6QhUDUMDFTRobrqfDdi2OQDQn
	 5TQqbloGoWrU4BUMnxws298lBmEOg+XzFlljwqxquTP1RyDOSBIwFitqYLEHEy+zfdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e0UIiGKwD97x+qVPelPGKOluO3Vob5bPS3/BklOhDPs=;
	b=rRynehPfVS/3k1v+Tr9Ny5wlQfF9fHHwWAyGDMWZOHauHVL38ksl8Ke1HfBUqpLgYw1Y
	 DZaPd7ssFuDNZ3xg12wGoqYAMD9Qnioyx+J7L40X6eHTjlLnUmA6NEEVEB7ivvktKCa6Q
	 h/yApuU8PZzRplVXZCvb7qfLrL4PB+WOHk7C7FU4nNUicAhoe70A5F8lmX7mQhtZCjkyZ
	 +5BZq3YvwtzSJUMx5h2nCO13v2uJaC0CmPaBLShcvNoQTgjcPXuiUQX7jh5Om+J8WyxnC
	 oq7nMS/a1mLyr9+jnkdDomZ0Eewl3/uPCaYOpxhjlHapKCu6eYD0idbG7Z/DdAtZlpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4+YBdd4;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F1E606A333
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 10:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F1E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4+YBdd4
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so502813a91.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 02:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796379207; x=1796984007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e0UIiGKwD97x+qVPelPGKOluO3Vob5bPS3/BklOhDPs=;
        b=B4+YBdd4fP44necqn5iZDrcXWzCD3dzWD8jRWr/l+b6WRvOfttJ+YpGUglAUUjekAT
         6XINzYCCpM25SXODpOfaUSPOcXEmlW7YMyZOyHpI+2alLsUKggKvV62MYksqMZDlrnPw
         /rCHmN1t3ZSWDVkPhuBeiq6DthUaGdJNJPFYubgcZDHTpuwcUbrXAv2hMZZAQ1FXGlEY
         wy02Ti5tXz38vMshVqRgpg+Jf3+LF9jwfEwjv+EARSgjR2JBx4bZOixRHdvYGZq13pfw
         pOAPJ1lvEVqNI+ADBmaxQP19pTUpRuAaPrciehMyzUYSPtfmG+WKcehMoPm0WN7wCftQ
         RH7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379207; x=1796984007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e0UIiGKwD97x+qVPelPGKOluO3Vob5bPS3/BklOhDPs=;
        b=qT5lzry14z9pRBwl64F5ulpFPVGWY6XiMB5xDQxaRWJxLA+hwsMAjHs9ZuSLDsXnkz
         y/DTsD2SIJCtdsDm2v3Ixd83IfwM8nCRwiXf/oEeyWrK4l4Y98VmyxqK+znEpIs/RZwb
         FggowL/r84t022GZa7EN9Weyhm36IvvyBkd3pLFmUpDgvUCVKQZur+CYoyTzZMf2WlTl
         1q/FhmDTmj15VsDx/kpJuI827BacCqE4SSz9hGHg/iSgTodrMmlBQAs52F+CVrplEop9
         0jzWGzgEAWVvNm9n0i80A97yGzfHo7Ap1oS++FVG3sUMcjaxArIxEfAF2S56POcF0s6o
         qZtA==
X-Gm-Message-State: APuU4Z+1fjkBRrdbcn81jd9zEQlVwC0gVR9D55fBSZ8+cS3f7EIo+16F
	ttwuF9Xmn3TYman3vz8y/I4SP1NQBA4MXmCf5LagcC9wjQtHrm20hOY5EQiBIA==
X-Gm-Gg: AZFdTZezLDV6ZgEylGKugO8lSwxrETAgGRFe0RvVtw1EZ6RXcjWxC780fp3yDddMUzM
	gMD3gFi4AGocFqGP0oSenRPWYLf1xpcuT1RuDRKq5z5Ti1g1ZwXR07pjsLMea1E/7wnFqbGTbnb
	tptviLvfZVSh8RNJ5QD1+EekA+OC1fgj+K/xg/o1hGWy19F1O48n3tXaAy+ESYTd7lNIFAy+aS6
	0cKseGHXBRxMi/rA8G+4rajNtuPJrMyx5LPoVYAYrE7sgqk3F9CQ5hOcqCsE3/UEgbWGp6YkXvP
	/r+siE2IVa8qqy1NaWU2Il4aJirAUDBu+ftv345A1mrN8pAsF+7MGvjWbFmjPCto5cqa8NFM/UM
	G5PR3ilX5MTDmrQrhSLYcu+BG1Vxn3OZ3K/ozOoLhMPmJqMHblNZkdhfSUBa0GN7wsrKdEF5DsW
	mlfSWvM2vkltu/zMBT+Sbu17xN4jY3W7sMuKmxwFbiAXUGCbGAqE1eWjMQCqo0kYDR09chP0cEd
	PLCsWoUNeQvGLhi2p9iHtGIRBC2HyhDRp9jnyu5lPMsr43D2ZoenK1ep0X52OIGniZkb34AG5KJ
	2thSOfv9snBV47slmzckTo71/2ihZlhhw1NUF5FoMU5aZv1lvtS/H8k=
X-Received: by 2002:a17:90b:380a:b0:3b5:aa21:c5d2 with SMTP id 98e67ed59e1d1-3b5e0672663mr1344289a91.54.1796379207344;
        Fri, 04 Dec 2026 02:13:27 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76c0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm3155195a91.14.2026.12.04.02.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:13:27 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v4 6/6] net: dsa: motorcomm: Recompute redirect rules on bridge changes
Date: Fri,  4 Dec 2026 18:12:57 +0800
Message-ID: <20261204101300.3680838-7-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204101300.3680838-1-mmyangfl@gmail.com>
References: <20261204101300.3680838-1-mmyangfl@gmail.com>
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

Bridge join, leave and flag changes rewrite the isolation masks, so a
redirect rule that was trapped because of isolation may become
reachable again, and a reachable one may need software assistant.

Reload such non-skip_sw redirect rules accordingly. skip_sw rules are
not touched at all: they cannot be degraded, port_bridge_leave() cannot
be rejected (return value is void), nor can tc be told which rule got
invalidated. Warn if any skip_sw rules are invalidated.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 53 ++++++++++++++++++++---
 drivers/net/dsa/motorcomm/chip.h |  2 +
 drivers/net/dsa/motorcomm/tc.c   | 74 ++++++++++++++++++++++++++++++++
 drivers/net/dsa/motorcomm/tc.h   |  2 +
 4 files changed, 125 insertions(+), 6 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 323c1705f613..dc64ec1e310d 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1371,7 +1371,7 @@ yt921x_isolation_calc_bridge(struct yt921x_priv *priv, u16 ports_mask,
 	}
 }
 
-static void
+void
 yt921x_isolation_calc_ports(struct yt921x_priv *priv, u16 *ports_maskp,
 			    u16 *isolation_masks)
 {
@@ -1488,12 +1488,25 @@ yt921x_bridge_join(struct yt921x_priv *priv, int port)
 	return 0;
 }
 
+static void yt921x_acl_refresh_extack(int res, struct netlink_ext_ack *extack)
+{
+	if (res < 0)
+		NL_SET_ERR_MSG_FMT_MOD(extack,
+				       "Failed to refresh ACL rules: %i\n",
+				       res);
+	else if (res > 0)
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Could not reload some redirect rules due to skip_sw, they no longer work as expected\n");
+}
+
 static int
 yt921x_bridge_flags(struct yt921x_priv *priv, int port,
-		    struct switchdev_brport_flags flags)
+		    struct switchdev_brport_flags flags,
+		    struct netlink_ext_ack *extack)
 {
 	u32 mask;
 	int res;
+	int ret;
 
 	if (flags.mask & BR_LEARNING) {
 		bool learning = flags.val & BR_LEARNING;
@@ -1512,9 +1525,17 @@ yt921x_bridge_flags(struct yt921x_priv *priv, int port,
 	/* BR_BCAST_FLOOD: we can filter bcast, but cannot trap them */
 
 	if ((flags.mask & BR_HAIRPIN_MODE) || (flags.mask & BR_ISOLATED)) {
-		res = yt921x_isolation_refresh(priv, BIT(port), true);
-		if (res)
-			return res;
+		/* Trap the rules first, so no frame is dropped in between */
+		res = yt921x_acl_refresh(priv, port);
+		/* Refresh failure is not considered fatal, though the hardware
+		 * is likely desynced
+		 */
+
+		ret = yt921x_isolation_refresh(priv, BIT(port), true);
+		if (ret)
+			return ret;
+
+		yt921x_acl_refresh_extack(res, extack);
 	}
 
 	return 0;
@@ -1586,7 +1607,7 @@ yt921x_dsa_port_bridge_flags(struct dsa_switch *ds, int port,
 		return 0;
 
 	mutex_lock(&priv->reg_lock);
-	res = yt921x_bridge_flags(priv, port, flags);
+	res = yt921x_bridge_flags(priv, port, flags, extack);
 	mutex_unlock(&priv->reg_lock);
 
 	return res;
@@ -1604,7 +1625,17 @@ yt921x_dsa_port_bridge_leave(struct dsa_switch *ds, int port,
 		return;
 
 	mutex_lock(&priv->reg_lock);
+
+	res = yt921x_acl_refresh(priv, port);
+	if (res < 0)
+		dev_err(dev, "Failed to refresh ACL rules for port %d: %i\n",
+			port, res);
+	else if (res > 0)
+		dev_warn(dev, "Could not reload some redirect rules for port %d due to skip_sw, they no longer work as expected\n",
+			 port);
+
 	res = yt921x_bridge_leave(priv, port);
+
 	mutex_unlock(&priv->reg_lock);
 
 	if (res)
@@ -1625,6 +1656,16 @@ yt921x_dsa_port_bridge_join(struct dsa_switch *ds, int port,
 
 	mutex_lock(&priv->reg_lock);
 	res = yt921x_bridge_join(priv, port);
+	if (res)
+		goto end;
+
+	res = yt921x_acl_refresh(priv, port);
+	if (res) {
+		yt921x_acl_refresh_extack(res, extack);
+		res = 0;
+	}
+
+end:
 	mutex_unlock(&priv->reg_lock);
 
 	return res;
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index 4085a3c52f20..0484d1bb2e44 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -560,6 +560,8 @@ static inline u32 ethaddr_lo2_to_u32(const unsigned char *addr)
 	return (addr[4] << 8) | addr[5];
 }
 
+void yt921x_isolation_calc_ports(struct yt921x_priv *priv, u16 *ports_maskp,
+				 u16 *isolation_masks);
 u16 yt921x_isolation_calc_port(struct yt921x_priv *priv, int port);
 
 #endif
diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index 7691da95d76f..00c632447b3c 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -1393,6 +1393,80 @@ yt921x_acl_commit(struct yt921x_priv *priv, unsigned int entid, u8 entsmask)
 	return 0;
 }
 
+/* Only non-skip_sw rules are refreshes; skip_sw rules cannot be degraded,
+ * port_bridge_leave() cannot be rejected (return value is void), nor can tc be
+ * told which rule got invalidated.
+ *
+ * Return 1 if any skip_sw rules are now invalidated.
+ */
+int yt921x_acl_refresh(struct yt921x_priv *priv, int port)
+{
+	u16 isolation_masks[YT921X_PORT_NUM];
+	bool inability = false;
+	u16 ports_maskp = ~0;
+	int res;
+	int ret;
+
+	yt921x_isolation_calc_ports(priv, &ports_maskp, isolation_masks);
+
+	ret = 0;
+
+	for (unsigned int blkid = 0; blkid < YT921X_ACL_BLK_NUM; blkid++) {
+		const struct yt921x_acl_blk *aclblk = priv->acl_blks[blkid];
+		unsigned long dsts;
+		unsigned long srcs;
+		unsigned int o;
+		bool assisting;
+
+		if (!aclblk)
+			continue;
+
+		for (unsigned int i = 0; i < YT921X_ACL_ENT_PER_BLK; i++) {
+			struct yt921x_acl_rule *aclrule;
+			unsigned int entid;
+
+			aclrule = aclblk->rules[i];
+			if (!aclrule)
+				continue;
+
+			if (!(aclrule->action[2] & YT921X_ACL_ACTc_FWD_EN) ||
+			    (aclrule->action[2] & YT921X_ACL_ACTc_FWD_M) !=
+			    YT921X_ACL_ACTc_FWD_REDIR)
+				continue;
+
+			srcs = FIELD_GET(YT921X_ACL_KEYb_SPORTS_M,
+					 aclrule->entries[0].key[1]);
+			dsts = FIELD_GET(YT921X_ACL_ACTc_FWD_REDIR_DPORTS_M,
+					 aclrule->action[2]);
+			if (!((srcs | dsts) & BIT(port)))
+				continue;
+
+			assisting = false;
+			for_each_set_bit(o, &srcs, YT921X_PORT_NUM)
+				if (dsts & isolation_masks[o]) {
+					assisting = true;
+					break;
+				}
+
+			if (!aclrule->sw_assisted) {
+				inability = true;
+				continue;
+			}
+
+			entid = YT921X_ACL_ENT_PER_BLK * blkid + i;
+			if (aclrule->sw_assisting != assisting) {
+				aclrule->sw_assisting = assisting;
+				res = yt921x_acl_commit(priv, entid,
+							aclrule->mask);
+				if (res && !ret)
+					ret = res;
+			}
+		}
+	}
+
+	return ret ? ret : inability ? 1 : 0;
+}
+
 static int
 yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	       unsigned long tag, u16 ports_mask)
diff --git a/drivers/net/dsa/motorcomm/tc.h b/drivers/net/dsa/motorcomm/tc.h
index 81c29a8eec5a..8712a4f3af2d 100644
--- a/drivers/net/dsa/motorcomm/tc.h
+++ b/drivers/net/dsa/motorcomm/tc.h
@@ -371,6 +371,8 @@ yt921x_dsa_port_policer_add(struct dsa_switch *ds, int port,
 int
 yt921x_dsa_port_setup_tc(struct dsa_switch *ds, int port,
 			 enum tc_setup_type type, void *type_data);
+
+int yt921x_acl_refresh(struct yt921x_priv *priv, int port);
 int
 yt921x_dsa_cls_flower_del(struct dsa_switch *ds, int port,
 			  struct flow_cls_offload *cls, bool ingress);
-- 
2.53.0

