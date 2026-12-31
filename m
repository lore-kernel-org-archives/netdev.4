Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694977;
	b=jIjDE4rbUXEf7yOY4QVnJMYHTaxaX35Irf/R8ngcDFFzLyMCcdZWfS6L7nN0TfM334IY
	 YCqQjnW2vk5YTGDG/C4Q3btqYGVeuwCVF2c0R1p/4q47jgvCAQUrHcns3/97KZ4c5nrAT
	 80R0IRl4DMZnalCBBrqbT9JFN5G+J5RBJ5AYAigr25QGf6jjJviXHaF/kMdLLohL63mIy
	 yTbSyPhmVsFr6SOBY9ZR4jKyvMzwGeWYXmtybsNx4tUwr4f4Mg3XwrdLWG3rN7mKeSxuc
	 yBuIjorSJ9kugZyyBmrOsvMiTKey1d3TzjsQ0mrZIWmlxdYxJhewM4jfL3HMq+/8E5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Js3fWa4K/ED81xHxyBsle7+ZauyjQRWXN/ojSSrGED4=;
	b=DzMcO1Df7NVmSWr/UhJLjndUN0okdZOpYF8kCDYxKYLQWnhA4gVixyEO5VhhSUDpacRe
	 Gw7aa9kjfQVLA8yNpLumynNriqnBSSNvKWnL/axOSz7mPaP66tEp7cwohPMR3yWy+OcKf
	 gKHMAiua4XOKJUAH0Q1sw3zY5kY4CT2BKH6bN2RJ1XkxFRhg7gN+4JLifD+rSmmXeCoDb
	 TvIAwOInPlo/tjOKQhLcF6hQ6xF4wqARa2HcOad42njJ5mcJOdboS3Az55IYnZzrXMHIe
	 IVpI8BhFGNNGkaM//BHdPHdt2thzJjjbXkmJ3At36x8tJD/dKPYzVS0LFCm2PzccEIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b="Sb/PUp8+";
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A35606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A35606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=Sb/PUp8+
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so4377002a12.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1798694976; x=1799299776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Js3fWa4K/ED81xHxyBsle7+ZauyjQRWXN/ojSSrGED4=;
        b=Sb/PUp8+Cj5bhz0uAD/Qt8FSb1hEC3NA+nlLbHpZ4YW2U03FLi+uZNnVvuA7NdNo45
         ocZquzdbEK374Di1IhsZbEzQSN49TyYDS7t8PpUKJoQPU94UTI2OA8J4tJOnJAu159gg
         6reENcuFKoJKsGN2y82BCH4oCjlRpmwwnbXjU4EWVu6PXzbIhDzJ/JheSFnNtGwAOnwL
         Kj3g2Ryj+vSWkYD4AKY2qqCKj/lbjVmXf0WsnbE4YzFVpqj0xBT6E01YsVCa2piju017
         YnsPfpFoxftOFFbeKxz4l6TN30JHuDlS8kEofurvt07JM9lNGrq9yE2CG7Rz/DHQr3j2
         a07Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694976; x=1799299776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Js3fWa4K/ED81xHxyBsle7+ZauyjQRWXN/ojSSrGED4=;
        b=ruLPS1jkWodedRfXTBGjepdyuBmOJ2QI7/i30LwkMHWfzu6a/0mwhI1g+VChDWt3GE
         B2Kp6tuGyXavLmZQmB89PaSgiVgApCDXL6By9Gu7qeYVLd1ylxFU2UUC5bfRBRXQCrzG
         v3PGaWxo4a/Abi2hho4xQd6X5hSaHbSJEGFNq0hWwElHaV7yuXmoJ9onuyL59zP14v8o
         dG42ozOIR1WO+/+ac3iEvND8A/V2ZRLs7CGIfkN1kbn2E/Ulnc4GfIAse19y8U1SX+ze
         GncGu/iiOPzDYOv/qt2WsWpZCQEQpbdQbbcTODg/mlWIASq+Aa2/3eohJmEC/i54W4D/
         GHlQ==
X-Gm-Message-State: AB4q+uE7gq3INYMyRaAnru00jpxQRQhdCu0jQiEYQIef2v5B3tqQu2nL
	m0dRsksu9uG+SA82ysACcqZNtawPzIgpflypHAykDpsMU2VMMUID8k1ePmR2NWMy3sbroZkDpIl
	0GhX3YokE134=
X-Gm-Gg: AZFdTZe+lRDEXGeA8CUpFn6cLf1x7EIuzIVMLTqhiuHGXueRq7mPIDyIC1boE6Wr5Xy
	xjKe8koEqpicjjRuDLW1PUFFay3IxouPOZy6k2xChSv7m8mHLWQw+vTdBBOT9WItB2Rs8LmgoqF
	c5tsOGvTeG31zgXBBK6JJ3fIksDpo4ZnEQluLtCIgh90+QHNUnpbnecXfxDz0ueQD2iwLUtb88E
	+WA1Ed42niiZ/HWFM/M3wJKbQQkJ+dl4XISSGQjlsVwfwmoFDL0NDplV5A2PNsdg6oi3PKwTYqR
	d84E0DOIMXBjiKhH37sur7Os4zwvDLNT11FwXeH0mp1aWiUzR5RCySDqgrfEmB5omxIjCNdNN4g
	IM0E7IIAFvP1HVJz8/nXag//+OPHcTNY8WiQUlQS3JzbYx1kNBVvC+ZbdhGi67iuH+xBHyUoBlE
	Y/a8iEhy0dL9ZBkYTJPKltg6juAMEom4spxHLkPeGQDmgsuYwubBaTtwEbKUXRIQ/qrRsTnDBXF
	2TR17AXYPprF/ccYf9oBzRruIna2GIkPjysuq/qKfB2b95f3ditn6AqVVolb+XA6aUSkxXI8FoR
	H4AiE+gbhHS0/KfLss+qyZraZx09028hfpRDvjuVCbE3EMiARDFAenyhzqs=
X-Received: by 2002:a05:6a21:8281:b0:42b:ed72:42ff with SMTP id adf61e73a8af0-430dce39943mr22242051637.32.1798694975887;
        Wed, 30 Dec 2026 21:29:35 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([202.8.105.119])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm4888861a12.16.2026.12.30.21.29.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:29:35 -0800 (PST)
From: Ren Wei <weir@nebusec.ai>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	justin.iurman@gmail.com,
	nhudson@akamai.com,
	andrea.mayer@uniroma2.it,
	idosch@nvidia.com,
	mboone@akamai.com,
	alex.aring@gmail.com,
	vega@nebusec.ai,
	rakukuip@gmail.com,
	weir@nebusec.ai
Subject: [PATCH net 1/1] net: ipv6: rpl: isolate dst_cache by direction and flow context
Date: Thu, 31 Dec 2026 13:29:20 +0800
Message-ID: <0f73c1d3f895b68be0b374b3c66e140bae242cf8.1798598102.git.rakukuip@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798598102.git.rakukuip@gmail.com>
References: <cover.1798598102.git.rakukuip@gmail.com>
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

From: Luxiao Xu <rakukuip@gmail.com>

struct rpl_lwt maintains a single per-CPU dst_cache (rlwt->cache) shared
between rpl_input() and rpl_output(). After rewriting the destination
address to the first RPL segment and inserting the compressed SRH,
rpl_input() populates this cache from ip6_route_input() while
rpl_output() populates it from ip6_route_output().

Because ingress forwarding and local output can resolve the post-encap
segment destination under different routing contexts (e.g., ip -6 rule
matching on iif or VRF separation vs. local output in the main table),
whichever path executes first seeds the shared cache and the opposite
path blindly reuses that cached dst_entry via dst_cache_get(). Moreover,
even within the same direction, a single per-CPU slot without flow or
context validation allows packets with different ingress interfaces,
source addresses, marks, flowlabels, custom policy rules, source-specific
routes, exceptions, or multipath nexthops to reuse an incompatible dst.

Fix both cross-direction and same-direction cache confusion:
- Split struct rpl_lwt.cache into separate cache_input and cache_output
  caches (struct rpl_dst_cache), initializing and destroying both in
  rpl_build_state() and rpl_destroy_state().
- Record the per-CPU flow context (saddr, flowlabel, mark, iif) under
  local_bh_disable() alongside each cached dst_entry and require a match
  in rpl_cache_get() before reusing a cached dst.
- Bypass caching when fib6_has_custom_rules(net),
  fib6_routes_require_src(net), or (on input) rt6_need_strict() applies,
  and avoid caching error, loop, RTF_CACHE, or multipath dst entries.

Fixes: a7a29f9c361f ("net: ipv6: add rpl sr tunnel")
Cc: stable@vger.kernel.org
Reported-by: VEGA <vega@nebusec.ai>
Signed-off-by: Luxiao Xu <rakukuip@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
---
 net/ipv6/rpl_iptunnel.c | 187 ++++++++++++++++++++++++++++++++++------
 1 file changed, 161 insertions(+), 26 deletions(-)

diff --git a/net/ipv6/rpl_iptunnel.c b/net/ipv6/rpl_iptunnel.c
index 838ede10a79d..1cfdfa4ee7e2 100644
--- a/net/ipv6/rpl_iptunnel.c
+++ b/net/ipv6/rpl_iptunnel.c
@@ -16,8 +16,21 @@ struct rpl_iptunnel_encap {
 	DECLARE_FLEX_ARRAY(struct ipv6_rpl_sr_hdr, srh);
 };
 
+struct rpl_flow_key {
+	struct in6_addr saddr;
+	__be32 flowlabel;
+	__u32 mark;
+	int iif;
+};
+
+struct rpl_dst_cache {
+	struct dst_cache dst;
+	struct rpl_flow_key __percpu *flow;
+};
+
 struct rpl_lwt {
-	struct dst_cache cache;
+	struct rpl_dst_cache cache_input;
+	struct rpl_dst_cache cache_output;
 	struct rpl_iptunnel_encap tuninfo;
 };
 
@@ -32,6 +45,107 @@ rpl_encap_lwtunnel(struct lwtunnel_state *lwt)
 	return &rpl_lwt_lwtunnel(lwt)->tuninfo;
 }
 
+static int rpl_cache_init(struct rpl_dst_cache *rc, gfp_t gfp)
+{
+	int err;
+
+	rc->flow = alloc_percpu_gfp(struct rpl_flow_key, gfp | __GFP_ZERO);
+	if (!rc->flow)
+		return -ENOMEM;
+
+	err = dst_cache_init(&rc->dst, gfp);
+	if (err) {
+		free_percpu(rc->flow);
+		rc->flow = NULL;
+		return err;
+	}
+
+	return 0;
+}
+
+static void rpl_cache_destroy(struct rpl_dst_cache *rc)
+{
+	dst_cache_destroy(&rc->dst);
+	free_percpu(rc->flow);
+}
+
+static void rpl_init_flow_key(struct rpl_flow_key *key,
+			      const struct sk_buff *skb, int iif)
+{
+	const struct ipv6hdr *hdr = ipv6_hdr(skb);
+
+	key->saddr = hdr->saddr;
+	key->flowlabel = ip6_flowinfo(hdr);
+	key->mark = skb->mark;
+	key->iif = iif;
+}
+
+static bool rpl_flow_key_equal(const struct rpl_flow_key *a,
+			       const struct rpl_flow_key *b)
+{
+	return a->iif == b->iif &&
+	       a->mark == b->mark &&
+	       a->flowlabel == b->flowlabel &&
+	       ipv6_addr_equal(&a->saddr, &b->saddr);
+}
+
+static struct dst_entry *rpl_cache_get(struct rpl_dst_cache *rc,
+				       const struct rpl_flow_key *key)
+{
+	struct dst_entry *dst = NULL;
+
+	local_bh_disable();
+	if (rpl_flow_key_equal(this_cpu_ptr(rc->flow), key))
+		dst = dst_cache_get(&rc->dst);
+	local_bh_enable();
+
+	return dst;
+}
+
+static void rpl_cache_set(struct rpl_dst_cache *rc, struct dst_entry *dst,
+			  const struct rpl_flow_key *key)
+{
+	local_bh_disable();
+	*this_cpu_ptr(rc->flow) = *key;
+	dst_cache_set_ip6(&rc->dst, dst, &key->saddr);
+	local_bh_enable();
+}
+
+static bool rpl_can_use_cache(const struct net *net,
+			      const struct rpl_lwt *rlwt, bool is_input)
+{
+	if (fib6_has_custom_rules(net) || fib6_routes_require_src(net))
+		return false;
+
+	if (is_input && rt6_need_strict(&rlwt->tuninfo.srh->rpl_segaddr[0]))
+		return false;
+
+	return true;
+}
+
+static bool rpl_dst_is_cacheable(const struct lwtunnel_state *lwtst,
+				 const struct dst_entry *dst)
+{
+	const struct rt6_info *rt = dst_rt6_info(dst);
+	const struct fib6_info *from;
+	bool multipath = false;
+
+	if (dst->error || lwtst == dst->lwtstate)
+		return false;
+
+	if (rt->rt6i_flags & RTF_CACHE)
+		return false;
+
+	rcu_read_lock();
+	from = rcu_dereference(rt->from);
+	if (from && (from->fib6_nsiblings ||
+		     (from->nh && nexthop_is_multipath(from->nh))))
+		multipath = true;
+	rcu_read_unlock();
+
+	return !multipath;
+}
+
 static const struct nla_policy rpl_iptunnel_policy[RPL_IPTUNNEL_MAX + 1] = {
 	[RPL_IPTUNNEL_SRH]	= { .type = NLA_BINARY },
 };
@@ -102,11 +216,13 @@ static int rpl_build_state(struct net *net, struct nlattr *nla,
 
 	rlwt = rpl_lwt_lwtunnel(newts);
 
-	err = dst_cache_init(&rlwt->cache, GFP_KERNEL);
-	if (err) {
-		kfree(newts);
-		return err;
-	}
+	err = rpl_cache_init(&rlwt->cache_input, GFP_KERNEL);
+	if (err)
+		goto err_free_newts;
+
+	err = rpl_cache_init(&rlwt->cache_output, GFP_KERNEL);
+	if (err)
+		goto err_destroy_input;
 
 	memcpy(&rlwt->tuninfo.srh, srh, srh_len);
 
@@ -117,11 +233,20 @@ static int rpl_build_state(struct net *net, struct nlattr *nla,
 	*ts = newts;
 
 	return 0;
+
+err_destroy_input:
+	rpl_cache_destroy(&rlwt->cache_input);
+err_free_newts:
+	kfree(newts);
+	return err;
 }
 
 static void rpl_destroy_state(struct lwtunnel_state *lwt)
 {
-	dst_cache_destroy(&rpl_lwt_lwtunnel(lwt)->cache);
+	struct rpl_lwt *rlwt = rpl_lwt_lwtunnel(lwt);
+
+	rpl_cache_destroy(&rlwt->cache_input);
+	rpl_cache_destroy(&rlwt->cache_output);
 }
 
 static int rpl_do_srh_inline(struct sk_buff *skb, const struct rpl_lwt *rlwt,
@@ -205,14 +330,22 @@ static int rpl_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 {
 	struct dst_entry *orig_dst = skb_dst(skb);
 	struct dst_entry *dst = NULL;
+	struct rpl_flow_key key;
 	struct rpl_lwt *rlwt;
+	bool use_cache;
 	int err;
 
+	if (unlikely(skb->protocol != htons(ETH_P_IPV6))) {
+		err = -EINVAL;
+		goto drop;
+	}
+
 	rlwt = rpl_lwt_lwtunnel(orig_dst->lwtstate);
+	rpl_init_flow_key(&key, skb, LOOPBACK_IFINDEX);
+	use_cache = rpl_can_use_cache(net, rlwt, false);
 
-	local_bh_disable();
-	dst = dst_cache_get(&rlwt->cache);
-	local_bh_enable();
+	if (use_cache)
+		dst = rpl_cache_get(&rlwt->cache_output, &key);
 
 	err = rpl_do_srh(skb, rlwt, dst);
 	if (unlikely(err))
@@ -235,12 +368,9 @@ static int rpl_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 			goto drop;
 		}
 
-		/* cache only if we don't create a dst reference loop */
-		if (orig_dst->lwtstate != dst->lwtstate) {
-			local_bh_disable();
-			dst_cache_set_ip6(&rlwt->cache, dst, &fl6.saddr);
-			local_bh_enable();
-		}
+		/* cache only if safe and we don't create a dst reference loop */
+		if (use_cache && rpl_dst_is_cacheable(orig_dst->lwtstate, dst))
+			rpl_cache_set(&rlwt->cache_output, dst, &key);
 
 		err = skb_cow_head(skb, LL_RESERVED_SPACE(dst_dev(dst)));
 		if (unlikely(err))
@@ -261,11 +391,19 @@ static int rpl_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 static int rpl_input(struct sk_buff *skb)
 {
 	struct dst_entry *orig_dst = skb_dst(skb);
+	struct net *net = dev_net(skb->dev);
 	struct dst_entry *dst = NULL;
 	struct lwtunnel_state *lwtst;
+	struct rpl_flow_key key;
 	struct rpl_lwt *rlwt;
+	bool use_cache;
 	int err;
 
+	if (unlikely(skb->protocol != htons(ETH_P_IPV6))) {
+		err = -EINVAL;
+		goto drop;
+	}
+
 	/* We cannot dereference "orig_dst" once ip6_route_input() or
 	 * skb_dst_drop() is called. However, in order to detect a dst loop, we
 	 * need the address of its lwtstate. So, save the address of lwtstate
@@ -274,10 +412,11 @@ static int rpl_input(struct sk_buff *skb)
 	lwtst = orig_dst->lwtstate;
 
 	rlwt = rpl_lwt_lwtunnel(lwtst);
+	rpl_init_flow_key(&key, skb, skb->dev->ifindex);
+	use_cache = rpl_can_use_cache(net, rlwt, true);
 
-	local_bh_disable();
-	dst = dst_cache_get(&rlwt->cache);
-	local_bh_enable();
+	if (use_cache)
+		dst = rpl_cache_get(&rlwt->cache_input, &key);
 
 	err = rpl_do_srh(skb, rlwt, dst);
 	if (unlikely(err)) {
@@ -298,13 +437,9 @@ static int rpl_input(struct sk_buff *skb)
 			goto drop;
 		}
 
-		/* cache only if we don't create a dst reference loop */
-		if (!dst->error && lwtst != dst->lwtstate) {
-			local_bh_disable();
-			dst_cache_set_ip6(&rlwt->cache, dst,
-					  &ipv6_hdr(skb)->saddr);
-			local_bh_enable();
-		}
+		/* cache only if safe and we don't create a dst reference loop */
+		if (use_cache && rpl_dst_is_cacheable(lwtst, dst))
+			rpl_cache_set(&rlwt->cache_input, dst, &key);
 
 		err = skb_cow_head(skb, LL_RESERVED_SPACE(dst_dev(dst)));
 		if (unlikely(err))
-- 
2.43.0

