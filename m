Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893179;
	b=zeMdAztAsLLqVx3FEeOduk1E92dmfuOubU1uBma1EXfDxCPIYGg6OD+wPwC5LFD1JzNC
	 RDMB1v9JVvZCfpKPmjZ+AS+8SQyetM9qS1xbYlpw6QuxKkjsTSLuOPQSU6L9OM/FFieeX
	 taSy+s/97EZv14Vlzdk9Nc3SGWd2wCBWPYhr2n1pjRX9kf4VRljCnaTBNJO5ltvgzyXjg
	 dos184Rmut7OEMVwr1SHLKUO1tHv0dSZcgNNKHuLBVdxiX50TkAKuKQxX5BQq2ZY1hL3E
	 SOfNiM3eUoLDXbt6BdVnhTN9IztlqNTkIdLjGcRVUv6YmKBNRxbN+nxoh2W6dhP3+qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mgra51PMQKipEeC9nYIc9BmZ5chvDd8PrlSjO7wqSak=;
	b=K0Trb5aaj+8CGTa4i2smxstXRsTiWclVF4C1+MPkrVT+AagPkTNWwuXZm4llPm6gc+6o
	 7hsHD99mhcAf2pAYOy8QwOTx9iUyRP0MY6w5TSeSuNAqqWwtYvuG1qKB8svM9hXCYatP0
	 KQ1idwTDP/aYlS5wotGBSaBFu+rJZwnQQZdbjPjU1HwCPhcu3n9qUKwYiIaYk82KKxH/v
	 PMU67n2oAIgVW40NLezAbUrA/OFGD2Pp4SfN4Ox0bFq5Z6lKigI8weQhw1fZte39pqdm+
	 6Tp97+ylVakVEe7BC2XX+0cUyfOaFM5WrYSA2fZH0/A5ueci7Wp3jBHhPAaTn9G0rxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=bx87SgWb;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3319606A6BF
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3319606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=bx87SgWb
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f03983bc4cso558120e0c.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796893177; x=1797497977; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mgra51PMQKipEeC9nYIc9BmZ5chvDd8PrlSjO7wqSak=;
        b=bx87SgWbEMcTTuu/Z4oUWuPWWStTlSIrdG95lXSQwexSIvJ8BRJeOKqryA6FYl6GTV
         X0NxvFrz3WX0rVDK8a+H/P3BP/C+WrcZ+qb+2X9IjNrWWfIka4XqrkYqVPfgzx0TvChx
         3E28pd4n91XAEfFLccLdtOQo2JjvZuySuc8Aw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893177; x=1797497977;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mgra51PMQKipEeC9nYIc9BmZ5chvDd8PrlSjO7wqSak=;
        b=SGMTy5hzaUi4D6MOGZtJq/Yn6DknNTx/wIZtWNTWSmYDCzzTzARLnChns9ntOScnHp
         k0tekH1/mCjnfPptCMWN8EDKgBYi82zYLgroaDsBn6WwphAP51JNtUd8HKOva/tePoo5
         ldqVfghkJbru1d22qx1C+GFpSVxTO29vmk8yF6+HI9VUMGigeZKoDoaF+mOAoVKFHOst
         qUBDDISGTDx6Q2B+wMC4h8mD8Hp9E+7SOZzd5nR57wd6sYEQYmv4UzJLaDuHmPpEnSUM
         8Li76ht4dS4AmsOGKYWZPM20zzBk68N/6CnsUj25EdnckNF12Oca+YcYEKguWMUtV5Ys
         v9jA==
X-Gm-Message-State: AB4q+uEjXyyjxiUNC2CTVV5M4pc0H30nFj2g/tarYtJxv2UEsjm3Jiwt
	LdyZhCb8Bs2MTvKUxhJYBKpe6gpcDITg2QO/bftQBY6sN+MbXoIUmIr5/kZTXm1FC/r5MR/z28Q
	+x8Cp1w==
X-Gm-Gg: AZFdTZeE0dvBX09ZWSLAUAQyIEWD/Qa8at3NpfGtPpECorIWcl6m4BcRpoNJ2+Ga1CL
	YxA7HkdEX868PLcfvL4JvroSB7p/FSoPAHmhDJYef89OCsEwREvUEDuDayUOhpnI0BIfG8zuNR0
	NoMy4ST+mbO5MJJzMYkHYrUNBqjyruYUwBWip9wneNv8zKLggf4lXAzEd1upLPsHsuHJPJtIzQc
	brG69xuap4IFGBCxBPEm1qWxPKgWpqlGuPelkVlMV91/k6f5To7CX9LTg6WX0/gzz9P3MEY8vRc
	iHfibTJpdmgnJGlVgxVG4Uh7YKIQe+IrAdjL/as0LRzDxE5C715UToPxTWZpewEl3/BgYtdY76c
	DYoKojVldvS7lWjNerFeI0f3Z/oTPAcMgGnBDE2JOB07MxZwDbP95WAMHjz/nVylKgVYs0YDZ4U
	DsMZ/X5IfoSVBI0UqSVkDGM69PVIGG1QCt+6NHO3HS05zJ1jmKGPrdsUFqYBC7tRJYxWqgnGL8W
	7fRw6VuKdlg3Rj4YkH5Iwh/l2pF4WTMnckAIsGjXfQXJjTBLsRzo3RSAenyhpzxiSXiJWmtIMQZ
	rHUymENyj5J3w77/pY85R3bYVGZr1B1ImrtBkVkWW3hIZmtSvON8ovb6w7eyOF5LTdGiy8g/Thv
	1BoMDlxBeDZ3A3Ns4pXZN/1fSROJqNbeFCOz//ziMC/SYpzciM4fkkHFkqZzJP84OebYt4OmGOp
	dg2+7hmR6aDKf74lX8yPl/UNu/fA1xLwziNJDtCnRbKJS+vFnptCJ84ljdd1VslrM=
X-Received: by 2002:a05:6122:4687:b0:5f0:4e65:6b0e with SMTP id 71dfb90a1353d-5f05333784bmr2635437e0c.16.1796893177051;
        Thu, 10 Dec 2026 00:59:37 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f052e28b27sm1837441e0c.0.2026.12.10.00.59.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:59:36 -0800 (PST)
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
Subject: [PATCH net-next 7/8 repost1] net/sched: taprio: commit per-TC max-sdu and fp only with the schedule
Date: Thu, 10 Dec 2026 03:58:42 -0500
Message-ID: <SER-FAOP.v1.r1.20261210035509-7@mojatatu.com>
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

