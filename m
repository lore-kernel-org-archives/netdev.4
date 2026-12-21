Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857730;
	b=v0ffLt11HVz1zT6wes9e0GkrNMUFQjCAub3stutEa1jP+tnl99EDKMqnxcFE/QLubxoO
	 UCGXlbnkpUhTgevWCSc3Zgdz5V4/rhEVXdHR/rItTOkoOJ9SfJssir7QIr4YQUfD2LxzS
	 lajRHFf5VDqKlS6EJZOFTVL+HaemY4sYSt3WaRSIyMExfbz77M2/aS6NHXMD7+ugwzeMl
	 SrNJazf40/FJovgKGMmo8dOker5EO/5qp7Ymoz9VlGulOkmIx4FjD8kbVq9bqiKE3eEIv
	 B+Wo9apsv8vX10IOeV+MyJ6TN0gliWXYFQBLBpCojTGyooVP/JkZr6XyZyPLe/mlsaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UEjWN54oLe9dSprICIfSlrAJXifoCiFwpd/UVhwPJnE=;
	b=cjdrDVMz1Isj4kEnPwSGBlbpEjrqWNGhQGdV8MBNElAPjHQXspwbzNkvdD+hVR/6YCSt
	 v4dWBvkrDpeS5hM1GGqGzbuY2FbqX+nbk9riCQ4TX4k2vCta14p5Uo9IteJL3Yh+cBnvX
	 MfaLelY58yDrBgUmUhjT7PiPbdVdW+R3boCf/rnDjbItk3Sh/iqoZkgw8By05sFXNibyk
	 ukluQxGpnCQ7iIAeJ/tAt66KmZpeJXIjSH6lTm5BE5GDkJfbaJUbCa1gsfUNSZoDXxC+8
	 GiOxg22XrzuaNq5nn0mU/NG/7ZGky2BrQNq0Vz+93dth4JtYhlIlgK6T+H2MEl87OhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=C8ccEaJI;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51880606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51880606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=C8ccEaJI
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so6088162c88.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 04:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797857729; x=1798462529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UEjWN54oLe9dSprICIfSlrAJXifoCiFwpd/UVhwPJnE=;
        b=C8ccEaJIh4tnz3MmPjPQPiY8jClsnoLdvIYconPJ2gg/cF0S+GHjUHOhduWzJQ96nA
         jvclxSD8x4EXbjjRFHmgvMvqqUeG99o+1DKWyPQg6ywRpo21ceOfCwFTodmgMShO54Qw
         23D4M8jJQJWhClNqBy5Nz+LJmPd5/ojaf5tQE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857729; x=1798462529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UEjWN54oLe9dSprICIfSlrAJXifoCiFwpd/UVhwPJnE=;
        b=El/n8yqZqrLYgzsdQ6LwJNwDAGVE12cUsh/MYhSDHXjWl0QZcKqE6gBTtVfzzCGT+2
         IUyP85Rc2CWgj7vhx8cbD9VVcbnfCXQBRru+0wjceE2CAl8NvHgUcQkY0PMKu+zVKQuD
         XGFWLhe8NDrsyhLiLia15xhFSQQTFFWCStE6jygcrpP++6RRQK96zaYyeYNzmuP0f6TJ
         4pQzEBCIF6FIPdXM3fwaNBC6KZC+K3jDgamNUAdf/37hAIUA8ccbR5w/Fr/5ndFn93kB
         Mn545bbX7aAb+u5e+Hk+ad+QyUiNJeUC2kJGnpgjg6N3HyieUZoRuEVqdPX24daFBnm1
         JBnw==
X-Gm-Message-State: AB4q+uHiZkMdl5GNS+LCbqPbIDT8+BIDGnZNHBBf9yoHfXbNPNULUIae
	Fjx5fw3oiXTRa2v4IXawkQEE9ivUGaOssvbwPjrMelHF1EwFl0v1zTTu+PCAIhbTCZQ5Q2iAjtG
	nMWQ=
X-Gm-Gg: AZFdTZeTxr1+F/hcsCJVmm42lLnXL+JV0ihmFVL2KvhI4cgSHftI4NYOlrCYIeIQjYz
	S0Pbt2Nx8RIbq25+cC9hlE2xl/vQXui0+QBLcAfYKKUq0VsPo7TK50BC4WoXe1ikelBC2/LCkJ6
	s91MF0dJp2YdJSfTG5HyW/ea6vfDq4FMVTXRs/zuncEoaQZsEh5juLnuj2VmdUtsTn7IQsbDSV0
	E2WmWvub146TxbvfpZdSOZ7BibSutA6UhmW0DUwYgDHoQOQETpFxrjEs8XmvJW1vHjTcs+B/tWa
	+xBh5L0bIxjjUQlxI3VCQZVHL6nwoIYN0tAEQdNJ5Z58FGgVc13qTShqux//FCQl24NDkx8kDD0
	Gdma3dCYHvnaHMxJYf1MbzwspEbbKppgbJHsDWHAUwAjexmMimuCQyxthlvebvgqZsB47JP7MtP
	I/ylhhfJqyVrXpk68mOC2U7DmPXPMaS2dGKUSGx2Et2UihJeKBCbDykSjNmHKvAbWWwR/AwjPu2
	HOYHx1eu98LnKYG9LbjertXe/+zjtFCL2fA0hsApqG0Wch85flkWRPyStdXT+kTXLSlJxwKc8pr
	eunObpUfHngl7Ay2d3oGstHVfoK5ywSew+BLMHZfI149EhPknDCLsJkq
X-Received: by 2002:a05:701a:cb97:20b0:151:2e62:fe6d with SMTP id a92af1059eb24-1c1508a4a80mr6317384c88.22.1797857729394;
        Mon, 21 Dec 2026 04:55:29 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::2000])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm28870792c88.11.2026.12.21.04.55.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:55:29 -0800 (PST)
From: Victor Nogueira <victor@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	sashiko-bot <sashiko-bot@kernel.org>
Subject: [PATCH net-next v5 2/6] net/sched: fq_codel: skip empty rounds in the deficit refill loop
Date: Mon, 21 Dec 2026 09:55:12 -0300
Message-ID: <QDISC-TIAE.v5.r0.20261218103652-2@mojatatu.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <QDISC-TIAE.v5.r0.20261218103652@mojatatu.com>
References: <QDISC-TIAE.v5.r0.20261218103652@mojatatu.com>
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

This is a followup of commit 8f735d64382d ("net/sched: bound qdisc_pkt_len
to prevent qdisc soft lockup") as reported by Sashiko.

The issue: __fq_codel_dequeue() refills the head flow one quantum per
iteration until it has credit. With a quantum of 256 and a size table
that inflates the packet length to 1 MiB, one dequeue over 8192 flows
spins under the qdisc lock with BH disabled for milliseconds.

The Fix: while no flow of the old list can be served, a round gives every
flow one quantum and leaves the list order unchanged, so the rounds still
owed can be computed from the current head and added to every flow in one
pass. fq_codel_skip_rounds() does that once this dequeue call has visited
a flow of old_flows without credit FQ_CODEL_SKIP_ROUNDS_THRESH times (the
scan runs on the 8th visit, after 7 one-quantum refills).

An empty flow gets the deficit it would have had when detached by the
one-quantum loop. It stays in the list and is detached on its normal
visit, which keeps the CoDel state reset done by codel_dequeue() exactly
where it was. A packet that arrives for such a flow before its visit is
queued as an old flow, so it loses the new-flow priority (and is not
counted in new_flow_count).

The scan stops at the first flow that can already be served. While a
one-quantum refill in this call leaves a non-empty flow with positive
deficit on old_flows, the scan cannot skip anything, so it is not tried
again until that flow leaves old_flows unserved. Visits are counted only
on old_flows, and the next scan is allowed only after as many visits as
flows the last scan looked at. A scan whose credit add is a single
quantum does nothing the normal refill loop would not do, so it returns
without the second pass.

Some context: all flows share the same quantum, so a scan needs a single
divide, plus one per empty flow that is about to be detached. With 8192
flows behind a size table, the last dequeue goes from 72.7 ms to 84 us and
the total time in __fq_codel_dequeue() during the drain goes from 75 ms
to 2.9 ms.

The bulk pass skips the gaps between deficit levels. If codel_dequeue()
drops the packet of the flow that just became servable, the flow is
detached and the loop continues; flows that are dropped one level at a
time still cost one pass per level, and this series does not bound that
case. No Fixes: tag: the one-quantum refill is the original design, not
a regression.

Conditions to recreate the bug:
- root: stab mtu 2048 tsize 0 overhead 1048576 tbf rate 100kbit \
    burst 2mb limit 1000000 (stab must be on the root)
- child: fq_codel flows 65536 quantum 256, target and interval 100s so
  the AQM never drops
- one packet in each of 8192 flows (SO_PRIORITY = 0x10:<i>, or a distinct
  destination per packet so the flow hash separates them), then raise the
  tbf rate to release them
- CAP_NET_ADMIN (unshare -Urn is enough)

Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260819143213.57401-1-jhs@mojatatu.com
Link: https://lore.kernel.org/netdev/179182028153.434549.4854377793269282267@kernel.org/
Link: https://lore.kernel.org/netdev/3ab59725-e34c-4243-bc72-d93f837bcad1@redhat.com/
Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v4 -> v5:
- stop scanning old_flows for the rest of the call once a refill leaves
  a non-empty flow with positive deficit; count visits only on old_flows
  and reword the 8th-visit threshold comment.
- return before the second pass when the credit add is one quantum.
- state the actual bound: an AQM-dropped flow can still cost one pass per
  deficit level; this series does not bound that case. No Fixes: tag.
- Sashiko v4 reviews: gemini
  https://sashiko.dev/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
  and nipa
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com

 net/sched/sch_fq_codel.c | 96 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 93 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_fq_codel.c b/net/sched/sch_fq_codel.c
index e0fcda26ff62..9ec57ca10f25 100644
--- a/net/sched/sch_fq_codel.c
+++ b/net/sched/sch_fq_codel.c
@@ -281,12 +281,87 @@ static void drop_func(struct sk_buff *skb, void *ctx)
 	qdisc_qstats_drop(sch);
 }
 
+/* Called from __fq_codel_dequeue() when the first flow of old_flows has
+ * no credit, and new_flows is empty.
+ *
+ * As long as no flow can be served, each round gives one quantum to every
+ * flow and leaves old_flows in the same order. When packets are much bigger
+ * than the quantum (for example inflated by a size table), thousands of such
+ * rounds can be needed. Add them all at once.
+ *
+ * An empty flow gets the credit it would have had when detached by the
+ * one-quantum loop. It stays in the list and is detached on its next visit,
+ * which keeps the CoDel state reset in codel_dequeue().
+ *
+ * Returns true if deficits were changed, and the number of flows looked at
+ * in *scanned.
+ */
+static bool fq_codel_skip_rounds(const struct fq_codel_sched_data *q,
+				 unsigned int *scanned)
+{
+	u32 add = U32_MAX, quantum = q->quantum;
+	struct fq_codel_flow *flow;
+	int max_deficit = INT_MIN;
+	bool changed = false;
+	unsigned int n = 0;
+
+	list_for_each_entry(flow, &q->old_flows, flowchain) {
+		n++;
+		if (!flow->head)
+			continue;
+		if (flow->deficit > 0)
+			goto out;
+		max_deficit = max(max_deficit, flow->deficit);
+	}
+
+	/* All flows have the same quantum: the non-empty flow with the
+	 * highest deficit is the first one to get credit.
+	 */
+	if (max_deficit != INT_MIN)
+		add = DIV_ROUND_UP(1U - (u32)max_deficit, quantum) * quantum;
+
+	/* One quantum is a single round; let the normal loop do it. */
+	if (add == quantum)
+		goto out;
+
+	list_for_each_entry(flow, &q->old_flows, flowchain) {
+		int deficit = flow->deficit;
+
+		if (!flow->head) {
+			if (deficit > 0)
+				continue;
+			/* Only flows to be detached need a divide. */
+			if (add > (u32)-deficit) {
+				WRITE_ONCE(flow->deficit, deficit +
+					   DIV_ROUND_UP(1U - (u32)deficit,
+							quantum) * quantum);
+				changed = true;
+				continue;
+			}
+		}
+		WRITE_ONCE(flow->deficit, deficit + add);
+		changed = true;
+	}
+out:
+	*scanned = n;
+	return changed;
+}
+
+/* Number of visits to a flow of old_flows with no credit before
+ * fq_codel_skip_rounds() is tried: the scan runs on the 8th visit, after 7
+ * one-quantum refills.
+ */
+#define FQ_CODEL_SKIP_ROUNDS_THRESH  8
+
 static struct sk_buff *__fq_codel_dequeue(struct Qdisc *sch)
 {
+	unsigned int next_scan = FQ_CODEL_SKIP_ROUNDS_THRESH;
 	struct fq_codel_sched_data *q = qdisc_priv(sch);
-	struct sk_buff *skb;
 	struct fq_codel_flow *flow;
+	unsigned int visits = 0;
 	struct list_head *head;
+	bool servable = false;
+	struct sk_buff *skb;
 
 begin:
 	head = &q->new_flows;
@@ -298,8 +373,20 @@ static struct sk_buff *__fq_codel_dequeue(struct Qdisc *sch)
 	flow = list_first_entry(head, struct fq_codel_flow, flowchain);
 
 	if (flow->deficit <= 0) {
+		if (unlikely(head == &q->old_flows && !servable &&
+			     ++visits >= next_scan)) {
+			unsigned int scanned;
+			bool skipped = fq_codel_skip_rounds(q, &scanned);
+
+			/* Bound scans by the visits since the last scan. */
+			next_scan = visits + scanned;
+			if (skipped)
+				goto begin;
+		}
 		WRITE_ONCE(flow->deficit, flow->deficit + q->quantum);
 		list_move_tail(&flow->flowchain, &q->old_flows);
+		if (flow->head && flow->deficit > 0)
+			servable = true;
 		goto begin;
 	}
 
@@ -309,10 +396,13 @@ static struct sk_buff *__fq_codel_dequeue(struct Qdisc *sch)
 
 	if (!skb) {
 		/* force a pass through old_flows to prevent starvation */
-		if ((head == &q->new_flows) && !list_empty(&q->old_flows))
+		if (head == &q->new_flows && !list_empty(&q->old_flows)) {
 			list_move_tail(&flow->flowchain, &q->old_flows);
-		else
+		} else {
+			/* This positive flow was detached unserved. */
 			list_del_init(&flow->flowchain);
+			servable = false;
+		}
 		goto begin;
 	}
 	qdisc_bstats_update(sch, skb);
-- 
2.43.0

