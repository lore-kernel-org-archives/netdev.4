Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965114;
	b=amvL9Fgdg+6nAFePAyjId2zPy+2bSpodkJoUe2cvHGgIkWvjSS0IWbn2A3Q43bkfu+p+
	 BCYoutF0o3evzuXcSYp6tttClD9TUiNscL00tPOoN4uHrLcOnjM+JxBquwok4hyjGs+iD
	 g05xcZFqOg+t46dVnejfkO/WZxZQl8UuYD9SJnpPgdku67p+tw2z6jx1/auJkiuSc8ZAz
	 b6m9CpKNeMiiiRmCUJ8ciFRTvs48ueQkNMPZINtfO2/rFTqwcj2wYQhpqKpAjYeLptRAV
	 fduvIPRmPr+CgDzC1mgOP9AsFRwiCdzRq/NZ/dyhO11Gsmvrllwr6EZEFmSSBghZm/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RDc3HX0t0SucT+7Ll/0VhJXpGi/olbII7glQaZUPt1Y=;
	b=x6pXedmKisyF3/ZXM5Yaw25xELYtDTj1OGMdxjsv/CEtazg+sClR5PK9Cg4UTWTBiBi0
	 Pe6wTDr5HZVDu8HXqcTURNLRJlOO9o7uCfKQ/s+/cxb+/Inezu3zite6S7UIV1Jryo935
	 6nEMEZHLfGzxQVEhRMDnzRJSOcSUV/tGc2XUNXd80Ij4HkCFL2sMSoF5LjWh8j560DCvp
	 eOr0Brxw03r1zEEndsAknJa1MfdwK8fpeVuLmKfUzo2MrYtbDbQPyuATXrS0Wr5J/qn63
	 4RBrPcjXAh8OYx+Cg5MO06Npl+9iV4Vcr7iqCfiw4ZsYN2awllTK/fhs0Z//Cl87NdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WkaKUvwm;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB28A606A68E
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB28A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WkaKUvwm
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so12318788a12.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 07:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795965108; x=1796569908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDc3HX0t0SucT+7Ll/0VhJXpGi/olbII7glQaZUPt1Y=;
        b=WkaKUvwmhg9tgu8elOgDKL3TqJnUml1EOkdamtlAo6IBv78W5ObMZVe+CtEpqN5dVN
         caZfz3tYYnpXIohsfpsvwymKVKavHo3M5V5YWY/+abivvpnpux1HgWnyco2/oMHLpZfB
         Cib/O9hQaNDDwwxA619DEEQTJ2T4Ei1C6WAxC/XOQFZ8PpuFPBC36OKsVsD8TmvQfLc+
         kxm6MbcjvDafsoT2j7R/tnwbc+0PPPLaK0O+kloTHqre5w3NsPvtS5eLOTzs7ORPIaRJ
         CJ3R6pHnfM/AfyNoJtyp41uUidU7z2KgRVoVrJ8YRihQesXD4UZC6gsiJaR1/TJlMdIp
         Kw+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795965108; x=1796569908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDc3HX0t0SucT+7Ll/0VhJXpGi/olbII7glQaZUPt1Y=;
        b=ttAp4ZTiMNXd9OiWPhQlEr+AAUwsfkvgmwLeNUV2PGW0/LohaUO2WkKnSl0p7z/K/1
         xhmcyVHA67rKRbL8LA10bkRauk8RBud1YMBCvpBBLihpSlbypTjxORNMobMhWPXd0y+b
         jUUfwGVsnDV1yI08AwsiK5Hvy/G4/btjqs9G3PKpWGE1c9Kn2yqZJXj00l1qzoKUAF5P
         uIOv/etFy/6zFgcDOEr4OF34ij5D3dqIi1FC7b/OVbAWLIJGxWGBnqt/+c9Pm6LPoe70
         6C6Dn58imv8gB9c7/PfcCgXIJ6evIq+ArxkrzZlt/23jrhMhqO746GvI6OsNMp8brcaA
         3WlA==
X-Gm-Message-State: APuU4Z+398zOaI8CNxaGwlXs9U8USP8xNh9gYHiL1dWLSKR1+lSSvRpJ
	ddzJ15ZZseKKzFUdAfwyvAX19RdQ5Cw6FDsL7vk1tgIRSb9g3jKUywd6aiZ99Wum1Arjo1BrOUu
	bzo6a5k6F
X-Gm-Gg: AZFdTZcudi/2kZhahT7TKkIO6FWYwXwN23+KI2CTi2G/b+gyOL6u8tceAkwSSikFCKj
	02Q1gj9bl3J7FbyZHLUi+Jg3tQc83pKcBXFiU3QtBGiDKvG1Bu9E/e9ulDJfpygruVL9IoPQko7
	Cc0ezx/6A2Crwt9/8WAVBeLQSZWppf+z/jfngWiL81zoE23jXooOLNGcalYJV0/zYH1BHkbXfP7
	g8Xb7kN2noZaGSe/kYtER6w38eATpfU/HnejeX8gygZ3P1uKEl6vUejjSQdDIZrNAe1CtwpDqG4
	c4lgJGvmyd6lBrTXF0xNhksff5m3n6vidbbOBGMQGmJlMD0HQIunor/6zMZ8388iNpyPV00LNVr
	OUzaxXFZ9o8QAJ3769I4+ySg150RdlIuOakfl+j0rjqzdTHrNnryuIRdGePsLlCxlJxIIYawm59
	FPZyU1t8o4tZN5kD8T9xY22dkd3lEWs+f20IuNh1WmA6kDeUjk9PzTltDAuEc4qpJxgfU30kZkQ
	e96pV4SA5d69oGKb2fNf8rB4ks3w65ypsr6h/OBVAYS6RsQ10dpW1YpqLQUor5H94+HpS0xTXuY
	TxWhNNF2HpaDyLU63V2w3kEu6lKOY0v1WwIA4iQbfrIy5yXiAOM91lW00MqHIOfuDn2cUMTVRlf
	QttvA6rzdZKO2tnRIC5xB0IkRChdML8vYEFpMQRXG4xusn1+t1EbanR6z5pGs63fRsLIoakAiQB
	juo2pAGpto6jsVHQARgyfKNeLjsceCrtzHLsE5zFRvmOX821Z+3TmrHWYMoPxQ6ZmoCqm0t8zu+
	vCSudZ/3s7bN0LsjZ54c43MbcNyfOlDY/fYx8t00GRDFmVm8Xuk21hVd5lR6vXGhZ+kCu5MEJlY
	hHuKxgU7CHlw
X-Received: by 2002:a05:6402:2046:b0:6b7:e902:5dfd with SMTP id 4fb4d7f45d1cf-6ba37ed33cdmr18526178a12.41.1795965108228;
        Sun, 29 Nov 2026 07:11:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710721bsm13772795a12.29.2026.11.29.07.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:11:47 -0800 (PST)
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
Subject: [PATCH net-next 1/4] net/sched: sch_cake: give the shaper timer slack
Date: Sun, 29 Nov 2026 16:11:41 +0100
Message-ID: <20261129151144.2194312-2-julius@bairaktaris.de>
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

When the shaper holds the next packet back, CAKE arms its watchdog for
the exact time that packet may leave. At a few hundred Mbit/s that is a
timer interrupt, a softirq and a qdisc run for nearly every packet.

Let the timer fire up to four packet times late, capped at 100 us, as
sch_fq does with its timer_slack. The shaper keeps its rate, since it
sends what it owes once the timer runs. Four packet times of 1514 bytes
are 48 us at 1 Gbit/s and 5 us at 10 Gbit/s; below about 480 Mbit/s the
cap applies.


Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/sched/sch_cake.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index f97134522727..89f3c5cbb3de 100644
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
@@ -2071,7 +2077,7 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 			       ktime_to_ns(q->failsafe_next_packet));
 
 		sch->qstats.overlimits++;
-		qdisc_watchdog_schedule_ns(&q->watchdog, next);
+		cake_watchdog_schedule(q, next);
 		return NULL;
 	}
 
@@ -2281,7 +2287,7 @@ static struct sk_buff *cake_dequeue(struct Qdisc *sch)
 		u64 next = min(ktime_to_ns(q->time_next_packet),
 			       ktime_to_ns(q->failsafe_next_packet));
 
-		qdisc_watchdog_schedule_ns(&q->watchdog, next);
+		cake_watchdog_schedule(q, next);
 	} else if (!sch->q.qlen) {
 		int i;
 
@@ -2636,6 +2642,16 @@ static void cake_configure_rates(struct Qdisc *sch, u64 rate, bool rate_adjust)
 
 	qd->rate_ns   = qd->tins[ft].tin_rate_ns;
 	qd->rate_shft = qd->tins[ft].tin_rate_shft;
+
+	/* Waking the shaper for every packet costs a timer interrupt and a
+	 * softirq each. Letting the timer fire up to four packet times late
+	 * lets it send a few at once, as sch_fq's timer_slack does; the shaper
+	 * still meets its rate, since it catches up on what it owes. Capped so
+	 * that a slow link waits no longer than a fast one would.
+	 */
+	qd->timer_slack = min_t(u64, 100 * NSEC_PER_USEC,
+				(4ULL * psched_mtu(qdisc_dev(sch)) *
+				 qd->rate_ns) >> qd->rate_shft);
 }
 
 static void cake_reconfigure(struct Qdisc *sch)
-- 
2.53.0

