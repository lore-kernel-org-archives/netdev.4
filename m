Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263980;
	b=OGSAt3qY0lR5PrlpCBV1xjt64XEyBhApQKvjEIxwudA4MnVKaEZZEbl6/b56GdwrQIYw
	 5XwdAMwDRxgAYwhmUYs5iwDFYyCFQPrt3v0G2I/DWtPCqMPCo+y4FtebLufPOsbtdDoxO
	 BpVF5YO5SGpBY6dfqOcVN7n+IUun8R9IJfUAI5iWwvAi5JLRCwzMYvV3YIXCRSRNFtL2M
	 NhFx60g1+yWtFhNc4wr7YqsXPrZ5RNcIecqnTfU0cTsFHXzHcRe8Abpd/dhIN2LEHKeN8
	 olPz/rFMAdw0xaPnAiqmnWIPT4I5/0Ocn2ND0+coVdOPx/Dal9Vaaj2e9X9RQtMq7qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H4CWlyOBH5xk/G4XhinCJpEcMpAcXnN3KdFgHAQjnOM=;
	b=MsW257tEVFhJIk/cuToHQlWFR5td54TOegSNFVRoT8azexWSbRxC6tsljY86Xvns+rbs
	 hBsOUUlBcEhZRizARwbWm0Soh/emUPVAEc/zDkTga2fgH18oO9VM0zfJsFn4oENILGeuG
	 XgiWP1NF6QNdHWya7TrohDxKdS8P+1+RjTzmASKxsysqxae6SBDYjW0YDQ9Ih+tpYAg99
	 cjNYjp/KfUM//J7kFMM/1IYvl+FF1dBEuMa6DcGipENljqnfvuJ8+aFroHp1ZcWxZdxya
	 l5Nvc2uLw61z+JPobA5BrwD9xzsEAiMVvLZLz98SLOzQLGIJfSPTFQ3D1omFohNQr4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=rcucMgLQ;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A49F5606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A49F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=rcucMgLQ
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385c497bf94so8579467eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797263979; x=1797868779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4CWlyOBH5xk/G4XhinCJpEcMpAcXnN3KdFgHAQjnOM=;
        b=rcucMgLQzFA5gjw4oXbjNAlnbNXOMxDYbF6Cl+V7cgpqYZFZ3LJya2D9WWmy96V1Ip
         nRAqVVw+oorR8xJY2TaE80W1OLqCedarCOl5jM9mWdceyYhE3ArI0+uUb1CsOWVqlOb9
         2Jk+c/LJuEdq/67XsAw1ggf2YleXGMIshHS80=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263979; x=1797868779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4CWlyOBH5xk/G4XhinCJpEcMpAcXnN3KdFgHAQjnOM=;
        b=Q7mKHW85gYxZm+4JyzwHHyaZTATY8sxapZVxQNeR25LxqlWXb0GoG/wnujfRmmNiPJ
         jxVhAzekweGReA9iC8McdUPGDoK3CHlrG0JVMju5AUlsqy/a/dXyi3HROEB009h8CtG3
         uN/OyuL+x5yG2BQBi2s7Nfhf0fS0DS/sSqaE2M54uJ+PlKOfwLuogsMrx/2shvdaDVfT
         tlpodsFmnODKPCCw17KOO3F2ZuGguZbHMCMBWC4n+QV2COgl5FN8Luys4LzcjL1ZirPX
         3XjDJVXaN/nmSiwfuJzdRw1JH/2fb+kPIhXcxOKbeWH30oJ/Vkng/Qs0NTg/rumd5U/Y
         U/hA==
X-Gm-Message-State: AB4q+uFNAUN7ih9wgs1tvpdwX93rCAFFrUZ/fZomkgHstyZXc4TUMLCY
	SbOCJ4HKJ29VVE1EhY8VbQUmTsY7JPCOlpBXVvM6m09HcpI1ZRXqcZaxt4loPPWWAXL55fhw2Qg
	YMt4nJA==
X-Gm-Gg: AZFdTZddr4INmdtF3ryMsFkDPjMVeB5Wrv0R+3dtNlx6rWxadGuY5D3MlyF5TTMzpzc
	+zyWxCthr2S3diX2tvHhH6ejwBu2ih7Pn8TyiecxsDYKZ0uNUdkO22iPg5DIh8dsBqUFnoaS56f
	s+0FwkJF4WsBjjP0q6JCHsjBzgcwuccbrG4R2nvg+W3blkawIJBsnIxBywjvJNDnKTnHhAblT05
	y70ArSPmp8lwswpZwidBKr/WnHUjgbudCIn/MC69xmPojJ4HLk/GlAXwPoY9DuR7qMDahI0QiLi
	/Fyxf7dkqjNYPUdI7DT62ZXEvN1oW3ppx8zDuRogeGRFlP/9AwjIXBhvAsMETFPSwOrPNvk3TGn
	+0BuiRt3H/dUHk4T4U173Y6Zl+3Xj4H1Vl8PKE+tvahd2p0uSmxMiuGhbaxJFdsuaLJu2qv1usd
	HjCcV6hj+Xe8RWMzfzVcX17BZMSE/of2ZcA5xZN+rKl1DpwiKWQllc7NTCYj1TszrLN4WoB16Wb
	SzilmSZI+CLdoVdV2pF/MQ7st8lV/S2SZmKNVR3sHRqNZExnr7qwmAQyYiOSmb6zJY+U/L/tH0G
	k9EzUQYxslMr58AT8UttR0NREoXFRG0UGL147FXp8Y4nwoL9XsWpsQ4s
X-Received: by 2002:a05:7300:818c:b0:389:ef33:6483 with SMTP id 5a478bee46e88-389f63a851dmr8657423eec.26.1797263978524;
        Mon, 14 Dec 2026 07:59:38 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm22276067c88.15.2026.12.14.07.59.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:59:38 -0800 (PST)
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
Subject: [PATCH net-next v4 5/6] net/sched: sfq: skip empty rounds in the deficit refill loop
Date: Mon, 14 Dec 2026 12:59:16 -0300
Message-ID: <QDISC-TIAE.v4.r0.20261214094809-5@mojatatu.com>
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

The issue: sfq_dequeue() refills the head slot one quantum per iteration
until its allot is positive. A size table that inflates the packet length
to QDISC_PKT_LEN_MAX (1 MiB) with a quantum of 256 makes every packet
after the first in a slot pay ~4096 refills, so one dequeue over N slots
can spin N * 4096 times under the qdisc lock with BH disabled.

The Fix: while no slot of the round can be served, a round gives every
slot one quantum and leaves the round robin order unchanged, so the
rounds still owed can be computed from the current head and added to
every slot in one pass. sfq_skip_rounds() does that once this dequeue
call has refilled the head slot SFQ_SKIP_ROUNDS_THRESH times.

A slot is unlinked from the ring as soon as its last packet is dequeued,
so every slot in the ring has a packet and no empty case needs handling.
The scan stops at the first slot that can already be served.

Some context: all slots share the same quantum, so a scan needs a single
divide. Nothing can change a slot's allot while the dequeue runs, so the
scan is not repeated after a bulk refill.

Conditions to recreate the bug:
- root: stab mtu 2048 tsize 0 overhead 1048576 tbf rate 100kbit \
    burst 2mb limit 1000000
- child: sfq quantum 256 flows 65408 divisor 65536 limit 65535 depth 127
- put two inflated packets in each slot of the round, then raise the tbf
  rate to release them; the first packet of a slot is served from its
  initial allot, only the second pays the ~4096 refills
- CAP_NET_ADMIN (unshare -Urn is enough)

Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260819143213.57401-1-jhs@mojatatu.com
Link: https://lore.kernel.org/netdev/3ab59725-e34c-4243-bc72-d93f837bcad1@redhat.com/
Link: https://lore.kernel.org/netdev/CA+NMeC_kwd5yihR3SSqb+Z8wX+NuobntbvpKtAyOwjZ1Xa4mVg@mail.gmail.com/
Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v3 -> v4:
- one patch per qdisc; this is the sfq part of the combined patch, with
  the fix reworked to the current-head shape.
- the scan is bounded by a dequeue-local refill counter. A slot's allot
  cannot change while the dequeue runs, so the scan is not repeated after
  a bulk refill.

 net/sched/sch_sfq.c | 68 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 67 insertions(+), 1 deletion(-)

diff --git a/net/sched/sch_sfq.c b/net/sched/sch_sfq.c
index 8bbcfc9e85d9..2514930e4362 100644
--- a/net/sched/sch_sfq.c
+++ b/net/sched/sch_sfq.c
@@ -475,13 +475,70 @@ sfq_enqueue(struct sk_buff *skb, struct Qdisc *sch, struct sk_buff **to_free)
 	return NET_XMIT_SUCCESS;
 }
 
+/* Called from sfq_dequeue() when the first slot of the round has no allot.
+ *
+ * As long as no slot can be served, each round gives one quantum to every
+ * slot and leaves the round robin order unchanged. When packets are much
+ * bigger than the quantum (for example inflated by a size table), thousands
+ * of such rounds can be needed. Add them all at once.
+ *
+ * A slot is unlinked from the ring as soon as its last packet is dequeued,
+ * so every slot in the ring has a packet.
+ *
+ * Returns true if the allots changed, and the number of slots looked at in
+ * *scanned.
+ */
+static bool sfq_skip_rounds(struct sfq_sched_data *q, unsigned int *scanned)
+{
+	sfq_index a = q->tail->next;
+	int max_allot = INT_MIN;
+	bool changed = false;
+	unsigned int n = 0;
+	u32 add;
+
+	do {
+		struct sfq_slot *slot = &q->slots[a];
+
+		n++;
+		/* A slot that can already be served means no round is owed. */
+		if (slot->allot > 0)
+			goto out;
+		max_allot = max(max_allot, slot->allot);
+		a = slot->next;
+	} while (a != q->tail->next);
+
+	/* All slots have the same quantum: the slot with the highest allot
+	 * is the first one to get credit.
+	 */
+	add = DIV_ROUND_UP(1U - (u32)max_allot, q->quantum) * q->quantum;
+
+	a = q->tail->next;
+	do {
+		struct sfq_slot *slot = &q->slots[a];
+
+		WRITE_ONCE(slot->allot, slot->allot + add);
+		a = slot->next;
+	} while (a != q->tail->next);
+	changed = true;
+out:
+	*scanned = n;
+	return changed;
+}
+
+/* Number of one-quantum refills in sfq_dequeue() before sfq_skip_rounds()
+ * is tried.
+ */
+#define SFQ_SKIP_ROUNDS_THRESH  8
+
 static struct sk_buff *
 sfq_dequeue(struct Qdisc *sch)
 {
+	unsigned int next_skip = SFQ_SKIP_ROUNDS_THRESH;
 	struct sfq_sched_data *q = qdisc_priv(sch);
+	unsigned int refills = 0;
+	struct sfq_slot *slot;
 	struct sk_buff *skb;
 	sfq_index a, next_a;
-	struct sfq_slot *slot;
 
 	/* No active slots */
 	if (q->tail == NULL)
@@ -491,6 +548,15 @@ sfq_dequeue(struct Qdisc *sch)
 	a = q->tail->next;
 	slot = &q->slots[a];
 	if (slot->allot <= 0) {
+		if (unlikely(++refills >= next_skip)) {
+			unsigned int scanned;
+			bool skipped = sfq_skip_rounds(q, &scanned);
+
+			/* Bound the cost of scans to the number of refills. */
+			next_skip = refills + scanned;
+			if (skipped)
+				goto next_slot;
+		}
 		q->tail = slot;
 		WRITE_ONCE(slot->allot, slot->allot + q->quantum);
 		goto next_slot;
-- 
2.43.0

