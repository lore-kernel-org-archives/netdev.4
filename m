Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263970;
	b=knG5oAA2acgJgghd0ohRmG86JkeLD0zOMlkbbDgnrR/WnjezLDxUGYiSwZgZg6xApVO6
	 EEf3F/mdTGmUoW+yChd0PByEgZF8khGybpCQ7KRSjDf3v1+Wt4HLboemcEvifnHQpWfDd
	 5JZaC+Yd/RPb7RuWQRlOmZvNEyhOMj5uW5EY0hfk+FsnTD6Pnr/1MDvA4iz2/JG3zumzP
	 V/+r2tOmJiJSvZI7KmY/pmCCUMzgyseAuKXodwbWUb8iRa2dmnvI3HbUsrY9U7tfvrO7T
	 J/ROlgGR3fGEDeodN5IKfxD84LyBUOr5iUbPyfxoOU8jWQWAW9TegpxzOlBWZ4/a3lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eXAkiRG7y32NxJJolrANVF6BntL2WY3nQjaK5AU4xaM=;
	b=yOGqSVUeomQd0vNX2iIpNx1hdiZ3Oq+b5OAyqfT/O8VVTuju/7KA3d7+3PPjGDX18fnP
	 wNW+xTlZHEwuqkx8rIawVHSz/ekeHMbY5kcMzKBpOb3WBEkj5BiMiFLcSytxK3qRp2XIB
	 LEbOcUwWnW4WkZIKVRen4fPtyHsU6BcQZkAeHALXljuyKsAePtkjsVTQSSdtS9mPJrgxG
	 3MMMWtMXG2REKIB8B3xkI6geKaKY1Dgpkk/tsEPG3YuIOK7vAXX/qhy5I2MKrh9M76zFA
	 +04g3gPrXS8UM4hHjobKZ+UvgjMg5TeNlvPdV8OunFb6U1vyQeNOJZOSFt0grhjzZZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=kn5ZuCmt;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E63606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=kn5ZuCmt
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so4648748c88.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797263970; x=1797868770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXAkiRG7y32NxJJolrANVF6BntL2WY3nQjaK5AU4xaM=;
        b=kn5ZuCmt31MDHgcqbFy6XST92ykNESo+g2SVGc/Z2hlVpiJ7+V9dqIUAMKdKQ6KnUf
         bRp/BhiZiXWIGRDPTdwIGqOWTkKlrPag88gIeEnR9HXYxZJqnAwg8JEk0C73hxV955LY
         xz2vm88EtfGpwVJwVQU240EEprkoDlZFHA22A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263970; x=1797868770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXAkiRG7y32NxJJolrANVF6BntL2WY3nQjaK5AU4xaM=;
        b=tMFzK9uT4S9wxrww2P7I+tP48/9gRVLyyLacncaLWEyyjZacyu8Qlqag2KQfWWeH2u
         RhzMj08tvW7ZbivR6uHVIwjPZjAfxMDdTr9jM8wJnhL02Lz7sV9voaypzXzzw1YS2Pf9
         CgFuY3Adj/dkVDL8n20Lz8GcLnSE1i5h7+0qDFjZz2wNzM2c6kId8Rq2E+8O8rLeu+e1
         vPgKtUy0zMK4l+Xw09zaXgW1Po4gVap0qzRFC0gEXc7//nA8+U1pkg0f4MY6pA9LWg8F
         +MlvQzmzCJvgmCW9Abwk7krPFZ/MkoQXXX2C3HsTj8G+Ot54AMabObRamDWLscAhuHgQ
         ZpWA==
X-Gm-Message-State: APuU4Z9OS/gmZpFn/dfn4r9l7WNNWrTCTKOuTplvlPhwZIqTsEV+z0fq
	YxwgMlsKQJ/9Dnd5AjSdPRarFxzCs/IFNizfhFQ82UpUrA53tqjsbl+l71iWBi5yhy8melKJNb0
	ZgzCRaQ==
X-Gm-Gg: AZFdTZd4CR/PfYxI8B5GATnGNEeTiob6O4PPGbdMZNM48508vD4YFvaqnjp4YVBpR0N
	rnB9SSz0n+Bn5fb0rzDoFuLqu2S51LNbWEmLv8dZszYQptWZ2fqcY2PHgOlzhs2TenhXBBMIMjP
	3DFXLmJmhMcL/v/OMfMEcsik+vBhRCWEJMGISCG6b/UVV4/myYrifZxOpi20ye0AIK6n/jNTFyw
	Qolyw70QBUB3gBCe3vLFtxcoZe/hfbk/mkYC0T93dInrG7QqgNPk0mDNYrQeKDAf2i/OiOE9sra
	dLZ11t7CESFMAYdcPK/9eUExyZv60uD3TMJDeDhCKnlol/45gMI9PYH1aWNfZ5HQ4BV5Nf3B53Q
	z0TjBQWLCIyW0wfEjyI64owaL5JIgv6bdZCmuQNO3EeqkxVxpX1dNQYLApWAybP+UHnVA9IiOyh
	G0r9YLTKv5JlRQA9uOERJRbvz02fmTY6+Q58sjFrl/8+b0Jrp0Ny2kF41ap9ebUslWREGVg4LUp
	TupT4El9LstvVakX4gJWx5CD0f9WFE3WNlmhce2nXpDC64G1TPVQOphVQsd/a7DF8dFWSWcC2dP
	Sl/nQhqcL3NUoH30dPT7CHRTBJKJxg9MLjcrXQXYqLydEQZ0C/B49SXY
X-Received: by 2002:a05:701a:cc53:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1b62529ec1cmr4648167c88.17.1797263969493;
        Mon, 14 Dec 2026 07:59:29 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm22276067c88.15.2026.12.14.07.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:59:29 -0800 (PST)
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
Subject: [PATCH net-next v4 2/6] net/sched: fq_codel: skip empty rounds in the deficit refill loop
Date: Mon, 14 Dec 2026 12:59:13 -0300
Message-ID: <QDISC-TIAE.v4.r0.20261214094809-2@mojatatu.com>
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

The issue: __fq_codel_dequeue() refills the head flow one quantum per
iteration until it has credit. With a quantum of 256 and a size table
that inflates the packet length to 1 MiB, one dequeue over 8192 flows
spins under the qdisc lock with BH disabled for milliseconds.

The Fix: while no flow of the old list can be served, a round gives every
flow one quantum and leaves the list order unchanged, so the rounds still
owed can be computed from the current head and added to every flow in one
pass. fq_codel_skip_rounds() does that once this dequeue call has
refilled the head flow FQ_CODEL_SKIP_ROUNDS_THRESH times.

An empty flow gets the deficit it would have had when detached by the
one-quantum loop. It stays in the list and is detached on its normal
visit, which keeps the CoDel state reset done by codel_dequeue() exactly
where it was. A packet that arrives for such a flow before its visit is
queued as an old flow, so it loses the new-flow priority (and is not
counted in new_flow_count).

The scan stops at the first flow that can already be served. To bound the
cost of the scans, the next one is allowed only after as many refills as
flows the last scan looked at.

Some context: all flows share the same quantum, so a scan needs a single
divide, plus one per empty flow that is about to be detached. With 8192
flows behind a size table, the last dequeue goes from 72.7 ms to 84 us and
the total time in __fq_codel_dequeue() during the drain goes from 75 ms
to 2.9 ms.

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
v3 -> v4:
- one patch per qdisc; this is the fq_codel part of the combined patch.
- the round tracking is gone: the rounds are derived from the current head
  and added to every flow in one pass, so the throttle, drop and detach
  paths do not know about the bulk pass.
- an empty flow keeps the deficit it would have had when detached and is
  unlinked on its normal visit, which keeps the reset of the CoDel vars
  done by codel_dequeue() where it was.
- the scan is bounded by a dequeue-local refill counter instead of a
  repeat after every bulk refill.

 net/sched/sch_fq_codel.c | 81 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 80 insertions(+), 1 deletion(-)

diff --git a/net/sched/sch_fq_codel.c b/net/sched/sch_fq_codel.c
index e0fcda26ff62..81b27008febb 100644
--- a/net/sched/sch_fq_codel.c
+++ b/net/sched/sch_fq_codel.c
@@ -281,12 +281,81 @@ static void drop_func(struct sk_buff *skb, void *ctx)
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
+/* Number of one-quantum refills in __fq_codel_dequeue() before
+ * fq_codel_skip_rounds() is tried.
+ */
+#define FQ_CODEL_SKIP_ROUNDS_THRESH  8
+
 static struct sk_buff *__fq_codel_dequeue(struct Qdisc *sch)
 {
+	unsigned int next_skip = FQ_CODEL_SKIP_ROUNDS_THRESH;
 	struct fq_codel_sched_data *q = qdisc_priv(sch);
-	struct sk_buff *skb;
 	struct fq_codel_flow *flow;
+	unsigned int refills = 0;
 	struct list_head *head;
+	struct sk_buff *skb;
 
 begin:
 	head = &q->new_flows;
@@ -298,6 +367,16 @@ static struct sk_buff *__fq_codel_dequeue(struct Qdisc *sch)
 	flow = list_first_entry(head, struct fq_codel_flow, flowchain);
 
 	if (flow->deficit <= 0) {
+		if (unlikely(++refills >= next_skip) &&
+		    head == &q->old_flows) {
+			unsigned int scanned;
+			bool skipped = fq_codel_skip_rounds(q, &scanned);
+
+			/* Bound the cost of scans to the number of refills. */
+			next_skip = refills + scanned;
+			if (skipped)
+				goto begin;
+		}
 		WRITE_ONCE(flow->deficit, flow->deficit + q->quantum);
 		list_move_tail(&flow->flowchain, &q->old_flows);
 		goto begin;
-- 
2.43.0

