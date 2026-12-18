Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623846;
	b=yaVfQnLEOKHOIg2VEAADM4Pp96JNDvEkLrGe4tbFr86mDxa84TR61unm096lc6gD+mrA
	 LBeXyFHEGRprqNPfzb6phBZnnuOZJbn7KWnd0tXJc+93BXDl0VGE4k2o1L7GBXRjG/jwy
	 YfYFp5YBcf/3NzWIejMg6VjljlY1e2JNXS/1gwemC91Xip62bVbuBk4IKyCrbJ6Ln+4PW
	 G32a8vaB/bWOfcg17UVCs3J6AiiyH79zoSpL18UgrIV+GxCLkwgJkdD6Wg4XK018JlW1J
	 Pc+nRv+geyWeJwFu9lAXpheLm79xkSUJrGKl0XovfOliClLzpmGoEe0+xWMSM4uuXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=evtt86oWRazC5Dr3QH483eJT0GAMtXeE/UMlKY8AXKI=;
	b=tNGUFohaabL/SURZBvDdZksHJqwGzQSTdr+DhpDDVMNFRnbzR/m+j7WEBV5km3U+SonW
	 fRrs+qUz+Sf6DQA6yWlgrPwNvrb5VClb+p5dla8brwf6l102QpgD5ptgMrqxWdoepnDWJ
	 zLqNtxE7Bji8m23dKkmfXLJOKpTjfBefmnJwDbqsjW+7w/AznVdb5uuA7W3IavIuSuxln
	 fsDx/gH9yYl5G6+GLkRh5garou6YaB8QyokHBEfTAH+Nhbji9Low1yiknkX4PaSHyowCY
	 hDntC1oHH1whYwOFXVrumMKZwEgcz29ZLQyThVMI50zYpquAVZvdZ+OKOKDI1MZFKMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WnSODTIc;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D904606A682
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D904606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WnSODTIc
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c530a7692bcso339808566b.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797623845; x=1798228645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=evtt86oWRazC5Dr3QH483eJT0GAMtXeE/UMlKY8AXKI=;
        b=WnSODTIcD4SHPsDUDkb8jPnA0u1oLtKJ2+ZSGlR3jo1b1KJ06cGJoZAQ12Cq4YNkLj
         kV3VoOwk1iEH0U94TPJjyWwpsGORbdrZBAWnre5SnNliWgV4QApabAkhEk19Io1xIWU/
         VyT5Ip5MQUN5KRwvfuSytY+lq7y32IsKxA+W9Q4HEh37vKvon5S/9l1QZrQL07P3Gifz
         z3MPRgIjzd3AlLscP47OfkPNf9hRKkQBbFsrYyK5sBoe1gVLaMmUGFeZ0Z4pLyNlKb1A
         6GoIhAcuUj4eINjZAodVyB1Tx3qCFCRYwHdqRyI6E/YNldcMkrm0++vdnFznyQ4L6/G4
         utww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623845; x=1798228645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=evtt86oWRazC5Dr3QH483eJT0GAMtXeE/UMlKY8AXKI=;
        b=Kip5opCUYutNpq2tEd7v1VZa6Rs15osqw03UgA/LVPX0BlQKj2y0Jod/N1akV/ET/r
         PiEPHAToW6QgGivmWQR0qLlrgOBvwffIhifzlPBlDJYuulvAhmq7NpPtfSvTT4p+Swis
         qwdIlIUGKZFQUj3SBD4KZVebeeeg/eHgyghlpObbmqD1a8qDEnWshPs2cH5lnngFBrU5
         7pxIJ/UehQoXw+FkxN7QTIBvW+gKenfmR+ZcM/8iOzkTnTY4WHLMRcj9hmqsy8GZrztG
         C66TzqoAktcLclpYruYyHJc+Aisw6IhSOKc4jg9tmcQyCpypXeMhNUFM0VSN2YfegvbG
         I3RQ==
X-Gm-Message-State: AB4q+uEzPIRE7ONYopyiA2ZMXg8LjetXwr0GgGwItis5Tp4VecSD2+01
	4kQ9SMKbPLv+zQWowCjk673EUce6tKeXCGDry0df9AZ+Nw9cg8LFuAloGRjwf7E34A==
X-Gm-Gg: AZFdTZdY2LAZywbMLA6n3Uxa/O48asYIMGq1XFdNWXBT9gy09NzyFASklxslzFgAHnj
	da7Zc+Aj7sYqoNcPJHjmZjEXGrfAQuiFrqACc0OAhyHRxQHtAzkJwIlI7vxfzpXrGg1SMMXOq2k
	K/abML+0U/ciTpjIH+ZbcFShVK5fUGEGpp9tFb6XLOHHA21p1H0edZ/sxL6wJgDvQ8FJ5PmmpNT
	vrcRJWtH0G4uOt8BNxPoDkYrwzp94ANETXP7WMsLQOWCg2rw+CzTv2pPRXza8MzSTaokGwsMxHu
	AMKSqx9Lz2DN76PPoH+JIsra4bTVmbDDI2GZAPFI5z/n27/9JSH+boX8/uZUUzNGgK8AbQxZTLc
	MJSiDHyx4u6cq35SjRnvS7XugjQ5pgZAz/9ZhIf+3hwiTxepKd9GBBxQWPYPaEIoBgNhaJi99h1
	SZNi89NJszn5DyIYUhB1N1iUkSmMdaGCw3NjBc8rqt84SxzeUgT8DKZ34SMvGZ/xbK8PuQbXtkc
	EkmvXeZlfD6K8RHuSa+xVEp5ShTqXwvgZCNEk3uDFD2Osr2nVHlsBNG67jyqZI/Xspvcuv6JKF5
	avQEz9cfH+ehKBMb1WMs3KnitAWdC+gAlM8OlM9tDCfpUa7QYx/uxikUZbx0rx3mRwS/QDEjZfm
	oQrzDRIFVcvvxoBd1ua0h6EIRfLDQBT8ZvpF7AivqLeyTeMsaxab4Jc+f9GylpAFIIslBWcn5Fp
	0z1uCAOn20dR1ddfustJEVV+HMJKfcOJbXSP18aSs6Pc+LYpjkgziGcZW5C1VuUP5HPWGZIPATL
	b7e1ju1XammW/PRM84avb03jKMW+Whj3HuHhMscIvzaq56DCX98huZDiu5OIugZP/zru+oU17FV
	h1ocAxCMr2QwAORSwQ+9ucuKSEW4ASTfnY8=
X-Received: by 2002:a17:906:7305:b0:c3f:dce3:20c5 with SMTP id a640c23a62f3a-c56a37b9069mr498359166b.44.1797623844781;
        Fri, 18 Dec 2026 11:57:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c77fb58esm66110866b.47.2026.12.18.11.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:57:24 -0800 (PST)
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
Subject: [PATCH net-next v4 4/4] net/sched: sch_cake: skip the dissection for a packet of an active flow
Date: Fri, 18 Dec 2026 20:57:18 +0100
Message-ID: <20261218195718.2840290-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218195718.2840290-1-julius@bairaktaris.de>
References: <20261218195718.2840290-1-julius@bairaktaris.de>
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
Changes in v4: none.

Changes in v3:
- Message: a measurement after the change replaces the profile taken
  before it, which ran in nat mode, where an IPv4 packet with a
  conntrack entry takes the full path (Sashiko).

 net/sched/sch_cake.c | 72 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 60 insertions(+), 12 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 02d8ab9fb4a8c..2d46074aa1a69 100644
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

