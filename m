Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094780;
	b=agE7bsXv+L49HUiTNGkyJOSLdgi2L0rOD6ajkYxNuKtYJk/O5lfKDYAcyWEbKdOdi/bq
	 HaHJd70X2Ryj1ugkxOjX+UpVYZ3ycznmwIpPG52PHZWG9naU1/3P9dBh3gwmPhJ9adWiZ
	 gcOBXmjskHyAGEyU3P3whja+ywcDDUn8cDgyAvW+uaP27IctkHL52NiuhR4R6l7bseI9i
	 Yw6eQ0AeauyWsixG4+UBSMMEL4K6FztZbDQmpOZaX6mZ+XDMhGF1GbXvaYT8OJhXkch4w
	 MBcjjp+ah+YwYx07PiwFUDVzpbSCUP5/L5O/B6GMpzTNDL0RBMKv6H06QeUD+by+GvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1zL/35k2uT1aEiGrIKIFqD0dfYZ5vL6YiQDYCG0CnaU=;
	b=APkQCfuZ8z83DkdtvwKzisNs9BUvGb/g54w4zQjj62RMLAwq4sUvm0oiz3FJt8TqSdYY
	 XtvUNM9uLCq3mId43oR/EowVBa9PnLJjXYMbeCXeaGyXRGVYRut9Vt3GwbntNo16bcsjA
	 qaxiAESEECkh66fNllG1Sye/LWuYP2zkgQ9oTCTJuBsnc+HFp3QkrRMz1OY5RT3+DFE9G
	 9vdJYBFKrnu89rQHXi5Cq2vG4L3CraFYF2UqVqY5aFhqgKU+uMQ/tye2FjW2iEW9tDvso
	 MuEsC2GfrH4X9gZEQJdqm86BvLtXdIqVUC87O6npRQRV8CbR/vyEPEF+WCJSX7ofSBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=x3X7R5Xx;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9C3606A327
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC9C3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=x3X7R5Xx
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55995a9ca3so224700366b.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797094778; x=1797699578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1zL/35k2uT1aEiGrIKIFqD0dfYZ5vL6YiQDYCG0CnaU=;
        b=x3X7R5XxKk4h8++FooDIB551ABMMVCJDfat58IJOXbz14SoT+I8m1hL2c9J+WsEa3s
         9ugafPEzI6qQUWbEN8Zo7VK0WJR4xptsCoWuqBqxY36Qx4JNzYSAJNBGgvtEipsbA66P
         hxAJtMBVR6lC59cDa2mS0tY2z9r8ZWsA2bkrcJXb0f6S0EquBT1ef2fLvrhT7fGBkPEw
         9f7mlBwWQjsePDc9jE3tX9mwHsaegXboT3/C3009SwUfmAnFxNCxEk6ev6Go5o+M7SRz
         X6zF0nO/eiSDIF0VS8muAHd9L2agB9YaLhIK5l82sVwOnp+2WdVFWvNLomDWgWo6SREP
         9ZpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094778; x=1797699578;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1zL/35k2uT1aEiGrIKIFqD0dfYZ5vL6YiQDYCG0CnaU=;
        b=UlJQOIwJbKcOjEqTt0+rFA2Y+UYxRBXF1QtUfsN59UA6G6LfAXhBANJ/GBbGYjsfp5
         QOTuB2304zgxziuCT1v6LuoV0dmt5Xuh2KA1VhSuTIsS2nXC0HRGjg5OTVNEGAYfk1fQ
         SbPucZ/oSLa8qkl7hTrpKZERlA490AphUuHN6Vx+C+0OeieYj2fqx23c/zAKZVr8ccC9
         jmev7uWsTgvhhDuxM3b5bdmJoajnhGbLBf2kkv8wJKcCxDc+N754p66tjXKd+mPRiPRJ
         jk67TCzTYJCsXYBe/sWxZY1F2D7cC76u3RMYCtBUFjfhAbdTXVmBzjENS/ow8eN+Mu+3
         jp9A==
X-Gm-Message-State: AB4q+uFx+wh62yE4G8stOyqNDyFQmIshKpLXr1UIQBf/q6fKvxNaiqLh
	hIT/UeXuNoJKJjVq+8wd62Dmj0COYkJ2lgTrAkn1UV1vqvRVcgEunPS6zQQDi35XbVDp2LA0XZb
	TYrQ8/DSE
X-Gm-Gg: AZFdTZejKZ8t3GffLSsM23FVDuUsl7Au6R395FQF+aU2Jps8KvGp6nV43L+j7+LS80n
	n7vDGY1WPZNSeL5iKyH3znBFmXyVFmpFEI0PKvl5IEAO2A2iZhq0pMWsiIe5wMX8EWSSCD44EgB
	/uAGXlgtbbcfiEeC1q2+eVnWU8xbCW44i1lbb7+nfRul3tymsd6D1yj1YsL/PEo2OhRl5uY5w8Y
	qlyhmdcSbXYOmtiSA4+wRLQu7CNuVbTwE4HJrHfilZwytlhd5wAZjc7F+8UIQGzKuDCqunM673e
	mlw7mUVETn3eYk6qN+EJ+M5Op68p882iab+4A6JJ05m5j0cBZKcMWPjyIRrjNh2Kaqjf2b24+ll
	bcva+bjC7dRRn+3laANaNcm8v+z7B2fdMnl/M1x9eKr5TvqyEYdguW47Ualf9Gzz7wY2F4v00RE
	811dm/8MV1movCT+GtpqPU/+QWtoAfNUu4eP50lXbF2h28nTJH/jA27N9v4FK3CQwGvUIjZzzf8
	L0H69nhoiiBYGLZCo2XkNcsSQ5ygCJjO8VfngN/PBxYx41MiJ414hN/M+rveRKfD6xDIV5Q9bH/
	wnkACn2sIuhzFyqkIEBqLC+zZSUy97a00Gm3oPfvWEtZNKHTrzRdhtmVEccFpy0/+NmkO7q637B
	CLU6oBzwtwbLubA3xrqaLJ79hwQhKYDJ+I57lVPoymCIvwQCgOXBaOznLGxp6eOQTUUWcaaPeX4
	gFhGsK6npA8fANJEMDPzKD/qYAXJ72n+dSz/LKcwe8Is7DvO5/RysMl+rgKqeUsGwY1jmkbkMc4
	tWH8u2BlROePSuAFqrCbhauEhLXp6fHLPm/cWSydC56LQW62xGB/nvHfcnDz+uNRofEq9J5wzXG
	B+cHueUh64sC2pqj+dXzv2XlAA9abYgf
X-Received: by 2002:a17:907:a287:b0:c55:8fff:b92b with SMTP id a640c23a62f3a-c55f39adf58mr83737466b.37.1797094778312;
        Sat, 12 Dec 2026 08:59:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm205751366b.44.2026.12.12.08.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:59:37 -0800 (PST)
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
Subject: [PATCH net-next v3 1/3] net/sched: sch_cake: give the shaper timer slack
Date: Sat, 12 Dec 2026 17:59:34 +0100
Message-ID: <20261212165936.4080290-2-julius@bairaktaris.de>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the shaper holds the next packet back, CAKE arms its watchdog for
the exact time that packet may leave. At a few hundred Mbit/s that is a
timer interrupt, a softirq and a qdisc run for nearly every packet.

Let the timer fire up to four packet times late, so that it sends a few
packets per wakeup. The shaper keeps its rate, since it sends what it
owes once the timer runs. Every packet the shaper holds back can wait
that much longer, and COBALT counts the wait as sojourn, so the slack is
bounded by an eighth of the smallest target of the tins and by 100 us.
The packet time is that of a full-sized frame as the shaper charges it,
with the configured overhead and ATM or PTM framing. Where it is longer
than the bound, a late wakeup would still send one packet and only add
delay, so the timer stays exact.

With the default 5 ms target the bound is 100 us: four packet times of
1514 bytes are 48 us at 1 Gbit/s, and below about 121 Mbit/s the timer
stays exact. The lan preset (50 us target) bounds the slack to 6.25 us,
so the timer stays exact below about 1.9 Gbit/s; the datacentre preset
(5 us) keeps it exact below about 19 Gbit/s.

With one TCP stream shaped at 300 Mbit/s and the default target under
QEMU, the watchdog fired 7530-7552 times per second instead of
24040-26013, with 283-287 Mbit/s in both (2 runs each).

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v3:
- The slack is bounded by an eighth of the smallest tin target as well
  as by 100 us. With the lan preset (50 us target) at 1 Gbit/s, v2's
  48 us slack put the packets the shaper held back over the target, and
  a single CUBIC flow at 1 ms RTT fell from 494 to 109 Mbit/s in Jonas
  Köppeler's tests [1]; Sashiko asked for the same bound.
- The packet time is that of the frame length the shaper charges,
  through cake_wire_len(), now shared with cake_calc_overhead()
  (Sashiko).
- Under QEMU (KVM, veth, one TCP stream, 2 runs each) with the lan
  preset at 1 Gbit/s, the watchdog fired a median 10.7-11.2 us after
  the requested time without this patch, 57.5 us with v2 and
  10.5-11.8 us with v3, and CAKE dropped 1442-2350, 14169-15109 and
  2309-3142 packets. With "conservative" at 130 Mbit/s, v2 fired
  110.8-111.8 us late and v3 8.3-8.9 us.

[1] https://lore.kernel.org/all/4b9f8cc5-e30e-4392-a8fe-ab45924e7a2c@tu-berlin.de/

 net/sched/sch_cake.c | 66 ++++++++++++++++++++++++++++++++++----------
 1 file changed, 52 insertions(+), 14 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index af8d820053962..54e23da383bbe 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -229,6 +229,7 @@ struct cake_sched_data {
 	/* time_next = time_this + ((len * rate_ns) >> rate_shft) */
 	ktime_t		time_next_packet;
 	ktime_t		failsafe_next_packet;
+	u64		timer_slack;
 	u64		rate_ns;
 	u16		rate_shft;
 	u16		overflow_timeout;
@@ -1379,18 +1380,9 @@ static u64 cake_ewma(u64 avg, u64 sample, u32 shift)
 	return avg;
 }
 
-static u32 cake_calc_overhead(struct cake_sched_data *qd, u32 len, u32 off)
+/* the length the shaper charges for @len bytes of network data */
+static u32 cake_wire_len(const struct cake_sched_config *q, u32 len)
 {
-	struct cake_sched_config *q = qd->config;
-
-	if (q->rate_flags & CAKE_FLAG_OVERHEAD)
-		len -= off;
-
-	if (qd->max_netlen < len)
-		WRITE_ONCE(qd->max_netlen, len);
-	if (qd->min_netlen > len)
-		WRITE_ONCE(qd->min_netlen, len);
-
 	len = max((s32)len + q->rate_overhead, (s32)q->rate_mpu);
 
 	if (q->atm_mode == CAKE_ATM_ATM) {
@@ -1405,6 +1397,23 @@ static u32 cake_calc_overhead(struct cake_sched_data *qd, u32 len, u32 off)
 		len += (len + 63) / 64;
 	}
 
+	return len;
+}
+
+static u32 cake_calc_overhead(struct cake_sched_data *qd, u32 len, u32 off)
+{
+	struct cake_sched_config *q = qd->config;
+
+	if (q->rate_flags & CAKE_FLAG_OVERHEAD)
+		len -= off;
+
+	if (qd->max_netlen < len)
+		WRITE_ONCE(qd->max_netlen, len);
+	if (qd->min_netlen > len)
+		WRITE_ONCE(qd->min_netlen, len);
+
+	len = cake_wire_len(q, len);
+
 	if (qd->max_adjlen < len)
 		WRITE_ONCE(qd->max_adjlen, len);
 	if (qd->min_adjlen > len)
@@ -1618,6 +1627,11 @@ static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free)
 	return idx + (tin << 16);
 }
 
+static void cake_watchdog_schedule(struct cake_sched_data *q, u64 next)
+{
+	qdisc_watchdog_schedule_range_ns(&q->watchdog, next, q->timer_slack);
+}
+
 static u8 cake_handle_diffserv(struct sk_buff *skb, bool wash)
 {
 	const int offset = skb_network_offset(skb);
@@ -1797,7 +1811,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 					    ktime_to_ns(
 						   q->failsafe_next_packet));
 				sch->qstats.overlimits++;
-				qdisc_watchdog_schedule_ns(&q->watchdog, next);
+				cake_watchdog_schedule(q, next);
 			}
 		}
 	}
@@ -2073,7 +2087,7 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 			       ktime_to_ns(q->failsafe_next_packet));
 
 		sch->qstats.overlimits++;
-		qdisc_watchdog_schedule_ns(&q->watchdog, next);
+		cake_watchdog_schedule(q, next);
 		return NULL;
 	}
 
@@ -2283,7 +2297,7 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 		u64 next = min(ktime_to_ns(q->time_next_packet),
 			       ktime_to_ns(q->failsafe_next_packet));
 
-		qdisc_watchdog_schedule_ns(&q->watchdog, next);
+		cake_watchdog_schedule(q, next);
 	} else if (!sch->q.qlen) {
 		int i;
 
@@ -2597,6 +2611,9 @@ static void cake_configure_rates(struct Qdisc *sch, u64 rate, bool rate_adjust)
 	u32 mtu = likely(rate_adjust) ? 0 : psched_mtu(qdisc_dev(sch));
 	struct cake_sched_data *qd = qdisc_priv(sch);
 	struct cake_sched_config *q = qd->config;
+	struct net_device *dev = qdisc_dev(sch);
+	u64 pkt_ns, max_slack;
+	u32 pkt_len;
 	int c, ft;
 
 	switch (q->tin_mode) {
@@ -2638,6 +2655,27 @@ static void cake_configure_rates(struct Qdisc *sch, u64 rate, bool rate_adjust)
 
 	qd->rate_ns   = qd->tins[ft].tin_rate_ns;
 	qd->rate_shft = qd->tins[ft].tin_rate_shft;
+
+	/* Waking the shaper for every packet costs a timer interrupt and a
+	 * softirq each. Let the timer fire up to four packet times late, so
+	 * that it sends a few packets per wakeup; the shaper still meets its
+	 * rate, since it catches up on what it owes. Every packet the shaper
+	 * holds back waits up to the slack longer, and COBALT counts that
+	 * wait as sojourn, so the slack is kept to an eighth of the smallest
+	 * target of the tins, and to 100 us. A packet time is that of a full
+	 * frame as the shaper charges it. Where it is longer than the bound, a
+	 * late wakeup would still send one packet only, so the timer stays
+	 * exact.
+	 */
+	pkt_len = q->rate_flags & CAKE_FLAG_OVERHEAD ? READ_ONCE(dev->mtu) :
+						      psched_mtu(dev);
+	pkt_ns = ((u64)cake_wire_len(q, pkt_len) * qd->rate_ns) >>
+		 qd->rate_shft;
+	max_slack = 100 * NSEC_PER_USEC;
+	for (c = 0; c < qd->tin_cnt; c++)
+		max_slack = min(max_slack, qd->tins[c].cparams.target >> 3);
+	qd->timer_slack = pkt_ns > max_slack ? 0 :
+			  min(4 * pkt_ns, max_slack);
 }
 
 static void cake_reconfigure(struct Qdisc *sch)
-- 
2.53.0

