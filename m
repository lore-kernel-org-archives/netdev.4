Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623844;
	b=oE2MpllfrN73zLDolK7Q8izffEi4mryGb35RJ/k2o7IvEao3gC2e3HobpAGkKg3Umz3s
	 N2fn5Etx+u9OvEdpoZy2PO3tlKfycVPtE0nBxllJJbpaYpCxANKJ7b6pXHAiv7w2Cg1k4
	 13bQS1svbqpnDIXVhoUVaOw81japFVKCpVW6rsxjrZABO0WdfrcBpm1j2AHxSZMYrwq0E
	 ZcTCpkIyZGLoqWLl//MNT6et8EEPSWrRcAkVt6GPdwQxS8lClpgEP9JOtmWrlPipvoCRz
	 KXgDxkFoL2ed/g6gS78q0nHkYcaPDhmdQ19g9FPLfnMD4j8FxA+uqTSYmzmdoeRlXtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8ZXtrDn9TCADz+ZYhUyDEitQjcwLUjCf/BoDksFehrE=;
	b=XXE/BDYNkVKy1LhGFKCIUvWEIw9Yc6bq0bUWhBomLBj5x6N5Q6un2SUu1uW2dgpsFBMS
	 zvTY3H2BU3oxQXX+J9+hsIlx7YVwIsILdjulf7/uNYuxNo/rrY32wJ0TJzoZst6gsCnNr
	 WDJPU4za/Faz8/Obi8I4emluTyde+z3QQrcnwUAjB1/bXSefuLqxrGgGrHomAvPpxUJaB
	 E+OmCNXR6Ks5rwbYOetyJXm9r/Uw/QzTP8dq4gV2j4SkCwUfZku81QFbhGga99uNiFT1E
	 ZU3m+KnWpPTPVQ122B2WQyRjmQ60b67yfjjE9xrPz3El8Fxgb0OYrgYjV2M11c3If4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=O7aQizon;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9D0606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD9D0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=O7aQizon
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c598d65ffddso80938766b.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797623842; x=1798228642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ZXtrDn9TCADz+ZYhUyDEitQjcwLUjCf/BoDksFehrE=;
        b=O7aQizongqnBrBedW/btx6giEqDnqPwdFrtkN90lfoKfnQGOHsBrv4G3t2r5IoUbyT
         VafbDDnyRIFRfDFH6yS/wtJAg36bpUEhRCw51l3sbbXpIgWmhkkrPp4Oqe8RwJqjUrtw
         1cnQ+inxWXagWW/2xEqeBLIeevUiKp7514hRYLsL/fvUBbgONlR/qf8pseeLCk3ChRon
         gr1BH3xP3SpKtT5+EK6VE62j8S9cKRY9fEDpVGY04Vb4Onii5HivzT1MHCucmgtpjDm4
         +cDhIG0TLruiPY36+rHv+TrKfn35zpyhkrRXjL5ap3dOl8RAA8Wh9S+yXTZvIZAnYYpb
         MsOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623842; x=1798228642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8ZXtrDn9TCADz+ZYhUyDEitQjcwLUjCf/BoDksFehrE=;
        b=KxdcHQXImFXZ2BCauCr3S/afhAIAPS4CReBB/KBrtmlfFlTEJ5EtUrBgmLjaz+o1ht
         c8AAvfM+qsNVThdc2FgxaNR09yFGfvgjViI4s9HG1mlYksOgBFN5zvX3wXgHHrkL6DqF
         oFLCR58NbRetcJp/J8Qi3eUq7CHPLgZ9UylkMLQiTiqyFv+G79jQ6LSBDdnjJcEiyNGr
         RAsHqxV7qOywdPXm+ZuO6oX+RMvh8B5tq1AuwVwSDRhutjD7fimS77s6ve8+mRLFIhEJ
         x66DJki4CNtyrp3DP0JqKxQwDfVudB2lmKBLjlOJi9Is7pGTkdTc+Vy45OINBKcDa4nr
         kQJw==
X-Gm-Message-State: AB4q+uEogYsdMI9PJouoNU7q2ViOWW6Z6MK9weea4QIdf94p55aBDk2f
	klMDeCKcpA0wSfvJvtsAJjlmhoVT41yXP6DLqSt+t2ou9u+/tOLpxTKM2dWduNTgVg==
X-Gm-Gg: AZFdTZftDCtseo/x09LDzu6i2O+O4/swWtyxUkQA7mxLeKiFc0F5iXZv//3cul30dUt
	cD5zQNhHZELej6CbPAclIEh94IiywUws7wDtLlzbczNA7UM9NEc96B45CgYa5Nhcoob7eif3vEi
	3/8oRYU0zR3XAKcrO+KXNQYlvj+F7pCN+hYhJFP3RTGKMRWsHx+addUyJzoE0pan63bv4/9hXjk
	iK8JMmbcK5zyUSXN/lstjrRbFaaH0bM0Crk0zUMcX3VnEKLqOiS5hcY3g4mgMTG5FO7SoxBEvDC
	hwAjzBKSkbQE4F2dmpF+1FWhZvMuzeyad8o3bxnTb25Qn9gxtQhutqcA9yvqloOKM5ICxDzF3Lq
	GvXXLSV0eaqjbFcdQPO9ogjryw4OFEJS9kxZQh1L0cJmDBj/MY2/F+2z+QbWrcCG4cn07QVDODi
	hHkQgCOTuO89ICvQcJPtHmGEkhoWgWe5TW6N+cMBGr3JwzDEtyn1wShCfZAywnmG8srsTztzUUL
	0VbUJSH9rra1YGQMMfe13y/igHfpLoN5B+HUfT+xXnLx91k/FCqA2oYbjFOyb112cz2gYWaFh0/
	njSrHzsI9I5nMcvyljEDagJNq+1ex2Tjx4sFV9qizTfEztVBhncuTiAURMt6lgIUvRz5jOGvvV5
	CoKMQWnoUqaEwuxbuLitHwPw5L+emvpLuYbnLkhFW7ohHhYvg6xeHtiWXU+TNOGPRIT3fEp1l9g
	KbWksfGULM9rO4Atcj+izeBZ3th4XTdTlZdQYkpBZTgtQhJGs8IXONKr2lFadBsvSXNZv9FfWZJ
	fAu7YJFAYi/B30RJN0kNCwWAIOlmwuPf7QKEio8DwLqWheeWYvs3u+mcGVeZSiTvUMafvuP1Au/
	TkTqGbw1LTZj5IubdmeYg0aDZ/wmnX1Kc8s=
X-Received: by 2002:a17:907:3d4c:b0:c56:4081:c7e7 with SMTP id a640c23a62f3a-c56bfc04c9emr258625266b.21.1797623841569;
        Fri, 18 Dec 2026 11:57:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c77fb58esm66110866b.47.2026.12.18.11.57.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:57:21 -0800 (PST)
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
Subject: [PATCH net-next v4 1/4] net/sched: sch_cake: annotate the reads of the shared cake_mq config
Date: Fri, 18 Dec 2026 20:57:15 +0100
Message-ID: <20261218195718.2840290-2-julius@bairaktaris.de>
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

cake_mq_change() updates the configuration that all cake_mq sub-qdiscs
share by calling cake_config_change(), which holds only RTNL. Its stores
are WRITE_ONCE(), but each sub-qdisc reads the same fields in its enqueue
and dequeue path under its own qdisc lock with plain loads: the flow and
diffserv modes, the rate flags, the overhead, MPU and ATM settings, the
ACK filter mode, the fwmark mask and shift, and target and interval when
the shared rate is split again between the sub-qdiscs. These loads race
with the stores, and a function that reads a field more than once can
see both the old and the new value for the same packet.

When the overhead changes, cake_mq_change() also resets the length
statistics of each sub-qdisc before it takes that sub-qdisc's lock,
while cake_calc_overhead() updates them under the lock.

A plain cake qdisc commits its configuration and resets the statistics
under the qdisc lock, so only cake_mq is affected.

Read the shared fields with READ_ONCE(), and read a field once into a
local where a function uses it more than once. Reset the length
statistics inside the sch_tree_lock() section that cake_mq_change()
already takes for each sub-qdisc; the stores stay WRITE_ONCE() for the
lockless stats dump.

The race goes back to commit 87826c01837c ("net/sched: sch_cake: Share
config across cake_mq sub-qdiscs").

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
New in v4. Sashiko's review of v3 1/3 pointed at the new reads in the
slack calculation; the same race exists for every datapath reader of the
shared configuration. Under QEMU (KVM, veth with 4 queues, cake_mq,
8 iperf3 streams, about 2100-2700 "tc qdisc change" calls on the cake_mq
root in 60 s, KCSAN), the kernel reported 18-20 races between
cake_config_change() and the datapath per run without this patch, plus
the statistics reset, and none naming sch_cake with it (3 runs each).

 net/sched/sch_cake.c | 136 +++++++++++++++++++++++++------------------
 1 file changed, 79 insertions(+), 57 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index af8d820053962..6421aa0a10767 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -1220,7 +1220,8 @@ static bool cake_tcph_may_drop(const struct tcphdr *tcph,
 static struct sk_buff *cake_ack_filter(struct cake_sched_data *q,
 				       struct cake_flow *flow)
 {
-	bool aggressive = q->config->ack_filter == CAKE_ACK_AGGRESSIVE;
+	bool aggressive = READ_ONCE(q->config->ack_filter) ==
+			  CAKE_ACK_AGGRESSIVE;
 	struct sk_buff *elig_ack = NULL, *elig_ack_prev = NULL;
 	struct sk_buff *skb_check, *skb_prev = NULL;
 	const struct ipv6hdr *ipv6h, *ipv6h_check;
@@ -1382,8 +1383,11 @@ static u64 cake_ewma(u64 avg, u64 sample, u32 shift)
 static u32 cake_calc_overhead(struct cake_sched_data *qd, u32 len, u32 off)
 {
 	struct cake_sched_config *q = qd->config;
+	s16 overhead = READ_ONCE(q->rate_overhead);
+	u8 atm_mode = READ_ONCE(q->atm_mode);
+	u16 mpu = READ_ONCE(q->rate_mpu);
 
-	if (q->rate_flags & CAKE_FLAG_OVERHEAD)
+	if (READ_ONCE(q->rate_flags) & CAKE_FLAG_OVERHEAD)
 		len -= off;
 
 	if (qd->max_netlen < len)
@@ -1391,13 +1395,13 @@ static u32 cake_calc_overhead(struct cake_sched_data *qd, u32 len, u32 off)
 	if (qd->min_netlen > len)
 		WRITE_ONCE(qd->min_netlen, len);
 
-	len = max((s32)len + q->rate_overhead, (s32)q->rate_mpu);
+	len = max((s32)len + overhead, (s32)mpu);
 
-	if (q->atm_mode == CAKE_ATM_ATM) {
+	if (atm_mode == CAKE_ATM_ATM) {
 		len += 47;
 		len /= 48;
 		len *= 53;
-	} else if (q->atm_mode == CAKE_ATM_PTM) {
+	} else if (atm_mode == CAKE_ATM_PTM) {
 		/* Add one byte per 64 bytes or part thereof.
 		 * This is conservative and easier to calculate than the
 		 * precise value.
@@ -1607,7 +1611,7 @@ static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free)
 	WRITE_ONCE(flow->dropped, flow->dropped + 1);
 	WRITE_ONCE(b->tin_dropped, b->tin_dropped + 1);
 
-	if (q->config->rate_flags & CAKE_FLAG_INGRESS)
+	if (READ_ONCE(q->config->rate_flags) & CAKE_FLAG_INGRESS)
 		cake_advance_shaper(q, b, skb, now, true);
 
 	qdisc_drop_reason(skb, sch, to_free, QDISC_DROP_OVERLIMIT);
@@ -1687,14 +1691,15 @@ static struct cake_tin_data *cake_select_tin(struct Qdisc *sch,
 	 * using firewall marks or skb->priority. Call DSCP parsing early if
 	 * wash is enabled, otherwise defer to below to skip unneeded parsing.
 	 */
-	mark = (skb->mark & q->fwmark_mask) >> q->fwmark_shft;
-	wash = !!(q->rate_flags & CAKE_FLAG_WASH);
+	mark = (skb->mark & READ_ONCE(q->fwmark_mask)) >>
+	       READ_ONCE(q->fwmark_shft);
+	wash = !!(READ_ONCE(q->rate_flags) & CAKE_FLAG_WASH);
 	handle = q->is_shared ? TC_H_MAJ(sch->parent) : sch->handle;
 
 	if (wash)
 		dscp = cake_handle_diffserv(skb, wash);
 
-	if (q->tin_mode == CAKE_DIFFSERV_BESTEFFORT)
+	if (READ_ONCE(q->tin_mode) == CAKE_DIFFSERV_BESTEFFORT)
 		tin = 0;
 
 	else if (mark && mark <= qd->tin_cnt)
@@ -1768,9 +1773,14 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	struct cake_tin_data *b;
 	struct cake_flow *flow;
 	bool same_flow = false;
+	u16 rate_flags;
+	u8 flow_mode;
+
+	rate_flags = READ_ONCE(q->config->rate_flags);
+	flow_mode = READ_ONCE(q->config->flow_mode);
 
 	/* choose flow to insert into */
-	idx = cake_classify(sch, &b, skb, q->config->flow_mode, &ret);
+	idx = cake_classify(sch, &b, skb, flow_mode, &ret);
 	if (idx == 0) {
 		if (ret & __NET_XMIT_BYPASS)
 			qdisc_qstats_drop(sch);
@@ -1805,7 +1815,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	if (unlikely(len > b->max_skblen))
 		WRITE_ONCE(b->max_skblen, len);
 
-	if (qdisc_pkt_segs(skb) > 1 && q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
+	if (qdisc_pkt_segs(skb) > 1 && rate_flags & CAKE_FLAG_SPLIT_GSO) {
 		struct sk_buff *segs, *nskb;
 		netdev_features_t features = netif_skb_features(skb);
 		unsigned int slen = 0, numsegs = 0;
@@ -1847,7 +1857,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		get_cobalt_cb(skb)->adjusted_len = cake_overhead(q, skb);
 		flow_queue_add(flow, skb);
 
-		if (q->config->ack_filter)
+		if (READ_ONCE(q->config->ack_filter))
 			ack = cake_ack_filter(q, flow);
 
 		if (ack) {
@@ -1857,7 +1867,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 			WRITE_ONCE(b->bytes, b->bytes + ack_pkt_len);
 			q->buffer_used += skb->truesize;
 			q->buffer_used -= ack->truesize;
-			if (q->config->rate_flags & CAKE_FLAG_INGRESS)
+			if (rate_flags & CAKE_FLAG_INGRESS)
 				cake_advance_shaper(q, b, ack, now, true);
 
 			qdisc_tree_reduce_backlog(sch, 1, ack_pkt_len);
@@ -1880,7 +1890,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		cake_heapify_up(q, b->overflow_idx[idx]);
 
 	/* incoming bandwidth capacity estimate */
-	if (q->config->rate_flags & CAKE_FLAG_AUTORATE_INGRESS) {
+	if (rate_flags & CAKE_FLAG_AUTORATE_INGRESS) {
 		u64 packet_interval = \
 			ktime_to_ns(ktime_sub(now, q->last_packet_time));
 
@@ -1934,7 +1944,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		flow->set = CAKE_SET_SPARSE;
 		WRITE_ONCE(b->sparse_flow_count, b->sparse_flow_count + 1);
 
-		WRITE_ONCE(flow->deficit, cake_get_flow_quantum(b, flow, q->config->flow_mode));
+		WRITE_ONCE(flow->deficit, cake_get_flow_quantum(b, flow, flow_mode));
 	} else if (flow->set == CAKE_SET_SPARSE_WAIT) {
 		/* this flow was empty, accounted as a sparse flow, but actually
 		 * in the bulk rotation.
@@ -1943,8 +1953,8 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		WRITE_ONCE(b->sparse_flow_count, b->sparse_flow_count - 1);
 		WRITE_ONCE(b->bulk_flow_count, b->bulk_flow_count + 1);
 
-		cake_inc_srchost_bulk_flow_count(b, flow, q->config->flow_mode);
-		cake_inc_dsthost_bulk_flow_count(b, flow, q->config->flow_mode);
+		cake_inc_srchost_bulk_flow_count(b, flow, flow_mode);
+		cake_inc_dsthost_bulk_flow_count(b, flow, flow_mode);
 	}
 
 	if (q->buffer_used > u64_stats_read(&q->buffer_max_used)) {
@@ -2024,9 +2034,14 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 	struct list_head *head;
 	bool first_flow = true;
 	struct sk_buff *skb;
+	u8 flow_mode;
+	bool ingress;
 	u64 delay;
 	u32 len;
 
+	flow_mode = READ_ONCE(q->config->flow_mode);
+	ingress = READ_ONCE(q->config->rate_flags) & CAKE_FLAG_INGRESS;
+
 	if (q->config->is_shared && q->rate_ns &&
 	    now - q->last_checked_active >= q->config->sync_time) {
 		u64 new_rate = READ_ONCE(q->config->rate_bps);
@@ -2169,8 +2184,8 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 				WRITE_ONCE(b->sparse_flow_count, b->sparse_flow_count - 1);
 				WRITE_ONCE(b->bulk_flow_count, b->bulk_flow_count + 1);
 
-				cake_inc_srchost_bulk_flow_count(b, flow, q->config->flow_mode);
-				cake_inc_dsthost_bulk_flow_count(b, flow, q->config->flow_mode);
+				cake_inc_srchost_bulk_flow_count(b, flow, flow_mode);
+				cake_inc_dsthost_bulk_flow_count(b, flow, flow_mode);
 
 				flow->set = CAKE_SET_BULK;
 			} else {
@@ -2183,7 +2198,7 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 		}
 
 		WRITE_ONCE(flow->deficit,
-			   flow->deficit + cake_get_flow_quantum(b, flow, q->config->flow_mode));
+			   flow->deficit + cake_get_flow_quantum(b, flow, flow_mode));
 		list_move_tail(&flow->flowchain, &b->old_flows);
 
 		goto retry;
@@ -2208,8 +2223,8 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 				if (flow->set == CAKE_SET_BULK) {
 					WRITE_ONCE(b->bulk_flow_count, b->bulk_flow_count - 1);
 
-					cake_dec_srchost_bulk_flow_count(b, flow, q->config->flow_mode);
-					cake_dec_dsthost_bulk_flow_count(b, flow, q->config->flow_mode);
+					cake_dec_srchost_bulk_flow_count(b, flow, flow_mode);
+					cake_dec_dsthost_bulk_flow_count(b, flow, flow_mode);
 
 					WRITE_ONCE(b->decaying_flow_count, b->decaying_flow_count + 1);
 				} else if (flow->set == CAKE_SET_SPARSE ||
@@ -2227,8 +2242,8 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 				} else if (flow->set == CAKE_SET_BULK) {
 					WRITE_ONCE(b->bulk_flow_count, b->bulk_flow_count - 1);
 
-					cake_dec_srchost_bulk_flow_count(b, flow, q->config->flow_mode);
-					cake_dec_dsthost_bulk_flow_count(b, flow, q->config->flow_mode);
+					cake_dec_srchost_bulk_flow_count(b, flow, flow_mode);
+					cake_dec_dsthost_bulk_flow_count(b, flow, flow_mode);
 				} else {
 					WRITE_ONCE(b->decaying_flow_count, b->decaying_flow_count - 1);
 				}
@@ -2238,15 +2253,13 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 		}
 
 		reason = cobalt_should_drop(&flow->cvars, &b->cparams, now, skb,
-					    (b->bulk_flow_count *
-					     !!(q->config->rate_flags &
-						CAKE_FLAG_INGRESS)));
+					    b->bulk_flow_count * ingress);
 		/* Last packet in queue may be marked, shouldn't be dropped */
 		if (reason == QDISC_DROP_UNSPEC || !flow->head)
 			break;
 
 		/* drop this packet, get another one */
-		if (q->config->rate_flags & CAKE_FLAG_INGRESS) {
+		if (ingress) {
 			len = cake_advance_shaper(q, b, skb,
 						  now, true);
 			WRITE_ONCE(flow->deficit, flow->deficit - len);
@@ -2257,7 +2270,7 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 		qdisc_tree_reduce_backlog(sch, 1, qdisc_pkt_len(skb));
 		qdisc_qstats_drop(sch);
 		qdisc_dequeue_drop(sch, skb, reason);
-		if (q->config->rate_flags & CAKE_FLAG_INGRESS)
+		if (ingress)
 			goto retry;
 	}
 
@@ -2387,14 +2400,17 @@ static int cake_config_besteffort(struct Qdisc *sch, u64 rate, u32 mtu)
 {
 	struct cake_sched_data *q = qdisc_priv(sch);
 	struct cake_tin_data *b = &q->tins[0];
+	u64 target_ns, interval_ns;
+
+	target_ns = us_to_ns(READ_ONCE(q->config->target));
+	interval_ns = us_to_ns(READ_ONCE(q->config->interval));
 
 	q->tin_cnt = 1;
 
 	q->tin_index = besteffort;
 	q->tin_order = normal_order;
 
-	cake_set_rate(b, rate, mtu,
-		      us_to_ns(q->config->target), us_to_ns(q->config->interval));
+	cake_set_rate(b, rate, mtu, target_ns, interval_ns);
 	b->tin_quantum = 65535;
 
 	return 0;
@@ -2404,9 +2420,13 @@ static int cake_config_precedence(struct Qdisc *sch, u64 rate, u32 mtu)
 {
 	/* convert high-level (user visible) parameters into internal format */
 	struct cake_sched_data *q = qdisc_priv(sch);
+	u64 target_ns, interval_ns;
 	u32 quantum = 256;
 	u32 i;
 
+	target_ns = us_to_ns(READ_ONCE(q->config->target));
+	interval_ns = us_to_ns(READ_ONCE(q->config->interval));
+
 	q->tin_cnt = 8;
 	q->tin_index = precedence;
 	q->tin_order = normal_order;
@@ -2414,8 +2434,7 @@ static int cake_config_precedence(struct Qdisc *sch, u64 rate, u32 mtu)
 	for (i = 0; i < q->tin_cnt; i++) {
 		struct cake_tin_data *b = &q->tins[i];
 
-		cake_set_rate(b, rate, mtu, us_to_ns(q->config->target),
-			      us_to_ns(q->config->interval));
+		cake_set_rate(b, rate, mtu, target_ns, interval_ns);
 
 		b->tin_quantum = max_t(u16, 1U, quantum);
 
@@ -2491,9 +2510,13 @@ static int cake_config_diffserv8(struct Qdisc *sch, u64 rate, u32 mtu)
  */
 
 	struct cake_sched_data *q = qdisc_priv(sch);
+	u64 target_ns, interval_ns;
 	u32 quantum = 256;
 	u32 i;
 
+	target_ns = us_to_ns(READ_ONCE(q->config->target));
+	interval_ns = us_to_ns(READ_ONCE(q->config->interval));
+
 	q->tin_cnt = 8;
 
 	/* codepoint to class mapping */
@@ -2504,8 +2527,7 @@ static int cake_config_diffserv8(struct Qdisc *sch, u64 rate, u32 mtu)
 	for (i = 0; i < q->tin_cnt; i++) {
 		struct cake_tin_data *b = &q->tins[i];
 
-		cake_set_rate(b, rate, mtu, us_to_ns(q->config->target),
-			      us_to_ns(q->config->interval));
+		cake_set_rate(b, rate, mtu, target_ns, interval_ns);
 
 		b->tin_quantum = max_t(u16, 1U, quantum);
 
@@ -2533,8 +2555,12 @@ static int cake_config_diffserv4(struct Qdisc *sch, u64 rate, u32 mtu)
  */
 
 	struct cake_sched_data *q = qdisc_priv(sch);
+	u64 target_ns, interval_ns;
 	u32 quantum = 1024;
 
+	target_ns = us_to_ns(READ_ONCE(q->config->target));
+	interval_ns = us_to_ns(READ_ONCE(q->config->interval));
+
 	q->tin_cnt = 4;
 
 	/* codepoint to class mapping */
@@ -2542,14 +2568,10 @@ static int cake_config_diffserv4(struct Qdisc *sch, u64 rate, u32 mtu)
 	q->tin_order = bulk_order;
 
 	/* class characteristics */
-	cake_set_rate(&q->tins[0], rate, mtu,
-		      us_to_ns(q->config->target), us_to_ns(q->config->interval));
-	cake_set_rate(&q->tins[1], rate >> 4, mtu,
-		      us_to_ns(q->config->target), us_to_ns(q->config->interval));
-	cake_set_rate(&q->tins[2], rate >> 1, mtu,
-		      us_to_ns(q->config->target), us_to_ns(q->config->interval));
-	cake_set_rate(&q->tins[3], rate >> 2, mtu,
-		      us_to_ns(q->config->target), us_to_ns(q->config->interval));
+	cake_set_rate(&q->tins[0], rate, mtu, target_ns, interval_ns);
+	cake_set_rate(&q->tins[1], rate >> 4, mtu, target_ns, interval_ns);
+	cake_set_rate(&q->tins[2], rate >> 1, mtu, target_ns, interval_ns);
+	cake_set_rate(&q->tins[3], rate >> 2, mtu, target_ns, interval_ns);
 
 	/* bandwidth-sharing weights */
 	q->tins[0].tin_quantum = quantum;
@@ -2568,8 +2590,12 @@ static int cake_config_diffserv3(struct Qdisc *sch, u64 rate, u32 mtu)
  *		Low Priority		(LE, CS1)
  */
 	struct cake_sched_data *q = qdisc_priv(sch);
+	u64 target_ns, interval_ns;
 	u32 quantum = 1024;
 
+	target_ns = us_to_ns(READ_ONCE(q->config->target));
+	interval_ns = us_to_ns(READ_ONCE(q->config->interval));
+
 	q->tin_cnt = 3;
 
 	/* codepoint to class mapping */
@@ -2577,12 +2603,9 @@ static int cake_config_diffserv3(struct Qdisc *sch, u64 rate, u32 mtu)
 	q->tin_order = bulk_order;
 
 	/* class characteristics */
-	cake_set_rate(&q->tins[0], rate, mtu,
-		      us_to_ns(q->config->target), us_to_ns(q->config->interval));
-	cake_set_rate(&q->tins[1], rate >> 4, mtu,
-		      us_to_ns(q->config->target), us_to_ns(q->config->interval));
-	cake_set_rate(&q->tins[2], rate >> 2, mtu,
-		      us_to_ns(q->config->target), us_to_ns(q->config->interval));
+	cake_set_rate(&q->tins[0], rate, mtu, target_ns, interval_ns);
+	cake_set_rate(&q->tins[1], rate >> 4, mtu, target_ns, interval_ns);
+	cake_set_rate(&q->tins[2], rate >> 2, mtu, target_ns, interval_ns);
 
 	/* bandwidth-sharing weights */
 	q->tins[0].tin_quantum = quantum;
@@ -2599,7 +2622,7 @@ static void cake_configure_rates(struct Qdisc *sch, u64 rate, bool rate_adjust)
 	struct cake_sched_config *q = qd->config;
 	int c, ft;
 
-	switch (q->tin_mode) {
+	switch (READ_ONCE(q->tin_mode)) {
 	case CAKE_DIFFSERV_BESTEFFORT:
 		ft = cake_config_besteffort(sch, rate, mtu);
 		break;
@@ -3352,15 +3375,14 @@ static int cake_mq_change(struct Qdisc *sch, struct nlattr *opt,
 		struct Qdisc *chld = rtnl_dereference(netdev_get_tx_queue(dev, ntx)->qdisc_sleeping);
 		struct cake_sched_data *qd = qdisc_priv(chld);
 
-		if (overhead_changed) {
-			WRITE_ONCE(qd->max_netlen, 0);
-			WRITE_ONCE(qd->max_adjlen, 0);
-			WRITE_ONCE(qd->min_netlen, ~0);
-			WRITE_ONCE(qd->min_adjlen, ~0);
-		}
-
 		if (qd->tins) {
 			sch_tree_lock(chld);
+			if (overhead_changed) {
+				WRITE_ONCE(qd->max_netlen, 0);
+				WRITE_ONCE(qd->max_adjlen, 0);
+				WRITE_ONCE(qd->min_netlen, ~0);
+				WRITE_ONCE(qd->min_adjlen, ~0);
+			}
 			cake_reconfigure(chld);
 			sch_tree_unlock(chld);
 		}
-- 
2.53.0

