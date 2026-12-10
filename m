Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882162;
	b=sY3FtMzNg6bcpO6o67+GNjUoCZ4k7yk7YvIcXR4i3oN6q38hk1EVYQ3A+F3Az9u9TKEs
	 LiaEggA/rIxL9ZrmCMfokmzK6NAo18rlUKYFgQd43+Xkp+M1FuKASM2q4a7KVpLvE//H/
	 Vd8zrzr9OEaAEY39J5h9wPro/t++/dgokNoydLdhfegw3xkJbBAXwE8jgFz2Y0QWUs4Mq
	 6AcHzJvhwwIJQUt6NjexGji9lPz4gSbFU4NyxwgLDJz35sLT5P7zxZwr8C6xomSgFkZvr
	 x/maCRPIUCucc+F33VywWZv/aa0R8azuBBgu3tO2jDWOYmZZiyNDXAlsX6+qcPUqdpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k9ufHzR5/jE+seXfASTkVZ9jWlWiQsHTzU7O/LR2ZdU=;
	b=IEYFnJWSRehBB+ca/PZjcFKS7xAm8GNuzbEPqoEZM3JVyYhpIeQeMFENCJoQeY8YCYOt
	 v8lIMWQqkgcTOJs6e+ayzY8Isre56MNS1nD1HJ4g2SNAYDL5FD61TBoHoXZd9ifVETwTc
	 EsRo1NyvlOfrAL9+1tZRrzKg6d9di6EnNlis55atRk0mQ0m8SBqWrx2x1zHqNgbdP0iNM
	 vnP7YZFbwVSSZ/5gqfLfzCIchGbqd3g8t0z1Jp+9diCBjWwqxfhIMgAtWky7jRqZfB0NE
	 L7cQU4V8/jNxCX1yQltGlr4FzNwrlaARTd12OVslE2rjvJ+F+YHcPfYWmzlf3DvHfCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=cPtg9gx6;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62165606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62165606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=cPtg9gx6
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f0462fc534so1129585e0c.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 21:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796882161; x=1797486961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k9ufHzR5/jE+seXfASTkVZ9jWlWiQsHTzU7O/LR2ZdU=;
        b=cPtg9gx6RGo94GNF2DpGfwZyo3UQH6j0FPo23n6mXZB8QfGjK4ki+pGySqGJ+2pLZQ
         gqqJDSVAeBV0PRIm1jpMiHglKPRX1rINt5a98mdvSc0bawI2YRp850fy5MHsXWZiKM5b
         Qcv+nKCrmFBPLCsFTnE7poTIx6UbafVFoNvsk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882161; x=1797486961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k9ufHzR5/jE+seXfASTkVZ9jWlWiQsHTzU7O/LR2ZdU=;
        b=iqyZ6ZYZYF6kW3iQCgEzynZGK0MfamBwv1uH8eMJUY5cJxBJbtf4fS2C8swmTZQeYJ
         kQWqHOCuo0uV9LIwRv8/29Sa77KN76cTe1KY+g/eFJQP7fuVKdwm8m2oaa3ywFeanP01
         yNV1dtIml/W7YDrSrfClNZSeAakdf4wsvifKmwi5Y9y4MR6q502AwQZuoOfbGzi14f+C
         82tGhVEcCv0UrikTP4kpnorlVQ6zWwpdE/6jI+fxDxH1SE7SVp3kRO7SJ17tCRudwYmv
         2hGVXfx+VtB3wOjDNJVX6TqoHviLQADCa9DDWvOfD5hMVsSRXeT1jqwd+A4GL0gE+r66
         29fw==
X-Gm-Message-State: AB4q+uHS+z7sLVbyZBS+GCf9MRXlHTaEldDMZIhibJXiwG+psqx6C7l0
	iGGejU8ah6qJ5zMat6dlUN3XrDbMFaF/2f/t9Zv88WHmT155tukuJOXyhbJa9zyzlci5NCeDsry
	MAAyHTA==
X-Gm-Gg: AZFdTZeOj2eusZJJqrRuntq7MuPrF/NzKlYoD9fZpp+Irq5yrnOPKZc8a0Zb1S3Ehql
	YbAfys3Y+fo4ZhgkR1IWgzUxjg40WCaQ7e8UdnB1TXvXJO7lJg7LjT5gmKw/Q/j8g7/hD26Pz/Z
	AW38SS6+gYO7eLK2DHU6pTYucsnG61BC8rNs4YI7D7Sbkl3ZJYmO9Ob+snmxqfu+rY3Kj6L1C6F
	g/LeoEFyPIHeFxl6aaJlcmajDuMdP3mNhp200ZA464+cIz0S6FFv7O5/TJfsXdSTaf5GareUR0X
	lcT5SktTtf8RDUoMPv2w1DDC13fHGF1suRh6ZrbbWr6IvSYDo2MpiZddcXIlb3RHMsIT6zFMhpM
	79wAFA7aTnmj0JCluxqeeasz+6XQIhezoVK6dyyi7E8REsPZsYTDzniCkuhGatS4oIInpoeAUQm
	yL+UlxMU3AyQ9isev8djGb2X0DIgzK8AhnmvTLJk+1kvcbfqRcesIQEEhXyBhequoQRwV/f8v/B
	M5Ck0bu1XcwlM1JmKq/YNgCTf+4hJqTn9b/pVtrzvdExk4AC3MiJe2oXB9QQJABzTt4BqLQBPTN
	0hs1DQbrs0gqvTv9mV7xk/TMrl7JcZQAMAU25SSgrGcmSPLoTLpAznoJKMLqNQtg7nNWkm9VZDa
	5Z7e6dylQ9d+jBWe6vbf0131OwOnyVAZuEZAnVOooZwMqa4LJKgTS5F6hTChQui4cZqyeauV/B7
	CW5qa5FrG6ay9r7Onf+kfhxCG3KfcJ1jFfpEdwzx4Bj+xyfCxmo1CbVXPCl7tn038=
X-Received: by 2002:a05:6122:1d02:b0:5f0:342d:8b51 with SMTP id 71dfb90a1353d-5f05328aae4mr2830014e0c.4.1796882161293;
        Wed, 09 Dec 2026 21:56:01 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0530ad2dbsm1582187e0c.17.2026.12.09.21.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:56:00 -0800 (PST)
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
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v17 4/4] net/sched: cake: resolve the flow only after the split is admitted
Date: Thu, 10 Dec 2026 00:55:19 -0500
Message-ID: <QDISC-BA27.v17.r0.20261210000809-4@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
References: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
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
  # Attach a held tun fd with TUNSETIFF(IFF_TUN | IFF_NO_PI |
  # IFF_BACKPRESSURE) and never read it, so the tx queue stays stopped and
  # the packets park in the root qdisc, then:
  ip link set tun0 txqueuelen 32 up
  ip addr add 10.99.0.1/24 dev tun0
  # a stab overhead of 1048468 accounts each 92-byte packet at 1048560
  # bytes.  4095 queued packets are already above QDISC_MAX_BACKLOG, so the
  # enqueue guard drops the GSO skb before the split is tried; 4094
  # packets leave 2162655 bytes below U32_MAX, and the split reserves
  # 2 * max(segment sum, original length), so only a segment sum above
  # 1081327 reaches the check and cake drops the whole list.  A 65000-byte
  # UDP_SEGMENT payload with a 1400-byte segment size sums to 66316 bytes
  # and passes.  Setup needs CAP_NET_ADMIN in a user namespace of its own
  # (unshare -Urn); the payload itself does not.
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

Link: https://lore.kernel.org/netdev/179231933068.3135.80340792633077986@kernel.org/
Link: https://lore.kernel.org/netdev/179269577270.3135.16072065138845192450@kernel.org/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v16 -> v17:
 - Conditions: the backlog needs a tun fd attached with IFF_BACKPRESSURE
   TUNSETIFF, and the stale "two copies of its growth" formula is
   replaced by 2 * max(segment sum, original length).


 net/sched/sch_cake.c | 142 ++++++++++++++++++++++++++++++-------------
 1 file changed, 101 insertions(+), 41 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index c555d51fd4ce..6c96f19a2adc 100644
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

