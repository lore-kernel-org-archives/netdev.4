Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330672;
	b=aqxVu7as/MXhhl3kG105tbwu8bPRG8Z8AzdYKFRWrw+9FsMz0mYlEU+1l1ceBvXe801D
	 XiKkaStla7YqBlSth/dVO1AWICGaPLReJQmHTA0GMcfbqON1NYfl8prd5wHf8VJLOt/Nh
	 CTH8z69KfGDqyqYYTPfc6C/6YmT852+kj7tNuS2pVZX8tt/tBpI6cTBGg+qPlDgkWJpuY
	 Z/qCl+pyf0rlnJsyKhoSDY/XTY/2g8gZUh61Y+ve+mwr5ptVukAe32qzTqtyTiaajxMBM
	 j3fMjMvf6hF+iAoUskCkJq2+2OxhU7ZbCLUt58jabT8t6lfh0Ci4feNphj4MuRIbOlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tpYX6AWaGEMZbVR9CZw2imL3mmQK7/X/25L4vQa9hUw=;
	b=dXkRCdNzrAXhgT24hBNicutTnaPxYVplUvyy7Galrjw8TFgtQ3F4UUTJIRznul7oV5uP
	 z+xQnnIEXiybkBakzZj852BIdqNqikk+FrRWu7UMpyoxGI+d3GtbMWARLSL8h/ieWueB4
	 LcTuiBM4vgjC321KHkfM8G6H1o+DAbu91ARd/lKwIQoDvmHBoV6QJpjuW1iRfCjnKYz0W
	 2e+B79XOv5PVp62XZfC+atm1B9Nerc++VXcwG09ZI+lAI5AF52qIEVZDX+twBmwqFs3HM
	 uZxeyv/TkDsvWLzc2dAS4UfORfRSTbDHXs+38AwE0FFJq+d2Sqf9l0DJLixDTNlHP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=sniZBdxt;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278A7606A32F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278A7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=sniZBdxt
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94ca20396d2so55199485a.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797330671; x=1797935471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tpYX6AWaGEMZbVR9CZw2imL3mmQK7/X/25L4vQa9hUw=;
        b=sniZBdxtnRev8yIaYnuyUVOG/HqKX2t47ieKBXvs7oXgsu607JYuyqFbZrpZmxXrdo
         I2oeSnllTZ517vQwHO59Oq8DKZ5xHx+ifyclKdVJy64htTl0mKyZEf2us+dhO4TQuxkB
         14gOdqhmN1+3uKjtOjGC6j+m67P1Xz9n/hj70=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330671; x=1797935471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tpYX6AWaGEMZbVR9CZw2imL3mmQK7/X/25L4vQa9hUw=;
        b=oEvLBTA3sQAPy8G9J1Ci0f+MYw6AGWDSzrKqWB9f3i4IgTjHOPIKwQdRUASSwjU3Ff
         m/dByX4ihr5Pw8ifu3j7jCr/YYARvgbwDqokDHLuZUv/0ETVTzPpinPHoimwZN+/GWEE
         1WlKZPW/+/4+hgYp/7aLpeSB7J/TYNtTg7vSpXX0D6Ar36RmsHXQPlR88vd47TS0Kzrd
         xS+ofxl6HkiG1WV2NkAYRLDIuuRib5cqSX/rKmxgi/uFES7DiRe+3YjWb2Z6TbC7zzu1
         gSEnnZTe3QkgLFb6iLJwExDDIse/qDY7PbNaEt/t9v/KapWU5tZO1Orf2e7UFRycMeEv
         TCXg==
X-Gm-Message-State: APuU4Z/ogDjlt/kGqhiRR3RGr0FVBEVo38Kyj1PxBJZBsssOf6ygknVV
	2AsIUUfLNup1cY9frSqvLhYNa6jktyKFkP/OJwU0e+zLKhnjU5O08xNJXUzIb15l0yDGx0UpU8u
	ZcvTaFw==
X-Gm-Gg: AZFdTZeAN66eECCHdY5a09MuOuDgKDP7OlSKe8aCH19NonX1X/H2iIGQvKYn48wyc4j
	G9kw8qTMOYn98pgsTKQt6oFBTdYRsZhpCP1gom0NG/QzDghFfJVEAXNWYidAI8lPQIt9G9LpStS
	iafbiCgc+kTUlHHvhN+OK9X8F6GWVaGwqIqx2xkMEtrA/jne+PYNm6YuEqOYCnpofR9STjAmprp
	60iCuSiemLg/ETMntJbghZPftqt8fwT+WcO1Ro4h1XSX38cY3FWLUiFZinFwCCjidwChZQNVFPf
	FXInzhWqea+sdw0Y2gPj3CU//bWLvi54laJWWYYBXYr3jibKrcRfqs5G2foopfp6Iu78j4OGNJh
	i9WUMEYsolRe/vZCA72ceem4qRB8xQn0adi8KZ8L3JUyo1yO1t2tmcgxlwUqjXBBGSD4kJ/39Qn
	9mj4o654guEbx51YT3hkPckCphXEDw62p0eD/DS4OqRUXZ70aeEtOVifrQP+ZN8tRQB+xf5emUk
	MNB42CaWI4BvCxzZyWjRsi2lzgvtm68KycDsR2va34PbUopwQcyq7EGniRsxEfKO13/5ihY2mqh
	8qw9Jg0cqglrLNLA9kSSX3CJawRwiCL+SPoFaRW/+nkmGHhE+iMi0SwI8t1RH165wBBsE4VAZy7
	OvIQS0fGO5FlrjAFdnVoXl6rmD/73GGFiUi2D2mP1mBAVnGDm6kz9WRuGrlrdBZNkNjRifWTd8F
	E=
X-Received: by 2002:a05:620a:2682:b0:94a:d402:8706 with SMTP id af79cd13be357-94b00135965mr1669002885a.3.1797330670817;
        Tue, 15 Dec 2026 02:31:10 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f21fdbsm84361185a.33.2026.12.15.02.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:31:10 -0800 (PST)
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
Subject: [PATCH net-next v2 4/8] net/sched: sch_fq: validate a change before committing it
Date: Tue, 15 Dec 2026 05:30:24 -0500
Message-ID: <SER-FAOP.v2.r0.20261215052557-4@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
References: <SER-FAOP.v2.r0.20261215052557@mojatatu.com>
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

