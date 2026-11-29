Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965119;
	b=HEI311E5IuCxG0p7wdjgMnDofbcMAXQDdPg4HROVkOYRToIletY1CMfaNXGRP3/ekeqZ
	 Bi1UlK2sRWsdV8fgaGpRfDnyn+FS+4OA8KqD7LORe8i+DPKC1F3NfD5NRdjO2vnhh+YBW
	 FQVRSwR+F67SP5CEEfhwIW/8msmPs1jWgpJYWETQ+kKIy6XS4H5AGZLsyl2rlHRGLkCLg
	 AeHoY3CtLtQoNAjUGz7nfMGP7Y3KJLkhR8z8F3P1VzMtSN8zzp/TIxCJ9ABs/bTDhrtxf
	 5SP8t57nPptaR/xy1u8KbWeEF1fjdbkioRJ1CpNmu/ALcPY0yeIeXd5NLktVlxTIh2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2pqr9tAZvpsD04BQCh4G9Jf0+wU3/S4zPddvMWP3c6g=;
	b=cTuqMHL844oEMyc7adsecqMWcLisO6m9AHXWxNUqpG256dTt+vdkQiNZ9LrQYufqFo6b
	 DYfUUOhJ3lw97JXTiZQxqbO27O2JTuUY5+v0mrLZU779hwE/5lHPcVIiQRy1zBBX0/PTX
	 XGjesJBoDv2gd5QFCnWaOrD9YD9VCtOyD2vqLHv374xoNNbHWxfo6c2fxIGf8GEI9Uy+k
	 uOh8rL6BpVvk5QHCM177gtiKgZGV5pyp0wAY41v4y3M66xoEQ3XsBo3asIMgrAYyzGVaA
	 koTglnVI6xNBsAcVoPdbaYihPusQaOrwRAMf+rACbxWk4woZARK09iZUxBYsoRUZAjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qc8miFvK;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAE0606A693
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAE0606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qc8miFvK
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so14959958a12.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 07:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795965111; x=1796569911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pqr9tAZvpsD04BQCh4G9Jf0+wU3/S4zPddvMWP3c6g=;
        b=Qc8miFvKf0vzlSLmXnBrmd+fFDuR5v3WsSC3MKTO1QTCUuZEwQ+58Ht5h35EX/d8FY
         mvv6Jvn+0iETsdioB6DzaANZjE8sxDgCqs7Xs+wGo6z/DFogw8lGDw04Dx1dTUOPKWs5
         JDLPW4LkwZDwzXF2M2yTNoKUrun5g7ZpYUwb974mwOW1m3LxWtKEH7se38bQCv8AQP9q
         /DJwJpSNDOaH4p9UMORZCeW0oG2OcZrpHrPy2KeAAMoo1I3P6GQbEA83QyR5NcQ72UIJ
         X/RmW0PXN8N4rg/oTxjQn+pIgMxitJs8C4RTxwFjZeyIqvEeRaOyJs59Ftvxpx8aT77T
         Wlvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795965111; x=1796569911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2pqr9tAZvpsD04BQCh4G9Jf0+wU3/S4zPddvMWP3c6g=;
        b=cqVu1Kg+74DedLXIDg9Yw4Gr4f96LwTVvQOf4pxVCqK9gRGWd8MA0gWUGghExnW8Zv
         n6l4MR6P4und/F0gTrBvOkBW5it/kaXXBMjvUiCPG7jW4kmD8xoB4WXRzw8A+iV9LeFt
         UkH1ZkrCs8T22nvHjFwrVuqsYAYi7KaTi6cX6V7LZQQcW1jLPqu4Hn9ovMj22whb68DF
         BukAf+FXAXyuVsl+HLcIDlYoox0KJ61VTAjfjjrwC9ieNIvRYbBHmaXvACovaakesVZP
         L/ZMjfU1u/z/FzXXjf7fz1C4qIRzWwExs8OTqR1atvPB7uZgZXCC4fd7b0k6cpT8d6ve
         H9rA==
X-Gm-Message-State: APuU4Z8HjSNnpwMLaoWzl30if4OiatgLDd8V8zHwPw+ecIVcJD/lbK4n
	z6KbwuNae9jsr4TYjv3sSdNMAZ8RFFkPBumYO1VQx0newWnSrfMmqBCCY0z+ukoO0g==
X-Gm-Gg: AZFdTZdxsTm6UXpZaJSApsng02bc6UKYhhOenYUHLY904id+D6h7CqJcJduthcFTNhJ
	D61XOVTA80t5zjYdZXeiUSdVFDVps/wbFUCz2WIMwUNXTP0xzcMwLOI6HU4e1svM1Eob3Ruf+kc
	wlbqzDTGuyoPecEOHmez1ESNC7AfCpTP8VSme22yaQBqJpr4tFaJsy5sN+5XakHzgqHzTTGIHrf
	vcYG2u6vfFCF++ltdCzNEO7breP8s0pWx28+rvFkqyud2P+b+1+g3VKRmBj621qFq++g8sU6C2R
	07S/I5NnqzVYHj1Z+M1tbWmOwRxSz6bi5luN5SF5ck9diE1IzT5rfx+6MIwBHASPRZ9DkdIQQG+
	XdjscgRDCwt/dNYEFM+CK/uwoDOJ5Z44E0gNWWEU+k3ks+JLCgbm9UGa8G3V0WEvXNWE2i/zA5p
	b8NApZXLwFV5X7Om7fsLcg9LG6NyiKJxAgpplHv7qUpOdnQYvc/BrBU9UZBu4cCsP4F0cUTw6/q
	F7vkWso7IfNckbSNvvNbJQzG9llGHF6j1n+FV5v4ENfWGUjFOrEKmfHkGEI+XwWHQ9WVn/yiwZ6
	9IVSvBEX3MADTdFV+LOrDxspNVhK+QIgT+3a0YRi43ZzbVtALjDMyVdsnhtCZPD2MGfnwj7p8Kj
	ODBXgIFmfRHBRi3ixJtqD0rscmPKRcN8DkptpakNnAPiDFSeD78yEt9cqjOuKb7dF7gwHScSK64
	Q1tgmTj2Ck7zfSmQaXxT1xwt6cuKyKBXUIXuT6yy0wKpnZD9lvU1AsuFhgKAbV3tpqVZHPqD0NZ
	E3qjZMD7aXEyilQvRIzGNrPO6plvVBrHak7dNHKf0G5xge0zhBcmwDBUAt/JLHMve+ONMqDrUvM
	jwu0YgdwXEul
X-Received: by 2002:a05:6402:914:b0:6bb:db98:d973 with SMTP id 4fb4d7f45d1cf-6bbdb98dbcbmr1363469a12.22.1795965110457;
        Sun, 29 Nov 2026 07:11:50 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710721bsm13772795a12.29.2026.11.29.07.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:11:49 -0800 (PST)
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
Subject: [PATCH net-next 3/4] net/sched: sch_cake: keep short GSO aggregates whole
Date: Sun, 29 Nov 2026 16:11:43 +0100
Message-ID: <20261129151144.2194312-4-julius@bairaktaris.de>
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

With split-gso, CAKE segments every GSO aggregate at enqueue. That is
one skb_gso_segment() per aggregate, then a queue operation, a COBALT
pass, a shaper step and a transmit per segment, and the device receives
single frames even when it segments TCP itself. All segments of an
aggregate share one flow, one host pair and one tin, so what splitting
buys is the grain at which the flow is served and signalled, not a
different share.

Queue an aggregate unsplit when the time its bytes need at the tin's or
the global shaper rate, whichever is slower, is at most 1/8 of the tin's
COBALT target: 625 us with the default 5 ms, about 25 kB at 320 Mbit/s.
cake_overhead() already sums the overhead of every segment of a GSO
skb, so the shaper and the flow's deficit are charged what the split
packets would have been charged, and the rate and the shares between
flows and hosts are unchanged. The tin counts every segment as a packet.
The decision is taken where the aggregate would be split, once its tin
is known.

At dequeue the head aggregate leaves whole only while it is still short
at the current rate and COBALT has nothing to signal for any of its
segments: no BLUE probability, not dropping, and its sojourn plus its
own wire time within the target. COBALT signals only in the dropping
state and enters it only for a packet whose sojourn exceeds the target,
which then holds for no segment; a drop schedule still decaying from an
earlier episode decays with the time, not with the packets, so it does
not change the verdict either. A bulk flow at a standing queue near the
target carries such a schedule almost all the time, so also requiring
none would split nearly every aggregate: in one 12 s download on the
router, 16329 of 133705 aggregates left whole with that test and 69969
of 130425 without it.
Otherwise it is replaced by its segments first, with its enqueue time
kept, and they are judged one at a time as before. The memory limit
splits the same way, so that one segment is dropped and not the
aggregate; drop_overlimit then counts the drops, not the change of the
queue length.

The aggregate is taken off its queue before it is segmented:
skb_segment_list() returns a frame list's head as the first segment and
links the others through its next pointer. The segments take its place
in front of the packet that followed it. They are accounted by their own
length, as at enqueue, so the backlog changes by their sum against the
length the aggregate was queued with, and the split is refused where
that would wrap the backlog. An aggregate that cannot be split stays at
the head and is dropped by the path that wanted it split, with that
path's counters: the memory limit's drop, or a drop at dequeue in place
of COBALT's verdict. A frame list that fails half way has lost the
segments it had cut, so it cannot be sent.

The ACK filter does not run on a whole aggregate, as it does not run on
segments split at enqueue.

What differs: a flow's bytes of up to one aggregate leave in one step,
at most target/8 ahead of where the shaper would have spread them, so a
packet of another flow can wait that long behind it instead of one MTU.
qlen counts a whole aggregate as one packet. Aggregates that need longer
and everything on a qdisc with no rate are split as before, and
no-split-gso is unchanged.


Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/sched/sch_cake.c | 225 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 217 insertions(+), 8 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 281c72ac530d..e7bf7bc97d9f 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -1566,7 +1566,178 @@ static int cake_advance_shaper(struct cake_sched_data *q,
 	return len;
 }
 
-static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free)
+/* A GSO aggregate may stay whole in a flow queue while the time its bytes
+ * need on the wire is small against the tin's target. Splitting it costs a
+ * segmentation, a queue operation and a shaper step per segment, and hands
+ * the device single frames. The aggregate is charged to the shaper and to the
+ * flow's deficit with the overhead of every segment it carries, so the rate
+ * and the shares between flows are those of the split packets. What changes
+ * is the grain: the flow's bytes leave in one step, at most 1/8 of the AQM
+ * target ahead of where the shaper would have spread them. Without a rate
+ * there is no wire time to bound, so those aggregates are split.
+ */
+#define CAKE_GSO_WHOLE_SHIFT	3
+
+/* the time @adjlen bytes take at the slower of the tin's and the global rate */
+static u64 cake_wire_ns(const struct cake_sched_data *q,
+			const struct cake_tin_data *b, u32 adjlen)
+{
+	return max(((u64)adjlen * q->rate_ns) >> q->rate_shft,
+		   ((u64)adjlen * b->tin_rate_ns) >> b->tin_rate_shft);
+}
+
+static bool cake_gso_keep_whole(const struct cake_sched_data *q,
+				const struct cake_tin_data *b, u32 adjlen)
+{
+	if (!q->rate_ns)
+		return false;
+
+	return cake_wire_ns(q, b, adjlen) <=
+	       b->cparams.target >> CAKE_GSO_WHOLE_SHIFT;
+}
+
+/* Whether the whole aggregate @skb at the head of @flow may leave as one
+ * packet now: it is still short at the current rate, and COBALT has nothing
+ * to signal for any of its segments, so that judging it once is the same as
+ * judging each of them. That holds with no BLUE probability, outside the
+ * dropping state, and when even its last byte, sent behind all the others,
+ * leaves within the target: no segment is then over the target when it leaves,
+ * so none enters the dropping state, and a drop schedule still decaying from an
+ * earlier one (a non-zero count) decays with the time alone.
+ */
+static bool cake_gso_dequeue_whole(const struct cake_sched_data *q,
+				   const struct cake_tin_data *b,
+				   const struct cake_flow *flow, ktime_t now,
+				   const struct sk_buff *skb)
+{
+	const struct cobalt_vars *vars = &flow->cvars;
+	u32 adjlen = get_cobalt_cb(skb)->adjusted_len;
+	u64 sojourn;
+
+	if (vars->p_drop || vars->dropping ||
+	    !cake_gso_keep_whole(q, b, adjlen))
+		return false;
+
+	sojourn = ktime_to_ns(ktime_sub(now, cobalt_get_enqueue_time(skb)));
+	return sojourn + cake_wire_ns(q, b, adjlen) <= b->cparams.target;
+}
+
+/* Replace the aggregate at the head of flow @idx by its segments, so that the
+ * queue is what splitting at enqueue would have left: each segment with its
+ * own length and overhead, the enqueue time of the aggregate, and the backlog,
+ * memory and byte counts of the segments. The tin's packet count already holds
+ * every segment. @notify tells the parents about the change; cake_drop()
+ * passes false, since its caller reports the change of the queue it measures
+ * around it, and its @to_free, where cake_dequeue() passes NULL.
+ *
+ * Returns the number of packets added to the queue, or -1 when the aggregate
+ * could not be split: it is then left at the head, charged its current
+ * truesize, for the caller to drop through its own drop path, with the reason
+ * in @reason when that is not NULL. That happens when the segmentation fails,
+ * since a frame list that fails half way has lost the segments it had cut, and
+ * when the segments would account more than the backlog can hold: they are
+ * counted by their own length, which a size table can make larger than the
+ * length the aggregate was queued with.
+ *
+ * The aggregate leaves the queue before it is segmented: skb_segment_list()
+ * returns the aggregate itself as the first segment and links the others
+ * through its next pointer, so the packet behind it is kept here, and the
+ * memory it was charged at enqueue too, which the segmentation may change.
+ */
+static int cake_split_head(struct cake_sched_data *q, struct Qdisc *sch,
+			   struct cake_tin_data *b, u32 idx, bool notify,
+			   struct sk_buff **to_free,
+			   enum qdisc_drop_reason *reason)
+{
+	struct cake_flow *flow = &b->flows[idx];
+	struct sk_buff *skb = flow->head, *next = skb->next;
+	struct sk_buff *segs, *seg, *nskb, *last = NULL;
+	netdev_features_t features = netif_skb_features(skb);
+	ktime_t enqueue_time = cobalt_get_enqueue_time(skb);
+	unsigned int truesize = skb->truesize, segsize = 0;
+	u32 len = qdisc_pkt_len(skb), numsegs = 0;
+	enum qdisc_drop_reason why;
+	u64 slen = 0;
+	s64 dlen;
+
+	skb_mark_not_on_list(skb);
+	segs = skb_gso_segment(skb, features & ~NETIF_F_GSO_MASK);
+	if (IS_ERR_OR_NULL(segs)) {
+		why = QDISC_DROP_GENERIC;
+		goto unsplit;
+	}
+
+	skb_list_walk_safe(segs, seg, nskb) {
+		numsegs++;
+		slen += seg->len;
+		segsize += seg->truesize;
+		last = seg;
+	}
+
+	if (unlikely((u64)READ_ONCE(sch->qstats.backlog) + slen >
+		     (u64)U32_MAX + len)) {
+		qdisc_qstats_overlimit(sch);
+		why = QDISC_DROP_OVERLIMIT;
+		/* @skb stays, as the first segment of a frame list */
+		skb_list_walk_safe(segs, seg, nskb) {
+			if (seg == skb)
+				continue;
+			skb_mark_not_on_list(seg);
+			if (to_free) {
+				tcf_set_qdisc_drop_reason(seg, why);
+				__qdisc_drop(seg, to_free);
+			} else {
+				qdisc_dequeue_drop(sch, seg, why);
+			}
+		}
+		/* the reference skb_segment_list() took on it */
+		if (segs == skb)
+			consume_skb(skb);
+		goto unsplit;
+	}
+
+	skb_list_walk_safe(segs, seg, nskb) {
+		qdisc_skb_cb(seg)->pkt_len = seg->len;
+		qdisc_skb_cb(seg)->pkt_segs = 1;
+		cobalt_set_enqueue_time(seg, enqueue_time);
+		get_cobalt_cb(seg)->adjusted_len = cake_overhead(q, seg);
+	}
+
+	/* the list ends at the packet behind the aggregate */
+	last->next = next;
+	flow->head = segs;
+	if (flow->tail == skb)
+		flow->tail = last;
+
+	dlen = (s64)slen - len;
+	WRITE_ONCE(sch->q.qlen, sch->q.qlen + numsegs - 1);
+	qstats_backlog_add(sch, dlen);
+	WRITE_ONCE(b->backlogs[idx], b->backlogs[idx] + dlen);
+	WRITE_ONCE(b->tin_backlog, b->tin_backlog + dlen);
+	WRITE_ONCE(b->bytes, b->bytes + dlen);
+	q->avg_window_bytes += dlen;
+	q->buffer_used += segsize - truesize;
+	if (q->overflow_timeout)
+		cake_heapify_up(q, b->overflow_idx[idx]);
+	if (notify)
+		qdisc_tree_reduce_backlog(sch, 1 - numsegs, -dlen);
+
+	/* the aggregate, or the reference skb_segment_list() took on it */
+	consume_skb(skb);
+	return numsegs - 1;
+
+unsplit:
+	/* the drop paths uncharge the skb's own truesize */
+	q->buffer_used += skb->truesize - truesize;
+	skb->next = next;
+	if (reason)
+		*reason = why;
+	return -1;
+}
+
+/* @grown counts the packets that splitting an aggregate added to the queue */
+static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free,
+			      unsigned int *grown)
 {
 	struct cake_sched_data *q = qdisc_priv(sch);
 	ktime_t now = ktime_get();
@@ -1591,6 +1762,16 @@ static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free)
 
 	b = &q->tins[tin];
 	flow = &b->flows[idx];
+	/* drop one segment, as with split packets, not the whole aggregate */
+	if (flow->head && qdisc_pkt_segs(flow->head) > 1 &&
+	    (q->config->rate_flags & CAKE_FLAG_SPLIT_GSO)) {
+		int added = cake_split_head(q, sch, b, idx, false, to_free,
+					    NULL);
+
+		/* else the aggregate is dropped below */
+		if (added > 0)
+			*grown += added;
+	}
 	skb = dequeue_head(flow);
 	if (unlikely(!skb)) {
 		/* heap has gone wrong, rebuild it next time */
@@ -1774,9 +1955,11 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	int len = qdisc_pkt_len(skb), ret;
 	struct sk_buff *ack = NULL;
 	ktime_t now = ktime_get();
+	bool same_flow = false, whole = false;
 	struct cake_tin_data *b;
 	struct cake_flow *flow;
-	bool same_flow = false;
+	unsigned int grown = 0;
+	u32 adjlen = 0;
 
 	/* choose flow to insert into */
 	idx = cake_classify(sch, &b, skb, q->config->flow_mode, &ret);
@@ -1814,7 +1997,14 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	if (unlikely(len > b->max_skblen))
 		WRITE_ONCE(b->max_skblen, len);
 
-	if (qdisc_pkt_segs(skb) > 1 && q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
+	if (qdisc_pkt_segs(skb) > 1 &&
+	    q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
+		adjlen = cake_overhead(q, skb);
+		whole = cake_gso_keep_whole(q, b, adjlen);
+	}
+
+	if (qdisc_pkt_segs(skb) > 1 && !whole &&
+	    q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
 		struct sk_buff *segs, *nskb;
 		netdev_features_t features = netif_skb_features(skb);
 		unsigned int slen = 0, numsegs = 0;
@@ -1853,10 +2043,12 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		int ack_pkt_len = 0;
 
 		cobalt_set_enqueue_time(skb, now);
-		get_cobalt_cb(skb)->adjusted_len = cake_overhead(q, skb);
+		get_cobalt_cb(skb)->adjusted_len = whole ? adjlen :
+						   cake_overhead(q, skb);
 		flow_queue_add(flow, skb);
 
-		if (q->config->ack_filter)
+		/* the filter does not run on segments split above either */
+		if (q->config->ack_filter && !whole)
 			ack = cake_ack_filter(q, flow);
 
 		if (ack) {
@@ -1877,7 +2069,8 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		}
 
 		/* stats */
-		WRITE_ONCE(b->packets, b->packets + 1);
+		WRITE_ONCE(b->packets, b->packets +
+			   (whole ? qdisc_pkt_segs(skb) : 1));
 		qstats_backlog_add(sch, len - ack_pkt_len);
 		q->avg_window_bytes += len - ack_pkt_len;
 		WRITE_ONCE(b->bytes, b->bytes + len - ack_pkt_len);
@@ -1969,7 +2162,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	prev_backlog = sch->qstats.backlog;
 
 	while (q->buffer_used > q->buffer_limit) {
-		drop_id = cake_drop(sch, to_free);
+		drop_id = cake_drop(sch, to_free, &grown);
 		if ((drop_id >> 16) == tin &&
 		    (drop_id & 0xFFFF) == idx)
 			same_flow = true;
@@ -1977,7 +2170,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 
 	prev_qlen -= sch->q.qlen;
 	prev_backlog -= sch->qstats.backlog;
-	b->drop_overlimit += prev_qlen;
+	b->drop_overlimit += prev_qlen + grown;
 
 	if (same_flow) {
 		qdisc_tree_reduce_backlog(sch, prev_qlen - 1,
@@ -2198,6 +2391,15 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 
 	/* Retrieve a packet via the AQM */
 	while (1) {
+		enum qdisc_drop_reason unsplit = QDISC_DROP_UNSPEC;
+
+		/* an aggregate that COBALT may act on is judged per segment */
+		if (flow->head && qdisc_pkt_segs(flow->head) > 1 &&
+		    (q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) &&
+		    !cake_gso_dequeue_whole(q, b, flow, now, flow->head))
+			cake_split_head(q, sch, b, q->cur_flow, true, NULL,
+					&unsplit);
+
 		skb = cake_dequeue_one(sch);
 		if (!skb) {
 			/* this queue was actually empty */
@@ -2244,6 +2446,12 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 			goto begin;
 		}
 
+		/* an aggregate that could not be split is not sent */
+		if (unsplit) {
+			reason = unsplit;
+			goto drop_skb;
+		}
+
 		reason = cobalt_should_drop(&flow->cvars, &b->cparams, now, skb,
 					    (b->bulk_flow_count *
 					     !!(q->config->rate_flags &
@@ -2252,6 +2460,7 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 		if (reason == QDISC_DROP_UNSPEC || !flow->head)
 			break;
 
+drop_skb:
 		/* drop this packet, get another one */
 		if (q->config->rate_flags & CAKE_FLAG_INGRESS) {
 			len = cake_advance_shaper(q, b, skb,
-- 
2.53.0

