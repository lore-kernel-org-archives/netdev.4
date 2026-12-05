Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491295;
	b=e67YlTdvowQ6cQj2cnBMQhtXl+/PJiK9KbDqbjjp2uuQgvRBupUI3E6nzED5inMaWyyV
	 KqEYHy0Pp3mGVhRRwkBojcbuTLzEWCWrob0+nxwIf/jXt72FnQPCIFEJ7cFrPBCW+32qs
	 i8e6M9me36xUVvOCREAjR1W6aDvj4Op3BVlB13H0BVHxmwCKz+Y2syaKsp3w7T3i8ljS5
	 z3O6EbGW9E+sf0sQ/tzfTZ5efVLlrxnvihPd4PJYpPI2s9RvK+2KvqoizQnL46XITCv8t
	 LzWQ0t1EiuwPKMhsJDJU8/7DDurHc682elxrPJT6PIV1SnFph0OAsv2epzcoTe9pM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UbBVLB1PAliXs4cJomE7askuAkhgQn38W9H8kySugz8=;
	b=SwW/vLcIw56nqBzG9/EoKzoMFGCMvH/TYdJxU5SfeRHDkZvPB6+zB0R9FlCE8ka1/8qD
	 gNAOSTWgSMWUeAtmyGgYU9gUqDWsyUa5lXGKZidDMWReFfHM0VVyZ1oUhjns2DlBGqTk/
	 FeENuUZNrHjcVYEM2Eh7EANkz8FCOf3GvRLYW4Yh9PvHCiZo6kkJuxdfJBiS+4gBLrJin
	 Pb3SdGSmyi4PWFqzU0hdWwWQ7s0cPg1QBkh9eWA7vkznN2XRT8SNb6K5zhbjEuD0Tgaec
	 ondyHKHwPhdQhsFCpdHyzT3UWx7wDrdHeW7C+mUsZ2YyaKVjKuvQac9TENthXixzptA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vqQ3rHj0;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C575606A338
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C575606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=vqQ3rHj0
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5eae1276409so695075e0c.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796491293; x=1797096093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UbBVLB1PAliXs4cJomE7askuAkhgQn38W9H8kySugz8=;
        b=vqQ3rHj0/Vwp9d7cvcYeEfAkCEal+b1Iuu5Nl87W4+n4RPi0Rjjc9zfggyKGXnCGrP
         MnLvMaJWKc8reWIJr2PC/7JZo2jCi7YEDe1EBWFmQFBGWfnjvrgKqRLMbfTovBRQEVEu
         i8xPTIhfCrVeXqZVKbXr9JY3ZXPzDxg2QG9rk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491293; x=1797096093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UbBVLB1PAliXs4cJomE7askuAkhgQn38W9H8kySugz8=;
        b=gnBlBa+mKlv9c/ZySDl36n9Ka/qzhUPl3nzdRxoBIaRYA6V7A7RfEI+Ivv2WZmlpCb
         3J13dh/dd15etZRQTpRA5b3I4XalYFKwrgD1g/qS2EreGEH1qmZUwpsuWgB7k8WcF2/U
         bmGXWLpV84/zVQ9zhkEQBVRyee0g7BYzeZ5+Cn/0mXhc+ynqbBtmkEbf4QoiawPG3qHc
         sLo1TpgDI9tOI5nOrMHohD6p+8GM79nAN+/8ixfQ+eDpbHP0ce4S6Tb6ey5OLeb3n22d
         vj56WnXxFmgBepd4yKmKkUpc4j+ePjS3vpn4sba5U2MhiP0nwnOIU2Ag4KSxTDyqrT9k
         1nIw==
X-Gm-Message-State: AB4q+uHGOl9kLMq1MSC//bIh+B8V7JJ7r49jKL0y5GuNKmaKgDtLnwqT
	pRpP2Yr6R/4pkxohJecBVcZESI2nDrNbaZOG97H99BwvN/uBKtQfEZ3ubGgpGcLS1aRqYY+LfzD
	CZTajh5Nd
X-Gm-Gg: AZFdTZdSK7MLvMAukCji7h52muTRzzjWl9QEJCTCr6LLtzaPqM3X8XEaNJDlTVfLF76
	r2QKFm2tKXSn0pWV8A59O26a2VQBXYXQp7QEKAGbKcwfNQNMHoPb4L8jbF4HPiBcgYJ+KUO6RSA
	U6wnI4IIy74djPLp9EOZOhp3te1K/aMTgK1EelRo134FyG3XpF12dU6rp2Hi0syXPqisZMcnXLP
	8PHk0v2j8NM9vn2bCIEER0BEoH2UD1Wd35tCsQlicDz1TaV5nfw1Em8XMJq7wNxYPdxPCX4ePWH
	Xogm3LxYbT7Yk34GYfUpvd0Sfp2uJEk3OT5dRAxVKtiVxhOnXeBQ5Zctzed/Xah1rVvqENHrfOl
	r5Qq6SxYs44zg7Ysbq8CbSOb1kP/iZt4xo567rjDY9pCfFdJXVswrDpUHEC5S1UJjKCl2vEMKBd
	c1wy4ihP1+A7BxWmCcOZMASkwnQ4tSk1VfJgVapMXWNu/uBNyP2jTpaQx/YYdAUYxkcvfrmlGvl
	j3N729jRlziE4vC1gkH1zmqBqExZsclZPiXfu7iobkNJBmzuAEHp+mWenUEI8ScBlRa2ihCYSOQ
	sVqvidhs0inbcC+dzbNYCTwHbG4qbS9BealBsKLXrmxhaa1PHGJd/lkPyWaGIhLYfMJyXLqSfgf
	x4N4o24XQfN3lnupHzlbUtmPWfSXag8erFmyeGGuVCNrAW509k0+dZ1SpXqwSQ//qTBmPrrY/0f
	8gIl7tKCY4J4nThS/DAg==
X-Received: by 2002:a05:6122:2194:b0:5db:4749:1737 with SMTP id 71dfb90a1353d-5f01cf924aamr5384189e0c.4.1796491293300;
        Sat, 05 Dec 2026 09:21:33 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.23.9])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3ecd41sm3852997e0c.12.2026.12.05.09.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:21:31 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	cake@lists.bufferbloat.net,
	Jussi Kivilinna <jussi.kivilinna@mbnet.fi>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v16 4/4] net/sched: cake: resolve the flow only after the split is admitted
Date: Sat,  5 Dec 2026 12:20:19 -0500
Message-ID: <QDISC-BA27.v16.r0.20261205113823-4@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v16.r0.20261205113823@mojatatu.com>
References: <QDISC-BA27.v16.r0.20261205113823@mojatatu.com>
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

The Fix: 3/4 bounds cake at enqueue, but a split can still grow the
ancestors by the headers replicated per segment without passing their
enqueue guard, so refuse such a split here.

To make the refusal leave no state behind, segment before the flow is
resolved: split cake_hash() into
a side-effect-free key extraction (still on the original skb) and a
resolution that runs only on admission.  This also stops a failed
skb_gso_segment() from leaving the set-associative table updated for a
packet that was dropped.

A split an ancestor cannot absorb is refused, because
qdisc_tree_reduce_backlog() would grow it without its enqueue guard
seeing the sum.  The list is deferred to free so the tail segment's
sock_wfree() never runs under the qdisc lock.

Found by our review of an earlier revision of this series, and refined by
Sashiko's reviews of the split path.

Some context: tag every deferred segment with QDISC_DROP_OVERLIMIT --
skb_gso_segment() keeps the control block at cb offset 32, aliasing the
qdisc drop reason into every segment, so tagging only the head left the
rest with a headroom-sized value. Read the flow mode once with READ_ONCE()
so a concurrent cake_mq reconfiguration cannot extract and resolve in
different modes.

The reconciliation's length is signed, so the segment-sum subtraction
cannot be mistaken for growth.

Conditions to recreate the bug:
  ip tuntap add tun0 mode tun
  ip link set tun0 txqueuelen 32 up
  ip addr add 10.99.0.1/24 dev tun0
  # hold the tun fd open without reading so the backlog persists; a stab
  # overhead of 1048468 accounts each 92-byte packet at 1048560 bytes.
  # 4095 queued packets are already above QDISC_MAX_BACKLOG, so the
  # enqueue guard drops the GSO skb before the split is tried; 4094
  # packets leave 2162655 bytes below U32_MAX, and the split reserves two
  # copies of its growth, so only a segment sum above 1081327 reaches the
  # check and cake drops the whole list.  A 65000-byte UDP_SEGMENT payload
  # with a 1400-byte segment size sums to 66316 bytes and passes.  Setup
  # needs CAP_NET_ADMIN in a user namespace of its own (unshare -Urn); the
  # payload itself does not.
  tc qdisc add dev tun0 root handle 1: stab overhead 1048468 \
      cake split-gso memlimit 512Mb
  # Fill the queue to the window with 4094 92-byte frames (1048560
  # accounted bytes each) and then send the split:
  python3 -c 'import socket
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.setsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF, 33554432)
for _ in range(4094):
    s.sendto(b"A" * 64, ("10.99.0.2", 9))'
  # The stab clamps qdisc_pkt_len() for the original to 1 MiB, so the
  # split reserves 2 * max(segment sum, original length) = 2 * 1048576 =
  # 2097152 bytes, leaving 65503 of the 2162655 below U32_MAX.  The
  # example above (65000-byte payload, 66316 accounted bytes) is admitted
  # by that slack.  A refusal needs a segment sum above 1081327 bytes.
  # The clause is a defensive bound, not a proven one: the shape that can
  # reach it is an encapsulated trusted TSO with a small inner MSS, where
  # the initializer replicates outer and inner headers on every segment.
  python3 -c 'import socket
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.setsockopt(socket.IPPROTO_UDP, socket.UDP_SEGMENT, 1400)
s.sendto(b"A" * 65000, ("10.99.0.2", 9))'

Link: https://sashiko.dev/#/patchset/20260818101130.16203-1-jhs@mojatatu.com
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260818101130.16203-1-jhs@mojatatu.com
Link: https://lore.kernel.org/netdev/179231933068.3135.80340792633077986@kernel.org/
Link: https://lore.kernel.org/netdev/179269577270.3135.16072065138845192450@kernel.org/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

---
v15 -> v16:
- Reserve twice the larger of the segment sum and the original length in
cake's own-counter and ancestor-room split checks, so an original above
QDISC_PKT_LEN_MAX cannot fill an ancestor to the ceiling before it is
booked.  (Sashiko nipa main-2-5, gemini)
---
 net/sched/sch_cake.c | 142 ++++++++++++++++++++++++++++++-------------
 1 file changed, 101 insertions(+), 41 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index f354ad1467db..28284695cf6a 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -709,19 +709,28 @@ static u16 cake_get_flow_quantum(struct cake_tin_data *q,
 		get_random_u16()) >> 16;
 }
 
-static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
-		     int flow_mode, u16 flow_override, u16 host_override)
+struct cake_hash_keys {
+	u32 srchost_hash;
+	u32 dsthost_hash;
+	u32 flow_hash;
+};
+
+static void cake_hash_keys(const struct sk_buff *skb, int flow_mode,
+			   u16 flow_override, u16 host_override,
+			   struct cake_hash_keys *out)
 {
 	bool hash_flows = (!flow_override && !!(flow_mode & CAKE_FLOW_FLOWS));
 	bool hash_hosts = (!host_override && !!(flow_mode & CAKE_FLOW_HOSTS));
 	bool nat_enabled = !!(flow_mode & CAKE_FLOW_NAT_FLAG);
-	u32 flow_hash = 0, srchost_hash = 0, dsthost_hash = 0;
-	u16 reduced_hash, srchost_idx, dsthost_idx;
 	struct flow_keys keys, host_keys;
 	bool use_skbhash = skb->l4_hash;
 
+	out->flow_hash = 0;
+	out->srchost_hash = 0;
+	out->dsthost_hash = 0;
+
 	if (unlikely(flow_mode == CAKE_FLOW_NONE))
-		return 0;
+		return;
 
 	/* If both overrides are set, or we can use the SKB hash and nat mode is
 	 * disabled, we can skip packet dissection entirely. If nat mode is
@@ -756,50 +765,62 @@ static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
 	switch (host_keys.control.addr_type) {
 	case FLOW_DISSECTOR_KEY_IPV4_ADDRS:
 		host_keys.addrs.v4addrs.src = 0;
-		dsthost_hash = flow_hash_from_keys(&host_keys);
+		out->dsthost_hash = flow_hash_from_keys(&host_keys);
 		host_keys.addrs.v4addrs.src = keys.addrs.v4addrs.src;
 		host_keys.addrs.v4addrs.dst = 0;
-		srchost_hash = flow_hash_from_keys(&host_keys);
+		out->srchost_hash = flow_hash_from_keys(&host_keys);
 		break;
 
 	case FLOW_DISSECTOR_KEY_IPV6_ADDRS:
 		memset(&host_keys.addrs.v6addrs.src, 0,
 		       sizeof(host_keys.addrs.v6addrs.src));
-		dsthost_hash = flow_hash_from_keys(&host_keys);
+		out->dsthost_hash = flow_hash_from_keys(&host_keys);
 		host_keys.addrs.v6addrs.src = keys.addrs.v6addrs.src;
 		memset(&host_keys.addrs.v6addrs.dst, 0,
 		       sizeof(host_keys.addrs.v6addrs.dst));
-		srchost_hash = flow_hash_from_keys(&host_keys);
+		out->srchost_hash = flow_hash_from_keys(&host_keys);
 		break;
 
 	default:
-		dsthost_hash = 0;
-		srchost_hash = 0;
+		out->dsthost_hash = 0;
+		out->srchost_hash = 0;
 	}
 
 	/* This *must* be after the above switch, since as a
 	 * side-effect it sorts the src and dst addresses.
 	 */
 	if (hash_flows && !use_skbhash)
-		flow_hash = flow_hash_from_keys(&keys);
+		out->flow_hash = flow_hash_from_keys(&keys);
 
 skip_hash:
 	if (flow_override)
-		flow_hash = flow_override - 1;
+		out->flow_hash = flow_override - 1;
 	else if (use_skbhash && (flow_mode & CAKE_FLOW_FLOWS))
-		flow_hash = skb->hash;
+		out->flow_hash = skb->hash;
 	if (host_override) {
-		dsthost_hash = host_override - 1;
-		srchost_hash = host_override - 1;
+		out->dsthost_hash = host_override - 1;
+		out->srchost_hash = host_override - 1;
 	}
 
 	if (!(flow_mode & CAKE_FLOW_FLOWS)) {
 		if (flow_mode & CAKE_FLOW_SRC_IP)
-			flow_hash ^= srchost_hash;
+			out->flow_hash ^= out->srchost_hash;
 
 		if (flow_mode & CAKE_FLOW_DST_IP)
-			flow_hash ^= dsthost_hash;
+			out->flow_hash ^= out->dsthost_hash;
 	}
+}
+
+/* Commit the flow into the set-associative table, only after admission. */
+static u32 cake_hash_resolve(struct cake_tin_data *q,
+			     const struct cake_hash_keys *keys, int flow_mode)
+{
+	u32 flow_hash = keys->flow_hash, srchost_hash = keys->srchost_hash,
+	    dsthost_hash = keys->dsthost_hash;
+	u16 reduced_hash, srchost_idx, dsthost_idx;
+
+	if (unlikely(flow_mode == CAKE_FLOW_NONE))
+		return 0;
 
 	reduced_hash = flow_hash % CAKE_QUEUES;
 
@@ -1717,10 +1738,8 @@ static struct cake_tin_data *cake_select_tin(struct Qdisc *sch,
 	return &qd->tins[tin];
 }
 
-/* Run the qdisc's optional external classifier. Returns true when a
- * terminal TC action wants the packet dropped, with the reason in *qerr;
- * the caller must drop the skb. Otherwise *flow and *host hold the
- * filter's overrides (0 if none).
+/* Run the optional external classifier; true means a terminal drop with
+ * the reason in *qerr.  Otherwise *flow and *host hold the overrides.
  */
 static bool cake_tcf_classify(struct Qdisc *sch, struct sk_buff *skb,
 			      u16 *flow, u16 *host, int *qerr)
@@ -1769,11 +1788,18 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	struct cake_sched_data *q = qdisc_priv(sch);
 	int len = qdisc_pkt_len(skb), ret;
 	u16 flow_override, host_override;
+	struct sk_buff *segs = NULL;
+	struct cake_hash_keys keys;
 	struct sk_buff *ack = NULL;
 	ktime_t now = ktime_get();
 	struct cake_tin_data *b;
 	struct cake_flow *flow;
 	bool same_flow = false;
+	int flow_mode;
+	u64 slen = 0;
+	u64 reserve;
+
+	flow_mode = READ_ONCE(q->config->flow_mode);
 
 	/* Classify first: a terminal verdict means do not enqueue. */
 	if (cake_tcf_classify(sch, skb, &flow_override, &host_override, &ret)) {
@@ -1790,12 +1816,51 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 					 QDISC_DROP_OVERLIMIT);
 	}
 
-	/* choose flow to insert into */
+	/* Select the tin and extract the keys before segmenting:
+	 * skb_gso_segment() rewrites encapsulated headers, which
+	 * changes the keys.
+	 */
 	b = cake_select_tin(sch, skb);
-	idx = cake_hash(b, skb, q->config->flow_mode, flow_override,
-			host_override) + 1;
+	cake_hash_keys(skb, flow_mode, flow_override, host_override, &keys);
+
+	if (qdisc_pkt_segs(skb) > 1 &&
+	    q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
+		netdev_features_t features = netif_skb_features(skb);
+		struct sk_buff *nskb, *seg;
+
+		segs = skb_gso_segment(skb, features & ~NETIF_F_GSO_MASK);
+		if (IS_ERR_OR_NULL(segs))
+			return qdisc_drop_reason(skb, sch, to_free,
+						 QDISC_DROP_GENERIC);
+
+		/* we never use the original skb after splitting */
+		consume_skb(skb);
+		skb = NULL;
+
+		/* The split books the segment sum, not the clamped
+		 * qdisc_pkt_len(); a duplicate books its clone twice.
+		 */
+		skb_list_walk_safe(segs, seg, nskb)
+			slen += seg->len;
+
+		reserve = 2 * max_t(u64, slen, len);
+		if (unlikely((u64)sch->qstats.backlog + reserve > U32_MAX ||
+			     !qdisc_ancestors_backlog_room(sch, reserve))) {
+			qdisc_qstats_overlimit(sch);
+			/* __skb_gso_segment() leaves SKB_GSO_CB over
+			 * tc_skb_cb.drop_reason; tag every segment.
+			 */
+			skb_list_walk_safe(segs, seg, nskb)
+				tcf_set_qdisc_drop_reason(seg,
+							  QDISC_DROP_OVERLIMIT);
+
+			return qdisc_drop_all(segs, sch, to_free);
+		}
+	}
+
+	/* Admitted: resolve the flow. */
+	idx = cake_hash_resolve(b, &keys, flow_mode);
 	tin = (u32)(b - q->tins);
-	idx--;
 	flow = &b->flows[idx];
 
 	/* ensure shaper state isn't stale */
@@ -1822,14 +1887,9 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	if (unlikely(len > b->max_skblen))
 		WRITE_ONCE(b->max_skblen, len);
 
-	if (qdisc_pkt_segs(skb) > 1 && q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
-		struct sk_buff *segs, *nskb, *seg;
-		netdev_features_t features = netif_skb_features(skb);
-		unsigned int slen = 0, numsegs = 0;
-
-		segs = skb_gso_segment(skb, features & ~NETIF_F_GSO_MASK);
-		if (IS_ERR_OR_NULL(segs))
-			return qdisc_drop(skb, sch, to_free);
+	if (segs) {
+		struct sk_buff *nskb, *seg;
+		unsigned int numsegs = 0;
 
 		skb_list_walk_safe(segs, seg, nskb) {
 			skb_mark_not_on_list(seg);
@@ -1843,7 +1903,6 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 			qdisc_qlen_inc(sch);
 			numsegs++;
 			q->buffer_used += seg->truesize;
-			slen += seg->len;
 			WRITE_ONCE(b->packets, b->packets + 1);
 		}
 
@@ -1854,10 +1913,10 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		WRITE_ONCE(b->tin_backlog, b->tin_backlog + slen);
 		WRITE_ONCE(b->backlogs[idx], b->backlogs[idx] + slen);
 
-		qdisc_tree_reduce_backlog(sch, 1-numsegs, len-slen);
-		consume_skb(skb);
+		qdisc_tree_reduce_backlog(sch, 1 - numsegs,
+					  (s64)len - (s64)slen);
 	} else {
-		/* not splitting */
+		/* not splitting - skb pointer still valid */
 		int ack_pkt_len = 0;
 
 		cobalt_set_enqueue_time(skb, now);
@@ -1951,7 +2010,8 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		flow->set = CAKE_SET_SPARSE;
 		WRITE_ONCE(b->sparse_flow_count, b->sparse_flow_count + 1);
 
-		WRITE_ONCE(flow->deficit, cake_get_flow_quantum(b, flow, q->config->flow_mode));
+		WRITE_ONCE(flow->deficit,
+			   cake_get_flow_quantum(b, flow, flow_mode));
 	} else if (flow->set == CAKE_SET_SPARSE_WAIT) {
 		/* this flow was empty, accounted as a sparse flow, but actually
 		 * in the bulk rotation.
@@ -1960,8 +2020,8 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		WRITE_ONCE(b->sparse_flow_count, b->sparse_flow_count - 1);
 		WRITE_ONCE(b->bulk_flow_count, b->bulk_flow_count + 1);
 
-		cake_inc_srchost_bulk_flow_count(b, flow, q->config->flow_mode);
-		cake_inc_dsthost_bulk_flow_count(b, flow, q->config->flow_mode);
+		cake_inc_srchost_bulk_flow_count(b, flow, flow_mode);
+		cake_inc_dsthost_bulk_flow_count(b, flow, flow_mode);
 	}
 
 	if (q->buffer_used > u64_stats_read(&q->buffer_max_used)) {
-- 
2.43.0

