Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965116;
	b=tIRgwOmfh43stt9jaVvpaoTzsxTe5GTwPOx8hrJ0+3k08jmnepf4L2E28Yb5VeYuowuq
	 GOb4XgbKT0dtL3tXOTpImJSUABG1ZSKEZj6BdSrrgO+RYgKqwagkQbP3IfIxzgSNFQXPN
	 R4eLD6g+d94akZ6Ej0ZIJ0Wxnfi2JO38R8R9ytsSGINKTkH1dZqf1PjuWsnB/DTrolYJG
	 agEUndII90kTGPey6MTkQCqZN7+/7ZBq4nVNX1tH/0x6hvWC2Toduxz29ytIkXYOf6hMK
	 VkTatBDtTYpxlP6IsoLtlS/QGEaSJKBDV/4UBWV1puKZgAThWlwp0ZyIWOTOSKAxmrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GxExfLuQBu0nJ3Myo7cvZrpu+qKkjP/hKs8k552QZw4=;
	b=bO6OMwdNfkBqHWU1x0oEjrIAYp1gWwOzKW2bkZCZbObxNhhhXmzwSzC/9CGZdncN4fKp
	 44Tta+VAt95PZyL3cORNOnWsYA+WdHDO1n7+Lwydy1oZ5IEcfM4BHySLwTWarT6v4nb0u
	 k+lYVCLbzF90hSs7xInt7GJSKSn8aYFb/TUXik6eF75DPpBr9WJmAkei6dz3adnl1k7sC
	 mL+zk5Gy6nBydEaJTFNRcJ/tHVmaeDnYcU12LAOrjEAGc6Npg7IsMfemT+8IoiGSFfE0E
	 e7D9PA0Du9fIBGRrNeATr3pdycDjfYw5IO6nxS3Q6jWm1LdN+dEWjk2Ka8PdOQkRY8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GawzWMbT;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA13E606A6AC
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA13E606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GawzWMbT
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso12684601a12.3
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 07:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795965112; x=1796569912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxExfLuQBu0nJ3Myo7cvZrpu+qKkjP/hKs8k552QZw4=;
        b=GawzWMbTuQ6sJHfjN/ANe5CSlO8mYRBS9M4rBPn3ICc77y+4j+ES2trEz3Dcb57oSY
         B01wf7litiyKNaR/s1sGpl9JFDda2bGhq5XgLb1zoOoB5e0Q7HbtZrwwbTsG4EYMAYkk
         N8qB1bLePUWPgEcPV/+FKuKhPKIcqlDssjwlARlPauGWTixaPrbIdFwDhPEQI/ZhsDFI
         1G1ZBBZG0CCxNwF7xVuqegqe8DACPj4ceztZPUb91SoKwH4p92MNzCvXGxCKpfZo3BRi
         ZHtC20LIDNlCS4oYzGDkdDR+yS+BVKArEU5YKg+wu3/+EM04t6ajhcjTavbAexukmcDb
         BWgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795965112; x=1796569912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxExfLuQBu0nJ3Myo7cvZrpu+qKkjP/hKs8k552QZw4=;
        b=FWz0hIXOH1k6gidc9kb53MLFJx86dFXrHv/9S5anb8Pv1P8FDHaXAKSViKTNASgUBF
         QWIV/2+k90GX6XdkZtFBF2ivv8BBYO7DHMFzk66pWvEreIhKdN9zaQMTAHl62H9WfX9s
         KD8JnG8LRl9evoHG9Dzkw0OO9BGk6+ixer+qO8sqhwo1ZZ2WleP2+qbgks6Q4w0b0VXG
         LKHxsvJL3O1qKB0aCWsbMG2K9qpHptpG+tjTeYzo4RZTp1TpbiF/sVWYx8hRihyrh2AQ
         +hIRgtXmD+FVo/XCwopR/4j/10gOUI9495Anmx0KWuj8wVJzmp4HhJbV/13IBynwLr7h
         6U1Q==
X-Gm-Message-State: APuU4Z+L1KU4Pfat4qgdqHBpLrmbLSmh89ohSjHDyi/lunbvZpQY5Mbp
	y5bIQ8H+Z1GKloI5rMn2FUO0gdl2MtbQTEfVbCg9teaV0l5iHXTjrHL7o58KbUfDqw==
X-Gm-Gg: AZFdTZdZh4qy6IzgViZrTFk2Pw+OmT4+HlfEYJ2QsRa8Xf4q24EBUBMB42WXgV4kiAm
	8mz8E/lQYDGJNH/tBgo45DEE8BIUuVaY4zZZjvl4owQPKhuH+co6zjRR8wgQCOj0uyepAE9Ivr3
	7qycPfOS1seVWH+P2m9NqoZIpsjW8ubI/eW7xyHNg2yVcXXpOwGtMP2OToPoG32cPrFBa+OvWwH
	8DZ4i6MTpZRXl60IEwQiE0CS1xxiqCFGVynCfbBql9Kadq5M/39n8URBNZIZseeAyqBHDkzrh1z
	AlxmRpvXZbqK++Ewt7m/+RN3fgheDoeR1CX9D0n8tjbaWaq7e7GHQM0m6w45HxHusR7T0k9IKG1
	/D3g59pR8IVHWqZUZLsUWZbfzxwL9tZuMcyCObUVzs/6i6B9VidVSf3nud/02scRhXMWhznqVo+
	A8IZmZq8PQHONs9seK8F8jKvIVQxtbJrPTcvS6PjE5Quh3n7659TLM3W4wh4AlZ+eiSQAfpyVod
	N+9QZxY32+UUWkrIec0fxnej+TlFGK1jelggdQoj0aZk/8BaggBu8NV8Y012/9/bnbor/SNxs/C
	T+iI8WkC9u66cGfnjuVRNm/t0PTI82bHX61P854h9iJjmtY0FIv/y/tGcjNcCAGCv3sL1bN2hhy
	gIihFgMZxyMmI/6ZQ59XlTknCyFKOQYect8LoEcUid0nkZ1VfrFeSjvMUJtvX4P245BfMBTC95T
	5JqJK8XzJY7SGSj5eQqZ5DQQuIlqer8b113qVHTNKYpOP3TmZLBnFdZPGc2YJnftb5UcAM4+1Lf
	V2YvYq9B3LY2JpA3P48FhmsIjpnSf/PfmHJVLgs6UMhy6N2oubgVVaIbupfZCsOEOMEygMPdgI7
	WGAU0m/S4LTqOcJ6VCoAQy3XjhQHvXn66w==
X-Received: by 2002:a05:6402:400d:b0:6b8:7803:30ad with SMTP id 4fb4d7f45d1cf-6ba37e648b8mr21426615a12.16.1795965112096;
        Sun, 29 Nov 2026 07:11:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710721bsm13772795a12.29.2026.11.29.07.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:11:50 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next 4/4] net/sched: sch_cake: skip the dissection for a packet of an active flow
Date: Sun, 29 Nov 2026 16:11:44 +0100
Message-ID: <20261129151144.2194312-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129151144.2194312-1-julius@bairaktaris.de>
References: <20261129151144.2194312-1-julius@bairaktaris.de>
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

When the flow mode hashes flows and the skb carries an L4 hash,
cake_hash() takes skb->hash as the flow hash. In the dual-srchost,
dual-dsthost and triple-isolate modes it still dissects every packet and
runs flow_hash_from_keys() twice for the host hashes, although its set
lookup only reads those when the flow is given a queue it does not hold
yet. Once the flow's tag is in its set and that queue is still in use,
the lookup ends at the queue and leaves the host indices and counts as
they are.

Check for such a queue first and skip the dissection when the flow has
one. In nat mode a conntrack tuple rewrites the keys, and the flow hash
is then a hash of the rewritten keys rather than skb->hash, so the tuple
is now looked up ahead of the dissection, once per packet as before, and
a packet that has one takes the full path. A packet nat mode leaves
alone, IPv6 or an IPv4 packet without a conntrack entry, can take the
shortcut.

Each packet ends up in the queue, with the host indices and the
counters, that the full path gives it: per-flow and per-host isolation
are unchanged, and two flows with the same skb->hash share one queue as
they did before.


Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/sched/sch_cake.c | 72 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 60 insertions(+), 12 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index e7bf7bc97d9f..aee9bf963a29 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -596,26 +596,41 @@ static enum qdisc_drop_reason cobalt_should_drop(struct cobalt_vars *vars,
 	return reason;
 }
 
+/* The conntrack tuple nat mode takes a packet's addresses and ports from */
+struct cake_nat_tuple {
+#if IS_ENABLED(CONFIG_NF_CONNTRACK)
+	struct nf_conntrack_tuple tuple;
+#endif
+};
+
+static bool cake_nat_lookup(struct cake_nat_tuple *nat,
+			    const struct sk_buff *skb)
+{
+#if IS_ENABLED(CONFIG_NF_CONNTRACK)
+	if (skb_protocol(skb, true) != htons(ETH_P_IP))
+		return false;
+
+	return nf_ct_get_tuple_skb(&nat->tuple, skb);
+#else
+	return false;
+#endif
+}
+
 static bool cake_update_flowkeys(struct flow_keys *keys,
+				 const struct cake_nat_tuple *nat,
 				 const struct sk_buff *skb)
 {
 #if IS_ENABLED(CONFIG_NF_CONNTRACK)
-	struct nf_conntrack_tuple tuple = {};
+	const struct nf_conntrack_tuple *tuple = &nat->tuple;
 	bool rev = !skb->_nfct, upd = false;
 	__be32 ip;
 
-	if (skb_protocol(skb, true) != htons(ETH_P_IP))
-		return false;
-
-	if (!nf_ct_get_tuple_skb(&tuple, skb))
-		return false;
-
-	ip = rev ? tuple.dst.u3.ip : tuple.src.u3.ip;
+	ip = rev ? tuple->dst.u3.ip : tuple->src.u3.ip;
 	if (ip != keys->addrs.v4addrs.src) {
 		keys->addrs.v4addrs.src = ip;
 		upd = true;
 	}
-	ip = rev ? tuple.src.u3.ip : tuple.dst.u3.ip;
+	ip = rev ? tuple->src.u3.ip : tuple->dst.u3.ip;
 	if (ip != keys->addrs.v4addrs.dst) {
 		keys->addrs.v4addrs.dst = ip;
 		upd = true;
@@ -624,12 +639,12 @@ static bool cake_update_flowkeys(struct flow_keys *keys,
 	if (keys->ports.ports) {
 		__be16 port;
 
-		port = rev ? tuple.dst.u.all : tuple.src.u.all;
+		port = rev ? tuple->dst.u.all : tuple->src.u.all;
 		if (port != keys->ports.src) {
 			keys->ports.src = port;
 			upd = true;
 		}
-		port = rev ? tuple.src.u.all : tuple.dst.u.all;
+		port = rev ? tuple->src.u.all : tuple->dst.u.all;
 		if (port != keys->ports.dst) {
 			keys->ports.dst = port;
 			upd = true;
@@ -713,6 +728,25 @@ static u16 cake_get_flow_quantum(struct cake_tin_data *q,
 		(u16)prandom_u32_state(&q->dither)) >> 16;
 }
 
+/* Whether the flow with @hash holds a queue of @q that is still in use. Its
+ * tag is then in that queue's set once, and cake_hash() resolves to that
+ * queue without allocating, so it reads no host hash.
+ */
+static bool cake_flow_active(const struct cake_tin_data *q, u32 hash)
+{
+	u32 reduced_hash = hash % CAKE_QUEUES;
+	u32 inner_hash = reduced_hash % CAKE_SET_WAYS;
+	u32 outer_hash = reduced_hash - inner_hash;
+	u32 i, k;
+
+	for (i = 0, k = inner_hash; i < CAKE_SET_WAYS;
+	     i++, k = (k + 1) % CAKE_SET_WAYS)
+		if (q->tags[outer_hash + k] == hash)
+			return q->flows[outer_hash + k].set != CAKE_SET_NONE;
+
+	return false;
+}
+
 static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
 		     int flow_mode, u16 flow_override, u16 host_override)
 {
@@ -723,6 +757,8 @@ static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
 	u16 reduced_hash, srchost_idx, dsthost_idx;
 	struct flow_keys keys, host_keys;
 	bool use_skbhash = skb->l4_hash;
+	struct cake_nat_tuple nat;
+	bool nat_found = false;
 
 	if (unlikely(flow_mode == CAKE_FLOW_NONE))
 		return 0;
@@ -734,11 +770,23 @@ static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
 	if ((!hash_flows || (use_skbhash && !nat_enabled)) && !hash_hosts)
 		goto skip_hash;
 
+	if (nat_enabled)
+		nat_found = cake_nat_lookup(&nat, skb);
+
+	/* Without a conntrack tuple to rewrite the keys from, the SKB hash is
+	 * the flow hash. The host hashes are only read when a queue is newly
+	 * allocated to the flow, so a packet of a flow that already holds an
+	 * active queue needs neither them nor the dissection.
+	 */
+	if (hash_flows && use_skbhash && !nat_found &&
+	    (!hash_hosts || cake_flow_active(q, skb->hash)))
+		goto skip_hash;
+
 	skb_flow_dissect_flow_keys(skb, &keys,
 				   FLOW_DISSECTOR_F_STOP_AT_FLOW_LABEL);
 
 	/* Don't use the SKB hash if we change the lookup keys from conntrack */
-	if (nat_enabled && cake_update_flowkeys(&keys, skb))
+	if (nat_found && cake_update_flowkeys(&keys, &nat, skb))
 		use_skbhash = false;
 
 	/* If we can still use the SKB hash and don't need the host hash, we can
-- 
2.53.0

