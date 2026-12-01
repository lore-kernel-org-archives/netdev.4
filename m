Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160299;
	b=ie2sZKcAkqtOgmB+USQB6RmzAg26nGLM4hEi0MoDGPKZkyv47dRggKymWer5yPLQ7xol
	 mkzuKVtCDCODLuEv/82IYXeLnHwwAMAz8UxN3b0MJPYBw591HED/bFhpkkaHk19nL3ens
	 nAj2pgt5uG5SaTtXg8daITSxEZpTynM9DX5subE8SeFoElv6XXtQCmHOVyplrqB57B4z3
	 NOSnqxsbup0j4DFMm5+Z5kmHsjXywaK7wZtl7fUN3Pe8lVnWxtg008FXGwwvCmWYZvDmQ
	 i0ubQqxX9bzEgHYfpAmCrsNd42VrNhSQOo+aJYv0y7ikWX2LFnTzbl5+jONjc7WoEzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NRyifO5iSotKaq/o36WJTSBl7ODoWawNsSti8c6gFE8=;
	b=Fe5viZdLAFvRr+yLSmzmrRY9EH3M92kmPQihxvi1ibmVQGAHmt2C04rA5UI70I+Vmmeh
	 eeACjEeCd1/ZGPjkMKzdh0gbQqJJaRQCOik+O/q0vgpxn1qwcR5XqVRwNGQBW7QOUDpCn
	 bQg2eWRQNhF4s72PXn/PBfSmcduvum0EXOs6Ib9wkSanFMuYFwL+bbTxe+fdbJc97YAfM
	 TxGKJv9iSk/n2wIZlqOaHyKtNyfAG7aH33M64O5hjrRKMt8RSQBr7Q9s12AWqmX0b6GTj
	 M6I5S9nOvCM1BvPzmHGMF2bCrwYTOraa69BhY7m6Ivo32rWW/OWBbwy9l9bJhkYzSiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Os+fOKeT;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0985606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 21:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0985606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Os+fOKeT
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8629c7cc36eso6931538a34.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 13:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160298; x=1796765098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NRyifO5iSotKaq/o36WJTSBl7ODoWawNsSti8c6gFE8=;
        b=Os+fOKeTBM8ddADNAqb60znnYgJ+24kghWz3JbtkmgAEcxBvlUEvYvx+sCilKoYep3
         +91LQZ6113vcHPL66iCksydLkKQyH5lBiSDYY8nNRu2/WcLopfJqs92BQS1c9vBc4NwV
         IH5J4P0uiKJKVwoD9d0lotzAhMWT94PQbV//k929bi+vaFjt+qXzdXI6PWEBK9tv8Kq1
         A+IXIoTCZZMyQWkBpLQ+1FNmVfdYaBoV2lstiEdZ3zhVgOCDuvryYFS/NJbKgHhigLdE
         uEi+RS7oXOFf4qtX4ituYhhve+K8N+R68Y4fFKsHWRTBC6WjHP1TCyBVguTtnUoDorlO
         mOrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160298; x=1796765098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRyifO5iSotKaq/o36WJTSBl7ODoWawNsSti8c6gFE8=;
        b=aXzYQOTZiF859+o1W5bcL1ZbilLJQjUFfuFhjS2i/4vtr+2L4aYd0/EyZCPa4nDgd7
         gpEO39vY/yykno5qK0cYcipNXKeOekK3nGVIH1brPtitGtENwDbLtTQ69pZgvKnJvo78
         QtEv7xLlV+CWkGcGJ7MyGigoF5ledTZGsYHF8u+KNICWZPTvl8zf6Z6RcoNx0irMm1R/
         z+Ku1TFg2o9Bfe06Wp0HPk3YnnQO7d2Ts7FJAuMyrBVAYSIbyJVei/6qOzDXd3mXrqZv
         ire0ZILVN4Gxc2S1M2HgYcSad2SworqJqssnV6lN/0s2POjHxu9MoIGLqKZ9UD9+FdXL
         uSfQ==
X-Gm-Message-State: APuU4Z9VxIZAhP4n39ld44nZU0vlYqOx9rVMAphgVP3rxWtIbaoLXaD4
	oAX4NdDqM1l7NP3T7na/Mt6E3MAr0rPSE/qqHA+yREQQNqZ8uVDFBRi6ImTiag==
X-Gm-Gg: AZFdTZfHShY/v5/uKp6K8dCk2iOfssut3PRQ6KuEu3NwYAZjwiuxSaOp/4lkIDDEFNI
	8rkXoRWSiBz+PLXf895JVPer2Kv9yYET6mWFfxu+oEBAExgSeg17WZUE73hoD7D1zt22D58A5Lm
	8znZ3RWSywsCAJXslAz59nDfHULcp1BCT3fzYYRSJAAsqpxp9GCQivCwOjuJZ6qaiV41wgiH8Yc
	WhNeM/7dxzkYcdxkoGpUk3O6vcDR5rHvG4zwdolwEtRKRYPXk9IK9qwU0y4GhyyxayRyw9Sl9Uo
	SI8Lw6N93nM5KTpU+oX7I1YbVmI7W61GVjJ2eYU+/NldzNkJ8AAYKh48HTUbhRP4Tpi5aAwLSjg
	50c8iImDg0ADLbbNLsWJ1DDi0BDKWSUWtE2gcXTXZHbTXxsj1kJ5bJw5kRNyNvEw0z6z5WgHd2T
	aq1LzOmma7nChNhjh6Dxt3LWNjzXa/mBCYrhfzBG/i38iP02THW80NnfYvDPbh7hdGMMrCqndkQ
	9LDp2gw1Qo/MBFtFDBu6VoCoNflRO7AwS3RgXoMUYe69Md3S2CcRd9X3j0jg2v4YmRGYjgN82Au
	o4iXpDu+aelKawEom/DlHSWanVc=
X-Received: by 2002:a05:6830:438e:b0:862:cfd7:747 with SMTP id 46e09a7af769-863152cdcf1mr43081687a34.2.1796160297713;
        Tue, 01 Dec 2026 13:24:57 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:4e::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f6da9sm27517918a34.15.2026.12.01.13.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:24:57 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: saeedm@nvidia.com,
	leon@kernel.org,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	cjubran@nvidia.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mohsin.bashr@gmail.com,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v4] net: mlx5: Allow police as the last action of a TC rule
Date: Tue,  1 Dec 2026 13:24:55 -0800
Message-ID: <20261201212455.2836814-1-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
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

From: Mohsin Bashir <hmohsin@meta.com>

In switchdev mode, mlx5 does not offload a rule where police is the last
action, although TC needs no other action for such a rule. The upcoming
selftest series relies on these rules. With nothing after police, the
police result alone decides where the packet goes, so each result must
be offloaded as TC executes it. The driver does not do that today. An ok
result is handled as pipe and runs the actions after police, a pipe
result always returns to the post action table, and a jump is counted
from police while TC counts it from the start of the action list. A rate
police is also rejected by verify_attr_actions(), as its forward to the
post meter table is added only after the check.

Make the offloaded rule behave as it does in TC. An ok result ends
processing in TC. A pipe result does the same when police is the last
action. Send both to the end of the TC chains as the driver already does
for gact ok. For jump, offload only the case where police is the first
action, no pedit or police is skipped, and no action follows itself. The
driver counts a jump in flow action entries and merges only consecutive
entries of the same action, so a pedit with both set and add keys counts
more than once, and an action repeated in a row counts once. A skipped
police takes over the jump. Reject the rest. Existing rules where police
is followed by other actions also change. An ok result now accepts the
packet instead of running those actions. Finally set the forward to the
post meter table while parsing police. This is already done for police
with mtu and lets a police-only rule pass verify_attr_actions().

Tested on a ConnectX-7 in switchdev mode with the commands below. The
hardware drop counter showed that the rules are offloaded and limit the
traffic to the configured rate, that the second police only sees the
packets conforming to the first, and that the jump lands on its target.

  tc filter add dev eth0 ingress pref 100 protocol ipv6 flower skip_sw \
    ip_proto udp dst_port 5201 \
    action police rate 100mbit burst 1m conform-exceed drop/ok

  tc filter add dev eth0 ingress pref 100 protocol ipv6 flower skip_sw \
    ip_proto udp dst_port 5201 \
    action police rate 200mbit burst 1m conform-exceed drop/pipe \
    action police rate 100mbit burst 1m conform-exceed drop/pipe

  tc filter add dev eth0 ingress pref 100 protocol ipv6 flower skip_sw \
    ip_proto udp dst_port 5201 \
    action police rate 100mbit burst 1m conform-exceed drop / jump 2 \
    action drop action ok

Cc: Carolina Jubran <cjubran@nvidia.com>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
Changelog:
v4:
  - Reject only a skipped pedit or police, instead of allowing only
    skipped actions that are all drop or all ok, as suggested by Mark:
    https://lore.kernel.org/netdev/c5ad051b-5ae8-47d7-ab90-c3853a379335@nvidia.com
v3: https://lore.kernel.org/netdev/20261124220251.776944-1-mohsin.bashr@gmail.com
v2: https://lore.kernel.org/netdev/20261119040010.1405900-1-mohsin.bashr@gmail.com
v1: https://lore.kernel.org/netdev/20261117031337.4126403-1-mohsin.bashr@gmail.com
---
 .../mellanox/mlx5/core/en/tc/act/police.c     | 59 ++++++++++++++++++-
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 26 +++++---
 2 files changed, 75 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/police.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/police.c
index 1bd1c94fb977..1e6babff8b2b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/police.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/police.c
@@ -37,6 +37,52 @@ static int police_act_validate(const struct flow_action_entry *act,
 	return 0;
 }
 
+static bool
+police_act_can_offload_jump(struct mlx5e_tc_act_parse_state *parse_state,
+			    const struct flow_action_entry *act,
+			    int act_index, u32 target)
+{
+	const struct flow_action *flow_action = parse_state->flow_action;
+	struct netlink_ext_ack *extack = parse_state->extack;
+	const struct flow_action_entry *prev, *entry;
+	u32 i;
+
+	if (act_index) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Jump is only supported when police is the first action");
+		return false;
+	}
+
+	if (!target || target >= flow_action->num_entries) {
+		NL_SET_ERR_MSG_MOD(extack, "Jump target must be a later action");
+		return false;
+	}
+
+	prev = act;
+	for (i = 1; i <= target; i++) {
+		entry = &flow_action->entries[i];
+
+		if (i < target &&
+		    (entry->id == FLOW_ACTION_MANGLE ||
+		     entry->id == FLOW_ACTION_ADD ||
+		     entry->id == FLOW_ACTION_POLICE)) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Jump over a pedit or police action is not supported");
+			return false;
+		}
+
+		if (entry->id == prev->id && entry->hw_index == prev->hw_index) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Jump over the same action twice in a row is not supported");
+			return false;
+		}
+
+		prev = entry;
+	}
+
+	return true;
+}
+
 static bool
 tc_act_can_offload_police(struct mlx5e_tc_act_parse_state *parse_state,
 			  const struct flow_action_entry *act,
@@ -49,6 +95,16 @@ tc_act_can_offload_police(struct mlx5e_tc_act_parse_state *parse_state,
 	if (err)
 		return false;
 
+	if (act->police.exceed.act_id == FLOW_ACTION_JUMP &&
+	    !police_act_can_offload_jump(parse_state, act, act_index,
+					 act->police.exceed.extval))
+		return false;
+
+	if (act->police.notexceed.act_id == FLOW_ACTION_JUMP &&
+	    !police_act_can_offload_jump(parse_state, act, act_index,
+					 act->police.notexceed.extval))
+		return false;
+
 	return !!mlx5e_get_flow_meters(parse_state->flow->priv->mdev);
 }
 
@@ -94,13 +150,14 @@ tc_act_parse_police(struct mlx5e_tc_act_parse_state *parse_state,
 		      MLX5_FLOW_STEERING_CAP_MATCH_RANGES))
 			return -EOPNOTSUPP;
 
-		attr->action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
 		attr->flags |= MLX5_ATTR_FLAG_MTU;
 	} else {
 		attr->action |= MLX5_FLOW_CONTEXT_ACTION_EXECUTE_ASO;
 		attr->exe_aso_type = MLX5_EXE_ASO_FLOW_METER;
 	}
 
+	attr->action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
+
 	return 0;
 }
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 615af3acdb9e..ddf488e7cb68 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -3877,7 +3877,7 @@ static int
 alloc_branch_attr(struct mlx5e_tc_flow *flow,
 		  struct mlx5e_tc_act_branch_ctrl *cond,
 		  struct mlx5_flow_attr **cond_attr,
-		  u32 *jump_count,
+		  u32 *jump_count, bool last,
 		  struct netlink_ext_ack *extack)
 {
 	struct mlx5_flow_attr *attr;
@@ -3894,11 +3894,17 @@ alloc_branch_attr(struct mlx5e_tc_flow *flow,
 	case FLOW_ACTION_DROP:
 		attr->action |= MLX5_FLOW_CONTEXT_ACTION_DROP;
 		break;
-	case FLOW_ACTION_ACCEPT:
 	case FLOW_ACTION_PIPE:
-		err = set_branch_dest_ft(flow->priv, attr);
-		if (err)
-			goto out_err;
+		if (!last) {
+			err = set_branch_dest_ft(flow->priv, attr);
+			if (err)
+				goto out_err;
+			break;
+		}
+		fallthrough;
+	case FLOW_ACTION_ACCEPT:
+		attr->action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
+		attr->flags |= MLX5_ATTR_FLAG_ACCEPT;
 		break;
 	case FLOW_ACTION_JUMP:
 		if (*jump_count) {
@@ -3970,7 +3976,7 @@ dec_jump_count(struct flow_action_entry *act, struct mlx5e_tc_act *tc_act,
 static int
 parse_branch_ctrl(struct flow_action_entry *act, struct mlx5e_tc_act *tc_act,
 		  struct mlx5e_tc_flow *flow, struct mlx5_flow_attr *attr,
-		  struct mlx5e_tc_jump_state *jump_state,
+		  struct mlx5e_tc_jump_state *jump_state, bool last,
 		  struct netlink_ext_ack *extack)
 {
 	struct mlx5e_tc_act_branch_ctrl cond_true, cond_false;
@@ -3983,7 +3989,7 @@ parse_branch_ctrl(struct flow_action_entry *act, struct mlx5e_tc_act *tc_act,
 	tc_act->get_branch_ctrl(act, &cond_true, &cond_false);
 
 	err = alloc_branch_attr(flow, &cond_true,
-				&attr->branch_true, &jump_count, extack);
+				&attr->branch_true, &jump_count, last, extack);
 	if (err)
 		goto out_err;
 
@@ -3991,7 +3997,7 @@ parse_branch_ctrl(struct flow_action_entry *act, struct mlx5e_tc_act *tc_act,
 		jump_state->jumping_attr = attr->branch_true;
 
 	err = alloc_branch_attr(flow, &cond_false,
-				&attr->branch_false, &jump_count, extack);
+				&attr->branch_false, &jump_count, last, extack);
 	if (err)
 		goto err_branch_false;
 
@@ -4055,7 +4061,9 @@ parse_tc_actions(struct mlx5e_tc_act_parse_state *parse_state,
 
 		dec_jump_count(act, tc_act, attr, priv, &jump_state);
 
-		err = parse_branch_ctrl(act, tc_act, flow, attr, &jump_state, extack);
+		err = parse_branch_ctrl(act, tc_act, flow, attr, &jump_state,
+					flow_action_is_last_entry(flow_action, act),
+					extack);
 		if (err)
 			goto out_free_post_acts;
 
-- 
2.53.1-Meta

