Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857741;
	b=mHX/PnH4fqTU9NRFtbstZmbzW5hIHmRNwHqFMVgP9lZOssVFbYO1yXSXrgw9D8kk0z2d
	 Vo/+vADkr5CbPQGQFT7igihaucNbHT8x3EWcVkKddqLxZT0vPHrA9ZboR1Ra6Y5D2Gq70
	 81bPUXAk9EQTPTPWYLmXTK8wlZFPG3qtEoeboPseW6/kkb7BgYs7BA7DDit2KbbH+raKK
	 GW21eDV71esvPZ8sGA77lYlcpjjYX5a5xaR/fmnvqgcD2QpofDJ2IoDxuWkFPChGu6Ue/
	 Hr71ESPXFSaiyqkWWn0au9EzwO4LtsLMYZDcjzG/Xc6kQNeRcur3o0i+5RNLOK7tcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iBWbHLy+exryWHmG/6i4luG73rId+iscbM5nN5Z7/24=;
	b=5twqUZ6Md1qmkl949Ei6yLAKh7NRY8kz4VuettVXyrymTGCrqdPrJNrooQ66jxIUTnSW
	 WQhIh2W3mh4uBf+pG5CYuy4+BMMIzKkZGmnLf1y7cSFk2MQav0fVHXpiuU2KyAytmznf7
	 /Vxbx1t1uHMJLMmkVUMEemZGDLrd4hs7XozdszyE9uVqtOSWENaYeZf6YlPUEqfFdRUfR
	 /HzqxevYnsqzJKrRmnkuc3g+iHdzP390CGhxB+SOJCQHpMXKyLMjZv/75NcbX2N6VHg1g
	 c2oo0Cw5XQb/MTwx7FXOep1KhIv+AvIbeRWgpLyVVLjneVh794yrhfWW+/uVrjBZGRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=AP9zUaq+;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221E1606A335
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221E1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=AP9zUaq+
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so10516318c88.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 04:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797857740; x=1798462540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBWbHLy+exryWHmG/6i4luG73rId+iscbM5nN5Z7/24=;
        b=AP9zUaq+Drr0vwG0FZRu7qsgRhwoYVIcjBY0nbscOOMuIsyuJEw2aCTjjPyjut+vSr
         hUoBcyxmKSQXel7Vzzp8Qn6Wi1kBv5FXg7rWATv5ByzbJ8TU+zHmQbDVElL03hHTTiMT
         Ln+Yr23Osoc+AV+Gvyw3zOaqa5iwt70adjQLc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857740; x=1798462540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iBWbHLy+exryWHmG/6i4luG73rId+iscbM5nN5Z7/24=;
        b=sCF/vPMPthilg00zSy7g31Lgu3adVo5LNQEYzbo5Kzza7itF3lvlHCd8laVMH7mgBh
         gQrVXnok1ljUcbXqV/0U9ppJ1i8xExsYIdBETgMXsV1ZUY8d2q9VvhMWEO/gGnTzyYSQ
         zOyIKqFf0pERmwMRcAi9uembarnI0qHz1bERjjstovCgPBiH7iJwHFZ5soiqNToi1u03
         ZPlRUK1asTbTIaxttw+D3leTjOfpS4+ZaLcExuazEEq4JRZlI1qLTP1MbhgSUlwlNu2q
         I/X2W31BIr9ikHf7GYnGPAUuYcKpjmNzSCgutvvQ6h/ydjg8Oi7muMAWNgOADeLNSQAa
         LTwA==
X-Gm-Message-State: AB4q+uHQ2Zw835mwMPHl4mJ0xpAETMo2zvhGX2fIHoSPL50Em9w58ZuQ
	qddVDKzSIrfZD/p282pz8OfOooDi4l/IzCFqRvnuVSlMCaW6s79YFMkUlMO0OUEizp/lIbOabse
	3LNs=
X-Gm-Gg: AZFdTZcQ37hrRb/Qx46NnZrNxXxEUS4F+cF55NsfU3PdiGuC6hvN41pIYxLFZDzz9TH
	nycBYxKP5Qdvf/K7Wv4vPoeH9qJZmN4Go4nP99Na/UTl0+NOyCV0d3FZpgqABUXjA4RAPltlnYu
	9u2GugWnoS4zchnoyL6Lpz1TNCHJNBmKhW0Djk5knC/47NK2CIOAuLzSDKBs2BceQyoawu+or9p
	wOnIVfGYjlXk1RipxRrYLDDVaTxdr0Lf4u7Svb1pcc5imrke/pHIuXESSKTh3fySL2Cmn25Td1A
	0m5dNZZOojSdeeY/e6HhiPW0i7HBSdF0K6ZJe0whlGTPSM9bXqCN8JM+yy7mpSpnMD8IYi1ubnt
	A6QI/EvGSqzuljSYG+GnJBzYqejSAoBy072gJBfzEnq9bkvA1qd7xp9jDvA15FRPmclQaLH/yVI
	ltK4qaEl+FPirkcNrckfbZjnZuYkFtPuY77jrHml/GAsz5G3Y3r6hbgobmE8OZ3HSg18dikwKJQ
	pldARxDG5hGnwCCm7lsw4jL5m8Z85ICzM/aAI6R1X1r7Hljq512K7ei/1Bd6FL+9HTYy+zqBzkl
	tivpu8N8MR14bLrpko2/KFzbAQG8NOxcyx7whnvpkcYW9p3ktVqPISz5
X-Received: by 2002:a05:7022:b185:20b0:1c8:1442:3cbc with SMTP id a92af1059eb24-1c814429b31mr653047c88.15.1797857740148;
        Mon, 21 Dec 2026 04:55:40 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::2000])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm28870792c88.11.2026.12.21.04.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:55:39 -0800 (PST)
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
Subject: [PATCH net-next v5 5/6] net/sched: sfq: skip empty rounds in the deficit refill loop
Date: Mon, 21 Dec 2026 09:55:15 -0300
Message-ID: <QDISC-TIAE.v5.r0.20261218103652-5@mojatatu.com>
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

The issue: sfq_dequeue() refills the head slot one quantum per iteration
until its allot is positive. A size table that inflates the packet length
to QDISC_PKT_LEN_MAX (1 MiB) with a quantum of 256 makes every packet
after the first in a slot pay ~4096 refills, so one dequeue over N slots
can spin N * 4096 times under the qdisc lock with BH disabled.

The Fix: while no slot of the round can be served, a round gives every
slot one quantum and leaves the round robin order unchanged, so the
rounds still owed can be computed from the current head and added to
every slot in one pass. sfq_skip_rounds() does that once this dequeue
call has visited a slot with no allot SFQ_SKIP_ROUNDS_THRESH times (the
scan runs on the 8th visit, after 7 one-quantum refills).

A slot is unlinked from the ring as soon as its last packet is dequeued,
so every slot in the ring has a packet and no empty case needs handling.
The scan stops at the first slot that can already be served. Once a
refill makes a slot positive, no scan is tried again in that call; a
scan that would add a single quantum is left to the normal loop. Visits
are counted only while no slot is known to be servable, and the next scan
is allowed only after as many visits as slots the last scan looked at.
sfq serves the first slot with a positive allot, so a dequeue call is
O(N).

Some context: all slots share the same quantum, so a scan needs a single
divide. Nothing can change a slot's allot while the dequeue runs, so the
scan is not repeated after a bulk refill. No Fixes: tag: the one-quantum
refill is the original design, not a regression.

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
v4 -> v5:
- stop scanning for the rest of the call once a refill leaves a slot
  servable; count visits only while no slot is servable and reword the
  8th-visit threshold comment.
- return before the second pass when the credit add is one quantum.
- state the site bound (O(N), serves the first positive slot). No Fixes:
  tag.
- Sashiko v4 reviews: gemini
  https://sashiko.dev/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
  and nipa
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com

 net/sched/sch_sfq.c | 77 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 76 insertions(+), 1 deletion(-)

diff --git a/net/sched/sch_sfq.c b/net/sched/sch_sfq.c
index 8bbcfc9e85d9..35b3375a547f 100644
--- a/net/sched/sch_sfq.c
+++ b/net/sched/sch_sfq.c
@@ -475,13 +475,75 @@ sfq_enqueue(struct sk_buff *skb, struct Qdisc *sch, struct sk_buff **to_free)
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
+	/* One quantum is a single round; let the normal loop do it. */
+	if (add == q->quantum)
+		goto out;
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
+/* Number of visits to a slot with no allot before sfq_skip_rounds() is
+ * tried: the scan runs on the 8th visit, after 7 one-quantum refills.
+ */
+#define SFQ_SKIP_ROUNDS_THRESH  8
+
 static struct sk_buff *
 sfq_dequeue(struct Qdisc *sch)
 {
+	unsigned int next_scan = SFQ_SKIP_ROUNDS_THRESH;
 	struct sfq_sched_data *q = qdisc_priv(sch);
+	unsigned int visits = 0;
+	struct sfq_slot *slot;
+	bool servable = false;
 	struct sk_buff *skb;
 	sfq_index a, next_a;
-	struct sfq_slot *slot;
 
 	/* No active slots */
 	if (q->tail == NULL)
@@ -491,8 +553,21 @@ sfq_dequeue(struct Qdisc *sch)
 	a = q->tail->next;
 	slot = &q->slots[a];
 	if (slot->allot <= 0) {
+		if (unlikely(!servable && ++visits >= next_scan)) {
+			unsigned int scanned;
+			bool skipped = sfq_skip_rounds(q, &scanned);
+
+			/* Bound scans by the visits since the last scan. */
+			next_scan = visits + scanned;
+			if (skipped) {
+				servable = true;
+				goto next_slot;
+			}
+		}
 		q->tail = slot;
 		WRITE_ONCE(slot->allot, slot->allot + q->quantum);
+		if (slot->allot > 0)
+			servable = true;
 		goto next_slot;
 	}
 	skb = slot_dequeue_head(slot);
-- 
2.43.0

