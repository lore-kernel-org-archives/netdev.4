Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094782;
	b=Rv78qTv3w/VqgnryTAJq603ezpjKRNk9XG6nResPjVokY6CgNf6IimTFuS4TVeM8eI05
	 ZOICZ0n8wiygb0kt2zEwnf+pql5b+lE3QGisP9TZwXxLM3WucmvN5l5afUMj+EXJgs1Dz
	 IXinCwjriH2r2apLBgFjkbpEv2YYCbfjH1hzY6zo/6K8f+sBOP/YwesH0qZ37igS8qHhP
	 N0MVHHvFeHboCy9jy1m+2f33+bBjfXj6ynoSusNWWbtCBGQhrBTQtIFNpvvernOQJXZip
	 9nqxOvrQMOKyboJ/dKCpcBRlf0vE+xv+4a439jQSFzudQ1zy07bx71wj12LxS+JUYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6dtbQLRFC8cAQsZvglI1X4lNvxW7MVQdWQorz3FYX7s=;
	b=Wc76l7RpESWzFtUH8dOt/AplHbWzHE64vx25xkrrbjyO7aI7qLEUgZcZxWfPSbzwOY8x
	 bnqwlmSoybot241hHyvwP8qN+zCOm58QBI2+lDHUdNH2wVy5OjDnkn5vIk7DT4/llQ5DU
	 t/KJSnNdaRvmHvs4GJg+8RmPhKY5m8IhKkWq9nuMGcpjOvAS80ConkoRPrSVdrw5UPriw
	 V4/ncOWFwa5MxZnmEAA3CkjvqDL5GChVLJ6lEyXZiCbNFZ7q7QR2pvG/W6UCRZ47KdWQU
	 YGf2TScvazLTY+9HRnubOfZcjnWcJMty3Nu7WHsbtFWJSRtmotJ07IqOCDpy8FRS6tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xQ0Uf+44;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30C7606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A30C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xQ0Uf+44
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55435ba668so315812266b.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797094780; x=1797699580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dtbQLRFC8cAQsZvglI1X4lNvxW7MVQdWQorz3FYX7s=;
        b=xQ0Uf+44hR7H8Yn+K1ZVozdIgHAulZKr6J0amQ+69w537n6Se3W+7+aRBOz+feWL7c
         aJmuyaee+EIA9hUevtLeprus3sLsdIkz69XNZLQPNjkA8f6wUGqjer0h4JE5hF02bM1Z
         2jkYpwA2hVtV6wm1493rBOgLNdC+3yzYEzUlYV1tX7OfnLlXNBWhHO702d8PljOjUHMu
         VqctTESUIPtGnmr5nc4CDbFWJmazHYBRR1TKyhyYRDOt85E5dvXlwJwYekHAM0U0lbR0
         a6hW5upyr3shizx8VW1N8IqVdblYYFvMjB1o1Edi1GIuOxOmfGiDBTKwBg1ZtWUy66iF
         6aEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094780; x=1797699580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dtbQLRFC8cAQsZvglI1X4lNvxW7MVQdWQorz3FYX7s=;
        b=L2h1KTCR22CqShJZv4DG6WKVgR2Uhe2d2cIwpFAv2rESbhmcltv6IXVhdpEtz+IPMn
         nTx4AnFOMbXSxzX7FVhb8zb42jTvfNaFePjgmKvmn9qQ4J5l+7IJeaH6F7fNKQSbtFga
         p8zteeNZFWpoxsBumd5JNgYsOip5baVd4EYe0MyhR9UV6CktGo0lzxmYlW/1O+j0LQxD
         N0NSpZNExpp1r5ynHcgW57+bqwiD3JLP991Hjy4bCJwb6XndaK0GcbpwWrFNB1pIx45+
         aiWbAlB/sKjonl+wvkewlMy1KLqrJJFF9AsUsiWZXNO6+nBrwjzD2W9XrT4H8FfewLeJ
         PHJg==
X-Gm-Message-State: AB4q+uEQJ2FafsARxx+aAMoI1Lt/6gwHtc42bogjiMhQC+n07xnXN7fP
	+FSQ+wxdROJZ6mCgH+Da8m5rZi3wIN6NpHDhwdeye7CRYrka887iguqpYviKRa313g==
X-Gm-Gg: AZFdTZeS6TJeZEzfXU99Wds24v/QC0iNI0eRS/4MvGEcMjybZ1Sz24TiuVXF/Ej8pB5
	lU9vDAuu9F97rITCDtH77tHpAgpUBEDKHRHjash4KR/gTy0gbxMw1UJY7v/yD2FcAX91cXRk1vn
	wl+8ezKkswrsC090fUfGmMyYntXyMXeE1WGpg4TINItB9ad04IUoydrEiu2H284xqN8/1YmUDQ/
	qpY0qzxM3i5p9Ged4qmkjN2T9Yap9GKJj0FS7FvQ/xV4dCHfZpr+tFVJfc4AFCx7DzFcrzJNe91
	XTJPEL7I0Req8k4OsQYznafEMHICKO41M9LGIBrZS6vvJLIsUUTebQm/wTt8tnne5CQZtDC1iQX
	FuGip48/6cQ5j9XMJI5OWOB1LdwoRmiDWu8P/x7PJotL7YHmrOb9QXgNum2JN55KwKnF3xP0gzB
	nWI80qmn1mBJs63ZunXDhaSk7bTgwZ8Nvmq4vykuoIg8HVK5BEtdWBYzc+hS5V+Qp7wnwTXNoOW
	KDRTJuSFxNFiOJO4kxycbIe6+oGtS9Px0ijRdf43tZLB2lOjo4uRZG+C6oRf2+RjYnMb40/gveI
	N4wjcZNde2HjwJt81LuhnyPJ6k3cJx3SFJhIs1Xoo+rnX6XyHd5L7KzsuGkeHBH6xlexaDUQ9zo
	Gq1//Pe967UwyxUv5cpHyZi41MCPi97GbEnCU8b7RIw+fEYhK6h+NSzpvQMgHgPjW7ciATBbb7z
	KmHagteaK7VtnUy9BuFCn/4eL9TMZE8b9GPKdLvMgOyyq8/Kdqe6PoRcq7lG8moRDhXKgRF+cYO
	oAubqfh5BLtVWIissBw3ML4tuhu5ojN9p2pcO7hu7brOblbJKux2yW26zddK9Z+Q2Ag7bT753+b
	s25sS4wLhA4=
X-Received: by 2002:a17:906:7315:b0:c55:4376:f908 with SMTP id a640c23a62f3a-c55eddb612amr124559966b.27.1797094780011;
        Sat, 12 Dec 2026 08:59:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm205751366b.44.2026.12.12.08.59.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:59:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	=?UTF-8?q?Jonas=20K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next v3 3/3] net/sched: sch_cake: skip the dissection for a packet of an active flow
Date: Sat, 12 Dec 2026 17:59:36 +0100
Message-ID: <20261212165936.4080290-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212165936.4080290-1-julius@bairaktaris.de>
References: <20261212165936.4080290-1-julius@bairaktaris.de>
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
they did before. A packet that misses scans the set twice, eight tag
compares. With nat and no host hashing, a packet without a conntrack
tuple now skips the dissection with no queue check, which picks the
queue the full path picked.

In nat mode most IPv4 packets of a NAT router have a conntrack tuple, so
they save nothing; IPv6 packets and the modes without nat do. Under QEMU,
with eight TCP flows from local sockets forwarded through CAKE in
dual-dsthost mode at 300 Mbit/s, cake_hash() took 261-369 ns per call
against 1020-1342 ns before (ftrace function profiler, four runs each).

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v3:
- Message: a measurement after the change replaces the profile taken
  before it, which ran in nat mode, where an IPv4 packet with a
  conntrack entry takes the full path (Sashiko).

 net/sched/sch_cake.c | 72 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 60 insertions(+), 12 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index d126d628be932..e55706e577781 100644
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

