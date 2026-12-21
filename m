Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812674;
	b=srIsgdqJahB7TgbIAXXfW8aLGuiUmLdskC9D/rRLp7bYgtqYlHrDHd/o0YaU/DOO8J9k
	 M7CMiBWyw+umM/W3q8t4SZZSnRIR68ru+Zz+dMV8YjQz5Qr77i1z9ydpL+aooklcmpkqp
	 usfwPZXqvmlbOEszIUMkuRqnA9Zyr1/lvS1BAzHbBA28ccsDUGZXv2wbb9dlk/H5AvTca
	 Qhr6I2xGEAl6NqoZRPMug8G4ZwVc7HZZzvUNsins7eWcablU+z3gYQkcrVgTL3tRsmIVM
	 m5IC9osWEvYrAyCzXWSu3wyU0z9DdISiK3c+BB7AIIAgBWevLfYFAgl+hMsB/A8fz7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zJMDAhwNfvy4C46Q501ShMjzInNKWaZPk/AHVMv7yEs=;
	b=VcxPz42IebR+7ABWPmJX4x3Ug0Pydhlw65oMOfGj1sGM6s5Mz2t7fAVJFvVW4MosxEIb
	 vmkEA6J19L7W/8CLsVIGWoigjRTV4xwnO2AYazwc6hZ9HDueSp/ZNu8FGhBZQhkxsbYKi
	 Lkz3BE1AHtm3K9iWG0iVxsBObYiHpfJ+0zNms5Vq9h9aSLU/5lI5rphI4r7dD6tVx/ywe
	 j+fEUaBB0e/wUNF5yPnG/IgtsFu97UWg1/Xly7XruvDcS0jwJJHzKyomivYt7LUbeqYQU
	 ci2FS1O/XjHw74kBdJRFNcNgWH7YjLWy6DsUrLta3B0IrgAlyDdOPRECb3QoUM0ij1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="OtF/iUas";
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAE0606A32F
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDAE0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=OtF/iUas
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5366ae57896so34327671cf.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797812673; x=1798417473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zJMDAhwNfvy4C46Q501ShMjzInNKWaZPk/AHVMv7yEs=;
        b=OtF/iUasr9AeQFn1KeB/VF8xeZe+n7pVaYDMgkPJNggT68cjWDPNouoUrHIVnNYeNd
         2aQ5LhcZPOrt0mq393El/dm2XmiK6UeL9KARM0fiXfVFCx5nQa4obBjzxPT1rxh3be3V
         Zk5/k019VVLM/9sUm974zqw35SyyrDe3CeWUo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812673; x=1798417473;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJMDAhwNfvy4C46Q501ShMjzInNKWaZPk/AHVMv7yEs=;
        b=qMnJdsPDhZTxXnA3g/UtA2aECXDj47fVykFREIa6VU7muuqJwwZICcY3EVEv0x3u//
         5jeDnar9cGYshCmWPigi3ebe7M7kBG2ginE6CLe3Tfj5RE4Rf4vT0CDXsiK9DWm4f7+8
         PE6ZOfa+DlD2+oXU8jNJXmlivc5/QFolm9PnDpPscMu65Q+m4d76ZhV47lfeoHWnbbs8
         AfFmO8j6Y/EIlPffqppusY9EscSqSBFzZIXyLeP4Z1fwuhor060/2niQNaNaVziYdVWf
         mcQ6CQHv5Mcj2bG1koeg9It/wQSmwTp+hde9Ih5eEKs+5qdeA7nNrgpVs6xjc/uiVdmh
         p86w==
X-Gm-Message-State: AB4q+uHtRK9kZKDLuBFm4fab/u/qsEvA5wp5WxDOR4oOrJzeOdo9VKBL
	I1pY0q51QW7Pcgx3NjUlGA85b1rDCoIzUOIyKnlPvYL2GeV+H1nGq+/d0xth+Betzi7N9PrTFj7
	CSOizCA==
X-Gm-Gg: AZFdTZc5982GAqT/uTaYT4ihN95hCJzNJJEMPqSzsycmomx4Ky2/iYeo5Hg50IglQnM
	C1+NrF6+p++8oMZQ3NOHLFywcA4x954ThJZ9cC1Jt8TK1UenyFK9UcnEOnaYe7hR4QxKzt15v+4
	CceU7++l8QQWbNhxJKQGoN96dU1y8MizCOChdglhGoq4TO5MM/LVIwOlt/IwCL4oT1/gKB5KPYP
	DUJwyRjrG0yS5LTnRT6/SZK6uS9rt5nIsTLLTYwJAsyUxUJzuzWZ6QL7H9Jgjhamh6ipa5iXoVt
	5wtmRiosr4Y1ZdS9ZBhxMSpEBAJIDCOHfgdlpbDNimEVgQfpa2zo6+3ZcAnbxaJOCVnpQLwtOZb
	vmKAnSDhXSLjsqDk1O+CT4ilRQkl8lpvAIYWqj3auUIAy2x3Z/bXLgaEHgrQha2pG/wbI976M/R
	OQOsZTJqxyUt+mjzlOksfZrGtvcwE7chuA/CZ415UtqPtQn2lGiMcJUltysVIdcxcKqjgUzNd8Y
	j8YYkE9w8HMifE7fq6qxOqoqpqJezuh3Z5AlHLdSD17kABV61tJDeHovnw+1jxg8k1xu45RnwqK
	V3qmn9qL6Y72CyQ6pAo4wz7+6a5RwyqalTKA3eqVRMn3Njno2yLJLBYzR3uAJppOs0KK9se6l7L
	WVv3mVvrIDk51lsKQnNCtKMOvtyRPkGpGAIFNR/wPdHDg9x4sE/VRkT6Vxyh9dTEwqSpPfXPX6q
	uX5zwdJeHg+5raBaU8xoLdg1c8zPZqymrtFzX+8OOQnXa606LxDS0hiy51nd4S9THC/PPJ+7RxA
	+pByX10ns0J
X-Received: by 2002:a05:622a:607:b0:560:4f82:c5a2 with SMTP id d75a77b69052e-5606a665684mr108082701cf.29.1797812672964;
        Sun, 20 Dec 2026 16:24:32 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm50372441cf.19.2026.12.20.16.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:24:32 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Willem de Bruijn <willemb@google.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	cake@lists.bufferbloat.net,
	Victor Nogueira <victor@mojatatu.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v20 4/4] net/sched: cake: resolve the flow only after the split is admitted
Date: Sun, 20 Dec 2026 19:23:49 -0500
Message-ID: <QDISC-BA27.v20.r0.20261220192157-4@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v20.r0.20261220192157@mojatatu.com>
References: <QDISC-BA27.v20.r0.20261220192157@mojatatu.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Fix: 3/4 bounds cake at enqueue, but a split can still grow the
ancestors by the headers replicated per segment without passing their
enqueue guard, so refuse such a split here.

To make the refusal leave no state behind, segment before the flow is
resolved: split cake_hash() into a side-effect-free key extraction (still
on the original skb) and a resolution that runs only on admission.  This
also stops a failed skb_gso_segment() from leaving the set-associative
table updated for a packet that was dropped.

A split an ancestor cannot absorb is refused, because
qdisc_tree_reduce_backlog() would grow it without its enqueue guard
seeing the sum.  The root-level half is also hardening: an unsplit
packet at the ceiling may still book up to QDISC_PKT_LEN_MAX past
QDISC_MAX_BACKLOG, so refusing a split whose segment sum would cross the
ceiling is stricter than the unsplit path.  The list is deferred to free
so the tail segment's sock_wfree() never runs under the qdisc lock.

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
  # Create the device and set its tx queue before attaching the held fd:
  # tun_attach() sizes the tx ring from tx_queue_len, so the ring takes
  # that many frames before the qdisc sees them.  Setup needs
  # CAP_NET_ADMIN in a user namespace of its own (unshare -Urn); the
  # packets themselves do not.
  ip tuntap add dev tun0 mode tun
  ip link set tun0 txqueuelen 32 up
  ip addr add 10.99.0.1/24 dev tun0
  # Attach a held fd with TUNSETIFF(IFF_TUN | IFF_NO_PI |
  # IFF_BACKPRESSURE) and never read it: with the ring at 32, the first 32
  # frames fill it and the next 4091 queue in cake.
  # The stab overhead accounts each 92-byte frame at 1048560 bytes, so:
  #   - 4091 frames queued in cake leave 1114031 bytes below
  #     QDISC_MAX_BACKLOG.
  #   - The split's segment sum is 66316 bytes, so it is admitted.
  #   - One more frame queued in cake (4092) leaves 65471, 845 short, and
  #     the split is refused before it books anything.
  #   - A 65000-byte UDP_SEGMENT payload at a 1400-byte segment size sums
  #     to 66316 bytes.
  tc qdisc add dev tun0 root handle 1: stab overhead 1048468 \
      cake split-gso memlimit 512Mb
  # Send 32 frames for the ring and 4092 for cake, then the split.  At
  # 4091 frames (4123 sends) the split is admitted; the 4092nd frame
  # leaves 65471, 845 short, so this split is refused before it books
  # anything.
  python3 -c 'import socket
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.setsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF, 33554432)
for _ in range(4124):
    s.sendto(b"A" * 64, ("10.99.0.2", 9))'
  python3 -c 'import socket
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.setsockopt(socket.IPPROTO_UDP, socket.UDP_SEGMENT, 1400)
s.sendto(b"A" * 65000, ("10.99.0.2", 9))'
  # The split books the segment sum, not the clamped qdisc_pkt_len(): the
  # parent's `len` booking is cancelled by the reduce's `len` term, so the
  # net growth is the 66316-byte sum.  The checks compare that sum against
  # QDISC_MAX_BACKLOG before any state is committed.
  # The root-level refusal is hardening: an unsplit packet at the ceiling
  # may still book up to QDISC_PKT_LEN_MAX past QDISC_MAX_BACKLOG.
  #
  # The ancestor-room half of the check is a defensive bound, not a proven
  # one: the shape that reaches it is an encapsulated trusted TSO with a
  # small inner MSS, where every segment replicates the outer and inner
  # headers.

Fixes: 0c850344d388 ("sch_cake: Conditionally split GSO segments")
Link: https://lore.kernel.org/netdev/179231933068.3135.80340792633077986@kernel.org/
Link: https://lore.kernel.org/netdev/179269577270.3135.16072065138845192450@kernel.org/
Suggested-by: Toke Høiland-Jørgensen <toke@toke.dk>
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

---
v19 -> v20 (Sashiko reviews of the v19 posting,
https://sashiko.dev/#/patchset/QDISC-BA27.v19.r0.20261217123841%40mojatatu.com
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-BA27.v19.r0.20261217123841%40mojatatu.com):
 - (int)numsegs to qdisc_tree_reduce_backlog() so the negative count is
   signed arithmetic rather than an unsigned wrap.
 - describe the root-level split ceiling as hardening.  (Sashiko nipa 4/4
   Medium)
---
 net/sched/sch_cake.c | 137 +++++++++++++++++++++++++++++++------------
 1 file changed, 100 insertions(+), 37 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index ea9df977219d..8fdda8aa5d0f 100644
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
 
@@ -1767,11 +1788,18 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	struct cake_sched_data *q = qdisc_priv(sch);
 	int len = qdisc_pkt_len(skb), ret;
 	u16 flow_override, host_override;
+	struct sk_buff *segs = NULL;
 	struct sk_buff *ack = NULL;
+	struct cake_hash_keys keys;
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
@@ -1785,12 +1813,52 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	if (unlikely(qdisc_backlog_overflow(sch, skb)))
 		return qdisc_drop_overlimit(skb, sch, to_free);
 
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
+		/* The split books the segment sum; one copy, see
+		 * qdisc_ancestors_backlog_room().
+		 */
+		skb_list_walk_safe(segs, seg, nskb)
+			slen += seg->len;
+
+		reserve = slen;
+		if (unlikely((u64)READ_ONCE(sch->qstats.backlog) + reserve >
+			     QDISC_MAX_BACKLOG ||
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
@@ -1817,14 +1885,9 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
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
@@ -1838,7 +1901,6 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 			qdisc_qlen_inc(sch);
 			numsegs++;
 			q->buffer_used += seg->truesize;
-			slen += seg->len;
 			WRITE_ONCE(b->packets, b->packets + 1);
 		}
 
@@ -1849,10 +1911,10 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		WRITE_ONCE(b->tin_backlog, b->tin_backlog + slen);
 		WRITE_ONCE(b->backlogs[idx], b->backlogs[idx] + slen);
 
-		qdisc_tree_reduce_backlog(sch, 1-numsegs, len-slen);
-		consume_skb(skb);
+		qdisc_tree_reduce_backlog(sch, 1 - (int)numsegs,
+					  (s64)len - (s64)slen);
 	} else {
-		/* not splitting */
+		/* not splitting - skb pointer still valid */
 		int ack_pkt_len = 0;
 
 		cobalt_set_enqueue_time(skb, now);
@@ -1946,7 +2008,8 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		flow->set = CAKE_SET_SPARSE;
 		WRITE_ONCE(b->sparse_flow_count, b->sparse_flow_count + 1);
 
-		WRITE_ONCE(flow->deficit, cake_get_flow_quantum(b, flow, q->config->flow_mode));
+		WRITE_ONCE(flow->deficit,
+			   cake_get_flow_quantum(b, flow, flow_mode));
 	} else if (flow->set == CAKE_SET_SPARSE_WAIT) {
 		/* this flow was empty, accounted as a sparse flow, but actually
 		 * in the bulk rotation.
@@ -1955,8 +2018,8 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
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

