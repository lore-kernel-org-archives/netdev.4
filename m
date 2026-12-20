Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731581;
	b=kabIH9jLWdofzTNHcanfNw2FSp43C1NcVZwNidlb7g4izObxJzIXMFEOhq6XIi8lDHko
	 +lc9vEF0LJRH0vz+mHJLO81R2abKsKyDShBk7x2QHtSdrInTSa7B3RGNKe0fzUpDi03+7
	 I/xG6M4bGxbZfrZMya54PXqcHqw++JKdKqLTWl18A57KpgBvaamiH2iMZEsekKqPG5yui
	 LL3w2od+MzQydSIkyGHweo3ELGuQVFXA6IcAnE9Rfvgyu5sJiSAMj4pUmw/HoLozU9R2E
	 8JXM4sp7o6ZkFhH5XgKW7b55rbg/cXsdRuo3A18XWNQ06xE+Xb9H7GJXAA8xt0PQH2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aVnNc5kB4ntXvDKbFK98AsSYJBV9av8INGfbnqhogL8=;
	b=SfDRe8Zcau2bMekRPAMMsuvnMRo5oSXYJ3/Ap+0ihMtGklMEmOpREDUsvDICRkR1PsTc
	 jbs67i3BoSs+fTujs/NolkAbndIkRqMQZ3DXpLM+EA+16o6qySMA2xgtZqOazlR5Um+XJ
	 /VU/sM2aOOcMHTizZNK6uCdPmHOYDowfTlHofIc0ViX/984eZElJ/dkULAZIHJ1VoBWnk
	 GuXeNtA/CBJT7ekVzXL8NzvJBSXwtaxoyYQ2bRbKuUKqfcQdmHQSN+MX+/fgExXYfBQUE
	 /fBNfURGtIuXuNBkrw17gYn7VBu1cRRYfKAM002PmZJa3mtxZGNNyUS95Go07cuUgkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFmFJL2o;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4C5606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFmFJL2o
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso2183611b3a.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797731581; x=1798336381; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aVnNc5kB4ntXvDKbFK98AsSYJBV9av8INGfbnqhogL8=;
        b=aFmFJL2oXpdVvYXndW5lDDeKbPU9w3zFTUMIVD4qptuBWq3++lNI6ODTuAFRvSHesy
         OMvhzMT/ZrCqZvHcIM/rJY8O8o24lHlrB2GOldscQRrOOPvf/S5OoQdhOZplKw2Mt7fw
         isYmwOy+Yo8xP3DReXBJ8F5l4dctblKApT1HC1FJtlWWM6cU8qFDeLC30HdxA6YTOGMq
         MTjI39mxKTFS2mzQ8O1S+z6BWsoJ8PbQ/kT1BxdikVLsC2E9NYyjHv4iWa+a0oH7yGuY
         7PKcyJ6LmPRuPUwFYkmgeEMzh7MspfwoEpYD61AtPu+M45taxhwcJdp0jebVSZpO3Wdw
         TR8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731581; x=1798336381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aVnNc5kB4ntXvDKbFK98AsSYJBV9av8INGfbnqhogL8=;
        b=m3MAdwlfNhE/NhymUuKVL3XBUgQo3UckHHjwtThuzRRPZCzCqm0jcC3AxgOqTUtbJ9
         kyNfMvrxBwYT/gkvkEnFTI9ATFO9bFpDW9hLQ5WH2e4fTJSdBTi8Yg7ujJAMxiYwKvjS
         a0DZbuMxwdZ5xrDZ+vIHomtEMvb8IbFm0q1bgjqJWgpcFaGdgfyPiGAH9tHyd700OrFZ
         wX65gf6trUESLNJk9Y9Bt1JHMgIp5QBUlXLjZLA30N4oRi3vo4QRbsMcvm/uN9Ql1Qxi
         d7OH00cAlFXDHw/Ii2rMH3jsZY7Ry8OunKXVc0V4J0DotKK3cKn5sLfjWlCbHhKZ26LT
         wEeA==
X-Gm-Message-State: AB4q+uHzm00Dl7FVylEXTgsL06DR/E/a3SxAabCClHOV55ObDDRw3EYf
	wWfg2Sg4xUY+noNGng4iWltkRgMgD2L5o5fDksOY0Tj6/73fKu0RJjK/EPdjPA==
X-Gm-Gg: AZFdTZdyigBW9+2Uq7vw0iQD3gegpZGUf+hj6pMJVn5DtezLD/6wXDvxNzGZyGwlaHK
	LAkWl+yO0II2M9Ra4Fz6L6hb5CQY+SB9nttzK40A/eopoicUKGqVzlrFF0siZSiUhNyIyV35q/N
	W8jnYPmVbg6wPlQ0SfA9vH4eHDLXmIswpcUiss/78G60UWgRoO541WZIymSlLoFFuePDEcg0E06
	GELi87aQIJg3l7n8vnix3acHm4+7OAfUHTwgZr0QU5QvenqPlbmf84P1t/YDsjq7k6CkCpApcpz
	vkST/CErsO1R5vynykZyTx6TXpSPKFjyr4BMxdjyqmlgzvxKZzn4Kh42oevHsTMieppnNoJxEP7
	QdZJz/Z0KN/VtLBFhlHoZBTJsOnPFyuuY1TTvYTJS07jHzNBhtrG4RaIFCDliNxj5c65JUjPCUZ
	FanI8e5+iv1uhDaU5yohtZHdg5474cQTG2S4qx0hT1640H4LDJhBDAw+YFGz9p9mW3mVw6GPqbz
	c1KafqAXgaM9FnQJM4Y3ByM4UrwVKDjkKIsc6tsADyvQh5ZRooOPbNKPhtbQxDm/mzktP1+5i02
	8zU1nTMEupLW69A/htyTCrlEMt66WoHaLhYeP6uTcaQorFP3lmI9DBDmlfnzhxzzHFwV3OFKQff
	h7A==
X-Received: by 2002:a05:6a00:f0e:b0:8c7:eda4:ba4f with SMTP id d2e1a72fcca58-8f245da9036mr2442585b3a.2.1797731580388;
        Sat, 19 Dec 2026 17:53:00 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm2187698b3a.38.2026.12.19.17.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:53:00 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v11 2/2] net: dsa: motorcomm: Add limited ACL flow statistics support
Date: Sun, 20 Dec 2026 09:52:45 +0800
Message-ID: <20261220015248.537811-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220015248.537811-1-mmyangfl@gmail.com>
References: <20261220015248.537811-1-mmyangfl@gmail.com>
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

The hardware supports flow statistics, which can be used to implement
.cls_flower_stats(). However, the number of flow counters is limited,
and a hardware counter only counts the frames forwarded by the rule.
Assign a counter when feasible; reject skip_sw rules whose stats
configuration cannot be satisfied; non-skip_sw rules are never refused
nor assigned a counter.

Byte and packet modes are supported, but there is no suitable core API.
Packet mode is selected here, while the byte mode is kept in case a new
API makes it useful later.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c |   1 +
 drivers/net/dsa/motorcomm/chip.h |   4 +
 drivers/net/dsa/motorcomm/tc.c   | 186 ++++++++++++++++++++++++++++++-
 drivers/net/dsa/motorcomm/tc.h   |  17 ++-
 4 files changed, 202 insertions(+), 6 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 82f364986aeb..9d5a50e95f7b 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -2643,6 +2643,7 @@ static const struct dsa_switch_ops yt921x_dsa_switch_ops = {
 	.port_policer_add	= yt921x_dsa_port_policer_add,
 	.port_setup_tc		= yt921x_dsa_port_setup_tc,
 	/* acl */
+	.cls_flower_stats	= yt921x_dsa_cls_flower_stats,
 	.cls_flower_del		= yt921x_dsa_cls_flower_del,
 	.cls_flower_add		= yt921x_dsa_cls_flower_add,
 	/* hsr */
diff --git a/drivers/net/dsa/motorcomm/chip.h b/drivers/net/dsa/motorcomm/chip.h
index fc315f1d8f87..6a8a7db7a234 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -424,6 +424,8 @@ enum yt921x_fdb_entry_status {
 /* Custom meters only, not including dedicated port meters (11) */
 #define YT921X_METER_NUM	64
 
+#define YT921X_FLOWSTAT_NUM	64
+
 #define YT921X_LAG_NUM		2
 #define YT921X_LAG_PORT_NUM	4
 
@@ -527,6 +529,8 @@ struct yt921x_priv {
 	u16 eee_ports_mask;
 
 	DECLARE_BITMAP(meters_map, YT921X_METER_NUM);
+	DECLARE_BITMAP(flowstats_map, YT921X_FLOWSTAT_NUM);
+	u64 flowstats_last[YT921X_FLOWSTAT_NUM];
 
 	u8 acl_masks[YT921X_ACL_BLK_NUM];
 	struct yt921x_acl_blk *acl_blks[YT921X_ACL_BLK_NUM];
diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index db1ef005937d..c83a92117d27 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -565,6 +565,11 @@ struct yt921x_acl_rule_ext {
 	struct yt921x_acl_rule r;
 
 	struct yt921x_marker marker;
+
+	/* acquire a counter if possible */
+	bool stat_applicable:1;
+	/* HW stats were explicitly requested */
+	bool stat_required:1;
 };
 
 static int
@@ -1040,6 +1045,45 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 	unsigned int i;
 	int res;
 
+	ruleext->stat_applicable = false;
+	ruleext->stat_required = false;
+	if (!flow_action_has_entries(flow_action)) {
+	} else if (cls->common.skip_sw) {
+		u8 hw_stats;
+
+		if (!flow_action_mixed_hw_stats_check(flow_action, extack))
+			return -EOPNOTSUPP;
+
+		hw_stats = flow_action_first_entry_get(flow_action)->hw_stats;
+		if (hw_stats & FLOW_ACTION_HW_STATS_DISABLED) {
+		} else if (hw_stats & FLOW_ACTION_HW_STATS_IMMEDIATE) {
+			ruleext->stat_applicable = true;
+			ruleext->stat_required = hw_stats !=
+						 FLOW_ACTION_HW_STATS_ANY;
+		} else {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Unsupported action HW stats type");
+			return -EOPNOTSUPP;
+		}
+	} else {
+		/* Do not reject a non-skip_sw rule for hw_stats: we cannot stop
+		 * software from installing, even by returning an error code;
+		 * such traffic would never have a chance of reaching CPU if not
+		 * captured in hardware.
+		 *
+		 * Do not assign a counter for it either: software counts frames
+		 * for such rule; a hardware counter would double-count them.
+		 * Even all frames are redirected within hardware, they may
+		 * become trapped on rule refreshing.
+		 */
+		flow_action_for_each(i, act, flow_action)
+			if (!(act->hw_stats & FLOW_ACTION_HW_STATS_DISABLED) &&
+			    act->hw_stats != FLOW_ACTION_HW_STATS_ANY) {
+				ruleext->stat_required = true;
+				break;
+			}
+	}
+
 	memset(action, 0, 3 * sizeof(*action));
 	flow_action_for_each(i, act, flow_action) {
 		/* The flow action entry carries no mirred control, so there
@@ -1059,6 +1103,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			terminal = true;
 			break;
 		case FLOW_ACTION_DROP:
+			/* FLOWSTAT counts only forwarded frames */
+			ruleext->stat_applicable = false;
+
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				     YT921X_ACL_ACTc_FWD_REDIR;
 			terminal = true;
@@ -1117,6 +1164,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			if (res)
 				return res;
 
+			/* The meter may drop frames that exceed the limit */
+			ruleext->stat_applicable = false;
+
 			action[0] |= YT921X_ACL_ACTa_METER_EN;
 			break;
 		}
@@ -1143,6 +1193,13 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			break;
 	}
 
+	if (!ruleext->stat_applicable && ruleext->stat_required &&
+	    cls->common.skip_sw) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "HW stats not available for rules that may drop frames");
+		return -EOPNOTSUPP;
+	}
+
 	ruleext->r.sw_assisted = !cls->common.skip_sw;
 	return 0;
 }
@@ -1208,6 +1265,8 @@ yt921x_acl_rule_ext_parse_flow(struct yt921x_acl_rule_ext *ruleext, int port,
 	yt921x_acl_rule_set_ports(&ruleext->r, ord, BIT(port));
 	ruleext->r.tag = cls->cookie;
 	ruleext->r.type = TC_SETUP_CLSFLOWER;
+	/* Use packet mode, like sja1105 does */
+	ruleext->r.stat_pkt_mode = true;
 	return 0;
 }
 
@@ -1296,6 +1355,45 @@ yt921x_acl_reserve(struct yt921x_priv *priv, unsigned int entscnt,
 	return UINT_MAX;
 }
 
+static int
+yt921x_acl_stat(struct yt921x_priv *priv, enum tc_setup_type type,
+		unsigned long tag, u16 ports_mask, struct flow_stats *stats)
+{
+	struct yt921x_acl_rule *aclrule;
+	unsigned int statid;
+	bool is_clone;
+	u64 diff;
+	u64 stat;
+	int res;
+
+	aclrule = yt921x_acl_find(priv, type, tag, ports_mask, NULL, &is_clone);
+	if (!aclrule)
+		return -ENOENT;
+	if (is_clone)
+		/* Shared ingress block uses one counter; sample for the first
+		 * rule only.
+		 */
+		return 0;
+
+	if (!(aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN)) {
+		flow_stats_update(stats, 0, 0, 0, 0,
+				  FLOW_ACTION_HW_STATS_DISABLED);
+		return 0;
+	}
+
+	statid = FIELD_GET(YT921X_ACL_ACTa_FLOWSTAT_ID_M, aclrule->action[0]);
+	res = yt921x_counter_read(priv, YT921X_FLOWSTATn_STAT(statid), &stat);
+	if (res)
+		return res;
+
+	diff = stat - priv->flowstats_last[statid];
+	priv->flowstats_last[statid] = stat;
+	flow_stats_update(stats, aclrule->stat_pkt_mode ? 0 : diff,
+			  !aclrule->stat_pkt_mode ? 0 : diff, 0,
+			  diff ? jiffies : 0, FLOW_ACTION_HW_STATS_IMMEDIATE);
+	return 0;
+}
+
 static int
 yt921x_acl_commit(struct yt921x_priv *priv, unsigned int entid, u8 entsmask)
 {
@@ -1392,11 +1490,13 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	unsigned int entid;
 	unsigned long m;
 	unsigned int o;
+	bool is_clone;
 	u32 ctrl;
 	int res;
 	int ret;
 
-	aclrule = yt921x_acl_find(priv, type, tag, ports_mask, &entid, NULL);
+	aclrule = yt921x_acl_find(priv, type, tag, ports_mask, &entid,
+				  &is_clone);
 	if (!aclrule)
 		return -ENOENT;
 
@@ -1427,9 +1527,14 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	}
 
 	if (aclrule->action[0] & YT921X_ACL_ACTa_METER_EN)
-		clear_bit(FIELD_GET(YT921X_ACL_ACTa_METER_ID_M,
-				    aclrule->action[0]),
-			  priv->meters_map);
+		__clear_bit(FIELD_GET(YT921X_ACL_ACTa_METER_ID_M,
+				      aclrule->action[0]),
+			    priv->meters_map);
+	if (!is_clone && aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN &&
+	    !yt921x_acl_find(priv, type, tag, 0, NULL, NULL))
+		__clear_bit(FIELD_GET(YT921X_ACL_ACTa_FLOWSTAT_ID_M,
+				      aclrule->action[0]),
+			    priv->flowstats_map);
 	priv->acl_masks[blkid] &= ~aclrule->mask;
 	kvfree(aclrule);
 	if (!priv->acl_masks[blkid]) {
@@ -1449,6 +1554,7 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	struct yt921x_acl_blk *aclblk;
 	bool use_trap = false;
 	unsigned int meterid;
+	unsigned int statid;
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
@@ -1481,6 +1587,48 @@ yt921x_acl_add(struct yt921x_priv *priv,
 		}
 	}
 
+	aclrule = yt921x_acl_find(priv, ruleext->r.type, ruleext->r.tag, 0,
+				  NULL, NULL);
+	if (aclrule) {
+		/* Reuse the counter for a shared ingress block that spans
+		 * several ports
+		 */
+		if (!(aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN))
+			statid = YT921X_FLOWSTAT_NUM;
+		else
+			statid = FIELD_GET(YT921X_ACL_ACTa_FLOWSTAT_ID_M,
+					   aclrule->action[0]);
+	} else if (!ruleext->stat_applicable) {
+		statid = YT921X_FLOWSTAT_NUM;
+	} else {
+		statid = find_first_zero_bit(priv->flowstats_map,
+					     YT921X_FLOWSTAT_NUM);
+		if (statid < YT921X_FLOWSTAT_NUM) {
+			u32 zeros[2] = {};
+
+			ctrl = YT921X_FLOWSTAT_CTRL_TYPE_FLOW |
+			       YT921X_FLOWSTAT_CTRL_EN;
+			if (ruleext->r.stat_pkt_mode)
+				ctrl |= YT921X_FLOWSTAT_CTRL_PKT_MODE;
+			res = yt921x_reg_write(priv,
+					       YT921X_FLOWSTATn_CTRL(statid),
+					       ctrl);
+			if (res)
+				return res;
+
+			res = yt921x_reg64_write(priv,
+						 YT921X_FLOWSTATn_STAT(statid),
+						 zeros);
+			if (res)
+				return res;
+			priv->flowstats_last[statid] = 0;
+		} else if (ruleext->stat_required && !ruleext->r.sw_assisted) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "No free flow counter for the requested HW stats");
+			return -EOPNOTSUPP;
+		}
+	}
+
 	/* Prepare acl block ctrlblk */
 	blkid = entid / YT921X_ACL_ENT_PER_BLK;
 	binid = entid % YT921X_ACL_ENT_PER_BLK;
@@ -1521,6 +1669,9 @@ yt921x_acl_add(struct yt921x_priv *priv,
 		aclrule->action[0] |= YT921X_ACL_ACTa_METER_ID(meterid);
 	else
 		aclrule->action[0] &= ~YT921X_ACL_ACTa_METER_EN;
+	if (statid < YT921X_FLOWSTAT_NUM)
+		aclrule->action[0] |= YT921X_ACL_ACTa_FLOWSTAT_EN |
+				      YT921X_ACL_ACTa_FLOWSTAT_ID(statid);
 
 	/* Activate ACL if needed */
 	ctrl = 0;
@@ -1549,8 +1700,18 @@ yt921x_acl_add(struct yt921x_priv *priv,
 		priv->ports[o].acl_cnt++;
 
 	if (meterid < YT921X_METER_NUM)
-		set_bit(meterid, priv->meters_map);
+		__set_bit(meterid, priv->meters_map);
+	if (statid < YT921X_FLOWSTAT_NUM)
+		__set_bit(statid, priv->flowstats_map);
 	priv->acl_masks[blkid] |= aclrule->mask;
+
+	/* Warn only after the last fallible step, so a rule rejected earlier
+	 * does not come with an unrelated warning message.
+	 */
+	if (aclrule->sw_assisted && ruleext->stat_required)
+		NL_SET_ERR_MSG_MOD(extack,
+				   "HW stats not available for non-skip_sw rules");
+
 	return 0;
 
 err:
@@ -1562,6 +1723,21 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	return res;
 }
 
+int
+yt921x_dsa_cls_flower_stats(struct dsa_switch *ds, int port,
+			    struct flow_cls_offload *cls, bool ingress)
+{
+	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
+	int res;
+
+	mutex_lock(&priv->reg_lock);
+	res = yt921x_acl_stat(priv, TC_SETUP_CLSFLOWER, cls->cookie,
+			      BIT(port), &cls->stats);
+	mutex_unlock(&priv->reg_lock);
+
+	return res;
+}
+
 int
 yt921x_dsa_cls_flower_del(struct dsa_switch *ds, int port,
 			  struct flow_cls_offload *cls, bool ingress)
diff --git a/drivers/net/dsa/motorcomm/tc.h b/drivers/net/dsa/motorcomm/tc.h
index cc53f148d690..2d8024f8693b 100644
--- a/drivers/net/dsa/motorcomm/tc.h
+++ b/drivers/net/dsa/motorcomm/tc.h
@@ -299,6 +299,16 @@ enum yt921x_udf_type {
 #define  YT921X_METER_CTRLa_EIR_M		GENMASK(17, 0)
 #define   YT921X_METER_CTRLa_EIR(x)			FIELD_PREP(YT921X_METER_CTRLa_EIR_M, (x))
 #define YT921X_METERn_STAT(x)		(0x221000 + 8 * (x))
+#define YT921X_FLOWSTATn_STAT(x)	(0x221400 + 8 * (x))
+#define YT921X_FLOWSTATn_CTRL(x)	(0x221c00 + 4 * (x))
+#define  YT921X_FLOWSTAT_CTRL_EN		BIT(3)
+#define  YT921X_FLOWSTAT_CTRL_PKT_MODE		BIT(2)	/* 0: byte mode */
+#define  YT921X_FLOWSTAT_CTRL_TYPE_M		GENMASK(1, 0)
+#define   YT921X_FLOWSTAT_CTRL_TYPE(x)			FIELD_PREP(YT921X_FLOWSTAT_CTRL_TYPE_M, (x))
+#define   YT921X_FLOWSTAT_CTRL_TYPE_FLOW		YT921X_FLOWSTAT_CTRL_TYPE(0)
+#define   YT921X_FLOWSTAT_CTRL_TYPE_CPU_CODE		YT921X_FLOWSTAT_CTRL_TYPE(1)
+#define   YT921X_FLOWSTAT_CTRL_TYPE_DROP_CODE		YT921X_FLOWSTAT_CTRL_TYPE(2)
+#define   YT921X_FLOWSTAT_CTRL_TYPE_PORT		YT921X_FLOWSTAT_CTRL_TYPE(3)
 
 #define YT921X_MIRROR			0x300300
 #define  YT921X_MIRROR_IGR_PORTS_M		GENMASK(26, 16)
@@ -349,7 +359,9 @@ struct yt921x_acl_rule {
 	enum tc_setup_type type;
 
 	u32 action[3];
-	bool sw_assisted;
+
+	bool sw_assisted:1;
+	bool stat_pkt_mode:1;
 
 	u8 mask;
 	struct yt921x_acl_entry entries[YT921X_ACL_ENT_PER_BLK];
@@ -368,6 +380,9 @@ int
 yt921x_dsa_port_setup_tc(struct dsa_switch *ds, int port,
 			 enum tc_setup_type type, void *type_data);
 int
+yt921x_dsa_cls_flower_stats(struct dsa_switch *ds, int port,
+			    struct flow_cls_offload *cls, bool ingress);
+int
 yt921x_dsa_cls_flower_del(struct dsa_switch *ds, int port,
 			  struct flow_cls_offload *cls, bool ingress);
 int
-- 
2.53.0

