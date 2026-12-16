Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427997;
	b=LENPgNWvpOUTIxPYxkw/SvV0D4kpT4ZcJ90tj278Oh/M3OEczsg4/x4W6Bd2vFzC20Nm
	 5MXKGdeKymZRi2mXLR4Sp2sdAlHWMkcYfAY65LNPf0hYz0nSjFVsT2MMyXgkYu0aI86mV
	 lgP9NUDnZvTx+5oFajLQWQUuF7XPiJQaEzNat91kgm02tScColIiwJYpjDGpmhdDV5EnI
	 IFSZMCBqIwKM8dYqHpLWmVVQiiPcxJxUso8MLtbvizxcvzvr/+lXim4Y2PBj40XxtClgd
	 Ur+oaHQwE/8RT1i+2Ip4HBU7Eh5xn7oPkKbCthuBOUINYS3iiPUn+5VeimQeE69ohvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jVzLPjTXL4DtHom9pTpk65zkWx7YaSosSZIraaxAGSY=;
	b=xWFIVrIolUWIIvLeUiZDLwlF4LNZ21ifHwlITklK7gmPaD9Dt1XerOws0QZKte4C/GHx
	 1Og8tjzl6k6WHNowmvgKhCLN0YShkhIgEz1YDYP53kfJ5srqUqXI+hn+B5LAITZZ7I+m/
	 FCpcjWS/bYolVVO4eFv83xbXIUSDO6bf2yk2mYEZN/0bQaAxDEzwCr6JvkZBlGNC9Zwwd
	 uO0FT5uAlMKdy9pjdeWYavD/AWm7LT4BrvfehS/z+Q4RSU7km0BhZT1OGgT9YazQ1c6Is
	 n+vKGOqVL0Xi85ZwlPPd+SNqfRg9Ig5ep97WkdRnioGn34f0XXWbW8blXCMy3N3MfyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=wLg9vvWp;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8BB606A327
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D8BB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=wLg9vvWp
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94b067cc4bdso252125385a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797427996; x=1798032796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVzLPjTXL4DtHom9pTpk65zkWx7YaSosSZIraaxAGSY=;
        b=wLg9vvWpB8LCy7VGHctWZDK3m2locN+cbyAA+RFIEee1i2EpI1fUVAZvKH2xhDQKAX
         +UsvggEIidVTa9VEk0gMsSeqX7ORmwXE1xiNo9JhRbgv927Op3VPxprBwoBo17Fv/r4Y
         EprjXlCTS+V3H6pwFN8AzkWaSUhxprpqQR++k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427996; x=1798032796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jVzLPjTXL4DtHom9pTpk65zkWx7YaSosSZIraaxAGSY=;
        b=f2OvOev+uVVLVMVkrmI8UNzW1Ektid0QUnHYc3lzrw+JLGEHy68NMpFl2OArHZu+MA
         YRCsSLK7uqlbZIvgtIee64+EOBPMX+PVE3sM5bgOjaPPE+unFDV34YEG0sm9DYla4N44
         hEZPJJp2h3zsT6PwUPLKEzz7Xxf+1JMy4YZ/gnAu4sWfPjWl/m5d9973M46wdYoYMANm
         OpaoxVcR7D12QSDJBoJW2hSEdV0pkkHY+rV3pINUlJKpJzu6KMdqbpVhWxBBzn31KOy+
         F8O2cM5IaDQVwo+CqkgeIAAqIHj46IlDc9UkDSA5245ugKz4GDa3MpFoWCyeGLU6iFMd
         A+Uw==
X-Gm-Message-State: AB4q+uEw42b//wvSfgMuAD4dNoe1U+9XnLn4yDiOediSaZF5pD1q9t4M
	zWCWLwamwJIyeUVBDdtLgVmXXGorq7DGmjyf6Za702zVcBYKzA8jz+EfLhIfelRc1jJBFbXrw/w
	SwTezuQ==
X-Gm-Gg: AZFdTZfFMBUXIgnjUyRbyXhyG3LOmHxlXZ33UN5n5t+ABcJ02y3gcOpJjPrapwpFmKC
	uSkWo0da09moTeWADsyM5nja9Z7tce8iTP6dRhkgN9szym9nEgd6J4XQMCojeM69gzCuFNnW27y
	BsYrs3qRcr+II+PmH4+Y/yTtjveIv9X5URD59C7P74qxu09J8fuFudq1PN6eBwnZ9k0iltNtcj3
	HSkg02XY2a9yLwUj9TMB0gFV4tUGMMDXdFCnTLCgKrlickoRIwUyIQGcB5PrZBLtaGmfF6QvmhO
	82OSSKD39EZ5yU8qudLKGdBH6i6ut5w/E+TTF47WDYokkMp9R7Ko5rDORgqmyU9rUVA3HVDbWlS
	LYyGd3PoymcILy0jKTAdkDyqHqHsJUWh5WijVH4yRhvdHuaBCOCoeqVP3IszaEqg178HFyh3QbT
	E7oiJYpV7AH7TRbEKjSigfBvfmmfle6LCvGJRIh9U6N0QTHrkR7AV1HdKM9Xps4m1bu4zg0DcYf
	0B7BummhbWyrYnwSqCSh7jmVbAoU/ax0ijjk20FGOQkIWUlcAK7pnWWQKwPqSkbJxjcEqFx8DBK
	Z31Z6UvamKfS36iwKUQOHA/1xH0lYGHkMuV6B8PgAyVHQkbmjIjpYlZMyV3JzjBol3Gb5be0ZHV
	3tpjeNR7q4h29EcxHiehpwUOb5V3XkP5N91SmV6Lg6omrzwOamEodN7iEfsU+pluMJl+tllpe3V
	dwAOSel7T1TkxXNa7oD1Dqsg==
X-Received: by 2002:a05:620a:a29b:20b0:949:57b4:387a with SMTP id af79cd13be357-94d466b9572mr340098185a.36.1797427995934;
        Wed, 16 Dec 2026 05:33:15 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm180980985a.4.2026.12.16.05.33.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:33:15 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	=?UTF-8?q?G=C3=A1bor=20Fejes?= <fejes@inf.elte.hu>,
	shaos <shawnq1@163.com>,
	Victor Nogueira <victor@mojatatu.com>
Subject: [PATCH net-next v3 7/8] net/sched: taprio: commit per-TC max-sdu and fp only with the schedule
Date: Wed, 16 Dec 2026 08:31:55 -0500
Message-ID: <SER-FAOP.v3.r0.20261216075206-7@mojatatu.com>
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
built without touching the live qdisc. Reject the txtime-delay attribute
before the offload programs the device, and store the per-TC values at the
commit point, after the start time has been validated. No check that can
reject a full-offload change is left between the offload and the commit,
so a failed change leaves the qdisc and the device with the same values.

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
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v1.r1.20261210035509-7%40mojatatu.com
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/sch_taprio.c | 93 ++++++++++++++++++++++++------------------
 1 file changed, 53 insertions(+), 40 deletions(-)

diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 5a1dca9d5e9d..0bb9edb21a7c 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -292,12 +292,13 @@ static int duration_to_length(struct taprio_sched *q, u64 duration)
 }
 
 /* Sets sched->max_sdu[] and sched->max_frm_len[] to the minimum between the
- * q->max_sdu[] requested by the user and the max_sdu dynamically determined by
+ * maximum SDU requested by the user and the max_sdu dynamically determined by
  * the maximum open gate durations at the given link speed.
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
 
@@ -2088,10 +2086,37 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 	if (err < 0)
 		goto free_sched;
 
-	taprio_update_queue_max_sdu(q, new_admin, stab);
+	taprio_update_queue_max_sdu(q, new_admin, stab, max_sdu);
+
+	/* The offload below programs the device; reject an attribute that this
+	 * mode cannot apply before it runs, so a failed change never leaves the
+	 * device and the qdisc in different states.
+	 */
+	if (tb[TCA_TAPRIO_ATTR_TXTIME_DELAY] &&
+	    !TXTIME_ASSIST_IS_ENABLED(q->flags)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "txtime-delay can only be set when txtime-assist mode is enabled");
+		err = -EINVAL;
+		goto free_sched;
+	}
+
+	/* Compute and validate the start time against the pending schedule and
+	 * the qdisc before the offload below programs the device, so no check
+	 * that can reject a change is left between the offload and the commit.
+	 */
+	err = taprio_get_start_time(sch, new_admin, &start);
+	if (err < 0) {
+		NL_SET_ERR_MSG(extack, "Internal error: failed get start time");
+		goto free_sched;
+	}
+
+	err = taprio_validate_start_time(q, new_admin, start, extack);
+	if (err)
+		goto free_sched;
 
 	if (FULL_OFFLOAD_IS_ENABLED(q->flags))
-		err = taprio_enable_offload(dev, q, new_admin, extack);
+		err = taprio_enable_offload(dev, q, new_admin, max_sdu, fp,
+					    extack);
 	else
 		err = taprio_disable_offload(dev, q, extack);
 	if (err)
@@ -2100,16 +2125,9 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 	/* Protects against enqueue()/dequeue() */
 	spin_lock_bh(qdisc_lock(sch));
 
-	if (tb[TCA_TAPRIO_ATTR_TXTIME_DELAY]) {
-		if (!TXTIME_ASSIST_IS_ENABLED(q->flags)) {
-			NL_SET_ERR_MSG_MOD(extack, "txtime-delay can only be set when txtime-assist mode is enabled");
-			err = -EINVAL;
-			goto unlock;
-		}
-
+	if (tb[TCA_TAPRIO_ATTR_TXTIME_DELAY])
 		WRITE_ONCE(q->txtime_delay,
 			   nla_get_u32(tb[TCA_TAPRIO_ATTR_TXTIME_DELAY]));
-	}
 
 	if (!TXTIME_ASSIST_IS_ENABLED(q->flags) &&
 	    !FULL_OFFLOAD_IS_ENABLED(q->flags) &&
@@ -2117,16 +2135,11 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 		hrtimer_setup(&q->advance_timer, advance_sched, q->clockid, HRTIMER_MODE_ABS);
 	}
 
-	err = taprio_get_start_time(sch, new_admin, &start);
-	if (err < 0) {
-		NL_SET_ERR_MSG(extack, "Internal error: failed get start time");
-		goto unlock;
+	for (i = 0; i < TC_QOPT_MAX_QUEUE; i++) {
+		WRITE_ONCE(q->max_sdu[i], max_sdu[i]);
+		WRITE_ONCE(q->fp[i], fp[i]);
 	}
 
-	err = taprio_validate_start_time(q, new_admin, start, extack);
-	if (err)
-		goto unlock;
-
 	setup_txtime(q, new_admin, start);
 
 	if (TXTIME_ASSIST_IS_ENABLED(q->flags)) {
-- 
2.43.0

