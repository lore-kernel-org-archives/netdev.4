Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483522;
	b=5hom9GlXUVLKznqdLGuogcXtOxU4witdqBKQfyJhTa/0Cbov7XMjG/Lb2pNTwiKsldhW
	 7h6YuKPi+RN+Uyzm7GmNX8EMVmV33/Uwn/CXhQQGsMI8uPjSIN9K5Ec7+Zg9FddSzzVBT
	 99HfuWT7cAfQy5gzZL3zo1Y8xZOlPltaoB561wHotF8+tgUAMY4fNtDBNCyR0fCWTZ35m
	 QWZ2Js51Kc1v6ZRoUkBTKQJK/DtjZ3BzrFyHAwkSIXVx9/6L1HzkdhSf6v4JsE8mqMEhY
	 084ryyOj5khkQbSWe/X00e1RgJawoVKSnwlxCFuwT/pOEbx3PH5t7JJplLfX3c1ng9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uWA62rPFZukZEv1955wBBSTvWW4fWHZCcsIaYzp/wfA=;
	b=sU08/gUAgCaGG2rWIu7fQmRBIxOzCN5d+EdrA1cHL2nhXCFGpl8ed9Zi70tQNF90dumo
	 6VZx9zWfzkPqhREHMyKgn+mtzo1BP7+84IIIZQv8sOv3kHwoSJ8AIho7/JHuESBIWX1aW
	 FY5j0nsZw6IHU1TnVMsPaSTBmOJ8doKK25MQZPpMfAbZ22BR8jmjimj7W4nHhVVblCRix
	 dsCvZ7s37Osoi/RBGktC4xuMJejKpCJIFSlvnQlLMkgslAMgMvi14B+633ju9HoQYXqWE
	 329AWnhD8CG4FdVYbxArd0IoQW0PAaQ1XZvuD6OMaYljNOG38bYQLl3QKJR/3+HPNwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=l9fLD8jV;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F34606A68B
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 15:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F34606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=l9fLD8jV
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c523a954b36so277928666b.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 07:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796483520; x=1797088320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uWA62rPFZukZEv1955wBBSTvWW4fWHZCcsIaYzp/wfA=;
        b=l9fLD8jVCW2Sxq0CEKP5tpSpiv54FuMzQEHkpZWMoxvO6q0jNO1XK1obbPDtr63RD7
         XEidyiBjBoDj/yuDpLU1wqm1Ko3jbfGzh8AavLvxsgPrrokoUdiOv/QIQGrjMus/EpYs
         bWssIAq5/YBcIr8q7BQFCq9xMldwtBL56oEbpQ5F61DHPevLMs/rSnI+NcsujkgMmk2y
         aqNmZZI7wvdnEFh38lTrhrk8vDCRGAiqPotyF14JJ6cEJ3RyD1vSZf1CoCn1NIFNuBqw
         1oIVdbhHaH7bs6VriKwOz+0NxY5Ve1HhASqgkTQNZD0fqw/PaUzisZiM5hsEjdTSJ3XY
         XoUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483520; x=1797088320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uWA62rPFZukZEv1955wBBSTvWW4fWHZCcsIaYzp/wfA=;
        b=YGtcxIrynfB1qTNDr/gW+ylnvo/qJx/neZCPLYHN/C15CCFlz7y6448eFczMoeC0lb
         kbSYIZ8QXszieZNpmXyiZmiY9IkDqIMD0QpysDDRlINoYslgYAt+Z2cL7HGUH3Jxne1V
         sMth7MsxKrHGJcq7b4ymy8zJBA0Z8/fxvauT5RUJq17CsCr/zyEw+g8Dm6ea4eBfYBEy
         tqaLyE/ExxO5o/psMvJKDFL01LIPI59UoK/WLeBM/3PIpR0iOOHZfHk8wfsFAeigxtkP
         A2a8x94IpLlXcY6o6Ic07rT/bVSyzG8ZnMfXG6f8+MA+PWTgXnlElG1rof7+Jkoi+wFi
         SvQw==
X-Gm-Message-State: APuU4Z9IOC43B2r3EMfYae3VJZTDSpedCLxmOTe4YWa78tbKKoaJssrw
	8DAb4+qMJxIcxIiOvY2bXrmBmWdtudVTc6q/7fMRrmLDvQTjMVKAPGSLGpFrLpSZ9Q==
X-Gm-Gg: AZFdTZd/zSdiDversWr3aOXTzmkfE48mVDibIh5H6fJgKVYl7M+HBsIFJA8i03ioNg0
	ZIVeKeDnnhwr0v7wQ676+64VY0zZcFnMtbrMLHwIzXL2Zz3ZONiZNKDT0p8jREBS7kdos5YdV4/
	6rX8NqtdgJoNVN3kKoELW3T4QNYD6X+a0BIpJ1+drVWZpFbJHEDP8z/Bti13HOjSStj5LazvvMx
	vpvDnhS5NstPjx717tkCy9u2PsnxaPI3HAzO7sKUAMmLw1NfjkwMp9N7QvcA24Q8RLQCXljkM2+
	ho5JEPHzly/gxtVBokn3ARB5rX1n1v4bPjI1G5/qfgq7WE+PVR0Yl/7ssV1E5YpIeBaWW0yeDBx
	RkeMhTSI1den480+2SbJwN9LMY1v7P8v2KnV3QsnWQptbgu5HionKRz6PYExRc2EqjP0senBfEw
	DB8gx5rhM6357aXvHT5qP4ysQQW8XbRa8H1JKLm3RKqCQsRamsCtbexh7UsL4ZfyYzWH1Ohuuk4
	NyVLSe7LEL9fjs2a6C7shV3U7KXAVS65JDnkNr8cSbjn3yiBD02q344Zvxo073KVBLwqR6Uq4By
	SY8jIe2zFThNoobECGFUs/0XW+0KoKIFmNzSlaccfkFDcQI9pdVrZtA+Tz9ibkS0RDVo3oADky4
	3TYvvWUUeYWdrTKFMQfw37ghdLipbIsYs8Is7KckN/Q45yxYln0uU0fHrnE5SAp8IRyV/LfWaor
	NnvGjf1J1eMBXh1APcKh8/lzqkIQEC09NPuJbjLMTBqGMhmd+ZBOeCAWd1ofKtVDP+gCfjmeWJT
	H2PAfsYP+X/ckep9UnoLHytI6t2qNtHO8fGbtNPUNkjYu5uUDJ7e8crnc58J9pQ0f/065SRonoP
	r3NnPcMFfittLiwyLbybAGD/0GQJUZb4Zy3Q86rbzsE=
X-Received: by 2002:a17:907:ea5:b0:c52:5165:9f15 with SMTP id a640c23a62f3a-c5262522293mr369523366b.33.1796483520132;
        Sat, 05 Dec 2026 07:12:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513575.dip0.t-ipconnect.de. [217.81.53.117])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b38059bsm250753266b.17.2026.12.05.07.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:11:59 -0800 (PST)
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
Subject: [PATCH net-next v2 4/4] net/sched: sch_cake: skip the dissection for a packet of an active flow
Date: Sat,  5 Dec 2026 16:11:56 +0100
Message-ID: <20261205151156.2702805-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205151156.2702805-1-julius@bairaktaris.de>
References: <20261205151156.2702805-1-julius@bairaktaris.de>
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

In a perf profile of a shaped download on a Xiaomi AX3600 (IPQ8074,
OpenWrt's 6.18 kernel) before this change, the dissection and the two
host hashes took 736 of 11380 cycles per received packet (one profile).

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v2:
- Message: names the second set scan on a miss and the nat case without
  host hashing; the profile number moved here from the cover (Sashiko).

 net/sched/sch_cake.c | 72 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 60 insertions(+), 12 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 020863c65a5c..011b6896e126 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -597,26 +597,41 @@ static enum qdisc_drop_reason cobalt_should_drop(struct cobalt_vars *vars,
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
@@ -625,12 +640,12 @@ static bool cake_update_flowkeys(struct flow_keys *keys,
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
@@ -714,6 +729,25 @@ static u16 cake_get_flow_quantum(struct cake_tin_data *q,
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
@@ -724,6 +758,8 @@ static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
 	u16 reduced_hash, srchost_idx, dsthost_idx;
 	struct flow_keys keys, host_keys;
 	bool use_skbhash = skb->l4_hash;
+	struct cake_nat_tuple nat;
+	bool nat_found = false;
 
 	if (unlikely(flow_mode == CAKE_FLOW_NONE))
 		return 0;
@@ -735,11 +771,23 @@ static u32 cake_hash(struct cake_tin_data *q, const struct sk_buff *skb,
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

