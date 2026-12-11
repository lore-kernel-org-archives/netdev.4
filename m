Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020655;
	b=12nmBu3T3oSpJvv8EMWW98pCe1mFeguwh/YGEXoQ8Ggj1AarrzBztzsBnTYSvsbNqNE+
	 2AtyLZZ7DBE32OYAvbR+ZpZhGI5G6pPQLekYmduNE5/baZJ5T3qXLNq/p1Ujt9qjbNmnI
	 nHa6DMViZBZinkwJS+lPZIcAW2Y8Ay5/zpdb/qq2wEKmXw6FmfWBxS35VZsIKuJkIYYjN
	 1XxC2mkdA6HYfkAMrQXXtfm6SGkpdh2P+YkF5PkaJixUM+rYVNiPE8RLtdxXTazY9MSGh
	 FEDGHTrUtudebBIrCqDb3ADl/z28AiUiCTvBLIGuzBiaSgcy1vwib7Ar8uGCeE8sVUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zx4Yukzo+mrzG+WWsgD5xdj7/i0/onwpCfS8wrORI8Q=;
	b=1qgqJMo0WWB8j1OYg/vEjBnwlSDKrCUG9RYaHlSqAnP4cvm9t7Q3SvzQjcFJMmNRhLlr
	 YZEizAmrSRhmcHKUSU3miZ/1nXwP5jgQmrcgZ0RspWwV6/yFv6XM0DSgWJj87jr5xvZ13
	 jdEs1OYbo+LMc2u3JxOZzp30brxzQd0uqBpWPRap1C6fbrvyKZB44YqF7Si0ps/kKHZSM
	 zqJz1kgTm9ZKD6ueqgoIJv/gpDC26qdwj2HKxzBxuDjJk4K6tVz7oiRlre07DOAvZ1Ste
	 OLx5KoCFjKLD3RtIUTQYLbI7XYsfKifOt4npQvpOMlT900vCmMnKQ4mgvz2kcIURMZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sz36OYD3;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD3F606A692
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 20:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD3F606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sz36OYD3
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so568044a91.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020654; x=1797625454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zx4Yukzo+mrzG+WWsgD5xdj7/i0/onwpCfS8wrORI8Q=;
        b=sz36OYD3jJid0pMcfWhdvtnP+EXPU2ME4m71aA3QK/TLq49/4GxvfPOF9DviTbrJsx
         YSptDyF6qkkUCxc1O1WGfpoL6AGarkpxJvB8LBwui0s6LNnJzSab5sJKYyg1hsCgY7Dz
         R2+h7ymVOf7aY+okIJvQQRKbsZpVqF6aZmSaDXoR8zU1NdUnLAABPNHVLikSUYSFF3j9
         nmlZ2x0r2J0z+oiu7aujZTW/Zl8N3QD34wN5mK4QpIOftmJubJnT8LY4BmArtMKh5+yp
         gldaMw+dkY8fTgS55DQlt4wirfzAetOLVeVdUkM+7RbiduLY6bf/IDVLMpelQW8fw7oG
         ftQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020654; x=1797625454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zx4Yukzo+mrzG+WWsgD5xdj7/i0/onwpCfS8wrORI8Q=;
        b=BaGd+G8JFZKO+k36P1OAoDNuMYW1ce7BUYMJdc2xu61IizgL/D6NmPdd+xz5Da4q62
         fPIYEnUui+8eIqxlFgs/avLgWR6laK0OpO3MRs+7zHWztej2701S359bgGp96b1FRTFL
         tCook7hlRUP4sF/cNgVQTcAksUEVkUSpDFdG+Xxey3FEPa27rbH26vYwCHCPWcUEdTph
         YFyrAOLF3CM43F0yHtGXh1dx9ush4f9CCQw6uiZJ6krZEL0OhHt6ZfezJltnd8JCnLlf
         JU4tYYK702C9xS+SBpLwHGvHUQFt8duOa9x7b4JkiQwbBBHqWkKpo+uIiphOxcUNodgX
         uehg==
X-Gm-Message-State: AB4q+uFR4T3B5lWF8UFQUdz3Zx2uJJBzQcWxIYgzazz63Yu+xqYS+Q58
	py8GE7z4TVqPzwjJJn6Nv/BnO6D3n54RQOCnwfy9DXA3eEzpelweVQmEz69m0A==
X-Gm-Gg: AZFdTZcRHmrHixjWJyR6XkVw8W4t6DArG7qNdHswbRqUyzAnn+14ivyMlnCK+fLU177
	raLLzNdL2bAQEA7O6JgsUbsIlbjdSnsuOK8k+rOGUWJ0KvTN0+VEfwW6iHDLnd+YjbbFGKZgXzh
	7G+FrSXWe7eRXpyQnZpmD4s3+AVAYx5Pu9N/HJTZuxYyQM8tWkvJgobkgkzAfEXsnK0W6oCKdqJ
	LFI4r1sJ5/IP3c60f8vTLPbBkjohQgOj4KzQfEknVOg1wug1R1VSVPESn9X1YKe+6fB/WcpXbV7
	ceO1x6j14dJigLhduCW9JYe/jYcGYNM8YepVugNOA6gpzwWXC983HosIkJFCHPetKZKit8nhKP0
	02C50F+XhraatvLh/3YICL1ONipIe4nigSa7tlVdF7zGl56Fii92dSLwplCjj2hfne4FW+c2YE2
	9bRYl9Y5DeR4sA+uTI1K7t5MlXhGBiX0xfd6gqr40ejMxC5IzUXCrvFne0VdzmwKfxZtlsijQoV
	q7DMO3BgD0P8KXHPBAOmsNSauu2sUXhT5KxayYspPONnb2yr95IlP0CXdKU0gj4gkj3myVqIjQa
	CLMdeIiXO/J0eu3MRCMF+47ewUQcaEFoxH2MUpNNlctOvj0Ll1c/ClCP
X-Received: by 2002:a17:90b:35cc:b0:3ac:8446:c1a5 with SMTP id 98e67ed59e1d1-3b8ba85a7a1mr2707954a91.48.1797020654098;
        Fri, 11 Dec 2026 12:24:14 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm5059287a91.12.2026.12.11.12.24.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:24:13 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v8 2/2] net: dsa: motorcomm: Add limited ACL flow statistics support
Date: Sat, 12 Dec 2026 04:24:00 +0800
Message-ID: <20261211202402.1381466-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211202402.1381466-1-mmyangfl@gmail.com>
References: <20261211202402.1381466-1-mmyangfl@gmail.com>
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
Assign a counter when feasible, and reject skip_sw rules whose stats
configuration cannot be satisfied.

A non-skip_sw rule is never refused because of its hw_stats: software
cannot be stopped from installing such rule, even by returning an error
code, and traffic would never have a chance of reaching CPU unless
captured in hardware. Nor will it get a counter: software counts frames
for this rule, a hardware counter would double-count them. Even all
frames are redirected within hardware, they may become trapped on rule
refreshing (introduced later).

The counter supports byte and packet modes, but the two are mutually
exclusive. Packet mode is selected here, while the byte-mode code is
kept in case a new API makes it useful later.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c |   1 +
 drivers/net/dsa/motorcomm/chip.h |   4 +
 drivers/net/dsa/motorcomm/tc.c   | 171 +++++++++++++++++++++++++++++++
 drivers/net/dsa/motorcomm/tc.h   |  17 ++-
 4 files changed, 192 insertions(+), 1 deletion(-)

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
index d3c24679d86a..1fecb2291da2 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -565,6 +565,11 @@ struct yt921x_acl_rule_ext {
 	struct yt921x_acl_rule r;
 
 	struct yt921x_marker marker;
+
+	/* acquire a counter if possible */
+	bool stat_applicable:1;
+	/* HW stats were requested */
+	bool stat_required:1;
 };
 
 static int
@@ -1040,6 +1045,50 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 	unsigned int i;
 	int res;
 
+	ruleext->stat_applicable = false;
+	ruleext->stat_required = false;
+	if (!flow_action_has_entries(flow_action)) {
+	} else if (cls->common.skip_sw) {
+		u8 last_hw_stats = 0;
+
+		flow_action_for_each(i, act, flow_action) {
+			if (i && act->hw_stats != last_hw_stats) {
+				NL_SET_ERR_MSG_MOD(extack,
+						   "Mixing HW stats types for actions is not supported");
+				return -EOPNOTSUPP;
+			}
+			last_hw_stats = act->hw_stats;
+		}
+
+		if (last_hw_stats & FLOW_ACTION_HW_STATS_DISABLED) {
+		} else if (last_hw_stats & FLOW_ACTION_HW_STATS_IMMEDIATE) {
+			ruleext->stat_applicable = true;
+			ruleext->stat_required = last_hw_stats !=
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
@@ -1059,6 +1108,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			terminal = true;
 			break;
 		case FLOW_ACTION_DROP:
+			/* FLOWSTAT counts only forwarded frames */
+			ruleext->stat_applicable = false;
+
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				     YT921X_ACL_ACTc_FWD_REDIR;
 			terminal = true;
@@ -1117,6 +1169,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			if (res)
 				return res;
 
+			/* The meter may drop frames that exceed the limit */
+			ruleext->stat_applicable = false;
+
 			action[0] |= YT921X_ACL_ACTa_METER_EN;
 			break;
 		}
@@ -1143,6 +1198,13 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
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
@@ -1208,6 +1270,8 @@ yt921x_acl_rule_ext_parse_flow(struct yt921x_acl_rule_ext *ruleext, int port,
 	yt921x_acl_rule_set_ports(&ruleext->r, ord, BIT(port));
 	ruleext->r.tag = cls->cookie;
 	ruleext->r.type = TC_SETUP_CLSFLOWER;
+	/* Use packet mode, like sja1105 does */
+	ruleext->r.stat_pkt_mode = true;
 	return 0;
 }
 
@@ -1291,6 +1355,36 @@ yt921x_acl_reserve(struct yt921x_priv *priv, unsigned int entscnt,
 	return UINT_MAX;
 }
 
+static int
+yt921x_acl_stat(struct yt921x_priv *priv, enum tc_setup_type type,
+		unsigned long tag, u16 ports_mask, struct flow_stats *stats)
+{
+	struct yt921x_acl_rule *aclrule;
+	unsigned int statid;
+	u64 diff;
+	u64 stat;
+	int res;
+
+	aclrule = yt921x_acl_find(priv, type, tag, ports_mask, NULL);
+	if (!aclrule)
+		return -ENOENT;
+
+	if (!(aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN))
+		return -EOPNOTSUPP;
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
@@ -1431,6 +1525,12 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 		kvfree(aclblk);
 		priv->acl_blks[blkid] = NULL;
 	}
+	if (aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN &&
+	    !yt921x_acl_find(priv, type, tag, 0, NULL)) {
+		__clear_bit(FIELD_GET(YT921X_ACL_ACTa_FLOWSTAT_ID_M,
+				      aclrule->action[0]),
+			    priv->flowstats_map);
+	}
 	return ret;
 }
 
@@ -1444,6 +1544,7 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	struct yt921x_acl_blk *aclblk;
 	bool use_trap = false;
 	unsigned int meterid;
+	unsigned int statid;
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
@@ -1476,6 +1577,48 @@ yt921x_acl_add(struct yt921x_priv *priv,
 		}
 	}
 
+	aclrule = yt921x_acl_find(priv, ruleext->r.type, ruleext->r.tag, 0,
+				  NULL);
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
@@ -1516,6 +1659,9 @@ yt921x_acl_add(struct yt921x_priv *priv,
 		aclrule->action[0] |= YT921X_ACL_ACTa_METER_ID(meterid);
 	else
 		aclrule->action[0] &= ~YT921X_ACL_ACTa_METER_EN;
+	if (statid < YT921X_FLOWSTAT_NUM)
+		aclrule->action[0] |= YT921X_ACL_ACTa_FLOWSTAT_EN |
+				      YT921X_ACL_ACTa_FLOWSTAT_ID(statid);
 
 	/* Activate ACL if needed */
 	ctrl = 0;
@@ -1545,7 +1691,17 @@ yt921x_acl_add(struct yt921x_priv *priv,
 
 	if (meterid < YT921X_METER_NUM)
 		set_bit(meterid, priv->meters_map);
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
@@ -1557,6 +1713,21 @@ yt921x_acl_add(struct yt921x_priv *priv,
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

