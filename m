Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263974;
	b=ufUROwTilD18oc05g3efXrV8XkxF6MG2N26IcVjJTwOTD2L5/ClAH3BHfDbvIcs1SE0d
	 WtvDlaAztAXP6vHxOKz2K56S0cJDU+N4V8Dc4/jNPls9hi/XjV4qTdajexqkjnvY/Rpuk
	 BwkU6YjiwWv8SG52HGB7EdnZqpdlr3xHtRO2lDgnPHNnZIsIOY4Tw4/a43Ljgggf1W+/Y
	 HqpeWco8n3AMTd2VIi6twTuF/LEcT7NE19hMbAhhcMqDRXZMad8dA78Q6D0Uly/lPFgau
	 3xDU+OA4vTHeSnRdmc2AJbiT2vdpET55118qDMQB4518PTkBsGShpbUKWsHFuqBrlcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2jklLpgCVk5y522UVUutBMvOsND1lLtqQYdwzDzAgPk=;
	b=joLYhREQiQM6MfoDWS1QOGPPfonOlSAzDrBlHrMm4yMi0OE/oWdUdUmYiIvPnOZCzM0+
	 kmQWoySM1uFSuFRWr/8Vlkt2Is+lZQ+7mwh3JIdnYNjyjif2pCZmAVmCa01m3Fn0MK7u0
	 oWk1lci+QLFtqeMhxOiBuXkgsCpraIitpO3auBPRE3rfc07YYzhVQ6egjeT8dQjoPvAfL
	 VVN9W2mpl23i134uYoeFfYsu6VyLsvcfOzFeup8IZbHOgapcjmrxpHJn6qZ0ZRSMJf3/P
	 VEnF9YsH6P2GYPAU2DdIgYfEfOcGAv4NeaV9GS6YdOLbvdwTA61PKymC3soC5Pf26gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=RihcGXX1;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB8B606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=RihcGXX1
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so4648835c88.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797263973; x=1797868773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2jklLpgCVk5y522UVUutBMvOsND1lLtqQYdwzDzAgPk=;
        b=RihcGXX1hyYEcdOURS5y+l8IFZWDe/Ic1+Qc92shpLnTYxs/R1fbKiT2dIPkU8scg/
         UcYbqgpIKVif7qVCGB3a0r7Z9dKYNbavaEOvMnnAdcAA1MZ44XelGiByGyhpkUJgXDuJ
         Z2IOHxJJjLVlb5ln1yO3ViL9mIU2Z7pHe93cI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263973; x=1797868773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2jklLpgCVk5y522UVUutBMvOsND1lLtqQYdwzDzAgPk=;
        b=h/poDKkdBF7eg5sxi7LHD5aeVDHt2uECeydStuk5Ke+8Bx6/TOIGLTl88GTprn0lF5
         DI2r1rfMnuleSFYX5kGCYPhDpqZcbuLyreV5aU4N6c9J2LGtnz3XWNdkGqk4cm3sRA+q
         953zMo1q40zM5jWET8xDcJg/3q2QlTQ5+rQLX6H0b6Tr3hhDx0gIvc1nsR5E/uKTftv1
         PaARaLSeaM8ZmlTYRKTppq6dD8La/NvHQC0ad/prfJ1tOmwrYPY4QMjChhJ6bxq6A/kj
         8q8XfXwlCFh4NB8H2qAxsjJ5FF8dbQGevIuUUerIxvGnmktbZVgNDkog5dnhlVSJg3Tq
         akDg==
X-Gm-Message-State: APuU4Z8D667G+a8crfe+Phe/WiFIqRhayDShfopAhdKLFHrjes3hx8xp
	7ZnSPrzw2DBQCI5atfKJqL4Nq8cWljJ6zPoOXoCbFtBC/77rf3NNi64n3meAW8zBh+M7DNMCWe4
	O53LUSQ==
X-Gm-Gg: AZFdTZfqeGutXG9eDQzzjEXljiU1wtX6k0Vko293Km1N9TuVs5sbhN8h5lJSMzgT8rf
	YwWel7MYU9Ebomhrcxx05v2nGBPlmw7K3YKQCXGLIBcZVPljGlKvfKpiZo1SEH22wvx/tfoZ73d
	kqI9k+Y7hzDB6CzUNEytOrUX6xCDcjBpmu6nkiDrGkr009d6Kt+73S3+VimclL4uu019BMtfQoF
	UxKm/apOP/l1N7McCx2uXc4af0MU4Bm5cbKMOqZ4X+JTzjowEeMCkl5xcITXfQ57+NcEHZNhy3Q
	QA9e3Xqk+QUphojfxPrchEktKaB4pwSgaQViVBbFzmtiEqcQF6iY4f56HoeahA0fVH7he28QvAz
	SW4exw5nnft2SUzSopq7EKgCKD19VWHIpkw8USVLFAqNjv5uMGldAC+WdLuV6P+GCFj703ejRNY
	NT6webNpVdsCPfJCdHv3AYv7w9HDTPwx+zcnWIcgFwh7QFHXsRGy3a9QsJlvTrrsBZrk7umIvmq
	H2nBNnvYTjD5HldrJoXPuIdeppCWrH+8hKwkSb0CVfWbvLViZkxPhRgMJWJCXDvJP6lujdxGq2t
	YeoJaJwTD8RYb+5uH2k48NVAE8afUVc2CYz858dLIojniVnxUcpl/dZj
X-Received: by 2002:a05:701b:4249:20b0:1b5:49da:b969 with SMTP id a92af1059eb24-1b6252dc39cmr5329071c88.36.1797263972626;
        Mon, 14 Dec 2026 07:59:32 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm22276067c88.15.2026.12.14.07.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:59:32 -0800 (PST)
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
Subject: [PATCH net-next v4 3/6] net/sched: fq_pie: skip empty rounds in the deficit refill loop
Date: Mon, 14 Dec 2026 12:59:14 -0300
Message-ID: <QDISC-TIAE.v4.r0.20261214094809-3@mojatatu.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <QDISC-TIAE.v4.r0.20261214094809@mojatatu.com>
References: <QDISC-TIAE.v4.r0.20261214094809@mojatatu.com>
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

The issue: fq_pie_qdisc_dequeue() refills the head flow one quantum per
iteration until it has credit. With a quantum of 256 and a size table
that inflates the packet length to 1 MiB, one dequeue over 8192 flows
spins under the qdisc lock with BH disabled for milliseconds.

The Fix: while no flow of the old list can be served, a round gives every
flow one quantum and leaves the list order unchanged, so the rounds still
owed can be computed from the current head and added to every flow in one
pass. fq_pie_skip_rounds() does that once this dequeue call has refilled
the head flow FQ_PIE_SKIP_ROUNDS_THRESH times.

An empty flow gets the deficit it would have had when detached by the
one-quantum loop. It stays in the list and is detached on its normal
visit, so the drop path does not need to know about the bulk pass. A
packet that arrives for such a flow before its visit is queued as an old
flow, so it loses the new-flow priority (and is not counted in
new_flow_count).

The scan stops at the first flow that can already be served. To bound the
cost of the scans, the next one is allowed only after as many refills as
flows the last scan looked at.

Some context: all flows share the same quantum, so a scan needs a single
divide, plus one per empty flow that is about to be detached. With 8192
flows behind a size table, the last dequeue goes from 74.2 ms to 49 us and
the total time in fq_pie_qdisc_dequeue() during the drain goes from 77 ms
to 3.0 ms.

Conditions to recreate the bug:
- root: stab mtu 2048 tsize 0 overhead 1048576 tbf rate 100kbit \
    burst 2mb limit 1000000 (stab must be on the root)
- child: fq_pie flows 65536 quantum 256, target 100s so the AQM never
  drops
- one packet in each of 8192 flows (a distinct destination per packet so
  the flow hash separates them), then raise the tbf rate to release them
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
v3 -> v4:
- one patch per qdisc; this is the fq_pie part of the combined patch.
- the round tracking is gone: the rounds are derived from the current head
  and added to every flow in one pass, so the drop path does not know
  about the bulk pass.
- an empty flow keeps the deficit it would have had when detached and is
  unlinked on its normal visit.
- the scan is bounded by a dequeue-local refill counter instead of a
  repeat after every bulk refill.

 net/sched/sch_fq_pie.c | 78 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
index a5e2a83efb67..45b0d42d8bfc 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -235,11 +235,79 @@ static inline struct sk_buff *dequeue_head(struct fq_pie_flow *flow)
 	return skb;
 }
 
+/* Called from fq_pie_qdisc_dequeue() when the first flow of old_flows has
+ * no credit, and new_flows is empty.
+ *
+ * As long as no flow can be served, each round gives one quantum to every
+ * flow and leaves old_flows in the same order. When packets are much bigger
+ * than the quantum (for example inflated by a size table), thousands of such
+ * rounds can be needed. Add them all at once.
+ *
+ * An empty flow gets the credit it would have had when detached by the
+ * one-quantum loop. It stays in the list and is detached on its next visit.
+ *
+ * Returns true if deficits were changed, and the number of flows looked at
+ * in *scanned.
+ */
+static bool fq_pie_skip_rounds(const struct fq_pie_sched_data *q,
+			       unsigned int *scanned)
+{
+	u32 add = U32_MAX, quantum = q->quantum;
+	int max_deficit = INT_MIN;
+	struct fq_pie_flow *flow;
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
+	list_for_each_entry(flow, &q->old_flows, flowchain) {
+		int deficit = flow->deficit;
+
+		if (!flow->head) {
+			if (deficit > 0)
+				continue;
+			/* Only flows to be detached need a divide. */
+			if (add > (u32)-deficit) {
+				flow->deficit = deficit +
+					DIV_ROUND_UP(1U - (u32)deficit,
+						     quantum) * quantum;
+				changed = true;
+				continue;
+			}
+		}
+		flow->deficit = deficit + add;
+		changed = true;
+	}
+out:
+	*scanned = n;
+	return changed;
+}
+
+/* Number of one-quantum refills in fq_pie_qdisc_dequeue() before
+ * fq_pie_skip_rounds() is tried.
+ */
+#define FQ_PIE_SKIP_ROUNDS_THRESH  8
+
 static struct sk_buff *fq_pie_qdisc_dequeue(struct Qdisc *sch)
 {
+	unsigned int next_skip = FQ_PIE_SKIP_ROUNDS_THRESH;
 	struct fq_pie_sched_data *q = qdisc_priv(sch);
 	struct sk_buff *skb = NULL;
 	struct fq_pie_flow *flow;
+	unsigned int refills = 0;
 	struct list_head *head;
 	u32 pkt_len;
 
@@ -254,6 +322,16 @@ static struct sk_buff *fq_pie_qdisc_dequeue(struct Qdisc *sch)
 	flow = list_first_entry(head, struct fq_pie_flow, flowchain);
 	/* Flow has exhausted all its credits */
 	if (flow->deficit <= 0) {
+		if (unlikely(++refills >= next_skip) &&
+		    head == &q->old_flows) {
+			unsigned int scanned;
+			bool skipped = fq_pie_skip_rounds(q, &scanned);
+
+			/* Bound the cost of scans to the number of refills. */
+			next_skip = refills + scanned;
+			if (skipped)
+				goto begin;
+		}
 		flow->deficit += q->quantum;
 		list_move_tail(&flow->flowchain, &q->old_flows);
 		goto begin;
-- 
2.43.0

