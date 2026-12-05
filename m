Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449119;
	b=UXZmxfQyWCk/tKMt7rebEZU1CZH9UwyTfOs+a13SBysxD1VNsmocpGe+6LSTxd6nymbF
	 ZLZ68fn+5/shm/XKUBq1CMeEhEw85QuNYRgPi3e76Y+zJdXHfJsrx3wzsFPEYsqQRZ9ZW
	 ty7I5VLkr3oOT8fjQJl0+ZFcvZiZIcAdjSOUDW18hWV255vNDWJreT+/N9P0TF8FFsFt8
	 hbTliljE4XVIJuQeosOx91r0S3MIUEiyon8ZwPGDmVNSYUEpboPpTAyTmTqu0TpXv5jAw
	 /3Bggv1/Mhkg7c4dE+BS24htspuE6HHhbc1VvaAlvp7K/53kNKpSyfx0wyzfvFOLu9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PFx+uioC4YTGEHapN8SKElUJVmwVavDgA4GFqxvi3S0=;
	b=C07oHLwDg3VZS+C+UsCeXyt25t4Lf8weXRFRH+1B0fexsROToSJcAG8KyiMLFpw0pDa5
	 fLvJKXaRhsFXxMKlwG5XUQ9E2h7D+AzSMvUnnMljgmQzAS+wRSdBze9fiuRLwTh/l3bJw
	 ymB0R0pIZIqpVzcZXZpibVSud+JMFndaoNVapht40sWZWKgfRTpKRP27l6Hfciu7L199z
	 vRMvkvv7pNCj5/x9EqrO/ujzNeRIFL/javpz1KeXYSzJ/wLQWr1hBfpxfgX6k6g11AawB
	 HIMvao5P+ZW6x4LjAEMsEyvFjdBgdVh8qSJs/aiY//VC3SeKuUbFZh4Ia7Sz1VmnOUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4t8rHVO;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAE0606A32D
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 05:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAE0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4t8rHVO
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2382bf051so905716b3a.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 21:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449118; x=1797053918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PFx+uioC4YTGEHapN8SKElUJVmwVavDgA4GFqxvi3S0=;
        b=x4t8rHVOHy0XtF6/aG1nKyHbRrz/iPWQVGWqw5w2SJpWNaOLtvndd62SyjHsHqTnxj
         f0PvXTCGSgU1V+Rwd33yN+zqsEeOk+GUggQC6Ct1jn5eWZCOQKuV0FGhWFq+RxsLd1GA
         bY/CQw4Qdm5tJKfsMq1zGvhIWf0+Gk769tEQopWFIXxIkTUYuY+P2Y7PbXNMTGPzaX+r
         1p2wYzZWY4vYyVjQ9ivnAjhG6X9x+Nm867XM9TUAI1a7PYGqlIZCK52o4aiHDorAMtma
         qB10ifVmhqVbkSKkMtwaGjs9b5+LH3DrZgOPjQ/wn7ZAeBt1MZPqgTjkIYqfrxS8OAjX
         P10Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449118; x=1797053918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PFx+uioC4YTGEHapN8SKElUJVmwVavDgA4GFqxvi3S0=;
        b=P8JP6Aq9oFhsyq3myEqI8bxML1tZS/d7Td2sBiCLskeD2AvkPQSpkLewnIivfw2o3p
         ShdePkyeUENKCZjo/2d4bf9plbi2TiB6wYkXy4wbb7njws6CBbY1+wXrzNEWYFH0kg+b
         pWMxveyFrJkqj+0gknn0jCC0x3SVQheAC3f5c8Bn742u1Q8ZvN9EfQZIDwzGtkJg8axV
         XTjR5Ct9V4NbnbhvAf4OzyDMlawHtIZCqKMqr+ehfXhKmmRcrCM/Y2s8oG2LoDzoeMpl
         uNF5w1yFGS+0ku2s6+VAQuBUjtJKbpn4kBCq/50K+Ro+TOS7w/3tWcB8HbQYwQAwUqj4
         xEvQ==
X-Gm-Message-State: APuU4Z/y1L3mjdFkLmKUCDMoKc+jM6H2uwKJR4uK1nZJ/zx71ukf426N
	JEMYx+Wt6cuzaAYnluzLbwTOYZn+GEnAiHklYc4/iKd9JPb86fSM6ZcDjkgLAkMk
X-Gm-Gg: AZFdTZejS8R4HtXsfdVgVkIbixE7HDaxs9wtwaBV3M0YiUj8iXJLIA0FoLSQtK5fIc6
	N2HyGdywY9dryaUmZuLYtMs7BRh9pjauyiLHzC3aXyJvf8RS60ldPAFvS5JA1sKi3Gp/fRJ9q8x
	1aAM4GQSl2ne2hW6p/nabFRb85HLRtHnVFdBgJ2ir/g5cf9NBpLn7L3AheItwV5UmscbkTMO6ck
	8t1QY2hcr2FnS8f1Dig8TOGQ2l9s8HLs4sTafCnjVIit6DPZ5Fm+MY+WOEGZpFYNHh6YCK3hwHd
	RDx7vrKV4xVUPmroaZ7Px3zy5PWaaGlQnpWcgMt7v4ktkmr5PpIbZY/2neOQAGCsXLv/aQeor2H
	UL4q+vtZanYWgjKgN9SbgRrfCZOuDWRWzhGlXmfOQN8wh3ru6t29ZyC/LctXjFJRQB1rVLW0jZs
	W/gkzXfNzaDvrZIrNGRSJqR0hN3F0D5Nrivs7xCt/N5Sk078ynrWu4WvWiCbAcNCA5rTvz98SrA
	5Zind1WwIrPjlw8/X/gzTTpIlGT5GN5WZDQ4L7Nqa6CKpjwvPVV1WAOklXKcUuDoKA1sGHGpqLA
	t+SI9ze6rsSLS36ErGvqXDnjJyayfTMEctIdDgWXs06Y8whrqDTQ8yk=
X-Received: by 2002:a05:6a00:a245:b0:89e:99a6:4671 with SMTP id d2e1a72fcca58-8de2e0efc16mr3687153b3a.36.1796449118016;
        Fri, 04 Dec 2026 21:38:38 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm2855673b3a.13.2026.12.04.21.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:38:37 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v6] net: dsa: motorcomm: Add limited ACL flow statistics support
Date: Sat,  5 Dec 2026 13:38:15 +0800
Message-ID: <20261205053825.3798821-1-mmyangfl@gmail.com>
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

The hardware supports flow statistics, which might be used to implement
.cls_flower_stats(). However, the number of flow counters is limited,
and the hardware counter only counts frames passed by the rule. Assign a
counter if feasible, and reject skip_sw rules with an unsatisfiable
stats configuration.

Non-skip_sw rules are never refused for hw_stats configuration: we
cannot stop software from installing them, even with an error code; such
traffic would never have a chance reaching CPU if not captured from the
hardware. When a requested statistic cannot be provided, the rule is
installed without a counter and warns via extack.

The counter supports byte and packet mode, but they are mutually
exclusive. Choose packet mode here but keep the code for byte mode, in
case you change your mind or a new API is available later.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
v6:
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
 drivers/net/dsa/motorcomm/tc.c   | 220 ++++++++++++++++++++++++++++++-
 drivers/net/dsa/motorcomm/tc.h   |  18 ++-
 4 files changed, 237 insertions(+), 5 deletions(-)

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
index e3f057ed580f..9baa48b1a0d5 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -561,10 +561,26 @@ static struct yt921x_udf_map yt921x_udf_maps[] = {
 	{YT921X_UDF_TYPE_L4, 0},
 };
 
+enum yt921x_acl_warn_msg {
+	YT921X_ACL_WARN_NONE,
+	YT921X_ACL_WARN_HW_STATS_MIXED,
+	YT921X_ACL_WARN_HW_STATS_UNSUPPORTED_TYPE,
+	YT921X_ACL_WARN_HW_STATS_UNAVAILABLE,
+	YT921X_ACL_WARN_HW_STATS_SW_COUNTED,
+	YT921X_ACL_WARN_HW_STATS_EXHAUSTED,
+};
+
 struct yt921x_acl_rule_ext {
 	struct yt921x_acl_rule r;
 
 	struct yt921x_marker marker;
+
+	unsigned char warn_msg;
+
+	/* acquire a counter if possible */
+	bool stat_applicable:1;
+	/* HW stats requested */
+	bool stat_required:1;
 };
 
 static int
@@ -1034,13 +1050,33 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 	u32 *action = ruleext->r.action;
 	bool seen_priority = false;
 	bool seen_police = false;
+	bool stat_veto = false;
 	bool terminal = false;
 	bool redir = false;
 	const char *reason;
 	unsigned int i;
 	int res;
 
+	ruleext->warn_msg = 0;
+
+	/* Do not reject non-skip_sw rules for hw_stats: we can't stop software
+	 * from installing rules, such traffic would never have a chance
+	 * reaching CPU if not captured from the hardware.
+	 */
+	if (!flow_action_mixed_hw_stats_check(flow_action,
+					      !cls->common.skip_sw ? NULL :
+					      extack)) {
+		if (cls->common.skip_sw)
+			return -EOPNOTSUPP;
+
+		stat_veto = true;
+		ruleext->warn_msg = YT921X_ACL_WARN_HW_STATS_MIXED;
+	}
+
 	memset(action, 0, 3 * sizeof(*action));
+	ruleext->stat_applicable = false;
+	ruleext->stat_required = false;
+
 	flow_action_for_each(i, act, flow_action) {
 		/* The flow action entry carries no mirred control, so there
 		 * is no way to tell whether software would continue past a
@@ -1052,6 +1088,22 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			goto fallback;
 		}
 
+		if (act->hw_stats & FLOW_ACTION_HW_STATS_DISABLED) {
+			stat_veto = true;
+		} else if (act->hw_stats & FLOW_ACTION_HW_STATS_IMMEDIATE) {
+			ruleext->stat_applicable = true;
+			ruleext->stat_required |= act->hw_stats !=
+						  FLOW_ACTION_HW_STATS_ANY;
+		} else if (cls->common.skip_sw) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Unsupported action HW stats type");
+			return -EOPNOTSUPP;
+		} else {
+			stat_veto = true;
+			if (!ruleext->warn_msg)
+				ruleext->warn_msg = YT921X_ACL_WARN_HW_STATS_UNSUPPORTED_TYPE;
+		}
+
 		switch (act->id) {
 		case FLOW_ACTION_ACCEPT:
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
@@ -1059,6 +1111,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			terminal = true;
 			break;
 		case FLOW_ACTION_DROP:
+			/* FLOWSTAT only counts passed frames */
+			stat_veto = true;
+
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				     YT921X_ACL_ACTc_FWD_REDIR;
 			terminal = true;
@@ -1117,6 +1172,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			if (res)
 				return res;
 
+			/* Meter may drop the exceeded frames */
+			stat_veto = true;
+
 			action[0] |= YT921X_ACL_ACTa_METER_EN;
 			break;
 		}
@@ -1136,6 +1194,7 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				     YT921X_ACL_ACTc_FWD_TRAP;
 			terminal = true;
+			redir = false;
 			break;
 		}
 
@@ -1143,7 +1202,34 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			break;
 	}
 
+	/* Software counts frames for non-skip_sw rules; a hardware counter
+	 * would double count. Do not assign a counter if frames may flow to
+	 * CPU.
+	 */
+	if (!cls->common.skip_sw && !redir)
+		stat_veto = true;
+	if (stat_veto)
+		ruleext->stat_applicable = false;
+	if (ruleext->stat_required && !ruleext->stat_applicable) {
+		if (cls->common.skip_sw) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "HW stats not available for rules that may drop frames");
+			return -EOPNOTSUPP;
+		}
+
+		/* Do not reject non-skip_sw rules for hw_stats, see above */
+		if (!ruleext->warn_msg) {
+			if (redir)
+				ruleext->warn_msg =
+					YT921X_ACL_WARN_HW_STATS_UNAVAILABLE;
+			else
+				ruleext->warn_msg =
+					YT921X_ACL_WARN_HW_STATS_SW_COUNTED;
+		}
+	}
+
 	ruleext->r.sw_assisted = !cls->common.skip_sw;
+
 	return 0;
 }
 
@@ -1208,6 +1294,9 @@ yt921x_acl_rule_ext_parse_flow(struct yt921x_acl_rule_ext *ruleext, int port,
 	yt921x_acl_rule_set_ports(&ruleext->r, ord, BIT(port));
 	ruleext->r.tag = cls->cookie;
 	ruleext->r.type = TC_SETUP_CLSFLOWER;
+	/* Align with sja1105 */
+	ruleext->r.stat_pkt_mode = true;
+	ruleext->r.laststat = 0;
 	return 0;
 }
 
@@ -1281,6 +1370,45 @@ yt921x_acl_reserve(struct yt921x_priv *priv, unsigned int entscnt,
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
@@ -1413,9 +1541,13 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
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
@@ -1431,10 +1563,12 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	       struct netlink_ext_ack *extack)
 {
 	unsigned int entscnt = hweight8(ruleext->r.mask);
+	unsigned int warn_msg = ruleext->warn_msg;
 	struct yt921x_acl_rule *aclrule;
 	struct yt921x_acl_blk *aclblk;
 	bool use_trap = false;
 	unsigned int meterid;
+	unsigned int statid;
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
@@ -1467,6 +1601,38 @@ yt921x_acl_add(struct yt921x_priv *priv,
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
+					   "No more flowstats, but HW stats requested");
+			return -EOPNOTSUPP;
+		} else if (!warn_msg) {
+			warn_msg = YT921X_ACL_WARN_HW_STATS_EXHAUSTED;
+		}
+	}
+
 	/* Prepare acl block ctrlblk */
 	blkid = entid / YT921X_ACL_ENT_PER_BLK;
 	binid = entid % YT921X_ACL_ENT_PER_BLK;
@@ -1507,6 +1673,9 @@ yt921x_acl_add(struct yt921x_priv *priv,
 		aclrule->action[0] |= YT921X_ACL_ACTa_METER_ID(meterid);
 	else
 		aclrule->action[0] &= ~YT921X_ACL_ACTa_METER_EN;
+	if (statid < YT921X_FLOWSTAT_NUM)
+		aclrule->action[0] |= YT921X_ACL_ACTa_FLOWSTAT_EN |
+				      YT921X_ACL_ACTa_FLOWSTAT_ID(statid);
 
 	/* Activate ACL if needed */
 	ctrl = 0;
@@ -1535,8 +1704,36 @@ yt921x_acl_add(struct yt921x_priv *priv,
 		priv->ports[o].acl_cnt++;
 
 	if (meterid < YT921X_METER_NUM)
-		set_bit(meterid, priv->meters_map);
+		__set_bit(meterid, priv->meters_map);
+	if (statid < YT921X_FLOWSTAT_NUM)
+		__set_bit(statid, priv->flowstats_map);
 	priv->acl_masks[blkid] |= aclrule->mask;
+
+	/* Warn after every fallible step, so a failure does not carry an
+	 * unrelated warning message.
+	 */
+	switch (warn_msg) {
+	case YT921X_ACL_WARN_HW_STATS_MIXED:
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Mixing HW stats types for actions is not supported");
+		break;
+	case YT921X_ACL_WARN_HW_STATS_UNSUPPORTED_TYPE:
+		NL_SET_ERR_MSG_MOD(extack, "Unsupported action HW stats type");
+		break;
+	case YT921X_ACL_WARN_HW_STATS_UNAVAILABLE:
+		NL_SET_ERR_MSG_MOD(extack,
+				   "HW stats not available for rules that may drop frames");
+		break;
+	case YT921X_ACL_WARN_HW_STATS_SW_COUNTED:
+		NL_SET_ERR_MSG_MOD(extack,
+				   "HW stats disabled, otherwise software would double count");
+		break;
+	case YT921X_ACL_WARN_HW_STATS_EXHAUSTED:
+		NL_SET_ERR_MSG_MOD(extack,
+				   "No more flowstats, HW stats disabled");
+		break;
+	}
+
 	return 0;
 
 err:
@@ -1548,6 +1745,21 @@ yt921x_acl_add(struct yt921x_priv *priv,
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

