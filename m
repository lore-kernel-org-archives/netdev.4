Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483520;
	b=g8Kwd7x8QfECabC00pkT49AnPkE58DYCrbRa5xzuSPHx6b5YvMk4P+xPWlRTqTncJS7T
	 Es/wxTwtXjW4M2xdLnNyp4i9sY0klUGRfkjG1yGGoI9i4VhT/wuO9MKzpO8a4xrDi4ITd
	 08HBkeKrrVRVG8NoF/Ip8dQ/lImrwZnY3Uwxlu06jMTcPdNmBC7z7bTYVHZA/ITvXOSbp
	 QkraNLjek7ZraGUOg5duUsCBYFcmWEiS77upshjaZk8j1VmkRUQ1KXS8LX0nVKYH+9jEe
	 E9ZGeV10yvARJiYDWDotvXexEBdPAXUxIbRzKMeyxW1r7pu3oudZjA5o9v9PpP5rMTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7ou8xyfbETb5BbznlWHI/7XDehDUTI6Vs4XkpIeJz8Q=;
	b=J49cZESIhiFoH6KL876rQffn/kGUvHhf5/YSMHeUXK7l7O0z1qSnHTYL3jO7yAIoFK1I
	 AALh4xXButdcPHveeYMsfiA6OuoFb3USjE1S0PEkYO39JqA/xftTtRoPWYnAwPecewjTo
	 xpXmIyjqPDKuwT83c5B8GBunhjsppGvD9APvm9gge7v5xPZ8MybpxZyDc5yH6ns0b+y2O
	 yXEtktz4xVsW3trS+47RrX9WDjZ5FOcmkb9BAIVC15467Vpf9Cxunk61tzQML3bhg7OH7
	 zLbHPEmmspXtCSJ3cBKZp//oSon2x0O6Pv9Dx/lURsvQHtq1XirSk6Uo8Q60pe1STBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="S/pSMtOk";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AB9606A334
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 15:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5AB9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=S/pSMtOk
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c51373ae637so84555366b.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 07:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796483518; x=1797088318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ou8xyfbETb5BbznlWHI/7XDehDUTI6Vs4XkpIeJz8Q=;
        b=S/pSMtOk2rSOpSIEgE5yz9KmssJSm67pWkuCA+0ovnc4w4HKlblhr2eDiLPEluhwrR
         +GWhwzUZLZy8f1gUgLi5jf3M99Y2uwSlmriWmFTbxVanzzuk5dpwUj0WRTxtcLq4cqq5
         5Y1GxSsBj1Qx8Y7M1b63GDmCGbhAgLyUkC9OqzRmxbvhnP+GGmqyz0PkxojAOqh6Ahh5
         D4nAdQ/t41zoExj6D0Y7CZzDrirFqHFAcPPknPB9e1GR4+/eGFeumpiBkLoZdb4q6iEe
         u/U0aIKxKZSn/ABjBw29U2vxBcEFvBsuzyORu8pwpSUk1wWqadLTHeLxUnseYjTfLf/X
         o3sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483518; x=1797088318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7ou8xyfbETb5BbznlWHI/7XDehDUTI6Vs4XkpIeJz8Q=;
        b=cSg9M03b1uKPNuCQV5FJqH1fRmgach/Jnhtz4KoVahndOdx+HpV+ZyepX/23dRWf07
         A42DyUy9VbaW/XjpB/hXwYeAKVfEuuvbU+a+RNp4AikIoAKPXQDLMqOKbtZzOAaUGj/B
         5QXa2ZjJRm1YZJKdFc5LuwIvz3pYoD35UBb809hYjmV2Z0qClk6Zq8xmQWaMEsXzAxJO
         079NvYb47fzM2j1l/q6e9PmGh/ot/vMc7owPqs8Wt2RZslsHkxF9IOw/4OPZaNEUg7pI
         QD7mX9rIQW7K6LZEhe29Bg0UaNn+u2s9Uhxdt55gdLcjoT+dANdq29QcecWiERHP6YyI
         72wg==
X-Gm-Message-State: APuU4Z/eOgvpafMWTNF9bgr45aKV9jx+Aw7d8Th07JEK5kQEOgT7ASDu
	ucCRKcAENXYBpizMs61fKLjJGcjrhjj9OdMCE1qCoFBpRpVyh+SBy1liP1pFV4YJyA==
X-Gm-Gg: AZFdTZdtPR12uA7TsipaoDRhkeX5TUJ3yZpyFThWXGKpj73FJaGjM2BOyhgOftdPoah
	tFNCdAAQv1+ENHKxUHUMP8UKsOM8j5SMnMlcSwgteePPk2Dfw+Q3PXU70uoONTjV5HX4mC6pSCo
	m9yV+2qQXPytIeRxiQ7ASkCTuQpI0Dw5MwTP1yYjaIFw2uARSAJDhMIrKLmFe/vbvEHB/QgQq8X
	u0Cgft42RVkL0TT+FzVPtFgRstBk2B98aa6SF8vp9CtIDAcGlZ9tYEqaz0UpQdPktM6bagmPWUk
	XDbSWx2qW4lgkakREv1ZCyBUbi7BAU/odIKB5Rap3vTO5//SoYhpCryD//dfPr+G9jNSQbc5Emo
	e0EVR63Vbfl8vNv4QAyobEAeWsh7C3RKf5iIJbvt6QQD4W5N7Cr127RV6hVPK847eHJUSnalalp
	A8j0oB5EGxIe7c+EYJTNFNGEeBa56bxcRP+SFsW/OHqiLFiFK/hL7gZ7abKLp0Nh6uEP0mXgKZM
	7lsqPQepVCpXSTFM2XHVU7kUYpaMNVboXxGGlaWYCr8bsDRsx/PsHXyQCwFRLS87AjE4JC3CVfH
	sAupFKMPSudQpjd0EjGGeyfn2FXCJ48AWisWvX6+owZthMNrlZzO26jwi/B6dNRIKfGA1atRNUV
	2w21Kx7vl0yIkE5vpR2Q0S1nYyXBYVEeCj8dJ3qfCdWcdwObwY7HfeWsn8ppG8nem3yjYk/2Dld
	ohDfMm53JZWVCbcWsHhe8CTdRlkoHpAkYA5b2zK10cQOeGHx3N3pA95oz6ELDyGbeJxO2YDj56p
	FCo8RyLdRNtRt2NyJnW0/SAm1zbDpk/eM69YI6yE51dWpa3qIgL8YzONamrXPm0LahvHeY7Z9lu
	ywJG4lGfCRoyG7WcGV3fohNKQwT6cXLfhvXw+nK7eGR+uSONcma5SOjivCv9E9g=
X-Received: by 2002:a17:907:3e0d:b0:c51:a239:835d with SMTP id a640c23a62f3a-c5261b39373mr377033766b.4.1796483517818;
        Sat, 05 Dec 2026 07:11:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513575.dip0.t-ipconnect.de. [217.81.53.117])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b38059bsm250753266b.17.2026.12.05.07.11.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:11:57 -0800 (PST)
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
Subject: [PATCH net-next v2 1/4] net/sched: sch_cake: give the shaper timer slack
Date: Sat,  5 Dec 2026 16:11:53 +0100
Message-ID: <20261205151156.2702805-2-julius@bairaktaris.de>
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

When the shaper holds the next packet back, CAKE arms its watchdog for
the exact time that packet may leave. At a few hundred Mbit/s that is a
timer interrupt, a softirq and a qdisc run for nearly every packet.

Let the timer fire up to four packet times late, capped at 100 us, so
that it sends a few packets per wakeup. The shaper keeps its rate, since
it sends what it owes once the timer runs. Four packet times of 1514
bytes are 48 us at 1 Gbit/s and 5 us at 10 Gbit/s; between about 121
and 480 Mbit/s the cap applies. Below about 121 Mbit/s one packet time
is longer than the cap, so a late wakeup would still send one packet
and only add delay: there the timer stays exact.

On a Xiaomi AX3600 (IPQ8074, four Cortex-A53, OpenWrt's 6.18 kernel),
CAKE at 900 Mbit/s on the host path with 8 TCP streams and four busy
loops on the CPUs gave 850/851/850 Mbit/s and an RTT p99 of
7.1/8.3/21.0 ms, against 807/851/849 Mbit/s and 43.3/15.4/36.5 ms
without the slack (3 runs each).

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v2:
- No slack where one packet time is longer than the 100 us cap, below
  about 121 Mbit/s: a wakeup that late still sent one packet and only
  added delay (found by Sashiko).
- Message and comment no longer compare the slack with sch_fq's
  timer_slack, which is a tunable with a 10 us default, and say what
  the cap does; the router numbers moved here from the cover (Sashiko).
- Under QEMU (KVM) at 50 Mbit/s with one TCP stream, 3 runs each, the
  watchdog fired 4657-4661 times/s at a median 7.8-8.5 us after the time
  it was asked for without this patch, 4469-4500/s at 107.9-108.9 us
  with v1, and 4571-4587/s at 7.9-9.4 us with v2.

 net/sched/sch_cake.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index af8d82005396..425cab04142c 100644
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
@@ -1618,6 +1619,11 @@ static unsigned int cake_drop(struct Qdisc *sch, struct sk_buff **to_free)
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
@@ -1797,7 +1803,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 					    ktime_to_ns(
 						   q->failsafe_next_packet));
 				sch->qstats.overlimits++;
-				qdisc_watchdog_schedule_ns(&q->watchdog, next);
+				cake_watchdog_schedule(q, next);
 			}
 		}
 	}
@@ -2073,7 +2079,7 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 			       ktime_to_ns(q->failsafe_next_packet));
 
 		sch->qstats.overlimits++;
-		qdisc_watchdog_schedule_ns(&q->watchdog, next);
+		cake_watchdog_schedule(q, next);
 		return NULL;
 	}
 
@@ -2283,7 +2289,7 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 		u64 next = min(ktime_to_ns(q->time_next_packet),
 			       ktime_to_ns(q->failsafe_next_packet));
 
-		qdisc_watchdog_schedule_ns(&q->watchdog, next);
+		cake_watchdog_schedule(q, next);
 	} else if (!sch->q.qlen) {
 		int i;
 
@@ -2597,6 +2603,7 @@ static void cake_configure_rates(struct Qdisc *sch, u64 rate, bool rate_adjust)
 	u32 mtu = likely(rate_adjust) ? 0 : psched_mtu(qdisc_dev(sch));
 	struct cake_sched_data *qd = qdisc_priv(sch);
 	struct cake_sched_config *q = qd->config;
+	u64 pkt_ns;
 	int c, ft;
 
 	switch (q->tin_mode) {
@@ -2638,6 +2645,19 @@ static void cake_configure_rates(struct Qdisc *sch, u64 rate, bool rate_adjust)
 
 	qd->rate_ns   = qd->tins[ft].tin_rate_ns;
 	qd->rate_shft = qd->tins[ft].tin_rate_shft;
+
+	/* Waking the shaper for every packet costs a timer interrupt and a
+	 * softirq each. Let the timer fire up to four packet times late, so
+	 * that it sends a few packets per wakeup; the shaper still meets its
+	 * rate, since it catches up on what it owes. Capped at 100 us, so that
+	 * a slow link, where four packet times are long, is held back by no
+	 * more than that. Where one packet time is longer than the cap, a late
+	 * wakeup would still send one packet only, so the timer stays exact.
+	 */
+	pkt_ns = ((u64)psched_mtu(qdisc_dev(sch)) * qd->rate_ns) >>
+		 qd->rate_shft;
+	qd->timer_slack = pkt_ns > 100 * NSEC_PER_USEC ? 0 :
+			  min_t(u64, 4 * pkt_ns, 100 * NSEC_PER_USEC);
 }
 
 static void cake_reconfigure(struct Qdisc *sch)
-- 
2.53.0

