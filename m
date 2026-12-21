Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857734;
	b=LRVnaq5b+fS6c7PfM3l0Ufv385rahI1Fdrj8tOUTvyJqfzY0DmOEo/tcc6Cor5Ysf1bn
	 UjEexOGyZ8ZPYqzJp3B6lxxM9VUr6pjhkqFdmAE4+LPVJamYKeHHC1Ey1QMH9+MW9sCmK
	 UhOEpunLHklN6PLwlZ6mRck7n0iOuyk++vywhrQKrToD4gkvvX5CngXzA5c5hoIETpM7b
	 7e/CbsdUTVscrZuP7eD0CyLbqJ7tzmuKyKmrGrH9O2TZzOc6xD5AxQlwauEsKzxw49GSI
	 0FVmzv/3f6FCvN6nKkM1lFEkggtufAjYydnzoe8m2WMRgNjIc8AqpBPcg6RKqU3QknA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B5tftyp6XvkcWsYTYu0ZP99pO3Ag0IuXKiMeAMXNixU=;
	b=NmsGdv4QBfYQCJ4MUndnkAgPxlvPzOr77aRk9F0Vil43/Nb7NWf/4qq9U5QPQShRkgNM
	 5ZQRsfUNSEQ74vjJ8fp+d7Yib+84Q46eb8sesY4shMi58DJOKegftxXpjVJCHJ+VoeMbT
	 8+9L1FjMyOHGdvJAQ4CN0zO8PM5aWz0S8JKEKXf9x2uv9mfg2cv707mGlwWlxx13n7WSh
	 46SviuMQ4G7mzMV8P7RjqixGd7Hd2BMQo8uNyJT+VBJo3VfcotzHIO5DjQbcPLPWvVmfa
	 V//vgEpWzQp0qeRLNIc5rjGGyKr/Gg2Q5bJ17SUFn7Or1k7kqyjVw93HpUVPBOLHpIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=o+zePHR+;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BA4606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98BA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=o+zePHR+
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3924350c88.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 04:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797857733; x=1798462533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B5tftyp6XvkcWsYTYu0ZP99pO3Ag0IuXKiMeAMXNixU=;
        b=o+zePHR+1lJw6OuU1t6VqEEkGYjRIIcSGwlyC+ULusZhl/Cm8HsU0YGzvYN8j2sSaw
         97YQasK/G1uUNGdt3kPFkoEt9KrxlKvfpzWoz3GacinBwbhtaGirS46mHoBvP03br/AN
         N9dvXonDONxMdvdjNOtz+0h6s8E5Qf8kM+Iso=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857733; x=1798462533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B5tftyp6XvkcWsYTYu0ZP99pO3Ag0IuXKiMeAMXNixU=;
        b=yRMfo2wIt4kVkyle1vkEL7eG0nCIb4yP3iMTALucfTn0KvcX2W3G1EP3UH1EfOKoKY
         JU6I7LjZtinfg/ElRqhypxa64ENf6Wt794XbDnWJAaSNwny5gmSwLi0zJgUAFVzDJDCg
         yB7MmoAfkdupZDx4K9RxA6rT80VY9WElQC5JzG8ZHNXnIWXuna6Qb3PABCwirlSjSyUh
         XrXS/kW2oS2XsmHF5d7rBk0O6b9Sm0XhTFCOKPraQCSnmjnyw6PdDpbOWTd2bs9/BKVK
         XwESwKhDmRnI/+WD8flu13d4vq+KFKvkn5kqu8j7tb9R7SmHC1enA8fY+ofPcwfvsA5t
         gi1Q==
X-Gm-Message-State: AB4q+uGY7zwdsoWEHQiUAvo4ithim6FwV4D2A30YWjFJdqlP6fjdpx+8
	qb7TafZOcC5YJZKqVx/jZ5kQKW58oOeOU796HYTamow7yjmyi0L6nwciZsL3nHBybhu+Cfu5Jd7
	DmUw=
X-Gm-Gg: AZFdTZcWVNSZncS+OlJc9uJQOZxN/cIfmhTpZbT5J71IKD3NlkeaKN7TfVNFo6faxl5
	Fa5Ny9PqnGpQSLiQRE4Lypx/0h3xIM8Sc1zVdHQEDCetlp108yNisJwNUQsRi9RVITj23h2Xo3w
	kWcvHmmt0FDu/b4ImYK+ZQiX+I4LNlMK55T+kI7/ywMfGNCSjVMnfb2mYo4qrnlfGL0xA2A5P+s
	00GHuiB2eoALjSTRbLxPEYx6C01oexTrA6I4ijjjO83DYD9ysPZao7VSaJobhVPaZ9QW3J5FLdZ
	q2weTp8+vVKrhj3iiWrdHLoGTmtlIUt3aKoe23flAKglMsGuduo8iF6NItQDpO6TLgG3AZc1Uc3
	8erChj3RuULWAFtCGdENcpw3sIl6Gk99/SOdIiMgdiQMZAW8hFN2PJ0zwST0T4TZhhKSwHiysNd
	wVI6/YAxXl6t/rT4zPefBbfYuUlwKoqiqe5ivZBpWvXEe2H5kRibhgtDe7GZMilC/T0LYmreT7v
	hRAP4KdTmT114IceanonL5EXKODWPUpbzsEGMyzSbjpP5fSermv1MK9rd3IzTCbrjNPQufJViDq
	JRDAovAN0Fp6cavzzH7gWX7UsG1y1IWIASWD5Yjhhp9kvyFu+8O/ZInH
X-Received: by 2002:a05:7022:b198:10b0:1c4:8fe5:2f08 with SMTP id a92af1059eb24-1c48fe5307dmr3331359c88.7.1797857732582;
        Mon, 21 Dec 2026 04:55:32 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::2000])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm28870792c88.11.2026.12.21.04.55.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:55:32 -0800 (PST)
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
Subject: [PATCH net-next v5 3/6] net/sched: fq_pie: skip empty rounds in the deficit refill loop
Date: Mon, 21 Dec 2026 09:55:13 -0300
Message-ID: <QDISC-TIAE.v5.r0.20261218103652-3@mojatatu.com>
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

The issue: fq_pie_qdisc_dequeue() refills the head flow one quantum per
iteration until it has credit. With a quantum of 256 and a size table
that inflates the packet length to 1 MiB, one dequeue over 8192 flows
spins under the qdisc lock with BH disabled for milliseconds.

The Fix: while no flow of the old list can be served, a round gives every
flow one quantum and leaves the list order unchanged, so the rounds still
owed can be computed from the current head and added to every flow in one
pass. fq_pie_skip_rounds() does that once this dequeue call has visited a
flow of old_flows without credit FQ_PIE_SKIP_ROUNDS_THRESH times (the
scan runs on the 8th visit, after 7 one-quantum refills).

An empty flow gets the deficit it would have had when detached by the
one-quantum loop. It stays in the list and is detached on its normal
visit, so the drop path does not need to know about the bulk pass. A
packet that arrives for such a flow before its visit is queued as an old
flow, so it loses the new-flow priority (and is not counted in
new_flow_count).

The scan stops at the first flow that can already be served. Once a
refill in this call leaves a non-empty flow with positive deficit, the
scan cannot skip anything, so it is not tried again in that call. Visits
are counted only on old_flows, and the next scan is allowed only after as
many visits as flows the last scan looked at. A scan whose credit add is
a single quantum does nothing the normal refill loop would not do, so it
returns without the second pass. fq_pie serves the first non-empty flow
that becomes positive, so a dequeue call is O(N).

Some context: all flows share the same quantum, so a scan needs a single
divide, plus one per empty flow that is about to be detached. With 8192
flows behind a size table, the last dequeue goes from 74.2 ms to 49 us and
the total time in fq_pie_qdisc_dequeue() during the drain goes from 77 ms
to 3.0 ms. No Fixes: tag: the one-quantum refill is the original design,
not a regression.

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
v4 -> v5:
- stop scanning old_flows for the rest of the call once a refill leaves
  a non-empty flow with positive deficit; count visits only on old_flows
  and reword the 8th-visit threshold comment.
- return before the second pass when the credit add is one quantum.
- state the site bound: fq_pie serves the first non-empty eligible flow,
  so a dequeue call is O(N). No Fixes: tag.
- Sashiko v4 reviews: gemini
  https://sashiko.dev/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
  and nipa
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com

 net/sched/sch_fq_pie.c | 86 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
index a5e2a83efb67..64ec55371659 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -235,12 +235,86 @@ static inline struct sk_buff *dequeue_head(struct fq_pie_flow *flow)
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
+/* Number of visits to a flow of old_flows with no credit before
+ * fq_pie_skip_rounds() is tried: the scan runs on the 8th visit, after 7
+ * one-quantum refills.
+ */
+#define FQ_PIE_SKIP_ROUNDS_THRESH  8
+
 static struct sk_buff *fq_pie_qdisc_dequeue(struct Qdisc *sch)
 {
+	unsigned int next_scan = FQ_PIE_SKIP_ROUNDS_THRESH;
 	struct fq_pie_sched_data *q = qdisc_priv(sch);
 	struct sk_buff *skb = NULL;
 	struct fq_pie_flow *flow;
+	unsigned int visits = 0;
 	struct list_head *head;
+	bool servable = false;
 	u32 pkt_len;
 
 begin:
@@ -254,8 +328,20 @@ static struct sk_buff *fq_pie_qdisc_dequeue(struct Qdisc *sch)
 	flow = list_first_entry(head, struct fq_pie_flow, flowchain);
 	/* Flow has exhausted all its credits */
 	if (flow->deficit <= 0) {
+		if (unlikely(head == &q->old_flows && !servable &&
+			     ++visits >= next_scan)) {
+			unsigned int scanned;
+			bool skipped = fq_pie_skip_rounds(q, &scanned);
+
+			/* Bound scans by the visits since the last scan. */
+			next_scan = visits + scanned;
+			if (skipped)
+				goto begin;
+		}
 		flow->deficit += q->quantum;
 		list_move_tail(&flow->flowchain, &q->old_flows);
+		if (flow->head && flow->deficit > 0)
+			servable = true;
 		goto begin;
 	}
 
-- 
2.43.0

