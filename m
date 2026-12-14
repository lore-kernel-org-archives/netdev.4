Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263967;
	b=gasSipMAQJKwlH29uTW38ZAmCYrx1aV5mVUe5+SBJwYG5FOhTU52FBHnAKDp3rAie5RX
	 0pw65KlXNX7MDq1U7lxtZTVXd94myA+ydhCAfuvK6FTggSzO1JaHzTHNge1JEMcokTlV3
	 y8iuNDinfbo6wJOVuwJU2zaYODS53NcOtzM0SGDqiLHE67mHvwP3HsfmQqlL64H4pcJpN
	 27ZR3+dgrVOLnbXjVoRETvp0CmwPMW2im4+4BfebYVRPMRUsUSdzxrfux3h8/opabUSv0
	 oe3/E7yiEnAM8awT0rsoLOkvOjN562hC4GsHexFRrt+IEjgF/eNdHGQJWE2XzWXfbqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dgc1pZyNQslsCzxQNopjLG/A/lyzA0jteNvBBWEwcdY=;
	b=mwF8zTB9Os1wUF11wXlCpAvcd/n3EZZfCxI6IIOE/WhqUVAGMv0la4qXIRIGLvtcdC2P
	 bo5tA/1QWQmznd2S0sNkL4Bd9ZfJJCmBG+g/6KezQFsGk+vvbssWZQORCDH06WlLj6HDZ
	 Ed3FyFC1nHyM5qBnVn9fD4QnR+b4I3AeExl/4CkKrMh15yzluhf9WipGquxz36Gtrwa4T
	 sfW5NAd8H/QqOm5lOpnbsvELDPDrpvzVKQ4UR9IvXG1xFxGGIP9yblMpStyJ6N0122YUx
	 rHTLhvzz1YywbbjXdAWrLqn2dsDiBothNOgKL87C3uyXVmf2T7qe2u/ciGr7R+csbHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=xnF6L7an;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2E5606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A2E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=xnF6L7an
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso6605960eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797263966; x=1797868766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dgc1pZyNQslsCzxQNopjLG/A/lyzA0jteNvBBWEwcdY=;
        b=xnF6L7an3Mbi6meLQNe+jhZ1ohvtGajeQVcLjz/v6QdrfXRhF32DULKtgDTEgNITKB
         cMRSidENW/QG7/8IWIkVCcpXnyEvB90UTw+fG2ii3BeH+jU2lqyES77TdDjCw9V+6X6o
         ISM4pgb8U9JgXE4iw11kLZcNWek9B9pBhxdV8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263966; x=1797868766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dgc1pZyNQslsCzxQNopjLG/A/lyzA0jteNvBBWEwcdY=;
        b=durbTKE51Xy5CJIe6tdY70/cRdZg99LqrWKE26Uw20yXZ3S+Cenk0yjQffbZMp3eBw
         TwwjGcLIj5be3djWU7q5Tf3A/e21Ux1uN832ErrvxE6ZdXGWk2L0/EGy6pVYWEGijCOY
         /fJLK6S/0MQFE5F4LIGP4/+zSST+4B+hM6O4449TulZ50+DeJtcrlXfOZm/E8WdvcaS/
         cgfRDJTdADX3GEEXw8C4m9cvHraNLZU14fT650Oy4VhD1NkFaxVCz+jQxdGdjlMUJfoT
         ocv/MEmhBTF/Kk9qUQNwQqsDqTYDdNLrdovW7ZJSyr7WrTbEiO78mfK1rPgtj6TdLVW8
         LCRA==
X-Gm-Message-State: AB4q+uHzunYcZgNKbJtc1HnTEQonkvvldFlN/VdhwDAVKnxNH+ChJODP
	MMde0N4Z8IkV8xoyAyUBBEYesIZyr7S7RIjTG4ZKYGO/dINdra2ngsDB4nkDKUd2uH4HPvDFTl8
	ud3Uv3Q==
X-Gm-Gg: AZFdTZe+1tg/ld+lPQeFDS+6vT6A/rXfxjmYX3h9xno7G+XgJswkPqhBAyZfGIaLr62
	wcdHmgxL6lVSInSZFg7pPeR8MQD84FH/B5U3i+7r0F62/BJd+yOeDUU6xPvnfB1d+pv8sT4BsAi
	P4tqL9zGOiNmerUnTN/MX1S26t7rAxQXVk/XlBeRb9KTKROj4jWSq2yJKy4cRNgmmDJnzqCjjIr
	TYWZ/Yjxr/mtqnciBSG8nGvmt+nVK8wMm7eL4J1y+qdD9ZrCPirZnDH3RjnB0eIBlXsZXIy9mm9
	ukGdEuFEi65yg1SQ6ojomipac04gCOtomr+s8y65lBW4FKPt3P+EUT6QdySd47bnePoURjCZ5f/
	P5iv3KaFVRiYKfkpL3TUDHz6frrLLQ+ENAd471hwj/h9GjEV91ffbFS1N8Rw0BRyTUBrnzDXToa
	7AOw7PYmSW3+emurneJADFQUfTvUvHZX/r/uq1oqUV395Ev7ob0HUN171k6JeOpJTsZ1rSSCPAi
	yyDGeC0fhhr9xEgmQ5E40s2vwy03FOjqFNo/9em1fDCzfQadZHC11I4oU6Sd0S2LZmi8vYibjHK
	7M0OukUIjyk0dYObfZ9Nro/4HV80WqP8um1dy+TFryHQIa6lK5CCkIOd
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389f6452f4dmr8729868eec.30.1797263966403;
        Mon, 14 Dec 2026 07:59:26 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm22276067c88.15.2026.12.14.07.59.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:59:25 -0800 (PST)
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
Subject: [PATCH net-next v4 1/6] net/sched: fq: skip empty rounds in the deficit refill loop
Date: Mon, 14 Dec 2026 12:59:12 -0300
Message-ID: <QDISC-TIAE.v4.r0.20261214094809-1@mojatatu.com>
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

The issue: fq_dequeue() refills the head flow one quantum per iteration
until it has credit. With a quantum of 256 and a size table that inflates
the packet length to QDISC_PKT_LEN_MAX (1 MiB), one dequeue over 8192
flows spins under the qdisc lock with BH disabled for milliseconds.

The Fix: while no flow of the old list can be served, a round gives every
flow one quantum and leaves the list order unchanged, so the rounds still
owed can be computed from the current head and added to every flow in one
pass. fq_skip_rounds() does that once this dequeue call has refilled the
head flow FQ_SKIP_ROUNDS_THRESH times.

An empty flow gets the credit it would have had when detached by the
one-quantum loop. It stays in the list and is detached on its normal
visit, so the throttle, drop and detach paths do not need to know about
the bulk pass. A packet that arrives for such a flow before its visit is
queued as an old flow: it is not moved to new_flows and does not get
the flow_refill_delay credit top-up.

The scan stops at the first flow that can already be served, and at the
first flow that is not in the current band (fq_flow_add_tail() would move
it). To bound the cost of the scans, the next one is allowed only after as
many refills as flows the last scan looked at.

Some context: all flows share the same quantum, so a scan needs a single
divide, plus one per empty flow that is about to be detached. With 8192
flows behind a size table, the longest fq_dequeue() goes from 11.2 ms to
45 us and the total time in fq_dequeue() during the drain goes from
165 ms to 4.0 ms.

Conditions to recreate the bug:
- root: stab mtu 2048 tsize 0 overhead 1048576 tbf rate 100kbit \
    burst 2mb limit 1000000 (stab must be on the root)
- child: fq quantum 256 orphan_mask 65535
- one packet in each of 8192 flows (a distinct destination or port per
  packet so the flow hash separates them; orphan_mask lifts the default
  1024-flow orphan cap), then raise the tbf rate to release them
- fq also hits the loop when a band holds only empty flows while packets
  wait in another band or in throttled flows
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
- one patch per qdisc; this is the fq part of the combined patch.
- the round tracking is gone: the rounds are derived from the current head
  and added to every flow in one pass, so the throttle, drop and detach
  paths do not know about the bulk pass.
- an empty flow keeps the credit it would have had when detached and is
  unlinked on its normal visit.
- the scan is bounded by a dequeue-local refill counter instead of a
  repeat after every bulk refill.

 net/sched/sch_fq.c | 82 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)

diff --git a/net/sched/sch_fq.c b/net/sched/sch_fq.c
index a282812c192e..27a2962e79df 100644
--- a/net/sched/sch_fq.c
+++ b/net/sched/sch_fq.c
@@ -732,12 +732,84 @@ static struct fq_flow_head *fq_pband_head_select(struct fq_perband_flows *pband)
 	return pband->old_flows.first ? &pband->old_flows : NULL;
 }
 
+/* Called from fq_dequeue() when the first flow of pband->old_flows has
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
+ * Returns true if credits were changed, and the number of flows looked at
+ * in *scanned.
+ */
+static bool fq_skip_rounds(const struct fq_sched_data *q,
+			   const struct fq_perband_flows *pband,
+			   unsigned int *scanned)
+{
+	u32 add = U32_MAX, quantum = q->quantum;
+	int max_credit = INT_MIN;
+	bool changed = false;
+	unsigned int n = 0;
+	struct fq_flow *f;
+
+	for (f = pband->old_flows.first; f; f = f->next) {
+		n++;
+		/* fq_flow_add_tail() would move f to another band. */
+		if (f->band != q->band_nr)
+			goto out;
+		if (!f->qlen)
+			continue;
+		if (f->credit > 0)
+			goto out;
+		max_credit = max(max_credit, f->credit);
+	}
+
+	/* All flows have the same quantum: the non-empty flow with the
+	 * highest credit is the first one to get credit.
+	 */
+	if (max_credit != INT_MIN)
+		add = DIV_ROUND_UP(1U - (u32)max_credit, quantum) * quantum;
+
+	for (f = pband->old_flows.first; f; f = f->next) {
+		int credit = f->credit;
+
+		if (!f->qlen) {
+			if (credit > 0)
+				continue;
+			/* Only flows to be detached need a divide. */
+			if (add > (u32)-credit) {
+				credit += DIV_ROUND_UP(1U - (u32)credit,
+						       quantum) * quantum;
+				f->credit = credit;
+				changed = true;
+				continue;
+			}
+		}
+		f->credit = credit + add;
+		changed = true;
+	}
+out:
+	*scanned = n;
+	return changed;
+}
+
+/* Number of one-quantum refills in fq_dequeue() before fq_skip_rounds()
+ * is tried.
+ */
+#define FQ_SKIP_ROUNDS_THRESH  8
+
 static struct sk_buff *fq_dequeue(struct Qdisc *sch)
 {
 	struct fq_sched_data *q = qdisc_priv(sch);
 	u64 offload_horizon = fq_offload_horizon(sch, q);
+	unsigned int next_skip = FQ_SKIP_ROUNDS_THRESH;
 	struct fq_perband_flows *pband;
 	struct fq_flow_head *head;
+	unsigned int refills = 0;
 	u64 time_next_packet = 0;
 	struct sk_buff *skb;
 	struct fq_flow *f;
@@ -782,6 +854,16 @@ static struct sk_buff *fq_dequeue(struct Qdisc *sch)
 	f = head->first;
 	retry = 0;
 	if (f->credit <= 0) {
+		if (unlikely(++refills >= next_skip) &&
+		    head == &pband->old_flows) {
+			unsigned int scanned;
+			bool skipped = fq_skip_rounds(q, pband, &scanned);
+
+			/* Bound the cost of scans to the number of refills. */
+			next_skip = refills + scanned;
+			if (skipped)
+				goto begin;
+		}
 		f->credit += q->quantum;
 		head->first = f->next;
 		fq_flow_add_tail(q, f, OLD_FLOW);
-- 
2.43.0

