Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796868237;
	b=u5h/XeAYrnnmxsfW0MRKukybIRV/rCa/2pi5ImGH+mpF9e4EBXy9yqsk0cn/kvnsja3X
	 WYRCrt9RBYqvSFEsdwS41c6IyFQfROI3KuXJmKrE/VS0ZxPOAmBIFbVsC0mdQM5h1RHEq
	 1rfJxN4wbJpObXiqbGycbt9Fwk4TFBxsMrnNkKC1kqfyY5UqkuC8uvFWYR2gakcLrPj32
	 iwAryEFChksHYPMMix9jHKbylba/4lXfaehLuqFPQFBueJBpOMrODLb8y/DX0Ks9OxnZ4
	 UGCYUGByp+RY0yNK79aheBT84fsNo4x22LXe6QauT5XPeWM+Nb8p850vYhYq3HbYc5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868237;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H+ZANUok4zNTKQFAsRYGnsHVncdvd9owLM4jW2dNJkw=;
	b=pKttUa8AaalrK/m2t02CWm8M5o630hkagkhGBGSlA+n3/sY+/0eTknmrQjAXq06A10g4
	 evyo/fuK5i9lrFyZh8hVWLL0Q56u5nY0s5ByMJERplGjuf4HkZtNbhThtjxoyA7kLKvkI
	 khtKI6IagcRv4t/lJjSAGdsCBgzGr/Q5p3nzzzKHq6Wem96OQJQTMZXNm7ZxUHu96TYRX
	 5MI8tUMUIUFS3k6Vo/SP9Prpj51lmvPCCrx5DuEPEKIQn+zpESMPUonFvVTDVVcKpHoHY
	 NFS3SVJdZdQuu4ownFJSVfT/j3ZkNDCYZ/pq3zXyWnqakW0Zu//AXaHSBWZ44zCmn4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2cGD16l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593AF606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2cGD16l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796868236;
	b=ZSSKMJWAFTNcCWcFXWgmwBSrEkoIuXzTQ3CtJtpT/zI7AvBgPPBl/+30JMuKMjPfU5ZJ
	 rddTS8CPe+81dfGYUmI9AcVUxiGc6zBUCO0JQE0kaM256ybE2zzv1eRBGM8BeZYWvCh+s
	 3W9FyYPWHfm9AF55QD7Mo/W4BL2qrj8I7vrLlU6tOd39W0T/JubWgbheP19xCa+ffNSnA
	 l+sGJExqWf+Eun+otnj4EnffhorWWbjU4wQNkxrFo25MYvmA1BvPKL/oap9wZzZ31NKqR
	 afuIRK+7yl18f1l1DIyTVhkUUp3jt2g2vgqQTioRG8qMQ62/jNR2pfqluNtDMrPf3JA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796868236;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H+ZANUok4zNTKQFAsRYGnsHVncdvd9owLM4jW2dNJkw=;
	b=lxD/H+Q72gA+0MQFFnGrsgmSIjX5Xk1kKHiIKBzqFwqy824JIE3snrD0+k/z9SuPkd3n
	 HdgWj4lj/wEiXtS8v4EomTNN4XN4XA+lowafuJzlQCg7VukSB4fL85/CWpgR6wXhcsMEi
	 nqbFxwE7Hu9TUypL3c8jd2Fj3SJBSOmFc8y23Tb53Q4H/uuTR2HiTkEfQ8BlCOb9WX+pQ
	 qXleWPTk/Ve+CEchYg0TH1Lfl9mVEwpucq6CKjCpfTCkR5q14WxhTEx/g6OFKSYba8Cmi
	 ny0/LHvL3tkyQ8Eo+vlkc16kzM+7oFY1q2xIDCdP64zimkWa0zqTS+vcNGvXsDhSS5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4466E1F00936;
	Thu, 10 Dec 2026 02:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868236;
	bh=H+ZANUok4zNTKQFAsRYGnsHVncdvd9owLM4jW2dNJkw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=d2cGD16leSUD64egSghk1BA0Fi05vnHwc5BVk2ZQGdWHiCgupWC+ma752tntNIbTD
	 OSMpu9HoRU7RSo5X0Ul+cUXq0X5SES2mJkmKahdq/LNV7vi3znU6dZOn73v/sI/Up+
	 /pzqbMRqALUKakuq3ArFeihhAJ/J+zihpB+6gkACqvvnPn1RAJCpqfVJs5VLJFT9CN
	 PS2rc8rEqGosgHc9t/ylOsBCTc1E9jocARIS2EdcKRaCAwSkwCL6SPQ1kVOSYdMxSY
	 NVbSnCE3rLzCHSJg0JQ1RzxNRpHJNL3Am/t2Cg+2561FHoXiKT3tl9VKghnkuBo6kd
	 HIwf+daFj1g+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B41194EB09;
	Thu, 10 Dec 2026 02:03:55 +0000 (UTC)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-sched-ematch-v2b-v2-1-af06986984dd@certik.com>
X-B4-Tracking: v=1; b=H4sIAIoGGmsC/yWM0QoCIRBFf2WZ5wZcCWH7lehh1DGN0nDcJVj23
 9N6PId7zw7CNbHAZdqh8pYkldxBnyZwkfKdMfnOoJU2s54ViovskV/UXMRNWwwUljMZNmox0G/
 vyiF9fskrZG5w+0tZ7YNdG7ExsySMtlJ2cSjh7FspTxwejuMLq0Tdd5kAAAA=
X-Change-ID: 20261210-sched-ematch-v2b-faf94a6e6096
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Wed, 09 Dec 2026 14:20:37 +0000
Subject: [PATCH net v2] net/sched: bound ematch container evaluation
To: netdev@vger.kernel.org
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
 horms@kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796867722; l=8253;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=1y4jZ6P3shV5+z39Eq+Lk1A/8X1kZA1UTRF9Yq9gLAE=;
 b=4PGvcef5c2+jfEhZcGbt4YKndfgo6iGI3eLWKM84EGme30S4j0O3cD1Fy1AfTRhnBel3Hrr5L
 w/Hgm2oLRIzABVPIzMFhTBg55qr8SowxhOJBfgEkox411YRBbvuecAp
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
Content-Transfer-Encoding: 7bit

From: Dickson Wu <dickson.wu@certik.com>

Several AND containers can point to the same later match sequence.
The ematch walker bounds nesting depth, but it visits that shared
sequence again after each container. A small filter tree can
therefore take exponential work to classify one packet.

An unprivileged user in a user and network namespace can create such
a tree through rtnetlink, and every packet that reaches the filter
then keeps its CPU busy in classification. A per-packet visit budget
can instead make an accepted shared tree silently return no match.

Container references point only forward. Compute a conservative
worst-case visit count in a reverse pass during tree validation and
reject trees above the larger of 4096 visits or twice the tree size
plus the ematch stack limit. Report the rejection through extack.
Also reject trees whose nesting exceeds the configured stack depth,
and return no match if a runtime stack overflow still occurs.

A reproducer is available on request.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Changes in v2:
- Replace the per-packet budget with a configuration-time visit bound,
  addressing Sashiko's valid shared-tree case.
- Propagate extack to report rejected trees at configuration time.
- Reject excess nesting and return no match on runtime stack overflow,
  addressing Sashiko's pre-existing Low finding.
- v1: https://lore.kernel.org/r/20261205-sched-ematch-v1-1-24c0efb35d6d@certik.com

Tested: W=1 x86_64 and i386 builds of ematch.o, cls_basic.o,
cls_cgroup.o and cls_flow.o completed without warnings on base and
v2. Strict checkpatch passed. In KVM, the original 94-node tree
stalled classification on base; v2 rejected it with EINVAL and an
evaluation-limit extack. A valid shared tree installed and matched a
packet on both kernels (rcnt=1, rhit=1). Normal-depth trees installed
on both; excess depth and a smaller over-limit tree were rejected with
extack on v2. Matched basic, cgroup and flow tdc: 144/144 passed on
each kernel. All non-stalled guest runs shut down in KVM.

This was found and the fix prepared with AI coding tools (OpenAI Codex
agents, with review by Claude). I went over the analysis, the review
and the patch before signing off.

 include/net/pkt_cls.h  |  5 +++--
 net/sched/cls_basic.c  |  3 ++-
 net/sched/cls_cgroup.c |  3 ++-
 net/sched/cls_flow.c   |  3 ++-
 net/sched/ematch.c     | 60 ++++++++++++++++++++++++++++++++++++++++++++++++--
 5 files changed, 67 insertions(+), 7 deletions(-)

diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
index 9382405b2ba..80031911b01 100644
--- a/include/net/pkt_cls.h
+++ b/include/net/pkt_cls.h
@@ -494,7 +494,7 @@ struct tcf_ematch_ops {
 int tcf_em_register(struct tcf_ematch_ops *);
 void tcf_em_unregister(struct tcf_ematch_ops *);
 int tcf_em_tree_validate(struct tcf_proto *, struct nlattr *,
-			 struct tcf_ematch_tree *);
+			 struct tcf_ematch_tree *, struct netlink_ext_ack *);
 void tcf_em_tree_destroy(struct tcf_ematch_tree *);
 int tcf_em_tree_dump(struct sk_buff *, struct tcf_ematch_tree *, int);
 int __tcf_em_tree_match(struct sk_buff *, struct tcf_ematch_tree *,
@@ -531,7 +531,8 @@ static inline int tcf_em_tree_match(struct sk_buff *skb,
 struct tcf_ematch_tree {
 };
 
-#define tcf_em_tree_validate(tp, tb, t) ((void)(t), 0)
+#define tcf_em_tree_validate(tp, tb, t, extack) \
+	((void)(tp), (void)(tb), (void)(t), (void)(extack), 0)
 #define tcf_em_tree_destroy(t) do { (void)(t); } while(0)
 #define tcf_em_tree_dump(skb, t, tlv) (0)
 #define tcf_em_tree_match(skb, t, info) ((void)(info), 1)
diff --git a/net/sched/cls_basic.c b/net/sched/cls_basic.c
index ba859110faa..f9965a3c6f7 100644
--- a/net/sched/cls_basic.c
+++ b/net/sched/cls_basic.c
@@ -156,7 +156,8 @@ static int basic_set_parms(struct net *net, struct tcf_proto *tp,
 	if (err < 0)
 		return err;
 
-	err = tcf_em_tree_validate(tp, tb[TCA_BASIC_EMATCHES], &f->ematches);
+	err = tcf_em_tree_validate(tp, tb[TCA_BASIC_EMATCHES], &f->ematches,
+				   extack);
 	if (err < 0)
 		return err;
 
diff --git a/net/sched/cls_cgroup.c b/net/sched/cls_cgroup.c
index 28701d3916b..d536fa9899f 100644
--- a/net/sched/cls_cgroup.c
+++ b/net/sched/cls_cgroup.c
@@ -115,7 +115,8 @@ static int cls_cgroup_change(struct net *net, struct sk_buff *in_skb,
 	if (err < 0)
 		goto errout;
 
-	err = tcf_em_tree_validate(tp, tb[TCA_CGROUP_EMATCHES], &new->ematches);
+	err = tcf_em_tree_validate(tp, tb[TCA_CGROUP_EMATCHES], &new->ematches,
+				   extack);
 	if (err < 0)
 		goto errout;
 
diff --git a/net/sched/cls_flow.c b/net/sched/cls_flow.c
index 2ef44970663..3ef1241f2e8 100644
--- a/net/sched/cls_flow.c
+++ b/net/sched/cls_flow.c
@@ -442,7 +442,8 @@ static int flow_change(struct net *net, struct sk_buff *in_skb,
 	if (!fnew)
 		return -ENOBUFS;
 
-	err = tcf_em_tree_validate(tp, tb[TCA_FLOW_EMATCHES], &fnew->ematches);
+	err = tcf_em_tree_validate(tp, tb[TCA_FLOW_EMATCHES], &fnew->ematches,
+				   extack);
 	if (err < 0)
 		goto err1;
 
diff --git a/net/sched/ematch.c b/net/sched/ematch.c
index a8e06cf053c..29e2395627d 100644
--- a/net/sched/ematch.c
+++ b/net/sched/ematch.c
@@ -286,6 +286,56 @@ static const struct nla_policy em_policy[TCA_EMATCH_TREE_MAX + 1] = {
 	[TCA_EMATCH_TREE_LIST]	= { .type = NLA_NESTED },
 };
 
+struct ematch_cost {
+	u32 visits;
+	u32 depth;
+};
+
+static int tcf_em_tree_check_cost(struct tcf_ematch_tree *tree,
+				  struct netlink_ext_ack *extack)
+{
+	unsigned int limit = max(4096U, 2U * tree->hdr.nmatches +
+						CONFIG_NET_EMATCH_STACK);
+	struct ematch_cost *cost;
+	int idx, err = 0;
+
+	if (!tree->hdr.nmatches)
+		return 0;
+
+	cost = kcalloc(tree->hdr.nmatches, sizeof(*cost), GFP_KERNEL);
+	if (!cost)
+		return -ENOMEM;
+
+	for (idx = tree->hdr.nmatches - 1; idx >= 0; idx--) {
+		struct tcf_ematch *em = tcf_em_get_match(tree, idx);
+		u32 visits = 1;
+		u32 depth = 0;
+
+		if (tcf_em_is_container(em)) {
+			struct ematch_cost *child = &cost[em->data];
+
+			visits += child->visits;
+			depth = child->depth + 1;
+		}
+		if (!tcf_em_last_match(em) && idx + 1 < tree->hdr.nmatches) {
+			visits += cost[idx + 1].visits;
+			depth = max(depth, cost[idx + 1].depth);
+		}
+		cost[idx].visits = min(visits, limit + 1);
+		cost[idx].depth = min_t(u32, depth, CONFIG_NET_EMATCH_STACK + 1);
+	}
+
+	if (cost[0].visits > limit) {
+		NL_SET_ERR_MSG_MOD(extack, "Ematch tree exceeds evaluation limit");
+		err = -EINVAL;
+	} else if (cost[0].depth > CONFIG_NET_EMATCH_STACK) {
+		NL_SET_ERR_MSG_MOD(extack, "Ematch tree exceeds nesting limit");
+		err = -EINVAL;
+	}
+	kfree(cost);
+	return err;
+}
+
 /**
  * tcf_em_tree_validate - validate ematch config TLV and build ematch tree
  *
@@ -293,6 +343,7 @@ static const struct nla_policy em_policy[TCA_EMATCH_TREE_MAX + 1] = {
  * @nla: ematch tree configuration TLV
  * @tree: destination ematch tree variable to store the resulting
  *        ematch tree.
+ * @extack: netlink extended ACK for reporting errors
  *
  * This function validates the given configuration TLV @nla and builds an
  * ematch tree in @tree. The resulting tree must later be copied into
@@ -303,7 +354,8 @@ static const struct nla_policy em_policy[TCA_EMATCH_TREE_MAX + 1] = {
  * Returns a negative error code if the configuration TLV contains errors.
  */
 int tcf_em_tree_validate(struct tcf_proto *tp, struct nlattr *nla,
-			 struct tcf_ematch_tree *tree)
+			 struct tcf_ematch_tree *tree,
+			 struct netlink_ext_ack *extack)
 {
 	int idx, list_len, matches_len, err;
 	struct nlattr *tb[TCA_EMATCH_TREE_MAX + 1];
@@ -378,6 +430,10 @@ int tcf_em_tree_validate(struct tcf_proto *tp, struct nlattr *nla,
 		goto errout_abort;
 	}
 
+	err = tcf_em_tree_check_cost(tree, extack);
+	if (err)
+		goto errout_abort;
+
 	err = 0;
 errout:
 	return err;
@@ -548,6 +604,6 @@ int __tcf_em_tree_match(struct sk_buff *skb, struct tcf_ematch_tree *tree,
 
 stack_overflow:
 	net_warn_ratelimited("tc ematch: local stack overflow, increase NET_EMATCH_STACK\n");
-	return -1;
+	return 0;
 }
 EXPORT_SYMBOL(__tcf_em_tree_match);
-- 
2.43.0

