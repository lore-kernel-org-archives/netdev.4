Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890294;
	b=xlAlkDXq2BALXK6XKOWMtk2KFdhWELpo0Z1ke1Nh5vADx/pkLBS9l0D1hJgci6HvpMam
	 5HE4+HItVKOqD7ubzuaYBVIFm5ov+PbMKolNzb9pAaDYKA8fMeAE0y8TCuln5xVnOUzGV
	 f+4fkL+st/b9sL0KY7xwwwwWFak3rRJlnrSueDtHgafrS6xCsMWFBLJPvrjLKMFeJ3Kuk
	 NL+I9Bczvt0hrX4UHDfbs3z1aUonD4F8q/iWQ66NAgW6k/pDxEVz0yDRqflWobL2HKXLo
	 fkUYosgwECmRdU/EGAZjFz7Vh53rD9XM2DVE/4DQHssgln+XxjpAICuzD+l7+iepplg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tpYX6AWaGEMZbVR9CZw2imL3mmQK7/X/25L4vQa9hUw=;
	b=GQpUVsawWb7NLW66YEV+rlE82sYZjOZyNUplc6oYrMz64dDKl1Ywy1rT6PRqra+rSa3L
	 GpEsqRHnLmcEFdzLZLeKvXmCM8RVRuellbNcOiB9e3xNMf5XT041by/kk34nH2Hz+v0mi
	 66wUyOXvRxXbDdVgHReDnlIX/FZ3Bx1V3AlL8bO338o8Eqt6ZaBvMgzfyUxtblC/pszFp
	 TP1LJKBquvB7D9MmlNJP9y105RubL/DjKs5DjtK9ko8p2ZzOzZeG9gBWlLLhjVQFh3x5R
	 Nowp40HlOlyjE2V4Ry1QpPLPhD7XQFCx8jPPwKMo4ST+HGkulzcaO1r2WXozAs8vm0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=msIT1Soi;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2C2606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2C2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=msIT1Soi
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f03f54a003so248363e0c.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:11:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796890293; x=1797495093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tpYX6AWaGEMZbVR9CZw2imL3mmQK7/X/25L4vQa9hUw=;
        b=msIT1SoiIYsMNOM4cbH/s9xzNOryHBji/Aitv/kCrdrKAS6Y+KwdWMzed1EPS83FH0
         dgckri6/3d058qyHRs7LC0mTrBCJ5hBJQrHh3pIofz40S1UQaYwP4C5VN+tYxkH1UoLP
         zdjAcbuGk0uvG+M0FYWE6hRDx9R8kXp5FHj2g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890293; x=1797495093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tpYX6AWaGEMZbVR9CZw2imL3mmQK7/X/25L4vQa9hUw=;
        b=Ul5nMWKDu2z0xxtuoEDIi1GgrS/n1W2g5vuKkqfPWj0kRtq2cswckZNwLxX9P87GW9
         HcRKpMg7LP0H59obrak0Tw6hCelFAZ5rQeTP7zC29laadyDntjiWTHwmheD+lyJ1Yxc1
         bHkdscu9WgUl28Es5Tc002nUQAmw34hH7gKv0sYM8QLKAKn+mDZHWI/Qb0DuG1z6gbO6
         XgprM0LLthNQ1n4dWL1hLQnHc0otbWIghu6HfjuB2A6Nu6bp7/nxY11AdHp13Qx1wE/I
         Z6pUxFquUKwXDgehLqRDf2tqADlWSHiXOs/Wvh6dBTf2tsAd59lGbH+MDP0n66nAV+UC
         8qgA==
X-Gm-Message-State: AB4q+uFsesPOVYdB5b+xLlE7JH9XWaqS5ky4FmHangoCewffvBMUPRz/
	di2Qq6npUCFGwSsCRJ3FS4XIomYahplHKIu+XUKeuiLHSnzzmj+FzGXu4wdnTcYc8gt3pMLVIOE
	wq01GIQ==
X-Gm-Gg: AZFdTZd+V5BMUzJKozS21Nswkq1xfr+iIokCXmzksZYAKGRbX1BqqpRyniQFyN1Yy1I
	2/b453A5T4IK3S+ZUusWyJfFWNF/q4VBTUv0VTeQKHH+d4UQjIOiTmAeanVqgoyiAxYwN7zHxHW
	GdXwce3zWfBbd/FxSva6putIoQCIWQSzLJN5QJcR3i81ZsHb8VSzpCY+8tLtNCw2Ws/Q67IlM5M
	TYVYasPTnIovqyJG366fcPjZDFIvXY0B5SEPFg3q2wowO8HbOKIx18HTgmpAdLhSezUNu5kPYId
	Y2n2XEAqU4Tw46tKwBTwi47iOvRFWWFzyt8E9j8hT/kW/hg08/IXhxWgyFRlmv02KjxOQYOou0O
	sJYZPRhKJw7aD/0VKLgCPl3+5IHuS2WxWubs8pqIZwPOVzy1ki8wrn0rhyMCTcQxRK+7KC6Bqyz
	Cjx2BxP7AgkidUFm8cjuRKq69hZFw3cnjpTEJtUY3hs4RPh73GmGry7rIApDa7F5nFPUnjWXwzK
	n+LOw9fxDMVE81kL/DOrDgfPZY8cc182Lmx2NLEO+yqMWrTEeZcpce6kmTbZifLTOje6TF/ZY8l
	zGvG5mkCaQmAePKMGMhsp5+RHQYZnsPVi/hzF9c66jQ1s/8QF36fMRvQ1K7xBIHJtNKU94kqnnF
	HAkspTQSxJlL7amnsz5lFe46+0fjAbeEJMND3vheD50KeKv/KGyyXdzM4mD6VFnARkoYQB0MGxO
	WKrr6/vQBb9o66zPmB6UI9XirVcf/HzvAjHWuq9cuxQdy0IzFCcgsnqCjvfNzsaL5s6d6ML35WI
	kJW1b1n2RpD
X-Received: by 2002:a05:6122:178a:b0:5f0:3f0a:7862 with SMTP id 71dfb90a1353d-5f05313e023mr2883676e0c.2.1796890293312;
        Thu, 10 Dec 2026 00:11:33 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05304addfsm1762188e0c.8.2026.12.10.00.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:11:32 -0800 (PST)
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
Subject: [PATCH net-next 4/8] net/sched: sch_fq: validate a change before committing it
Date: Thu, 10 Dec 2026 03:10:59 -0500
Message-ID: <SER-FAOP.v1.r0.20261209135118-4@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
References: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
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

