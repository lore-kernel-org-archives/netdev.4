Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497889;
	b=ckzVt9m/ChohWqKfPB9RRfgxzVlr+2M/nRozTMl+VVXpjiksLyIZpxh46pHldgEC8ZP9
	 QcHqwvQD/81qBYVu3+142EuS4QysMao8jPcDs9MKD0Tdo0Wi+VqlFIZhQwA5PBytKCdIb
	 WJWTY9P2PRticzzoYemrOmq0Xfzu3pjB3ANiBIOnQiv1xH85hE7theMnFIyLzzbjeqekw
	 Rc+H60B13NnYOAVsHNYUVRaVcKiGplJBzVgfKCoJRbl/o39DpTn6NhmoWTC5sDLxnqGYQ
	 x661Sj1X8Wa7eulmDbzcWyoMS7v6YkK4s4aHo7+zyievZd49rGMLW4lHi2j5Ys78ljA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497889;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WhnuDaP0m9Njovo5ICwy4rLamndJZKVBTZiytGFd0p8=;
	b=3A6iSWmA+yyrNfuOfo2vlTQP1GH9LQFhRYA7BgtSn3+PpPoX+7yvic6f80C7wqBGGRq2
	 +HMqiqjXwqykPDuo0N2BlvyACAj8FxKRIlkh0zO/gARNmDso5KNasXrkPPZ9ZrPC1Bbtx
	 VahhcdEgyqg8RXH7Ec/b9bO0uUga7x8iDkr05I3GkzMh7czreQ+9wJLENJvwuCaU3LTpC
	 ZvgirhZY+Ei2MEKG8lmqmQUL6EdgazcDCvS1dMR9GWAAuyG5yJZaVqNBL1n/nhSh5br/u
	 Ain0fPP7Nheam1TZPc9e8rxO9FBhqAszUzTYEn947efZPgSFKQ0eH5od2S2lbY9GFIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUfthC+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFB6606A33C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUfthC+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17DB71F00936;
	Thu, 17 Dec 2026 08:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497889;
	bh=WhnuDaP0m9Njovo5ICwy4rLamndJZKVBTZiytGFd0p8=;
	h=From:To:Cc:Subject:Date;
	b=kUfthC+QJhuICIjOZ4E2lkkMToGjEhrhLCPHwYVFsUz+3VX6yVfxbxgozNTA7DdK6
	 SBzcQ6pqxSdH2WSB4Vmy+7wlG34wWyMfYU8yqEzRUgwuXfhy5W7oFkUI8V6vFTtxL2
	 rEb1M8XmuMpN5kd84rvW7M6Hd40NKsN6+lkGn/gWw0D2DGDE4STVpju0nRpG8jOGVw
	 sm0rBustjj4wC4x4mcGCGg5kLMJMM0T3kaFAXClTBvy93DfDmwbzCbbWT5LSTnrhlU
	 r2luKOFlHbNhkCu/nLz6SPjVgchAwuyEaEFS7sfVpiPZUBpP6rXH4bZYwxAqFItEJ8
	 19uMlHsDOcmcw==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH net] net/sched: pie: clear qdelay and prob in pie_reset() and fq_pie_reset()
Date: Thu, 17 Dec 2026 09:58:04 +0100
Message-ID: <20261217085804.800738-1-edumazet@kernel.org>
X-Mailer: git-send-email 2.53.0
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

pie_vars_init() does not clear vars->qdelay, vars->qdelay_old,
vars->prob and vars->backlog_old.

With the default dq_rate_estimator=0, vars->qdelay is only refreshed
from pie_process_dequeue(), which is not called for packets purged by
a qdisc reset.

If the queue was congested at reset time, pie_calculate_probability()
keeps using the stale delay, and increases vars->prob at every tupdate
for as long as the qdisc is idle. When traffic is back, packets are
dropped until vars->prob decays, which can take several seconds.

Add pie_vars_reset() and use it from pie_reset() and fq_pie_reset().

pie_vars_init() is not changed, because pie_calculate_probability()
also calls it for active queues, where vars->qdelay is valid.

Note that vars->prob can also exceed MAX_PROB, because the overflow
check in pie_calculate_probability() only triggers on a u64 wrap since
commit 105e808c1da2 ("pie: remove pie_vars->accu_prob_overflows").
This will be fixed in a separate patch.

Discovered by an AI code review agent (Sashiko).

Reproduced on an unmodified kernel, with pie or fq_pie under a 10mbit
tbf on a dummy device: build a backlog, set the link down for 20
seconds, then up, and send 3.6 Mbit of traffic in 12 packet bursts.
About 20% (pie) or 14% (fq_pie) of the packets were dropped for
5 seconds. There are no drops with this patch. tc-testing pie and
fq_pie tests pass.

Fixes: cec2975f2b70 ("net: sched: pie: enable timestamp based delay calculation")
Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler")
Link: https://lore.kernel.org/netdev/willemb.4900d4289b26@google.com/
Cc: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
 include/net/pie.h      | 12 ++++++++++++
 net/sched/sch_fq_pie.c |  2 +-
 net/sched/sch_pie.c    |  2 +-
 3 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/include/net/pie.h b/include/net/pie.h
index 1f3db0c355149b41823a891c9156cac625122031..15cf6abf584b87d4b91ad45a39831932d4b58489 100644
--- a/include/net/pie.h
+++ b/include/net/pie.h
@@ -107,6 +107,18 @@ static inline void pie_vars_init(struct pie_vars *vars)
 	WRITE_ONCE(vars->avg_dq_rate, 0);
 }
 
+/* Used from qdisc reset: packets were purged without pie_process_dequeue()
+ * being called, forget the delay and probability they contributed to.
+ */
+static inline void pie_vars_reset(struct pie_vars *vars)
+{
+	WRITE_ONCE(vars->qdelay, 0);
+	vars->qdelay_old = 0;
+	WRITE_ONCE(vars->prob, 0);
+	vars->backlog_old = 0;
+	pie_vars_init(vars);
+}
+
 static inline struct pie_skb_cb *get_pie_cb(const struct sk_buff *skb)
 {
 	qdisc_cb_private_validate(skb, sizeof(struct pie_skb_cb));
diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
index a5e2a83efb6798db52396c65bdf483a985de0dc4..186baabed79ba5f1144412a569fa1be761422732 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -550,7 +550,7 @@ static void fq_pie_reset(struct Qdisc *sch)
 		flow->backlog = 0;
 
 		INIT_LIST_HEAD(&flow->flowchain);
-		pie_vars_init(&flow->vars);
+		pie_vars_reset(&flow->vars);
 	}
 	q->memory_usage = 0;
 }
diff --git a/net/sched/sch_pie.c b/net/sched/sch_pie.c
index 3b7863ffd284c97d86d07c1d3475beb18552bbeb..6b1ac5c543f8e5a42c07fb7106f55bb8ee6343c8 100644
--- a/net/sched/sch_pie.c
+++ b/net/sched/sch_pie.c
@@ -537,7 +537,7 @@ static void pie_reset(struct Qdisc *sch)
 	struct pie_sched_data *q = qdisc_priv(sch);
 
 	qdisc_reset_queue(sch);
-	pie_vars_init(&q->vars);
+	pie_vars_reset(&q->vars);
 }
 
 static void pie_destroy(struct Qdisc *sch)
-- 
2.53.0

