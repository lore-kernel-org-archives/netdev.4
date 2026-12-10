Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890299;
	b=C91aooE/8TVALYJhbDJj1GrAGlnwF3Dte65lSKF1ZagS/BaHT0hFxiWVeSPwJmV/m1aK
	 Xgrg3rD4fUSIsNG8HwuzXCMQra9qmb+Gr5iIq/bndzC36Y+dqekClIwvLjgfMpHaLm3xq
	 O+PwYbeZQb2KLEPzMjRjkHU1RuLQSAEFxaaxCSYFl5qbjrCZkr83szY1N1eaTS9Gk3yvT
	 5FShErz9SZPufF/w+4owIYG3aC7ztmZKKPsy72dH3hQ6/sBlBfhx81v0JbGXaydJEyTm9
	 dDOLCsHjiVoYA+2FHA6fpMqLCk4WdGOYvvnMpM+sQSnYRX1goDeKLXoTUsnw744MG2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mgra51PMQKipEeC9nYIc9BmZ5chvDd8PrlSjO7wqSak=;
	b=W3sWA7nqtu9A6WvFkPzWlyv5VIbDjdJcOAwDksjwvqOY4v3jip/VS9cbcSPXhFyIjpJB
	 kA20BSonw/1lhl+Syt13B7Tj9fF16d5Lx1u3csqDao5pJlbWbdksBnXSN9KdysFtjXxN3
	 8B3KCrFAFv+riYM7ESG95TZx5/t4ku7S0vtwtI9KpdiKcnsxZxA3nay2C//0WaO65bDHh
	 g8JJHjwqhmbdPm2iyJO3ah8KDMfnfe56Y1mvjM9Y1sdWG6/ppgWIdNsYo91t++SsR39uP
	 A7gOXHNyAkkPCd2exioim0yUJeSVsUN1sfJcXbOF/M8C6ECCdsiVb1OsH+1+mOV5wcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=QLgHm4Q4;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8E9606A334
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8E9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=QLgHm4Q4
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f01b0434c0so622890e0c.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796890298; x=1797495098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mgra51PMQKipEeC9nYIc9BmZ5chvDd8PrlSjO7wqSak=;
        b=QLgHm4Q4ydw0ibuA8f2MY8JAiYs4YAY5L6uiQ9GVh4SOkX7Q8vMcWECCpe32U4wL2v
         /2tyuO4OfpsvlFuc1e9nQPHIvuwDDc7ZNfuuGa+Nhq2l7AZz0OSktYS+b7MG6o2AOZ8M
         uhgsYEWQXcF+1wni0hZAmVST474h2k5UDr5RI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890298; x=1797495098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mgra51PMQKipEeC9nYIc9BmZ5chvDd8PrlSjO7wqSak=;
        b=P4/E2shY+P6ck+cMM+nD6SXPmYwAxsvrhkjbCjhO53hmjw94tZIXLBJF9kgiMNN1BM
         bGNa1GEeRWjdzS/9v7lDH74svFAlwl2qmRvZ9YqJqoM4DCReLMClrVAQKKmN5wu4fAs6
         yLdPcY+dJ4nwa8DUrneOCxcK9GexAiExrnGdVn2s4pmDwc1+PXENMYDlZ36p7RXYfgJH
         8+YaOfAwdD85cEJFOCWFQ4BLguN1KD/SFftyIHPshtPXZaC2OgAm+ZZgRDMQY/BJHHdz
         FyfHa59vTUpXX0j7qZaKSkdl7RrQHh6IvPalXNSSpt2iT+skQeFVwd0yDycfo4zrJboA
         iDZw==
X-Gm-Message-State: AB4q+uHHNhrLcstRmG/+CMNN7aNusbycOvwv6gdpasGI6CFKDd8qmOaa
	v5tW0Otbz18QthUrNk8fr3N4XlJswlpTB10SIVYUTYOBI97J5CtjtgARNcQ+6ML7eddQRzV6ZEK
	AKJsfhQ==
X-Gm-Gg: AZFdTZcT7c4DAFL9qEXZiDe+nJnfT23ej9n5LrgWGXPzRcdY6XvBiEVOoeFfwwraswl
	+eNhHDyRHoxOA+3vg9Fnh/7nL3sob/xx2Con3xjO0A3tDvKmp14lckVWjE1fxZb8Rvq82IlnhWl
	FZNYdD88Vq7vPn/MMzynnxFHxJjbPR4R/A11qJpVN6GSJ6ECC+Obl3dLveAtgbbyvcLgdYemDhE
	406XE9wjWH3Sk2NL/bWznz0ELhWId5nZk9Qre8m200sGg7AzOiTYTyilV+dh1vU86X8Wbo38k9y
	ea61syN1VqoXKh+gPv6M0fbNs0ljhulbIjiwe0hXoh0nrAnn7bRY2brMmVE5QxaSfbh+ofkYgvJ
	RVi/gTNPQ0BCm5tkZ8GszJjv7zfo9WHd6jYBzSakvx5qh5s12wJM8/gYJ63n9LOnTUJv9tWaQy9
	JLoFpBMrJ/jPOO2C1ZwGe7wv6E7DTGZTXr3eNjSXutnDruqBEanG+kET+PIXXWxaCjykugBO9lF
	jURxJhE/DK8LcPWb5QpECYbg+xMcElRS7jFPacGnA4LEO0o45nIqfuxkqg4j59WfL+D4uLdOs45
	OeAuYGz7ta7MYyf5Nn7zNbkRNfox4ZDbQqvX9ckk9sj9fyFNBKmVtmIT0G26r4thNVxbDBfErff
	oRTTYcjgqZ7H13kH1pshutpmpu9o7xJr02EXsIw1pbxhs3gMLY/26uOkOQXhZqqn0BEZ0Ij2xe+
	AhcdBQ4ptrC1hZ24UCYZvxii+l9L0gQd2QuvRKjl+8vgE/F1wcknoKSKjw4Gez4JU=
X-Received: by 2002:a05:6122:489b:b0:5f0:4f60:fe64 with SMTP id 71dfb90a1353d-5f053252de2mr2654597e0c.4.1796890297605;
        Thu, 10 Dec 2026 00:11:37 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05304addfsm1762188e0c.8.2026.12.10.00.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:11:36 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	vinicius.gomes@intel.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	fejes@inf.elte.hu,
	vladimir.oltean@nxp.com,
	shawnq1@163.com,
	victor@mojatatu.com
Subject: [PATCH net-next 7/8] net/sched: taprio: commit per-TC max-sdu and fp only with the schedule
Date: Thu, 10 Dec 2026 03:11:02 -0500
Message-ID: <SER-FAOP.v1.r0.20261209135118-7@mojatatu.com>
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
taprio_parse_tc_entries() writes the parsed per-TC max-sdu and fp values
back to the qdisc before taprio_change() has finished validating the
request. On software taprio, a change that asks for a preemptible TC is
rejected with -EOPNOTSUPP after the fp was stored, so every later change
that does not explicitly reset that TC to express is rejected the same
way. A max-sdu that arrives with a request that fails later (schedule,
clock-id, offload or start-time validation) is stored too, and the next
successful schedule that omits the TC entry silently applies it.

The Fix:
Have the parse helper fill caller-owned arrays and pass them to the
schedule computation and to the offload enable, so the new schedule is
built without touching the live qdisc. Store the values at the commit
point, after the start time has been validated and no further failure can
occur. In full-offload mode the device is still programmed before the
last two checks, so a rejection from either of them leaves the device
running the new schedule; that rollback is tracked separately.

Conditions to recreate the bug:
On software taprio, send a change whose TC entry asks for max-sdu 100
together with an empty schedule. The request fails with -EINVAL, but the
next valid schedule that omits the TC entry limits that queue to 100
bytes and drops larger frames. The fp half shows up as a change asking
for a preemptible TC: it is rejected with -EOPNOTSUPP, and every later
change that does not reset that TC to express is rejected too. Needs
CAP_NET_ADMIN in the qdisc's network namespace; unshare -Urn is enough.

Fixes: a54fc09e4cba ("net/sched: taprio: allow user input of per-tc max SDU")
Fixes: a721c3e54b80 ("net/sched: taprio: allow per-TC user input of FP adminStatus")
Reported-by: shaos <shawnq1@163.com>
Link: https://lore.kernel.org/netdev/20261022144820.66976-1-shawnq1@163.com/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/sch_taprio.c | 49 ++++++++++++++++++++++--------------------
 1 file changed, 26 insertions(+), 23 deletions(-)

diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 5a1dca9d5e9d..da1558965ae1 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -297,7 +297,8 @@ static int duration_to_length(struct taprio_sched *q, u64 duration)
  */
 static void taprio_update_queue_max_sdu(struct taprio_sched *q,
 					struct sched_gate_list *sched,
-					struct qdisc_size_table *stab)
+					struct qdisc_size_table *stab,
+					const u32 *user_max_sdu)
 {
 	struct net_device *dev = qdisc_dev(q->root);
 	int num_tc = netdev_get_num_tc(dev);
@@ -307,7 +308,7 @@ static void taprio_update_queue_max_sdu(struct taprio_sched *q,
 	int tc;
 
 	for (tc = 0; tc < num_tc; tc++) {
-		max_sdu_from_user = q->max_sdu[tc] ?: U32_MAX;
+		max_sdu_from_user = user_max_sdu[tc] ?: U32_MAX;
 
 		/* TC gate never closes => keep the queueMaxSDU
 		 * selected by the user
@@ -1509,11 +1510,11 @@ static int taprio_dev_notifier(struct notifier_block *nb, unsigned long event,
 		rcu_read_lock();
 		oper = rcu_dereference(q->oper_sched);
 		if (oper)
-			taprio_update_queue_max_sdu(q, oper, stab);
+			taprio_update_queue_max_sdu(q, oper, stab, q->max_sdu);
 
 		admin = rcu_dereference(q->admin_sched);
 		if (admin)
-			taprio_update_queue_max_sdu(q, admin, stab);
+			taprio_update_queue_max_sdu(q, admin, stab, q->max_sdu);
 		rcu_read_unlock();
 
 		break;
@@ -1676,6 +1677,7 @@ static void taprio_cleanup_broken_mqprio(struct taprio_sched *q)
 static int taprio_enable_offload(struct net_device *dev,
 				 struct taprio_sched *q,
 				 struct sched_gate_list *sched,
+				 const u32 *max_sdu, u32 *fp,
 				 struct netlink_ext_ack *extack)
 {
 	const struct net_device_ops *ops = dev->netdev_ops;
@@ -1694,7 +1696,7 @@ static int taprio_enable_offload(struct net_device *dev,
 
 	if (!caps.supports_queue_max_sdu) {
 		for (tc = 0; tc < TC_MAX_QUEUE; tc++) {
-			if (q->max_sdu[tc]) {
+			if (max_sdu[tc]) {
 				NL_SET_ERR_MSG_MOD(extack,
 						   "Device does not handle queueMaxSDU");
 				return -EOPNOTSUPP;
@@ -1713,10 +1715,10 @@ static int taprio_enable_offload(struct net_device *dev,
 	mqprio_qopt_reconstruct(dev, &offload->mqprio.qopt);
 	offload->mqprio.extack = extack;
 	taprio_sched_to_offload(dev, sched, offload, &caps);
-	mqprio_fp_to_offload(q->fp, &offload->mqprio);
+	mqprio_fp_to_offload(fp, &offload->mqprio);
 
 	for (tc = 0; tc < TC_MAX_QUEUE; tc++)
-		offload->max_sdu[tc] = q->max_sdu[tc];
+		offload->max_sdu[tc] = max_sdu[tc];
 
 	err = ops->ndo_setup_tc(dev, TC_SETUP_QDISC_TAPRIO, offload);
 	if (err < 0) {
@@ -1906,24 +1908,17 @@ static int taprio_parse_tc_entry(struct Qdisc *sch,
 }
 
 static int taprio_parse_tc_entries(struct Qdisc *sch,
-				   struct nlattr *opt,
+				   struct nlattr *opt, u32 *max_sdu, u32 *fp,
 				   struct netlink_ext_ack *extack)
 {
 	struct taprio_sched *q = qdisc_priv(sch);
 	struct net_device *dev = qdisc_dev(sch);
-	u32 max_sdu[TC_QOPT_MAX_QUEUE];
 	bool have_preemption = false;
 	unsigned long seen_tcs = 0;
-	u32 fp[TC_QOPT_MAX_QUEUE];
 	struct nlattr *n;
 	int tc, rem;
 	int err = 0;
 
-	for (tc = 0; tc < TC_QOPT_MAX_QUEUE; tc++) {
-		max_sdu[tc] = q->max_sdu[tc];
-		fp[tc] = q->fp[tc];
-	}
-
 	nla_for_each_nested_type(n, TCA_TAPRIO_ATTR_TC_ENTRY, opt, rem) {
 		err = taprio_parse_tc_entry(sch, n, max_sdu, fp, &seen_tcs,
 					    extack);
@@ -1931,12 +1926,9 @@ static int taprio_parse_tc_entries(struct Qdisc *sch,
 			return err;
 	}
 
-	for (tc = 0; tc < TC_QOPT_MAX_QUEUE; tc++) {
-		WRITE_ONCE(q->max_sdu[tc], max_sdu[tc]);
-		WRITE_ONCE(q->fp[tc], fp[tc]);
+	for (tc = 0; tc < TC_QOPT_MAX_QUEUE; tc++)
 		if (fp[tc] != TC_FP_EXPRESS)
 			have_preemption = true;
-	}
 
 	if (have_preemption) {
 		if (!FULL_OFFLOAD_IS_ENABLED(q->flags)) {
@@ -1952,7 +1944,7 @@ static int taprio_parse_tc_entries(struct Qdisc *sch,
 		}
 	}
 
-	return err;
+	return 0;
 }
 
 static int taprio_mqprio_cmp(const struct net_device *dev,
@@ -1983,6 +1975,7 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 			 struct netlink_ext_ack *extack)
 {
 	struct qdisc_size_table *stab = rtnl_dereference(sch->stab);
+	u32 max_sdu[TC_QOPT_MAX_QUEUE], fp[TC_QOPT_MAX_QUEUE];
 	struct nlattr *tb[TCA_TAPRIO_ATTR_MAX + 1] = { };
 	struct sched_gate_list *oper, *admin, *new_admin;
 	struct taprio_sched *q = qdisc_priv(sch);
@@ -2033,7 +2026,12 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 	if (err < 0)
 		return err;
 
-	err = taprio_parse_tc_entries(sch, opt, extack);
+	for (i = 0; i < TC_QOPT_MAX_QUEUE; i++) {
+		max_sdu[i] = q->max_sdu[i];
+		fp[i] = q->fp[i];
+	}
+
+	err = taprio_parse_tc_entries(sch, opt, max_sdu, fp, extack);
 	if (err)
 		return err;
 
@@ -2088,10 +2086,10 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 	if (err < 0)
 		goto free_sched;
 
-	taprio_update_queue_max_sdu(q, new_admin, stab);
+	taprio_update_queue_max_sdu(q, new_admin, stab, max_sdu);
 
 	if (FULL_OFFLOAD_IS_ENABLED(q->flags))
-		err = taprio_enable_offload(dev, q, new_admin, extack);
+		err = taprio_enable_offload(dev, q, new_admin, max_sdu, fp, extack);
 	else
 		err = taprio_disable_offload(dev, q, extack);
 	if (err)
@@ -2127,6 +2125,11 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 	if (err)
 		goto unlock;
 
+	for (i = 0; i < TC_QOPT_MAX_QUEUE; i++) {
+		WRITE_ONCE(q->max_sdu[i], max_sdu[i]);
+		WRITE_ONCE(q->fp[i], fp[i]);
+	}
+
 	setup_txtime(q, new_admin, start);
 
 	if (TXTIME_ASSIST_IS_ENABLED(q->flags)) {
-- 
2.43.0

