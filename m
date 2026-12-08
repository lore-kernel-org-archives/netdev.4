Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756996;
	b=GNj776m8zge18atzVtlnnQJ3JtjlwyGq+m8F6+x7gLaVUBWzyTUvoeLndrhav4ng2VG/
	 si46JFa2uFUfCfjbAtrGiRMWBR+4Pzzk/WtM5IrEQoUDm5JzICChuzb0PV210ScBrX6dF
	 Q3Ngc3FX478SR7sYxAD5YJAFDXo1H41RSHYxz2m3Mw+WJOy4snG4UhvH/ysgpbbyMuKg7
	 1VbtTj0GmR/NlgXFVZwaGpurbDHr2cYFwj/IshjYkabkjzvrd3EfVwxI7s3VEd+nlDxPd
	 scbUOfM00+UcYfzHMe7k8xpgiE2kE5mxy6IYCl5l1LvCI79Q3SqTqZoadiPWep1P9vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bGwRizptR/QjRUiT9RI8c77/WW3aPQJC9FoTeNyuJAY=;
	b=VST6SfNc/W1v9SsFn6aLZx1sVDdf+XajUZjbG+/SoYdrAa/Y3zPRDua0RrGZTzrMWUr+
	 BmCM1OdjWPnDlwdf0cP4mtk+14Fy/w3+29wUhgs7rlYoPCt6Rejm34GPS1tH9jgWLSnjA
	 uAh047yLkt/4+OBx91qc5945mg6ExQAwhH85GoX3SmbTNLCgmjMLwCdyv+72fpe7e1Ay8
	 MoHgSDTjV0EfZRS1r1OxFFjuqLFHSKNWcxQK7sR7vioJMcpAOzuPZhAmvgkSzhtiFI5h0
	 7NY852r13/Ba6/VUXGH1mH4QU0hYk3gynvs1n9ZnY7iknGGN//q9BPvEllRM/g++wwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0ZKWBGB;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6CD606A33E
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 19:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6CD606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0ZKWBGB
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b413997581so90394a91.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 11:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756995; x=1797361795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bGwRizptR/QjRUiT9RI8c77/WW3aPQJC9FoTeNyuJAY=;
        b=f0ZKWBGBW4hSl08P29hlkLabnuQIVLpQPr3hiEOicSJKBV627Pq/q2DSKEk23xUujl
         Chkpg3zlXYuol7H4EIpX5SO1bx4xePsHt2xXePRTsvdUQsuzCTwCw/B0iRxQh69tfS38
         5uafLXQzj0VGdnQ6XikwqHbj9YDVXhNgjwN7Wh+IuUVyR3LsB+V9mjhzUX+l9m3muXaM
         M76AtO2PYblceOhyGlLAZVi5hVefjh+RApCe78lqcvB/cH8gwPoGyzhKhOYf2X1jYff6
         59S8LEjtkb7QJ6i/h/Et008YpEee+mBEXVA0Pp2uBuTY9PKe0MJM+cH6JJz2D/U3/KXw
         weNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756995; x=1797361795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bGwRizptR/QjRUiT9RI8c77/WW3aPQJC9FoTeNyuJAY=;
        b=S0wXqRyRrhEBLxu8e+CbVfpSePpgL7FjVqBMQd9x7O/Eu7gnTDozzj85rACqjbDYXz
         Aw3+sqxzwGl7yi8BUVmdQC5+xRE7xkuMNp696yNU0L7pGAHJnXZiPH0751dsW4kEQt3S
         pZwm3RAKG1vk/U7JmJjhQCZ01paZrPKG395nbRfGttcxPAfiwBA7MO1a54vABHjMV8bP
         iJKN1GI+fUyHL6K0lw5aubDoMpOgX5IelXkce978xKYY+iw6g9rxeqzbM5AeFdNGHbto
         ZIJBdw090YidsJ3oh3tcLIEpDBx2vX63pbYu4qg1wFWCf0xXITmLTDqL+x7L0fR4H6Iv
         BfdQ==
X-Gm-Message-State: AB4q+uHxJr1/X7xFel1mj39DFJXsJLkw0xxKRqNwuTp+3dOsMYTcHsEF
	nzWbsTCzM/AeAnVpwZSs8VQwE/2v1ryAm/l+iWoBiS8xODgU57Cdm4pFYqvhJ82brcQ=
X-Gm-Gg: AZFdTZdQMkJQOZ2L1tBr7xf7yNEos2RK6GgVnfXRsN4Hr84gFt1tru46PRxuZAgEThQ
	FYRvyB8/zMa3DkEWDPTCx97P3m6u/ggocXphfrHYtj7AwLtSFoDjfjaQuSHFKY9kRA9WPU3Uu1L
	z1Bi/g1rw/vRc3zHGUHjDz5YjuNwF8DF3WHGtZUBr3IpS7QsFx6GsAzpPUXK5XZUClKzyLXRR/E
	xiem0UoREYwRgjjkRBMySO3cQSv6DSGSfD4NwFwyTRRVBcrJLmRSbLm+0HV7aYtdxqmONNjRLVQ
	aDU3G6PgVh05RUvbp0cBlGI2+cE5BmQfqYuOVZSSAsP31Y2YY1BBwZucepU+EhhZG8BWJyPU+kf
	ElB1HaJHjQFX1WefHwHNDXUXI/d3Q+u3uhpalQ6eRW5qmvKnQH+qTHGpreBN+XD6iC2XH07F3CM
	/cX/EXGGEc6cFbOOCfXIw9dL/8JdGF6jKx2vIdJXP6i4nzg8AcDgY4qVcoTlBHTZn+5RVaYfnHs
	8q914TtTcQ7HT6PA+p7K/omBVbMOGe0cYAJuw95Q9v/btr6+OU3c244hsCK/fCyroNCA49C5Tfq
	srgH7uT7lRuD1KngckLD+LPCgzaW0qnxsCPN6o3ig90DnNAVm36Er6BYwPSts7DWvO9pYAF++tq
	4nA==
X-Received: by 2002:a17:90b:57ed:b0:3aa:6b5d:9fe4 with SMTP id 98e67ed59e1d1-3b86f36ff80mr500355a91.12.1796756995094;
        Tue, 08 Dec 2026 11:09:55 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:6618:1232::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f885c18sm2657906a91.4.2026.12.08.11.09.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:09:54 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v7] net: dsa: motorcomm: Add limited ACL flow statistics support
Date: Wed,  9 Dec 2026 03:09:21 +0800
Message-ID: <20261208190947.629582-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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
cannot be stopped from installing a rule, even by returning an error
code, and such traffic would never have a chance of reaching the CPU
unless it were captured in hardware. Nor will it get a counter:
software already counts its frames, so a hardware counter would
double-count them.

The counter supports byte and packet modes, but the two are mutually
exclusive. Packet mode is selected here, while the byte-mode code is
kept in case a new API makes it useful later.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
v7:
 - do not assign counter for non-skip_sw rules at all
 - rewording
v6: https://lore.kernel.org/r/20261205053825.3798821-1-mmyangfl@gmail.com
 - fix extack message for double counting case
v5: https://lore.kernel.org/r/20261203175220.3567678-1-mmyangfl@gmail.com
 - warn unsatisfiable stats for non-skip_sw rules via extack
 - emit warnings only after every fallible step
v4: https://lore.kernel.org/r/20261202140644.3402265-1-mmyangfl@gmail.com
 - do not accept DELAYED stats and do not assign counter when DISABLED
v3: https://lore.kernel.org/r/20261130164502.1863422-1-mmyangfl@gmail.com
 - reword commit message
 - fix configuration checks
v2: https://lore.kernel.org/r/20261128031905.1355254-1-mmyangfl@gmail.com
 - do not assign counter for police rules
 - reject explicit delay request
 - update lastused only when the counter changes
v1: https://lore.kernel.org/r/20261126060127.185631-1-mmyangfl@gmail.com
 drivers/net/dsa/motorcomm/chip.c |   1 +
 drivers/net/dsa/motorcomm/chip.h |   3 +
 drivers/net/dsa/motorcomm/tc.c   | 174 ++++++++++++++++++++++++++++++-
 drivers/net/dsa/motorcomm/tc.h   |  18 +++-
 4 files changed, 191 insertions(+), 5 deletions(-)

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
index fc315f1d8f87..fe6cf03a09c8 100644
--- a/drivers/net/dsa/motorcomm/chip.h
+++ b/drivers/net/dsa/motorcomm/chip.h
@@ -424,6 +424,8 @@ enum yt921x_fdb_entry_status {
 /* Custom meters only, not including dedicated port meters (11) */
 #define YT921X_METER_NUM	64
 
+#define YT921X_FLOWSTAT_NUM	64
+
 #define YT921X_LAG_NUM		2
 #define YT921X_LAG_PORT_NUM	4
 
@@ -527,6 +529,7 @@ struct yt921x_priv {
 	u16 eee_ports_mask;
 
 	DECLARE_BITMAP(meters_map, YT921X_METER_NUM);
+	DECLARE_BITMAP(flowstats_map, YT921X_FLOWSTAT_NUM);
 
 	u8 acl_masks[YT921X_ACL_BLK_NUM];
 	struct yt921x_acl_blk *acl_blks[YT921X_ACL_BLK_NUM];
diff --git a/drivers/net/dsa/motorcomm/tc.c b/drivers/net/dsa/motorcomm/tc.c
index e3f057ed580f..468ee42b3058 100644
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
@@ -1040,6 +1045,49 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 	unsigned int i;
 	int res;
 
+	ruleext->stat_applicable = false;
+	ruleext->stat_required = false;
+	if (cls->common.skip_sw) {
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
+		/* Do not reject non-skip_sw rules for their hw_stats: we cannot
+		 * stop software from installing a rule, even by returning an
+		 * error code, and such traffic would never have a chance of
+		 * reaching the CPU unless it were captured in hardware.
+		 *
+		 * Do not assign a counter for a non-skip_sw rule either:
+		 * software already counts its frames, so a hardware counter
+		 * would double-count them.
+		 */
+		flow_action_for_each(i, act, flow_action)
+			if (!(act->hw_stats & FLOW_ACTION_HW_STATS_DISABLED) &&
+			    (act->hw_stats & FLOW_ACTION_HW_STATS_IMMEDIATE) &&
+			    act->hw_stats != FLOW_ACTION_HW_STATS_ANY) {
+				ruleext->stat_required = true;
+				break;
+			}
+	}
+
 	memset(action, 0, 3 * sizeof(*action));
 	flow_action_for_each(i, act, flow_action) {
 		/* The flow action entry carries no mirred control, so there
@@ -1059,6 +1107,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			terminal = true;
 			break;
 		case FLOW_ACTION_DROP:
+			/* FLOWSTAT counts only forwarded frames */
+			ruleext->stat_applicable = false;
+
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				     YT921X_ACL_ACTc_FWD_REDIR;
 			terminal = true;
@@ -1117,6 +1168,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			if (res)
 				return res;
 
+			/* The meter may drop frames that exceed the limit */
+			ruleext->stat_applicable = false;
+
 			action[0] |= YT921X_ACL_ACTa_METER_EN;
 			break;
 		}
@@ -1143,6 +1197,13 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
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
@@ -1208,6 +1269,9 @@ yt921x_acl_rule_ext_parse_flow(struct yt921x_acl_rule_ext *ruleext, int port,
 	yt921x_acl_rule_set_ports(&ruleext->r, ord, BIT(port));
 	ruleext->r.tag = cls->cookie;
 	ruleext->r.type = TC_SETUP_CLSFLOWER;
+	/* Use packet mode, like sja1105 does */
+	ruleext->r.stat_pkt_mode = true;
+	ruleext->r.laststat = 0;
 	return 0;
 }
 
@@ -1281,6 +1345,45 @@ yt921x_acl_reserve(struct yt921x_priv *priv, unsigned int entscnt,
 	return UINT_MAX;
 }
 
+static int
+yt921x_acl_stat(struct yt921x_priv *priv, enum tc_setup_type type,
+		unsigned long tag, u16 ports_mask, struct flow_stats *stats)
+{
+	const struct yt921x_acl_blk *aclblk;
+	struct yt921x_acl_rule *aclrule;
+	unsigned int statid;
+	unsigned int binid;
+	unsigned int blkid;
+	unsigned int entid;
+	u64 diff;
+	u64 stat;
+	int res;
+
+	entid = yt921x_acl_find(priv, type, tag, ports_mask);
+	if (entid == UINT_MAX)
+		return -ENOENT;
+
+	blkid = entid / YT921X_ACL_ENT_PER_BLK;
+	binid = entid % YT921X_ACL_ENT_PER_BLK;
+	aclblk = priv->acl_blks[blkid];
+	aclrule = aclblk->rules[binid];
+
+	if (!(aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN))
+		return -EOPNOTSUPP;
+
+	statid = FIELD_GET(YT921X_ACL_ACTa_FLOWSTAT_ID_M, aclrule->action[0]);
+	res = yt921x_counter_read(priv, YT921X_FLOWSTATn_STAT(statid), &stat);
+	if (res)
+		return res;
+
+	diff = stat - aclrule->laststat;
+	aclrule->laststat = stat;
+	flow_stats_update(stats, aclrule->stat_pkt_mode ? 0 : diff,
+			  !aclrule->stat_pkt_mode ? 0 : diff, 0,
+			  diff ? jiffies : 0, FLOW_ACTION_HW_STATS_IMMEDIATE);
+	return 0;
+}
+
 static int
 yt921x_acl_commit(struct yt921x_priv *priv, unsigned int entid, u8 entsmask)
 {
@@ -1413,9 +1516,13 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
 	}
 
 	if (aclrule->action[0] & YT921X_ACL_ACTa_METER_EN)
-		clear_bit(FIELD_GET(YT921X_ACL_ACTa_METER_ID_M,
-				    aclrule->action[0]),
-			  priv->meters_map);
+		__clear_bit(FIELD_GET(YT921X_ACL_ACTa_METER_ID_M,
+				      aclrule->action[0]),
+			    priv->meters_map);
+	if (aclrule->action[0] & YT921X_ACL_ACTa_FLOWSTAT_EN)
+		__clear_bit(FIELD_GET(YT921X_ACL_ACTa_FLOWSTAT_ID_M,
+				      aclrule->action[0]),
+			    priv->flowstats_map);
 	priv->acl_masks[blkid] &= ~aclrule->mask;
 	kvfree(aclrule);
 	if (!priv->acl_masks[blkid]) {
@@ -1435,6 +1542,7 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	struct yt921x_acl_blk *aclblk;
 	bool use_trap = false;
 	unsigned int meterid;
+	unsigned int statid;
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
@@ -1467,6 +1575,36 @@ yt921x_acl_add(struct yt921x_priv *priv,
 		}
 	}
 
+	if (!ruleext->stat_applicable) {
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
@@ -1507,6 +1645,9 @@ yt921x_acl_add(struct yt921x_priv *priv,
 		aclrule->action[0] |= YT921X_ACL_ACTa_METER_ID(meterid);
 	else
 		aclrule->action[0] &= ~YT921X_ACL_ACTa_METER_EN;
+	if (statid < YT921X_FLOWSTAT_NUM)
+		aclrule->action[0] |= YT921X_ACL_ACTa_FLOWSTAT_EN |
+				      YT921X_ACL_ACTa_FLOWSTAT_ID(statid);
 
 	/* Activate ACL if needed */
 	ctrl = 0;
@@ -1535,8 +1676,18 @@ yt921x_acl_add(struct yt921x_priv *priv,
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
@@ -1548,6 +1699,21 @@ yt921x_acl_add(struct yt921x_priv *priv,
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
index cc53f148d690..9e50285d66f6 100644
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
@@ -349,7 +359,10 @@ struct yt921x_acl_rule {
 	enum tc_setup_type type;
 
 	u32 action[3];
-	bool sw_assisted;
+	u64 laststat;
+
+	bool sw_assisted:1;
+	bool stat_pkt_mode:1;
 
 	u8 mask;
 	struct yt921x_acl_entry entries[YT921X_ACL_ENT_PER_BLK];
@@ -368,6 +381,9 @@ int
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

