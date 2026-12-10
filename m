Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893173;
	b=xQfCgjUomsAoYe7PBm7uJgupzfueMtjtVDtenRL810+Il5LU6qtlYLNdTCO1gGndAlkB
	 RB0LuUb+8j9dzY4kWPgpT14Ns/TH2Xb9E56h2jMtkYaOeP9vRj8TYIfkLLLtUTqCyb48y
	 +Dyu+ETppb1GUH7aaVivqoeteg3SsuT/o5GqFBoURHvwJqP/tLrBUV0PAoWJ1I8evtjvg
	 iMINxuoopEmgSZu0r5hm7n97YRNaaVTXQA1YZZUhlBO/KRUUPsKhkFpV5+yaE6E8C1g/H
	 u9y1/mQg91/5Wdqt9pS+5+mwUq1TgeNL8BpdSs2yP55qhTMH67+L1bQdj1AE4cuvnhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tpYX6AWaGEMZbVR9CZw2imL3mmQK7/X/25L4vQa9hUw=;
	b=qwBFW5h62AnpjK259YljlX7foTOH8EfyX3mfbUKYNDo1mwdL1/Xanwiwpr31n5JY0cPn
	 fjPvbE52LCtZHL5+F4TUhpyTZSfq6s+iNkA7XPEONA2j3f5g/1Cq7eJUZ8MqjXQpEhJcu
	 3z4fry3vIW//f2jMh8lwNl7dlEkMOMKjtLd19xVQ43cyzPGAo8jh6fOq/wNDSKHRCaD80
	 tSZWF0il0pgzIJd3OzATYJtvR2VzQKNMKYRf41gaNArAr8GOsqWwS3l/vmGtngReoH07z
	 hl3ZTLE6R/z8gEjWxmLt1lJ422IOBCkawYWiqABEGqvHMJsa2OzmanzD0ga5LBbNeeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=qerv+qcK;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB09606A6BC
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEB09606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=qerv+qcK
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so159378e0c.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796893172; x=1797497972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tpYX6AWaGEMZbVR9CZw2imL3mmQK7/X/25L4vQa9hUw=;
        b=qerv+qcKz0oBZwCYXwiD/m+VDZmLxXDr1Wyp+AXQBel4EpUoOGaWJs6GD0zWWgR3Bu
         X877Zr5Oa4do5vbLJG7J+BOnFE+DHVG8u6Aq0qC6Oeq5DuwWoMumC92fxaMX2xIjMA8M
         k2O3RG+st9/bM3KcnL7bdz72NC30wfWF0tYuo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893172; x=1797497972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tpYX6AWaGEMZbVR9CZw2imL3mmQK7/X/25L4vQa9hUw=;
        b=RjZ7n6pRKmIiIFvvR022Nyf5LplXNM/NKZc+u85UN/t93Hv7NYuxFtZVc1M9IDRnZb
         /yj0c4m2glHjn3PZ/aErNh6S0VS+8Wc5EYwm4RttL4kqZoJ3Qx77dmSYtsNitnkZOUZi
         J8/gvuLojoApV5cyjoUZ+riEIBKI+kOBhB1GzDPwlSqdTEzPDSf007vzCoTuApq7Crxf
         mqT50Lv1wOwR68B0md253Y86TxA99Fvk6CsxyE46wCasLktoiijiMMD1zD+63YB/Uf+e
         vPH9zy2UxxgaAdQdR1AJ3DdHhCv4TIGDi6vIB4AozuE9oMRbHg0Ena9yA6hnXRtRG9CE
         tYcw==
X-Gm-Message-State: AB4q+uHpLCvGpp5viBPrfrKUIVjUxnSClU7z/XnUASU4UUTG9wCCbEI0
	kbKhdJbUgVAEBKKmW/WDs4LsrWB4wSuV5adZgW1udPOHFUTeVa2K62OKDn9wUmatnXdQRshIR+M
	WoksP4w==
X-Gm-Gg: AZFdTZeNwr1d/pimXwIYaBzsCTxXWuXQ4wNo7qBfAONZPrFo7TsCIqliU/WcsmRM1Ga
	4nnpXTNOL00lLndF7u1eRLXm8r+3dbOG+y2145GgZrcCknc9jDCc7PJLiFAFQQXUKkwD2z54l5v
	G1itDuMP49VNZR21xiP8Kb9+Hu7fB/NK4H+WGWj7ouPOLzHl5kuno0Xdhqfjkiv+3cNHlirKUHZ
	qVZ9ffcNMmbpr5D6+QcBr2PXh4D+gV44fyW5FtrmhHg1TIFfr1ElWBjKv1B1YNssySXjxVO73Ww
	Im2Yh7pjvYj6tZqshMDceei5x39DOhK9N5fDMj4MYZea8ZlYxrL0MndJKcTGJb4toZDL/htlJ6S
	5AW04e4tHLh0n+q06p6/ixqRsOI8UrbsYW+O3rP7rcRiWR+FYLJKkbvjmbQ5myaW2mmgx9OEry6
	ISIRBMf2yaRHDuXpVizH+lrBYOazXjPDuw0jInfy/KbW0wr4K1MREIxSQ7JRf1IWfTir/QOBrcV
	ZhlI/2A6sRvnNhhqQU8Sxx+XyD3Zg9SayookjAO0EDZbaoF1WEvNzEz/Pekr7oE8R9d99przLmg
	gwsBtJMjKFlGMBToksWzV3/nEZKKucw7RyongT4tHbQh6dC8dm4ptH8/jlsvRdq9tngeid4F/hE
	jK3HqWfPNxJsgLjmTZTAilhRhGP1r5tuONvpLZLuEimnAc0BG17UQCDw0HWrvyOsUQjfnSYAi1U
	fEroADFdvSg7fFxVEAhJa5EFxluqH9nmPLcsvqDHbIIWPFRhcs77FcqRWHCaF8E5I=
X-Received: by 2002:a05:6122:1821:b0:5f0:48d3:8024 with SMTP id 71dfb90a1353d-5f0532de598mr2569626e0c.11.1796893171696;
        Thu, 10 Dec 2026 00:59:31 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f052e28b27sm1837441e0c.0.2026.12.10.00.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:59:30 -0800 (PST)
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
Subject: [PATCH net-next 4/8 repost1] net/sched: sch_fq: validate a change before committing it
Date: Thu, 10 Dec 2026 03:58:39 -0500
Message-ID: <SER-FAOP.v1.r1.20261210035509-4@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
References: <SER-FAOP.v1.r1.20261210035509@mojatatu.com>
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
 net/sched/sch_fq.c | 138 ++++++++++++++++++++++-----------------------
 1 file changed, 69 insertions(+), 69 deletions(-)

diff --git a/net/sched/sch_fq.c b/net/sched/sch_fq.c
index a282812c192e..f30d56e7455a 100644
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
 
@@ -1122,41 +1124,75 @@ static int fq_change(struct Qdisc *sch, struct nlattr *opt,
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
+			NL_SET_ERR_MSG_MOD(extack, "BUCKETS_LOG outside [1..ilog2(256K)]");
+			return -EINVAL;
+		}
+		fq_log = nval;
 	}
+	if (tb[TCA_FQ_RATE_ENABLE]) {
+		u32 enable = nla_get_u32(tb[TCA_FQ_RATE_ENABLE]);
+
+		if (enable > 1) {
+			NL_SET_ERR_MSG_MOD(extack, "RATE_ENABLE must be 0 or 1");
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
 
@@ -1166,73 +1202,37 @@ static int fq_change(struct Qdisc *sch, struct nlattr *opt,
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
@@ -1247,7 +1247,7 @@ static int fq_change(struct Qdisc *sch, struct nlattr *opt,
 	qdisc_tree_reduce_backlog(sch, dropped_pkts, dropped_bytes);
 
 	sch_tree_unlock(sch);
-	return err;
+	return 0;
 }
 
 static void fq_destroy(struct Qdisc *sch)
-- 
2.43.0

