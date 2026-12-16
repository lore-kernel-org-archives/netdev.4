Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427993;
	b=aBozAIiU5800qFGf7I7erM2btYy5igp8imgJAwEAV/3r8PYC23KmbnjagRtX+g2QIXGO
	 m10prX4rBGVUOm+uPhYj5JRJ2vpNTBqoPgo4PmvqvMiKX/s8sNORbouVcs8XL8prQxi/w
	 E2sGby2YL4CNktW4oUpcJEKfQefeJ/p7P6fv8s8JqpGCTrsxN/+6oZqYQ5gTQy0TQso+y
	 QQS0ac36hYz95tk47nfWxLBMxrG83gfLv/cgwZ7I9dq389cyEOWzNzUYuplE1mwivfyDo
	 pecw80F4Vzm2bLQJXO+/9fVpUIxhFOtNW38+TKSTs0CSJ2EG98fL+tnHnHMeG/HPuxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGVLXc3Crjx6nMsyHpB8WDPFcIQ2XXWwejPp50KjatY=;
	b=ouPJpxgh56Y5DqkBSsvX4dvlyJkWKcxEMTKh8iwFShODGb3E1RMj3Eif503FFDxr/JrJ
	 cXFs0UC0G684DsTH0UrDLUxpDJF1hz16MdM5GrUOQK6N2KVTN3pTEOGBKYN++XkZo5h4e
	 7C4fRr1AntjCZ+FoVQ7F1J3QomF33Jldgs/shDkZ5m5qUSTZUD/ljKeafvqo9Qhr5e40z
	 DSdNag6KNaZJvX6mlrzcfoEzt3WAPD31ec9bthNhr3/kBlR8u/qDhOMwmpk1/wjWh/03b
	 gufdJRqIlOCwl5Whr+DOKXQsp/IjmaslGGspb1Jdkc9D8uHhsRpq7lMAAXicGdCG9yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=bCpCjGFP;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB16606A334
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB16606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=bCpCjGFP
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b067cc4bdso252117685a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797427992; x=1798032792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGVLXc3Crjx6nMsyHpB8WDPFcIQ2XXWwejPp50KjatY=;
        b=bCpCjGFPNQBBNOfM7bTr2Vs2bdqoGYXnFFo3tynBCMpzoT3vNsZYh17e80bh4DLbbG
         CZ623hcljjPgZpavnhIOlJfnA6L2du8SPpqEBHH5JgLrWWcRkLLZPoz1pHxvPV6fQC5O
         TiwuSOBStvav1JZv9rcfsQKh5D69O7a5DZEiE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427992; x=1798032792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGVLXc3Crjx6nMsyHpB8WDPFcIQ2XXWwejPp50KjatY=;
        b=ZdxNi2pA64UkHTNgMTcstzukEakR9c0oelz1jO17m/8+uRGn9MmWu4DEBCR5QTQ+QQ
         IkHztCGwRC36AJqQSfSKeRs9IzL47h3OCJyrglTLMTgu6WiYrBk+zdaqAdkBsXPLNKUp
         pbzWxIN/U0/v/0GlSPse+ps2XU6j4zCCd+jOxBQgw+GJ4TtTWJEJ/G8TSqpWNXXSBmGq
         WUgpqdDHl/YZuUJUsATUTExnQ66W8rTgBH6v2LrPo9xEHds1SusBhjkydskNmsr2J+KR
         na4oiNh+Wq/pTekeRR6+xgXSXeyWM9jlB8FE6shalHlQHiyfrkXNIbH8U1dcKccrqYnI
         NuQA==
X-Gm-Message-State: AB4q+uFVjrcwFu8QhHq5c6GQ5F7NYP31Ca6PVTpyhhf73QuRDQ8Sbese
	MC/RfhUS2iGSAcZ1H69VUag5Om5GgfyRfxHioPu8L3E/vMm9CTNEX6jXN61yVDfaB4M9rEGkGJ9
	C1/GMOw==
X-Gm-Gg: AZFdTZcvil7y38z17kshFWjbG9oKlIdm8U3KDI0Tzf+y4SCdcG9FJ35Z2jksMRURQmy
	hRXbvnldY13QQuatvCRpAr1ySsNHYoheIQ1Vi5OKp8ZWsZ0Hk+UO8suua71Cdskat5WqN8QJ9K1
	/jwfIEwhwVAVguIcYwsrw+qGn32pEuWQ8nFezr67Ybp9ACFZlJ15b4meum8NVi1KgAGJzqwW/ED
	1vjTCwqv+qPekidv/Gz8GUhBYzbjtp9DOb+RyW7hxRmxF02atpjeZMCbt+ZnQkDHwjvrJGZhYR+
	O5CnBv7Tse2o064zDfmrBDDiO0GjnmCARMD6NyxvjQXLKiJ9+oTI9afuoVo22JwRNqkRm9NLxAn
	2wxP7Ns82c9wMoa/LqGSLFRnsLyWlZJzE/Rl3lEGDDFr01D/q5A8FXOjBokO9qLnQqpxam76sv5
	knJ6inkbsMyGHfA6daphE0asWNFbjSzTW70b3PBDbBdt8oeXOssiAPGVow2XP/hf0kPJ7bArK9V
	bA90CATjWKPQ9F2g805i7iXdGE5aLQFEG8KvMX98RYz0QzC96b+j1ZmcZWVQKs6wnBj2xZKE60K
	OvWGlnVbTg2pCRWfL45HCbQBrS9m7ZfbCWvvg9lw3WpwCO6W5aVgSJo5R+sp/m1QoJlMMJc1Jbr
	csG6+vlaFJPN0Rmy6zGVLFq7ENH+vBwZbdoEYZBVKZ9eCLmZ8mUoqyeppoMK9p33WJ/mczcxUYv
	MrvT1mnr0osFh1ggfOSv/4
X-Received: by 2002:a05:620a:5414:10b0:94e:49e3:9ed5 with SMTP id af79cd13be357-94e49f39924mr48651385a.46.1797427991737;
        Wed, 16 Dec 2026 05:33:11 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm180980985a.4.2026.12.16.05.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:33:11 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shawnq1@163.com,
	victor@mojatatu.com,
	ycheng@google.com,
	ncardwell@google.com
Subject: [PATCH net-next v3 4/8] net/sched: sch_fq: validate a change before committing it
Date: Wed, 16 Dec 2026 08:31:52 -0500
Message-ID: <SER-FAOP.v3.r0.20261216075206-4@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
References: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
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

Reported by shaos <shawnq1@163.com> with a reproducer, which was verified
in our test environment.

The issue:
fq_change() writes each option as it parses it and only rejects a bad
value where that option is handled, so a request that carries valid limits
together with an invalid bucket-log value returns -EINVAL after the limits
were already stored.

The Fix:
Validate every attribute first, resize the flow table next (it can still
fail), and only then commit the new values.

Conditions to recreate the bug:
Add an fq qdisc on a device, then change it with

  tc qdisc change dev lo root fq limit 5555 flow_limit 6666 buckets 1

The request fails with -EINVAL, but a dump still reports limit 5555p and
flow_limit 6666p. Needs CAP_NET_ADMIN in the qdisc's network namespace;
unshare -Urn is enough and no traffic is required.

Fixes: afe4fd062416 ("pkt_sched: fq: Fair Queue packet scheduler")
Reported-by: shaos <shawnq1@163.com>
Link: https://lore.kernel.org/netdev/20261022144802.65536-1-shawnq1@163.com/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v2 -> v3:
- The two new rejection messages in fq_change() name the rejected
  attribute via NL_SET_ERR_MSG_ATTR() (TCA_FQ_BUCKETS_LOG and
  TCA_FQ_RATE_ENABLE), so the extended ACK identifies it. The range
  checks stay open coded; moving them into fq_policy would change the
  errno to -ERANGE. (Sashiko nipa, 4/8 Low:
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v2.r0.20261215052557%40mojatatu.com)
 net/sched/sch_fq.c | 140 +++++++++++++++++++++++----------------------
 1 file changed, 71 insertions(+), 69 deletions(-)

diff --git a/net/sched/sch_fq.c b/net/sched/sch_fq.c
index a282812c192e..24d9f2e789ab 100644
--- a/net/sched/sch_fq.c
+++ b/net/sched/sch_fq.c
@@ -1068,7 +1068,7 @@ static void fq_prio2band_decompress_crumb(const u8 *in, u8 *out)
 }
 
 static int fq_load_weights(struct fq_sched_data *q,
-			   const struct nlattr *attr,
+			   const struct nlattr *attr, bool apply,
 			   struct netlink_ext_ack *extack)
 {
 	s32 *weights = nla_data(attr);
@@ -1081,13 +1081,14 @@ static int fq_load_weights(struct fq_sched_data *q,
 			return -EINVAL;
 		}
 	}
-	for (i = 0; i < FQ_BANDS; i++)
-		WRITE_ONCE(q->band_flows[i].quantum, weights[i]);
+	if (apply)
+		for (i = 0; i < FQ_BANDS; i++)
+			WRITE_ONCE(q->band_flows[i].quantum, weights[i]);
 	return 0;
 }
 
 static int fq_load_priomap(struct fq_sched_data *q,
-			   const struct nlattr *attr,
+			   const struct nlattr *attr, bool apply,
 			   struct netlink_ext_ack *extack)
 {
 	const struct tc_prio_qopt *map = nla_data(attr);
@@ -1104,7 +1105,8 @@ static int fq_load_priomap(struct fq_sched_data *q,
 			return -EINVAL;
 		}
 	}
-	fq_prio2band_compress_crumb(map->priomap, q->prio2band);
+	if (apply)
+		fq_prio2band_compress_crumb(map->priomap, q->prio2band);
 	return 0;
 }
 
@@ -1122,41 +1124,77 @@ static int fq_change(struct Qdisc *sch, struct nlattr *opt,
 	if (err < 0)
 		return err;
 
-	sch_tree_lock(sch);
-
 	fq_log = q->fq_trees_log;
 
+	/* Validate every attribute before committing any of them. */
 	if (tb[TCA_FQ_BUCKETS_LOG]) {
 		u32 nval = nla_get_u32(tb[TCA_FQ_BUCKETS_LOG]);
 
-		if (nval >= 1 && nval <= ilog2(256*1024))
-			fq_log = nval;
-		else
-			err = -EINVAL;
+		if (nval < 1 || nval > ilog2(256 * 1024)) {
+			NL_SET_ERR_MSG_ATTR(extack, tb[TCA_FQ_BUCKETS_LOG],
+					    "BUCKETS_LOG outside [1..ilog2(256K)]");
+			return -EINVAL;
+		}
+		fq_log = nval;
 	}
+	if (tb[TCA_FQ_RATE_ENABLE]) {
+		u32 enable = nla_get_u32(tb[TCA_FQ_RATE_ENABLE]);
+
+		if (enable > 1) {
+			NL_SET_ERR_MSG_ATTR(extack, tb[TCA_FQ_RATE_ENABLE],
+					    "RATE_ENABLE must be 0 or 1");
+			return -EINVAL;
+		}
+	}
+	if (tb[TCA_FQ_PRIOMAP]) {
+		err = fq_load_priomap(q, tb[TCA_FQ_PRIOMAP], false, extack);
+		if (err)
+			return err;
+	}
+	if (tb[TCA_FQ_WEIGHTS]) {
+		err = fq_load_weights(q, tb[TCA_FQ_WEIGHTS], false, extack);
+		if (err)
+			return err;
+	}
+	if (tb[TCA_FQ_OFFLOAD_HORIZON]) {
+		u64 offload_horizon = (u64)NSEC_PER_USEC *
+				      nla_get_u32(tb[TCA_FQ_OFFLOAD_HORIZON]);
+
+		if (offload_horizon && !qdisc_dev(sch)->pacing_offload) {
+			NL_SET_ERR_MSG_MOD(extack, "device pacing offload is disabled");
+			return -EINVAL;
+		}
+		if (offload_horizon >
+		    qdisc_dev(sch)->max_pacing_offload_horizon) {
+			NL_SET_ERR_MSG_MOD(extack, "invalid offload_horizon");
+			return -EINVAL;
+		}
+	}
+	if (tb[TCA_FQ_FLOW_DEFAULT_RATE])
+		pr_warn_ratelimited("sch_fq: defrate %u ignored.\n",
+				    nla_get_u32(tb[TCA_FQ_FLOW_DEFAULT_RATE]));
+
+	err = fq_resize(sch, fq_log);
+	if (err)
+		return err;
+
+	sch_tree_lock(sch);
+
 	if (tb[TCA_FQ_PLIMIT])
 		WRITE_ONCE(sch->limit,
 			   nla_get_u32(tb[TCA_FQ_PLIMIT]));
-
 	if (tb[TCA_FQ_FLOW_PLIMIT])
 		WRITE_ONCE(q->flow_plimit,
 			   nla_get_u32(tb[TCA_FQ_FLOW_PLIMIT]));
-
 	if (tb[TCA_FQ_QUANTUM]) {
 		u32 quantum = clamp_t(u32, nla_get_u32(tb[TCA_FQ_QUANTUM]),
 				     256, 1 << 20);
 
 		WRITE_ONCE(q->quantum, quantum);
 	}
-
 	if (tb[TCA_FQ_INITIAL_QUANTUM])
 		WRITE_ONCE(q->initial_quantum,
 			   nla_get_u32(tb[TCA_FQ_INITIAL_QUANTUM]));
-
-	if (tb[TCA_FQ_FLOW_DEFAULT_RATE])
-		pr_warn_ratelimited("sch_fq: defrate %u ignored.\n",
-				    nla_get_u32(tb[TCA_FQ_FLOW_DEFAULT_RATE]));
-
 	if (tb[TCA_FQ_FLOW_MAX_RATE]) {
 		u32 rate = nla_get_u32(tb[TCA_FQ_FLOW_MAX_RATE]);
 
@@ -1166,73 +1204,37 @@ static int fq_change(struct Qdisc *sch, struct nlattr *opt,
 	if (tb[TCA_FQ_LOW_RATE_THRESHOLD])
 		WRITE_ONCE(q->low_rate_threshold,
 			   nla_get_u32(tb[TCA_FQ_LOW_RATE_THRESHOLD]));
-
-	if (tb[TCA_FQ_RATE_ENABLE]) {
-		u32 enable = nla_get_u32(tb[TCA_FQ_RATE_ENABLE]);
-
-		if (enable <= 1)
-			WRITE_ONCE(q->rate_enable,
-				   enable);
-		else
-			err = -EINVAL;
-	}
-
-	if (tb[TCA_FQ_FLOW_REFILL_DELAY]) {
-		u32 usecs_delay = nla_get_u32(tb[TCA_FQ_FLOW_REFILL_DELAY]) ;
-
+	if (tb[TCA_FQ_RATE_ENABLE])
+		WRITE_ONCE(q->rate_enable,
+			   nla_get_u32(tb[TCA_FQ_RATE_ENABLE]));
+	if (tb[TCA_FQ_FLOW_REFILL_DELAY])
 		WRITE_ONCE(q->flow_refill_delay,
-			   usecs_to_jiffies(usecs_delay));
-	}
-
-	if (!err && tb[TCA_FQ_PRIOMAP])
-		err = fq_load_priomap(q, tb[TCA_FQ_PRIOMAP], extack);
-
-	if (!err && tb[TCA_FQ_WEIGHTS])
-		err = fq_load_weights(q, tb[TCA_FQ_WEIGHTS], extack);
-
+			   usecs_to_jiffies(nla_get_u32(tb[TCA_FQ_FLOW_REFILL_DELAY])));
+	if (tb[TCA_FQ_PRIOMAP])
+		fq_load_priomap(q, tb[TCA_FQ_PRIOMAP], true, NULL);
+	if (tb[TCA_FQ_WEIGHTS])
+		fq_load_weights(q, tb[TCA_FQ_WEIGHTS], true, NULL);
 	if (tb[TCA_FQ_ORPHAN_MASK])
 		WRITE_ONCE(q->orphan_mask,
 			   nla_get_u32(tb[TCA_FQ_ORPHAN_MASK]));
-
 	if (tb[TCA_FQ_CE_THRESHOLD])
 		WRITE_ONCE(q->ce_threshold,
 			   (u64)NSEC_PER_USEC *
 			   nla_get_u32(tb[TCA_FQ_CE_THRESHOLD]));
-
 	if (tb[TCA_FQ_TIMER_SLACK])
 		WRITE_ONCE(q->timer_slack,
 			   nla_get_u32(tb[TCA_FQ_TIMER_SLACK]));
-
 	if (tb[TCA_FQ_HORIZON])
 		WRITE_ONCE(q->horizon,
 			   (u64)NSEC_PER_USEC *
 			   nla_get_u32(tb[TCA_FQ_HORIZON]));
-
 	if (tb[TCA_FQ_HORIZON_DROP])
 		WRITE_ONCE(q->horizon_drop,
 			   nla_get_u8(tb[TCA_FQ_HORIZON_DROP]));
-
-	if (tb[TCA_FQ_OFFLOAD_HORIZON]) {
-		u64 offload_horizon = (u64)NSEC_PER_USEC *
-				      nla_get_u32(tb[TCA_FQ_OFFLOAD_HORIZON]);
-
-		if (offload_horizon && !qdisc_dev(sch)->pacing_offload) {
-			NL_SET_ERR_MSG_MOD(extack, "device pacing offload is disabled");
-			err = -EINVAL;
-		} else if (offload_horizon >
-			   qdisc_dev(sch)->max_pacing_offload_horizon) {
-			NL_SET_ERR_MSG_MOD(extack, "invalid offload_horizon");
-			err = -EINVAL;
-		} else {
-			WRITE_ONCE(q->offload_horizon, offload_horizon);
-		}
-	}
-	if (!err) {
-
-		sch_tree_unlock(sch);
-		err = fq_resize(sch, fq_log);
-		sch_tree_lock(sch);
-	}
+	if (tb[TCA_FQ_OFFLOAD_HORIZON])
+		WRITE_ONCE(q->offload_horizon,
+			   (u64)NSEC_PER_USEC *
+			   nla_get_u32(tb[TCA_FQ_OFFLOAD_HORIZON]));
 
 	while (sch->q.qlen > sch->limit) {
 		struct sk_buff *skb = qdisc_dequeue_internal(sch, false);
@@ -1247,7 +1249,7 @@ static int fq_change(struct Qdisc *sch, struct nlattr *opt,
 	qdisc_tree_reduce_backlog(sch, dropped_pkts, dropped_bytes);
 
 	sch_tree_unlock(sch);
-	return err;
+	return 0;
 }
 
 static void fq_destroy(struct Qdisc *sch)
-- 
2.43.0

