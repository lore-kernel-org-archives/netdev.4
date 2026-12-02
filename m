Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220414;
	b=pp9COKXT2xUXd9P1CviDTbmk9WCi87OoJTbZdhOIqI6ZGL08iVEpwFHbvBLnFlbPhhfa
	 OFWLVKZ93D1sNIPpX+ROZRcuAoG7NoPvjwuJS8h1Cbci5KOLXBIw2fFDyZG++hhTyMH7Z
	 Isi53BxaX/M4a9yStcnAAL4V10f/FLNARLj0N/5oIFNBbYWZ3zjBv4Nl8ayi9Rdy9hE5D
	 IQeIYr+c9tGm66138l8ZHmUdbZ/GNGDimwts9Wim+DivNFYqlQwJcy3Ut2ep8SZW1uTpT
	 W+gaGqDoSKr0kl9wayiSV2i1o/SINuGYksvjdHTIBW/EwZhCdBBckz/Lxvk/OFPRKCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=J0ZCqrDePSxmDKjvs4NmmyobFnM1YrwIFuJe0BCqeFI=;
	b=IIhEFT0lal9aX549cDDdUW4VKhVFbI6HTynDOd0ViR+gBSMTqftQTq7lPGSNa4HiH5KC
	 6GDs+Yd7kjMWJE9cn6VU5noXCgpuudesGQ1CK0zw6zRH0aS6JrV6+9F7hcFyHqcuoXrBK
	 /gf4PtGtwO2gX22trIDPnlYzq4vmTOelZWBjxpOFiOqGB2A/AFofZ9hOOC9JWLqt9tWmu
	 LMQuMDlN4p+HCDvwGNp+UiQQuTKch0ISnA723YT5voQqnrQOp2yAZInx070jGs3Z/ZOXR
	 +m1MyeHoLq7hV1zTZJnTFYogXg9z6IPrcY0AT1konZnLXAkA50NpHg7M+MJ6ecPMvLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cON56Eie;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A7B606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 14:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cON56Eie
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so2930860b3a.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 06:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220413; x=1796825213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0ZCqrDePSxmDKjvs4NmmyobFnM1YrwIFuJe0BCqeFI=;
        b=cON56Eie30rK2qHtQlM3+piOcryPtk2N98yoSWLvw5wtRNaq+zMzBr6E6QqqoH+nYE
         SwB4yfK27T+73wTWoJV8lR5hIaMvdZMJkYY+RM5C+DpKjjgrAAtvi1ZNeUa09uT7omuS
         RbmHe1rLvxeS7Q+qHg9tZwRQuemNMNjGUyoXuBN4PAs+qsSzg/5oGTGVV4OKx1gkrs+V
         5qU68OJ1JJ5GtXdgjIUUMhueiIQdDYG4LtQZdmJcVFlCBskmniVI8u8aE9/dveT3exTV
         /vgD/tSidBTkE74NI3kXo1GHk+eBz+dC1yPT+7UkyXW6y3xd+QD/ruh1HF5cqFCfKRSG
         pgDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220413; x=1796825213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0ZCqrDePSxmDKjvs4NmmyobFnM1YrwIFuJe0BCqeFI=;
        b=zO4c2xKChayWFEbo3NIpOWpiNbBxME6PLeeSTWH/5RkRAG4XaHAyBUsZ5P8ALavLdi
         +SE3/GRHxp1r5biDcQBjFuN+yXua53q0tdtOE/3ubFoh5IS96QSGl82AB4SgkqudXDTZ
         iodgM8lX5VTCTFXIfigjH9OH717l4UytH85W243v842WOjI7O8dfXwp4xRchwGQNy1za
         yyXxnyhk2djH2EAHm1HZwuXTaOmhW0Lc2bBO6rHZtaPk02oMmp2d+9tyYnv3PAs0ZwOQ
         fBWFb5GZebgxMe9ErNe1lWp0zz6og53zqIp8vkftrIDehnRJn2CNUir7w/3ybWJpbREB
         oESQ==
X-Gm-Message-State: APuU4Z8f81jWEgP2B7ui3NdtyDIo0ZMsoPC0uNpsmcO9wxebGwIKWXkL
	7IzpQ+Mgzx3yhajBKge7dIgFEE/SKSaaxfe1guVYpF/8tdDXBNi4m7UmyZ59Hw==
X-Gm-Gg: AZFdTZe4bqRVZNKqLg3TZyKejwq7CO6//ddyAzghmqioKFKQKxFMOmyWCNmw2hoycLZ
	rAFD/JZxbT/XxVRp7Q5TqCQGWc6gqjO46YpR8yDSYuqz3NY6qSwYs72P7iN5TWkG+7T90yCPHXA
	iBQFPdHdZ62vudzezjQEfQoT0POQZEA2O8MiSIVHXfugBIRojLnHKv/EeVjE+gBdQMOpN4+4L7F
	TVoxjYVfNSr5Z08RmvHOdu6pEExbQFKfzZI7BaG1wlDKM44FCxuFmSQa/NiVVn1UlxQldpX8L5D
	sq0z7PwsTIlilAzkDIfBOomMj0qJGbc4wIqUoAnW3vOx7Zb1fQivcdkyd/V8L2Z8liyrAy4WCR+
	9vOre9ZxREiUBOTKSoWinmF/F1qEHWoQ1OmzQF3P+3l8MmPWy9w5rWI5yGTHTz1udR4f5DPt4w3
	IoPKJObsqSyX45z5nMCkZXKXlQtKlSdFAFjddkxpjh/cB9LpMXIcy9akrxBI6+zFEXkEtAEx8Yq
	EbPOM46b/PBhjrNToFtQzmDesEfufVOpChAAHW0j+d/mnC5SIEdjwQi9JsYEW9pnxoSoPPBYHjy
	q3ALHwIXj2jBJB40ohbcqAOUmdDhvdb3Xi23sTRceYfa9KTw6JXEXhs=
X-Received: by 2002:a05:6300:2201:b0:3eb:b9e1:4341 with SMTP id adf61e73a8af0-4014ed57644mr43529194637.67.1796220412926;
        Wed, 02 Dec 2026 06:06:52 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:7680:d30::4d0:13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0332bfsm22438792a12.22.2026.12.02.06.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:06:52 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v4] net: dsa: motorcomm: Add limited ACL flow statistics support
Date: Wed,  2 Dec 2026 22:06:35 +0800
Message-ID: <20261202140644.3402265-1-mmyangfl@gmail.com>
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
hardware. When no counter is left, a non-skip_sw rule which explicitly
requested statistics is trapped to software, keeping both the
forwarding and the counting.

The counter supports byte and packet mode, but they are mutually
exclusive. Choose packet mode here but keep the code for byte mode, in
case you change your mind or a new API is available later.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
v4:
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
 drivers/net/dsa/motorcomm/tc.c   | 167 ++++++++++++++++++++++++++++++-
 drivers/net/dsa/motorcomm/tc.h   |  18 +++-
 4 files changed, 184 insertions(+), 5 deletions(-)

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
index e3f057ed580f..043269f41fbc 100644
--- a/drivers/net/dsa/motorcomm/tc.c
+++ b/drivers/net/dsa/motorcomm/tc.c
@@ -565,6 +565,11 @@ struct yt921x_acl_rule_ext {
 	struct yt921x_acl_rule r;
 
 	struct yt921x_marker marker;
+
+	/* acquire a counter if possible */
+	bool stat_applicable:1;
+	/* HW stats requested */
+	bool stat_required:1;
 };
 
 static int
@@ -1034,13 +1039,25 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 	u32 *action = ruleext->r.action;
 	bool seen_priority = false;
 	bool seen_police = false;
+	bool stat_veto = false;
 	bool terminal = false;
 	bool redir = false;
 	const char *reason;
 	unsigned int i;
 	int res;
 
+	/* Do not reject non-skip_sw rules for hw_stats: we can't stop software
+	 * from installing rules, such traffic would never have a chance
+	 * reaching CPU if not captured from the hardware.
+	 */
+	if (cls->common.skip_sw &&
+	    !flow_action_mixed_hw_stats_check(flow_action, extack))
+		return -EOPNOTSUPP;
+
 	memset(action, 0, 3 * sizeof(*action));
+	ruleext->stat_applicable = false;
+	ruleext->stat_required = false;
+
 	flow_action_for_each(i, act, flow_action) {
 		/* The flow action entry carries no mirred control, so there
 		 * is no way to tell whether software would continue past a
@@ -1052,6 +1069,21 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			goto fallback;
 		}
 
+		if (act->hw_stats & FLOW_ACTION_HW_STATS_DISABLED) {
+			stat_veto = true;
+		} else if (act->hw_stats & FLOW_ACTION_HW_STATS_IMMEDIATE) {
+			ruleext->stat_applicable = true;
+			ruleext->stat_required |= act->hw_stats !=
+						  FLOW_ACTION_HW_STATS_ANY;
+		} else if (!cls->common.skip_sw) {
+			/* Keep the rule offloaded, just without a counter */
+			stat_veto = true;
+		} else {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Unsupported action HW stats type");
+			return -EOPNOTSUPP;
+		}
+
 		switch (act->id) {
 		case FLOW_ACTION_ACCEPT:
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
@@ -1059,6 +1091,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			terminal = true;
 			break;
 		case FLOW_ACTION_DROP:
+			/* FLOWSTAT only counts passed frames */
+			stat_veto = true;
+
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				     YT921X_ACL_ACTc_FWD_REDIR;
 			terminal = true;
@@ -1117,6 +1152,9 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			if (res)
 				return res;
 
+			/* Meter may drop the exceeded frames */
+			stat_veto = true;
+
 			action[0] |= YT921X_ACL_ACTa_METER_EN;
 			break;
 		}
@@ -1136,6 +1174,7 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			action[2] |= YT921X_ACL_ACTc_FWD_EN |
 				     YT921X_ACL_ACTc_FWD_TRAP;
 			terminal = true;
+			redir = false;
 			break;
 		}
 
@@ -1143,7 +1182,24 @@ yt921x_acl_rule_ext_parse_flow_action(struct yt921x_acl_rule_ext *ruleext,
 			break;
 	}
 
+	/* Software counts frames for non-skip_sw rules; a hardware counter
+	 * would double count those. Do not assign a counter if the frames may
+	 * flow to CPU.
+	 */
+	if (!cls->common.skip_sw && !redir)
+		stat_veto = true;
+	if (stat_veto)
+		ruleext->stat_applicable = false;
+	/* Do not reject non-skip_sw rules for hw_stats, see above */
+	if (cls->common.skip_sw && ruleext->stat_required &&
+	    !ruleext->stat_applicable) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "HW stats not available for rules that may drop frames");
+		return -EOPNOTSUPP;
+	}
+
 	ruleext->r.sw_assisted = !cls->common.skip_sw;
+
 	return 0;
 }
 
@@ -1208,6 +1264,9 @@ yt921x_acl_rule_ext_parse_flow(struct yt921x_acl_rule_ext *ruleext, int port,
 	yt921x_acl_rule_set_ports(&ruleext->r, ord, BIT(port));
 	ruleext->r.tag = cls->cookie;
 	ruleext->r.type = TC_SETUP_CLSFLOWER;
+	/* Align with sja1105 */
+	ruleext->r.stat_pkt_mode = true;
+	ruleext->r.laststat = 0;
 	return 0;
 }
 
@@ -1281,6 +1340,45 @@ yt921x_acl_reserve(struct yt921x_priv *priv, unsigned int entscnt,
 	return UINT_MAX;
 }
 
+static int
+yt921x_acl_stat(struct yt921x_priv *priv, enum tc_setup_type type,
+		unsigned long tag, u16 ports_mask, struct flow_stats *stats)
+{
+	struct yt921x_acl_rule *aclrule;
+	const struct yt921x_acl_blk *aclblk;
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
@@ -1413,9 +1511,13 @@ yt921x_acl_del(struct yt921x_priv *priv, enum tc_setup_type type,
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
@@ -1435,6 +1537,7 @@ yt921x_acl_add(struct yt921x_priv *priv,
 	struct yt921x_acl_blk *aclblk;
 	bool use_trap = false;
 	unsigned int meterid;
+	unsigned int statid;
 	unsigned int binid;
 	unsigned int blkid;
 	unsigned int entid;
@@ -1467,6 +1570,42 @@ yt921x_acl_add(struct yt921x_priv *priv,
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
+		} else if (ruleext->stat_required) {
+			if (!ruleext->r.sw_assisted) {
+				NL_SET_ERR_MSG_MOD(extack,
+						   "No more flowstats, but HW stats requested");
+				return -EOPNOTSUPP;
+			}
+			use_trap = true;
+		} else {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "No more flowstats, HW stats disabled");
+		}
+	}
+
 	/* Prepare acl block ctrlblk */
 	blkid = entid / YT921X_ACL_ENT_PER_BLK;
 	binid = entid % YT921X_ACL_ENT_PER_BLK;
@@ -1507,6 +1646,9 @@ yt921x_acl_add(struct yt921x_priv *priv,
 		aclrule->action[0] |= YT921X_ACL_ACTa_METER_ID(meterid);
 	else
 		aclrule->action[0] &= ~YT921X_ACL_ACTa_METER_EN;
+	if (statid < YT921X_FLOWSTAT_NUM)
+		aclrule->action[0] |= YT921X_ACL_ACTa_FLOWSTAT_EN |
+				      YT921X_ACL_ACTa_FLOWSTAT_ID(statid);
 
 	/* Activate ACL if needed */
 	ctrl = 0;
@@ -1535,7 +1677,9 @@ yt921x_acl_add(struct yt921x_priv *priv,
 		priv->ports[o].acl_cnt++;
 
 	if (meterid < YT921X_METER_NUM)
-		set_bit(meterid, priv->meters_map);
+		__set_bit(meterid, priv->meters_map);
+	if (statid < YT921X_FLOWSTAT_NUM)
+		__set_bit(statid, priv->flowstats_map);
 	priv->acl_masks[blkid] |= aclrule->mask;
 	return 0;
 
@@ -1548,6 +1692,21 @@ yt921x_acl_add(struct yt921x_priv *priv,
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

