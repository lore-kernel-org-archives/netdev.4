Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483522;
	b=scg6SXx4uj0Nii3durOv5wVPkzXHnGYfee63f5+b7mtzIcZ9+PJWjiN+YzNNJD5grTfv
	 u4jpdZBX29NVQw+4bmpqLEQlocdsC+xkMFznDWVTkRsYAxiRKvg81egZwRiPXF3FpfQEX
	 6rv3aSiushKgifuS1dV2+CqvVeuXsTXGEJE42JUrcc/ugjvNIUj71jNCaEo0esDUSwc89
	 cU8RDqq/ygyph6lezq6p8GiRzud5ugTJrpJZa8y1nU1rbqV27pAXn152Nnz590ox4VsxA
	 NXEoT7cutpJ9jaKm0Drx0j04fKaCOxClUeu0+w7MWzSxVUatLySQB838P4ftT+fOPOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JvcIJbcjBQw9f2ofAJQHEn05hoNUYJa3mZdpAVU0SaE=;
	b=VzzglinjwBzkEMVrmaCLaLtbC+DDtMfuWfPNL7KoJc2rwzOO40o5XmYqpZ4HDMeAHKA6
	 dyKQEoEq71K1EXAURYasMny8VFbJ0DkDwoheFF/QrSUEiNVZbbqSw6ikJnXHGzg2kSXz5
	 SiraVkFfNvjnJKXtP4X0S5x8jg7keAsXdfDlJSlfvXPe+/G2d8uwKMIEosIh8j0xp92j+
	 Wgb+ndtgsDsyKzqMyv45mF5pxzh8Gp4BXLwtKcWZ+o7s7ws6SxcHH+eriTxjN31PQ86h+
	 LBc6AdQJmif7TK6DR3Zycz7LOUOzVI9QPplAv0oAOlvJ7aeN0d/w2OZXu4RsdoUwERA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZrVPOxMT;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3787A606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 15:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3787A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZrVPOxMT
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5235be7be9so291581166b.2
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 07:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796483519; x=1797088319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JvcIJbcjBQw9f2ofAJQHEn05hoNUYJa3mZdpAVU0SaE=;
        b=ZrVPOxMTrkEIbbPtRReHJQn7ti3FCNU4pfyryPQd7vgeDAKYcDaTMPo9KixBxue8dh
         innn5xJvqcrc1/avIXZMzLl6SJmHSpkKxVG8cdkDWPs1lggnBpmzaDzyit19ev3jnBcs
         997B7j1tVwlMWCEUJSxHt5TobNj1O4reyjdKR1+OPC4cjUiiJaZLqajdqyzEJ993McuB
         NcRmz1e9UKCm7LA237G10UYxMakS9wS3E3CHzEN/N0g4tWMAupVTHz+kCLGn8xCdBtsV
         LnbC+ACsfCCQT9DYgaq4vbfEmFG1J+Jp4vtKLbN0Yj+9JUGgjQK4tZUCFmjpp+mJLSlx
         VKkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483519; x=1797088319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JvcIJbcjBQw9f2ofAJQHEn05hoNUYJa3mZdpAVU0SaE=;
        b=k12O2qWB6APoYvYbzO8Xrw3apyWfv4TTW5OigMi+RfzhIMfKFsndBiDYG1kRf4//9S
         IlX0ozufCMKIl11x0zPsee2d1xl/D0hDKSEcxDiizSHmHz7ngLA81F69gDAm0+H1ZL1T
         BT1fS0cXzb2hdmdu8pEzQR6+7NmP18h1U4n6j5ohoeOI0IolMH5MkV4mqmCUR78dUuXv
         IopsMyMMBbe5drjMtAaTEZbXhfx6gz/T5PxiHqTwBuIOFkRNFa91h5nRjSe3pYLpfC0h
         Y3H8v7vqpO6vglLq8VyE438jwJmhJ/dZGQpYIJJHw/doULtOwpT40nzj9eSEJDU4RdAD
         Abew==
X-Gm-Message-State: APuU4Z8uWcEcTsidBv3OAE5ZLyG0AqDegRkNyzLwwnnn3plctSAWaOhY
	Ev2O6k2QzC3kMrMxfmVIx0dzbtv+aBKqdjzD1YLN8ce5eYOnhB6oQcFHj7jD5bR7Gv4IM6m0vPg
	n4dPnSW3m
X-Gm-Gg: AZFdTZfovaqK4q2qUls6+xWFuLq9y4P32IWoSlOiS2wSnJdJJYshNjTmzylCZlGnWOf
	zVvdCjkawFXXxh+nhZZuMGLBVdLfNM1CnJf+Pt/JBN15+ksTF2tDYfKPNHz33avbt2AGMVa03oy
	zxvP8ue08J2YemvrhRvD72W57h6E8pGQmHCZzVxsZRV/ZKnsAdOa1F57MWhkqI20f6GtVwPZd18
	LOpdGK68e1/MtQq/rLENbY8QHQimQtyNuZg9B6MfkXO7BeSvFw1fzwaS8cMClZ/tVJ4SI8S3L7J
	S1CDW6RZfwQMVLu5BDR0DZ3MfWNwg1pI9nQpRqPXLVZeGvVeik4dgPPdcGXsWnC/rp1gYnkmOHa
	kSeSDNHiNyWuDOUfmf+D9C2MZ64mo8++uY6tNX7kWljZ/4Ep8eGLCzNfnRmBGBp9wOD+ar5SdsQ
	BV34Rm52tihDWhs3Xqkc5o2pwxqROtH+uAKp8DSmcfsZBJmMKFuZ360YeKNWaFt595wtNqvTWWL
	iMJorzvBGVuoNJnMrDaiBxoaWULL82568JijPqD6L9i4vNjKiNoCiSucE+AnmEx9etUXO2sJ593
	wDM2WsgkcoNw3osRbVubCe0WweMqglnIxHkMRHq3o3S34KkXJvHnY6GsqmiHQeMrCZKwZxI8afq
	wbvKfY0brni3Ja86Yv5h64XLT/x0HZn28X3yU1i5/dAZp900/7lfZ8G+OcK1dx1q6SL0Nshpq66
	RVSAKR5/RZvnNRM7Hhrc+3urYw15gmIM+5pu40gbnc224l8GhnmxLQHq+ZtciTVMne9d9iNqmBo
	JfHpdrTqJfRbxdAYdV/Kmdv/54JUG5Y4DVBInkj9P/GlIin0+dAKjhazJaun8vidVbT4zYIPKrY
	MfvOU3bx1tqpcmzYNjce7+J+sBr58bPOo7vn0+8ICg==
X-Received: by 2002:a17:907:9611:b0:c51:8c15:7eba with SMTP id a640c23a62f3a-c526246ade4mr331172766b.16.1796483519348;
        Sat, 05 Dec 2026 07:11:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513575.dip0.t-ipconnect.de. [217.81.53.117])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b38059bsm250753266b.17.2026.12.05.07.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:11:58 -0800 (PST)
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
Subject: [PATCH net-next v2 3/4] net/sched: sch_cake: keep short GSO aggregates whole
Date: Sat,  5 Dec 2026 16:11:55 +0100
Message-ID: <20261205151156.2702805-4-julius@bairaktaris.de>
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
For TCP and UDP aggregates cake_overhead() sums the overhead of every
segment from gso_size, so the shaper and the flow's deficit are charged
what the split packets would have been charged, and the rate and the
shares between flows and hosts are unchanged. SCTP aggregates
(GSO_BY_FRAGS), whose segments differ in size, are split as before; for
them, and on a qdisc with no rate, the aggregate's overhead is not
computed. The tin counts every segment as a packet. The decision is
taken where the aggregate would be split, once its tin is known, and
marked on the skb: only an aggregate queued whole is split later, so the
tin's count stays right when split-gso is switched at runtime, and one
queued under no-split-gso leaves whole as before.

At dequeue the head aggregate leaves whole only while it is still short
at the current rate and COBALT has nothing to signal for any of its
segments: no BLUE probability, not dropping, and its sojourn plus its
own wire time within the target. COBALT signals only in the dropping
state and enters it only for a packet whose sojourn exceeds the target,
which then holds for no segment; a drop schedule still decaying from an
earlier episode decays with the time, not with the packets, so it does
not change the verdict either. That judges the segments as if they left
back to back; with other flows in the tin they would leave later, and a
signal that one of them would have started lands on the flow's next
packet instead. A bulk flow at a standing queue near the target carries
such a schedule almost all the time, so also requiring none would split
nearly every aggregate: in one 12 s download on the router, 16329 of
133705 aggregates left whole with that test and 69969 of 130425 without
it. Otherwise it is replaced by its segments first, with its enqueue
time kept, and they are judged one at a time as before. The memory limit
splits the same way, so that one segment is dropped and not the
aggregate; drop_overlimit then counts the drops, not the change of the
queue length, and the parents are told of the split apart from the
drops, so that they count every drop.

The aggregate is taken off its queue before it is segmented:
skb_segment_list() returns a frame list's head as the first segment and
links the others through its next pointer. The segments take its place
in front of the packet that followed it. They are accounted by their own
length, as at enqueue, so the backlog changes by their sum against the
length the aggregate was queued with, and the split is refused where
that would wrap the backlog. The autorate-ingress window keeps the
length it counted when the aggregate arrived. The memory charge is moved
from the aggregate to its segments in two steps, since the segments can
carry less truesize than the GRO aggregate they came from. An aggregate
that cannot be split stays at the head, counted as one packet, and is
dropped by the path that wanted it split, with that path's counters: the
memory limit's drop, or a drop at dequeue in place of COBALT's verdict.
A frame list that fails half way has lost the segments it had cut, so it
cannot be sent.

The ACK filter does not run on a whole aggregate, as it does not run on
segments split at enqueue.

What differs: a flow's bytes of up to one aggregate leave in one step,
at most target/8 ahead of where the shaper would have spread them, so a
packet of another flow can wait that long behind it instead of one MTU.
qlen counts a whole aggregate as one packet. Aggregates that need longer
and everything on a qdisc with no rate are split as before, and
no-split-gso is unchanged.

On a Xiaomi AX3600 (IPQ8074, OpenWrt's 6.18 kernel), a TCP download
shaped at 320 Mbit/s took 10.5 % and 9.9 % fewer cycles per received
packet than with every aggregate split (69505 against 77660 and 62298
against 69153, one run each on two test images, so only the ratio
counts), with the probe's p99.9 delay rise at 1.8 and 4.3 ms against 3.0
and 3.2 ms.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v2:
- Move the memory charge from the aggregate to its segments in two u64
  steps. Computed in unsigned int, a split whose segments carry less
  truesize than the GRO aggregate added nearly 4 GiB to buffer_used, and
  the drop loop in cake_enqueue() then never ended (found by Sashiko,
  and as a soft lockup by a user of a downstream build).
- cake_split_head() no longer changes avg_window_bytes. With a size
  table the segments sum to less than the length the aggregate was
  queued with, and subtracting the difference from an autorate window
  that had just closed wrapped the counter and set the shaper rate from
  a sample in the 1e12 B/s range (Sashiko, and our own review).
- Report the growth of a memory-limit split to the parents apart from
  the drops: qdisc_tree_reduce_backlog() was handed the drops minus the
  growth, so an htb parent counted fewer drops than CAKE (Sashiko).
- Split later only an aggregate that was queued whole under split-gso,
  marked in the cb at enqueue: one queued under no-split-gso and split
  after split-gso was switched on left the tin's packet count short
  (Sashiko).
- WRITE_ONCE() for the flow->head store in cake_split_head(), which
  cake_dump_class_stats() reads without the qdisc lock (Sashiko).
- Keep no SCTP aggregate (GSO_BY_FRAGS) whole: cake_overhead() charges
  it from gso_size, about 65 kB per segment, so a local SCTP sender took
  the link from the other flows; it is split at enqueue as before
  (found by Sashiko's review against the development tree). cake_overhead() itself
  gets a fix for net, sent separately.
- Keep nothing whole and skip cake_overhead() at enqueue when the qdisc
  has no rate.
- When the split of an aggregate fails, take the segments the tin
  counted off its packet count, since one skb is dropped in their place.
- Comment and message no longer call the dequeue test an equivalence
  when other flows share the tin (Sashiko); the router numbers, measured
  with v1, moved here from the cover.
- Under QEMU (KVM) on net-next, forwarded TCP that GRO merged from
  virtio-net: with a 100 kB memory limit, v1 stalled in cake_enqueue()
  within 30 s and v2 ran clean (3 runs). With v1 plus the first fix,
  autorate-ingress under "stab linklayer atm" peaked at a capacity
  estimate of 8.7e11 to 4.1e12 B/s, an htb parent counted 280 to 351
  drops fewer than CAKE, and switching split-gso at runtime sent 52 to
  72 more skbs than the tin counted; with v2 the estimate stayed at
  2.1e8 to 2.4e8 B/s and both counts matched (3 runs each). With a
  local SCTP sender beside a TCP stream through a 1 Gbit/s shaper, the
  two used 572 and 741 Mbit/s together before the SCTP change (1 run per
  message size) and 972 to 1015 Mbit/s after it (3 runs), as without
  the series (956 to 1065).

 net/sched/sch_cake.c | 249 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 242 insertions(+), 7 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 403e93923608..020863c65a5c 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -290,6 +290,7 @@ enum {
 struct cobalt_skb_cb {
 	ktime_t enqueue_time;
 	u32     adjusted_len;
+	bool    gso_whole;	/* queued unsplit under split-gso */
 };
 
 static u64 us_to_ns(u64 us)
@@ -1566,7 +1567,189 @@ static int cake_advance_shaper(struct cake_sched_data *q,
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
+ * packet now: it is still short at the current rate, and COBALT would have
+ * nothing to signal for any of its segments if they left back to back. That
+ * holds with no BLUE probability, outside the dropping state, and when even
+ * its last byte, sent behind all the others, leaves within the target: no
+ * segment is then over the target, so none enters the dropping state, and a
+ * drop schedule still decaying from an earlier one (a non-zero count) decays
+ * with the time alone. With other flows in the tin the segments would leave
+ * later than back to back, and a signal that one of them would have started
+ * lands on the flow's next packet instead.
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
+ * memory and byte counts of the segments. The autorate window keeps the length
+ * the aggregate was counted with when it arrived. The tin's packet count
+ * already holds every segment, since only an aggregate queued whole under
+ * split-gso is split here. @notify tells the parents about the change;
+ * cake_drop() passes false and adds the growth to the counts its caller
+ * reports apart from the drops, and its @to_free, where cake_dequeue() passes
+ * NULL.
+ *
+ * Returns the number of packets added to the queue, or -1 when the aggregate
+ * could not be split: it is then left at the head, charged its current
+ * truesize and counted as one packet, for the caller to drop through its own
+ * drop path, with the reason in @reason when that is not NULL. That happens
+ * when the segmentation fails, since a frame list that fails half way has lost
+ * the segments it had cut, and when the segments would account more than the
+ * backlog can hold: they are counted by their own length, which a size table
+ * can make larger than the length the aggregate was queued with.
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
+	u16 queued = qdisc_pkt_segs(skb);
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
+		get_cobalt_cb(seg)->gso_whole = false;
+	}
+
+	/* the list ends at the packet behind the aggregate */
+	last->next = next;
+	WRITE_ONCE(flow->head, segs);
+	if (flow->tail == skb)
+		flow->tail = last;
+
+	dlen = (s64)slen - len;
+	WRITE_ONCE(sch->q.qlen, sch->q.qlen + numsegs - 1);
+	qstats_backlog_add(sch, dlen);
+	WRITE_ONCE(b->backlogs[idx], b->backlogs[idx] + dlen);
+	WRITE_ONCE(b->tin_backlog, b->tin_backlog + dlen);
+	WRITE_ONCE(b->bytes, b->bytes + dlen);
+	/* the segments can carry less truesize than the aggregate */
+	q->buffer_used -= truesize;
+	q->buffer_used += segsize;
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
+	q->buffer_used -= truesize;
+	q->buffer_used += skb->truesize;
+	/* the tin counted each segment; one skb is dropped in their place */
+	WRITE_ONCE(b->packets, b->packets - (queued - 1));
+	skb->next = next;
+	if (reason)
+		*reason = why;
+	return -1;
+}
+
+/* @grown, @grown_bytes: what splitting an aggregate added to the queue */
+static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free,
+			      unsigned int *grown, s64 *grown_bytes)
 {
 	struct cake_sched_data *q = qdisc_priv(sch);
 	ktime_t now = ktime_get();
@@ -1591,6 +1774,18 @@ static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free)
 
 	b = &q->tins[tin];
 	flow = &b->flows[idx];
+	/* drop one segment, as with split packets, not the whole aggregate */
+	if (flow->head && get_cobalt_cb(flow->head)->gso_whole) {
+		u32 backlog = sch->qstats.backlog;
+		int added = cake_split_head(q, sch, b, idx, false, to_free,
+					    NULL);
+
+		/* else the aggregate is dropped below */
+		if (added > 0) {
+			*grown += added;
+			*grown_bytes += (s64)sch->qstats.backlog - backlog;
+		}
+	}
 	skb = dequeue_head(flow);
 	if (unlikely(!skb)) {
 		/* heap has gone wrong, rebuild it next time */
@@ -1774,9 +1969,12 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	int len = qdisc_pkt_len(skb), ret;
 	struct sk_buff *ack = NULL;
 	ktime_t now = ktime_get();
+	bool same_flow = false, whole = false;
 	struct cake_tin_data *b;
 	struct cake_flow *flow;
-	bool same_flow = false;
+	unsigned int grown = 0;
+	s64 grown_bytes = 0;
+	u32 adjlen = 0;
 
 	/* choose flow to insert into */
 	idx = cake_classify(sch, &b, skb, q->config->flow_mode, &ret);
@@ -1814,7 +2012,16 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	if (unlikely(len > b->max_skblen))
 		WRITE_ONCE(b->max_skblen, len);
 
-	if (qdisc_pkt_segs(skb) > 1 && q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
+	/* no rate: nothing to bound; SCTP (GSO_BY_FRAGS) is split as before */
+	if (qdisc_pkt_segs(skb) > 1 &&
+	    q->config->rate_flags & CAKE_FLAG_SPLIT_GSO && q->rate_ns &&
+	    skb_shinfo(skb)->gso_size != GSO_BY_FRAGS) {
+		adjlen = cake_overhead(q, skb);
+		whole = cake_gso_keep_whole(q, b, adjlen);
+	}
+
+	if (qdisc_pkt_segs(skb) > 1 && !whole &&
+	    q->config->rate_flags & CAKE_FLAG_SPLIT_GSO) {
 		struct sk_buff *segs, *nskb;
 		netdev_features_t features = netif_skb_features(skb);
 		unsigned int slen = 0, numsegs = 0;
@@ -1830,6 +2037,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 			cobalt_set_enqueue_time(segs, now);
 			get_cobalt_cb(segs)->adjusted_len = cake_overhead(q,
 									  segs);
+			get_cobalt_cb(segs)->gso_whole = false;
 			flow_queue_add(flow, segs);
 
 			qdisc_qlen_inc(sch);
@@ -1853,10 +2061,13 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		int ack_pkt_len = 0;
 
 		cobalt_set_enqueue_time(skb, now);
-		get_cobalt_cb(skb)->adjusted_len = cake_overhead(q, skb);
+		get_cobalt_cb(skb)->adjusted_len = whole ? adjlen :
+						   cake_overhead(q, skb);
+		get_cobalt_cb(skb)->gso_whole = whole;
 		flow_queue_add(flow, skb);
 
-		if (q->config->ack_filter)
+		/* the filter does not run on segments split above either */
+		if (q->config->ack_filter && !whole)
 			ack = cake_ack_filter(q, flow);
 
 		if (ack) {
@@ -1877,7 +2088,8 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		}
 
 		/* stats */
-		WRITE_ONCE(b->packets, b->packets + 1);
+		WRITE_ONCE(b->packets, b->packets +
+			   (whole ? qdisc_pkt_segs(skb) : 1));
 		qstats_backlog_add(sch, len - ack_pkt_len);
 		q->avg_window_bytes += len - ack_pkt_len;
 		WRITE_ONCE(b->bytes, b->bytes + len - ack_pkt_len);
@@ -1969,7 +2181,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	prev_backlog = sch->qstats.backlog;
 
 	while (q->buffer_used > q->buffer_limit) {
-		drop_id = cake_drop(sch, to_free);
+		drop_id = cake_drop(sch, to_free, &grown, &grown_bytes);
 		if ((drop_id >> 16) == tin &&
 		    (drop_id & 0xFFFF) == idx)
 			same_flow = true;
@@ -1977,6 +2189,14 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 
 	prev_qlen -= sch->q.qlen;
 	prev_backlog -= sch->qstats.backlog;
+	/* the parents learn of the splits apart from the drops, which are
+	 * then the change of the queue with the growth added back
+	 */
+	if (grown) {
+		qdisc_tree_reduce_backlog(sch, -(int)grown, -(int)grown_bytes);
+		prev_qlen += grown;
+		prev_backlog += (u32)grown_bytes;
+	}
 	b->drop_overlimit += prev_qlen;
 
 	if (same_flow) {
@@ -2200,6 +2420,14 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 
 	/* Retrieve a packet via the AQM */
 	while (1) {
+		enum qdisc_drop_reason unsplit = QDISC_DROP_UNSPEC;
+
+		/* an aggregate that COBALT may act on is judged per segment */
+		if (flow->head && get_cobalt_cb(flow->head)->gso_whole &&
+		    !cake_gso_dequeue_whole(q, b, flow, now, flow->head))
+			cake_split_head(q, sch, b, q->cur_flow, true, NULL,
+					&unsplit);
+
 		skb = cake_dequeue_one(sch);
 		if (!skb) {
 			/* this queue was actually empty */
@@ -2246,6 +2474,12 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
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
@@ -2254,6 +2488,7 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 		if (reason == QDISC_DROP_UNSPEC || !flow->head)
 			break;
 
+drop_skb:
 		/* drop this packet, get another one */
 		if (q->config->rate_flags & CAKE_FLAG_INGRESS) {
 			len = cake_advance_shaper(q, b, skb,
-- 
2.53.0

