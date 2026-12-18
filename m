Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623845;
	b=ksmqSfX774mGyek58hCk0JclC6taA6lQY7BLoVcOhxJbiCyIuoy7FggFhVk3iCiuXIpd
	 LeX2v2ckl99JPiiY4wPTvp1lthOKkv374T1G2q+qyAW0qt0uVnb349Wo2YfIyuUyVkK/H
	 Q3B+7XUFUyGGhTDvor3oZXfMmLm5gtBa9kO+M0IxBwUzK/+ymZ+xEvD91w68UM5emfmmA
	 eKXA5AvIeDXd6S+Vs5pnEp48nB+Vh6gNNmcnpItTcRKO3nyv1hBWhn47HctmQuCUtY97D
	 zStwT9o6T/7xS0b7GeYHpGGKr4NpKqrc3z73ECMkSLeogRwVMz3aipBAY0Qb7HoDHew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=O00EFjBY5SwyUJjBpEiZYavgMYdl/KfeiWUFw64T0+4=;
	b=kOl5AS1RS1KKm7OQUn0rvQFrmhcrz8q6czQ++UmfQ03JNIa0UByVLb2pvr0Jxg9tu7Gx
	 DEuqtWJiOdivcV9mfoLc8t1Mft9A1Xb0CbB9C903f/G1qG87+SdF4i8AXylJMaeXc7KX8
	 USAftOYBYb4fN6oE5HxMQzZe+2kTw81kQ17wO4qfUzIt7HRg1V485I+d/QMDIOjORwS9Z
	 VDSM/prn2PlMBAFSedtYjHr9yeFCUeWpip0Fq3O33UrIZERWWJV54d3z7HdIuiUYvGBZ8
	 vZj08GYWGZsu+rVotA3cghi6805o4JEZEwEUAYPhTZe3ilw8K7MjQpTcU5tZnVV+HQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EVK0vAdR;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015D7606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 015D7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EVK0vAdR
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5198302d38so370945066b.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797623842; x=1798228642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O00EFjBY5SwyUJjBpEiZYavgMYdl/KfeiWUFw64T0+4=;
        b=EVK0vAdRSOMxkcOPWQF8H/VBRZ53bxRoRsl86gHnjVOcdp8nnerWWlUB1qwvi+cI8f
         zMucbOdIVdpjzpPJVq/jo+NSI8+og2S0wCqmHHsoJRFMvxP6Km+m3ghPOUGwwIRupKB0
         Mcpfw2TpXlw9wPJeXKJ1ISnMOtg+coSZQThuqlM/2iFE0+CKoaC5R4xIac9yh6acM9Xk
         sGdqXW797/0G/4ODp5cJjqllcmeED4ZXvkp9PjShFWvyZzwKu0jLOI4/zAyCGCzfIcAv
         wPePH4KjqX8IfOBMUsOvdRTIU6Puv/+CuS5WGFbvUOQdFqx2iEqwT2iD+KKCP90IqrD/
         ijkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623842; x=1798228642;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O00EFjBY5SwyUJjBpEiZYavgMYdl/KfeiWUFw64T0+4=;
        b=qODvWm+9T72LXD7K7rufpXEhiPivPO5dsB9cDFWhESJGeJvc1257uYuQly1XMthN2T
         Mr4nhItm07klP3jDIsYT7DpQ+E7ZE/MPdQ6/qkQvBRk0UC8y+8ESt9BCf8DoxtGwjbMs
         fb+5VaPTZ2OjzO58gtG4zti7ui6kszUK5bbuY0p4EBgx/URphmANAsyYnUXQp+ra6y/0
         8T6vbn9Lg/djYnly2XWykEfWz858R0Le/TgzqfjSnlaf+88SWOUgN6CbImtxm/rgxX8y
         yCwcC6Uo6MMRAXqfHM+WhEkd6twrF90YEzomSUyw4Rv54pnYFUQ4RkAYrfAmwj0RS4WC
         T4aA==
X-Gm-Message-State: AB4q+uFXQraBPK4j1vfV13TRTVGAxUBFOg9sJr6TEdaPY2w/3EMX9nGe
	WJrs/HbxFXrqJBPLKnpBG8uz3XZIUGc5nHRXdRVeva3gj0E4XCerI7WAd0PJ8pfIjg==
X-Gm-Gg: AZFdTZdbC5t0E1LaMipmQUTi6VoNgRpUrdfyrmQNq2y4FGoAdo17CGTZTc8f4PUOKX6
	z7p+uqZsfxr0y+KuxAnutJp2jlCQ5Qnt7qgMdKBEGv8WTJXjL5+npUm1Q6f+C9HMScNmENguHso
	rfHCkbPWV1TCiEGgt3N2qC0t4sS0QHm6j+v1Zq+zKm+VWfdRhVOdxxBND+ithNnTw4GJZ56oQ56
	0LbYm2qu58LrYs5jRRGvbY8arL3pyDHzALsEVHEOrUhCDpoU7L9X/iWYztTC4D3e7+KVztpq6o8
	+bq0mA6u8h4RTim9UTR5VL1JKcAlPmZHzYoDMrc3fTFxfPC/2QiaOGEzkcxTJ78BqoakZtGsFKI
	TwirCFf9ihXOsLdGlpsWecm958D6HYsjDe04zTqHOivlnKOXD9x3eeYqDzz7Qjkl+MEyYJCRDXf
	OtpHEcl4vQNWam8EYKl41ID1e2KTLcGuPHqC2pOoJQZ6QexWLicr+sfHdTTATMgRZqmSpEaMmsd
	bL2/3J52e/Qq4yZlVpejt12eaL7T0vjcM/4QCXbNouwRpKoT8ZXXdhegdn05jaaIJbroCF3XTUA
	/K9K21TyuWeRHqTFR41/ZCn0XcGa9OPoKoO4Unm2eEqkAFdtH0PVCGGMy6CRyEaEJ+p6wTwS/QW
	KOPzJ4snEmZntjvnQ8R5U/D1jsQBmF9JJNRBUcBBM8H8l5iJ9TrCNr7beXXAOhd5GWII5nFAwVv
	fuT4djUep/Lv01qLaj2m5/6dXLNoXtkK/pbd3r0fF5/iDviyVQbqOFDYgQpTpfbQuwu6RiOTxyW
	hC9xF6V491rhdlRSCdLLvNCKMAwVAMWrz3T/t24du8pZGM5BPlJUw+bv0H0z65jcibljoJO1nLE
	Rb/9KdXzHH21JJqcMnywz2G1FKw0dgGjRjU=
X-Received: by 2002:a17:906:a48f:b0:c55:e655:2b4 with SMTP id a640c23a62f3a-c56a35cce2bmr493990866b.21.1797623842431;
        Fri, 18 Dec 2026 11:57:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c77fb58esm66110866b.47.2026.12.18.11.57.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:57:22 -0800 (PST)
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
Subject: [PATCH net-next v4 2/4] net/sched: sch_cake: give the shaper timer slack
Date: Fri, 18 Dec 2026 20:57:16 +0100
Message-ID: <20261218195718.2840290-3-julius@bairaktaris.de>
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
Changes in v4:
- The rate flags, overhead, MPU and ATM mode that the slack calculation
  and cake_wire_len() read are read with READ_ONCE(), as in patch 1.
- Sashiko asked for numbers where the slack is not zero. On a Xiaomi
  AX3600 (IPQ807x, 4x Cortex-A53) shaping PPPoE with one CAKE per
  direction at 320/168 Mbit/s (50 bytes overhead: a full frame takes
  38.8 and 73.8 us, so the slack is 100 us), 8 TCP streams to a server,
  OpenWrt's 7.3.8 kernel with v3, the slack against the same module with
  the slack set to 0, 3 runs each: throughput 298.5-298.7 and
  298.6-298.7 Mbit/s down, 157.4-157.6 up in both; p99 latency under
  load at most 0.4 ms above idle in both; CAKE dropped 672-709 and
  675-708 packets down, 1133-1141 and 1131-1180 up, and the bulk tin's
  average delay up was 423-879 and 435-738 us. The shaper throttled
  2.68-2.74 and 1.28-1.33 million times down, 1.33-1.35 and 0.78-0.80
  million up, and the box used 20.5-21.9 and 17.0-20.0 % CPU down,
  14.0-15.4 and 11.0-13.7 % up.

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

 net/sched/sch_cake.c | 65 +++++++++++++++++++++++++++++++++++---------
 1 file changed, 52 insertions(+), 13 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 6421aa0a10767..aa240afac0bb3 100644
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
@@ -1380,21 +1381,13 @@ static u64 cake_ewma(u64 avg, u64 sample, u32 shift)
 	return avg;
 }
 
-static u32 cake_calc_overhead(struct cake_sched_data *qd, u32 len, u32 off)
+/* the length the shaper charges for @len bytes of network data */
+static u32 cake_wire_len(const struct cake_sched_config *q, u32 len)
 {
-	struct cake_sched_config *q = qd->config;
 	s16 overhead = READ_ONCE(q->rate_overhead);
 	u8 atm_mode = READ_ONCE(q->atm_mode);
 	u16 mpu = READ_ONCE(q->rate_mpu);
 
-	if (READ_ONCE(q->rate_flags) & CAKE_FLAG_OVERHEAD)
-		len -= off;
-
-	if (qd->max_netlen < len)
-		WRITE_ONCE(qd->max_netlen, len);
-	if (qd->min_netlen > len)
-		WRITE_ONCE(qd->min_netlen, len);
-
 	len = max((s32)len + overhead, (s32)mpu);
 
 	if (atm_mode == CAKE_ATM_ATM) {
@@ -1409,6 +1402,23 @@ static u32 cake_calc_overhead(struct cake_sched_data *qd, u32 len, u32 off)
 		len += (len + 63) / 64;
 	}
 
+	return len;
+}
+
+static u32 cake_calc_overhead(struct cake_sched_data *qd, u32 len, u32 off)
+{
+	struct cake_sched_config *q = qd->config;
+
+	if (READ_ONCE(q->rate_flags) & CAKE_FLAG_OVERHEAD)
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
@@ -1622,6 +1632,11 @@ static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free)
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
@@ -1807,7 +1822,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 					    ktime_to_ns(
 						   q->failsafe_next_packet));
 				sch->qstats.overlimits++;
-				qdisc_watchdog_schedule_ns(&q->watchdog, next);
+				cake_watchdog_schedule(q, next);
 			}
 		}
 	}
@@ -2088,7 +2103,7 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 			       ktime_to_ns(q->failsafe_next_packet));
 
 		sch->qstats.overlimits++;
-		qdisc_watchdog_schedule_ns(&q->watchdog, next);
+		cake_watchdog_schedule(q, next);
 		return NULL;
 	}
 
@@ -2296,7 +2311,7 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 		u64 next = min(ktime_to_ns(q->time_next_packet),
 			       ktime_to_ns(q->failsafe_next_packet));
 
-		qdisc_watchdog_schedule_ns(&q->watchdog, next);
+		cake_watchdog_schedule(q, next);
 	} else if (!sch->q.qlen) {
 		int i;
 
@@ -2620,6 +2635,9 @@ static void cake_configure_rates(struct Qdisc *sch, u64 rate, bool rate_adjust)
 	u32 mtu = likely(rate_adjust) ? 0 : psched_mtu(qdisc_dev(sch));
 	struct cake_sched_data *qd = qdisc_priv(sch);
 	struct cake_sched_config *q = qd->config;
+	struct net_device *dev = qdisc_dev(sch);
+	u64 pkt_ns, max_slack;
+	u32 pkt_len;
 	int c, ft;
 
 	switch (READ_ONCE(q->tin_mode)) {
@@ -2661,6 +2679,27 @@ static void cake_configure_rates(struct Qdisc *sch, u64 rate, bool rate_adjust)
 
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
+	pkt_len = READ_ONCE(q->rate_flags) & CAKE_FLAG_OVERHEAD ?
+		  READ_ONCE(dev->mtu) : psched_mtu(dev);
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

