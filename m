Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858102;
	b=gKTD7A1F/BUQrdI53aDCXcH/g/3+4+qdj/IJPTsZ5ENgFNTPk36lWH8iEwBZxXdOVq5V
	 /wvP9qI/quFtnPqbjK1yBhsyU8wuB2tuS+sxB/op7OIy4uqi5hIJr1lc/kxmQk3mlKT5a
	 TOV9Cj//+OeYLQgOzxiLIwFsHYbBk+1d87/IuNN0zKaL1YuFm9YPfuKbf16PydbO5F3ZW
	 J/0uYVnKZa0oalMbejzSdlqGRTrOTt7Wl9tAXx+ljOuMmyTCoL+gsNdHmoi4XxJ0wdwco
	 u0/vPtqnzFug75WzJDWbzUE/QgT44+9FNhhDMa8Ae+ly9UuXdNPjl75CYya81v1Xoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WtpCBcv7tUt1CKIRlbp9l7NhSKNUmyUPjI282huHGFo=;
	b=GGzkJC5QSf2bQp8OHmSqln2wnsVRP6jR+7Af6yX7/Xk98yApV1OVvZaLTKIP0GPA2izD
	 6JJfw9Fufj4BZBosEG0Zfo2A02syxBR7668r8qU9oO0BHr25qbZzv1IjX5eXBHr1t853a
	 vwXC/RxHkQLYa6vbBe9kpKbwni4LVyjETFy1AmG+A/JpKqb2ZtDNzq5DqPcy/NIBS5UJ1
	 awcQqT5mJIUe2Lz8SX7jatvwRHSsZrL9QtQpX1S7TRoKE3+m8at1qz+tOeOYjYAV0fk0M
	 jwpf3xbfSCFzTzDgScz5CG24ti696Q4+t2FVPYYI7oxkgPE9KTN6ddRwcVSQsiYcNTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=xXG5cOBh;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3345606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 13:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3345606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=xXG5cOBh
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7324cbf4783so675022eaf.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797858101; x=1798462901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtpCBcv7tUt1CKIRlbp9l7NhSKNUmyUPjI282huHGFo=;
        b=xXG5cOBhoXBuiSjM7kohziLof2Cif2ofTwwEviK2eVK3CcdGiQD2uQVRxUS0JV5a0D
         uT6vxfV4ffwho6wOuAx9FY+cKMNgiMOtkf9wYam4qPtheButGwvFVsZspyi4zh+qDdbP
         uP2hwl4jf3cxhek9YBfwbdexqPd/QPs3Ni8wU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858101; x=1798462901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WtpCBcv7tUt1CKIRlbp9l7NhSKNUmyUPjI282huHGFo=;
        b=1a5zptzMC0x1cNyoX7iTr/UR1XynSPpd6YxTGptuhSoYJqB9FXl56FqUacq4M8tII2
         OEiBZT+sdheVndiBOJJcOnV+Ye+Mgxp1X/QchYp5hbTb5icK12PXYOO9Km7BpWbsQV4E
         t8XY1ZVrbmSiNWhplxQ+WShT9qhJ1D+9e5nAflRi+CvAyc855r8vZCxh7dxS/vMbm/UF
         z07YHp6ktFMOUhEdP/DpFz5dxl4zcwexE3qYKBSyjyWxJIDOjf81GYEMZeE3osz4mNzT
         KsDNR14tfc7/zIj3lA5BeepmBEbR1lqegmq5JISlqrsHcWRe0Re/r1SVVe9oIdhPvfjc
         +Rhw==
X-Gm-Message-State: AB4q+uEviGg77BX1ed8On7bVeUXMz4jZa4h2zr7Ngzvt//pHhEcdCP+F
	ouvfPugJiaOfbk0wEGU/FFVYImUf+y2zZ4LplyM2x0MnzT3EMt0b7XT2tUHPs4hOkfpRUsExVG+
	jAwA=
X-Gm-Gg: AZFdTZdVzTE4jW4j5GpM5NvmqKcImwjbv4TKG3XN3Roe6AxhhVB8Bu4v1VFcviS7fs4
	JcL++GI4EbfwZY57M68LyPoS02mM3XGdknS46tgDwnFHR0s9nmURZBN9RZketrG7dxB1aWH/v8M
	Ps9yuv9KD4eIDoUk3yVnVZzfY6o6MKwuajD/VQe0i62tRjZQOvO2mqilP1ngDmtTF+uyiJl+3YJ
	kIrB+OvFVGc7zc/uXW0emJ8d2yb6SuJFn6X2ggFc29Si071HmycegP6gzcEjNjQ38rwuPsA8/L3
	i8F+V/jTZNKG87EwCLR+F9itblOpFFHfITx5fdZq7HnShr73+LxnE93BTSkiN88IJQDDZp2gRyA
	pHDskM8TjfpaRbfbUOK0jqHukqhc8CGpUQiTc4nMgxMc7PhGSXuYwBtSb8R4bp4GBF1dxnHHRU6
	rCxc4r3qXNLGQICRq5AeiLCZyWGhQY2megiQVjYJRbbPaM2E2PYWewbvtRM4H88UNoUAg3mdj+7
	Mq/Nhraf+HqfYSgQw+WOPm3OsnWyHY8suU29pjY/cGCwGqhtAd33mIMfCWO3RzBwdaNFxNzsGha
	j+zWjQElreC4b+2HJJl4NOEylrFH1hmJIXZEBSrwJ7ko0bJtM7O+0bqklnogGQx7ye/EIAW0zjP
	jAQ==
X-Received: by 2002:a05:701a:6989:20b0:1c4:52cd:f65e with SMTP id a92af1059eb24-1c452cdfd96mr3514233c88.11.1797857735782;
        Mon, 21 Dec 2026 04:55:35 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::2000])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm28870792c88.11.2026.12.21.04.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:55:35 -0800 (PST)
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
Subject: [PATCH net-next v5 4/6] net/sched: drr: skip empty rounds in the deficit refill loop
Date: Mon, 21 Dec 2026 09:55:14 -0300
Message-ID: <QDISC-TIAE.v5.r0.20261218103652-4@mojatatu.com>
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

The issue: drr_dequeue() refills the head class one quantum per iteration
until its packet fits the deficit. With a quantum of 256 and a size table
that inflates the packet length to QDISC_PKT_LEN_MAX (1 MiB), one dequeue
over 16384 backlogged classes spins under the qdisc lock with BH disabled
for about a second.

The Fix: while no class of the active list can be served, a round gives
every class one of its own quanta and leaves the list order unchanged, so
the rounds still owed can be computed from the current head and added to
every class in one pass. drr_skip_rounds() does that once this dequeue
call has visited an active class without serving it DRR_SKIP_ROUNDS_THRESH
times (the scan runs on the 8th visit, after 7 one-quantum refills).

A class can have its own quantum, so the scan derives the rounds for each
class with one divide and keeps the smallest. It stops at the first class
that can already be served, and at the first class whose child returns
NULL from peek(); drr_dequeue() already handles that case on its own.
Visits are counted while no class is known to be servable, and the next
scan is allowed only after as many visits as classes the last scan looked
at. Once a refill makes a class servable, no scan is tried again in that
call; a scan that would add a single round is left to the normal loop.

drr serves the first class whose child has a packet that fits its
deficit, so a dequeue call is O(N): a child's peek() result does not change
under the tree lock, so a class found servable is served when the loop
reaches it. The scan and the loop both stop on a NULL child peek.

Some context: drr_change_class() now takes sch_tree_lock() around the
quantum WRITE_ONCE(), the same lock the dequeue path holds, so the rounds
and the refill come from one snapshot. With 8192 classes held behind the
root tbf, the longest dequeue goes from 538 ms to 0.75 ms (541 ms to
3.9 ms in total). No Fixes: tag: the one-quantum refill is the original
design, not a regression.

Conditions to recreate the bug:
- root: stab mtu 2048 tsize 0 overhead 1048576 tbf rate 100kbit \
    burst 2mb limit 1000000
- child: drr
- 8192 classes with quantum 256, one packet in each (sent with
  SO_PRIORITY set to the classid), plus one catch-all u32 filter so ARP
  is not dropped; raise the tbf rate to release them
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
- stop scanning the active list for the rest of the call once a refill
  leaves a class servable; count visits only while no class is servable
  and reword the 8th-visit threshold comment.
- walk q->active with list_for_each_entry_safe(); a child peek() can unlink
  the class being visited.
- return before the second pass when the scan would add one round.
- say drr_change_class() now takes sch_tree_lock() around the quantum
  store, and state the site bound (O(N), stops on a NULL child peek). No
  Fixes: tag.
- Sashiko v4 reviews: gemini
  https://sashiko.dev/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
  and nipa
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com

 net/sched/sch_drr.c | 84 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 82 insertions(+), 2 deletions(-)

diff --git a/net/sched/sch_drr.c b/net/sched/sch_drr.c
index 8621d057edd9..e2c74ef545e8 100644
--- a/net/sched/sch_drr.c
+++ b/net/sched/sch_drr.c
@@ -98,8 +98,15 @@ static int drr_change_class(struct Qdisc *sch, u32 classid, u32 parentid,
 			}
 		}
 
-		if (tb[TCA_DRR_QUANTUM])
+		if (tb[TCA_DRR_QUANTUM]) {
+			/* The dequeue path reads the quantum under the tree
+			 * lock; take it here so that a bulk refill uses one
+			 * quantum for the class.
+			 */
+			sch_tree_lock(sch);
 			WRITE_ONCE(cl->quantum, quantum);
+			sch_tree_unlock(sch);
+		}
 
 		return 0;
 	}
@@ -369,12 +376,70 @@ static int drr_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	return err;
 }
 
+/* Called from drr_dequeue() when the first class of the active list cannot
+ * serve its head packet.
+ *
+ * As long as no class can be served, each round gives every class one of its
+ * own quanta and leaves the active list order unchanged. When packets are
+ * much bigger than the quantum (for example inflated by a size table),
+ * thousands of such rounds can be needed. Add them all at once.
+ *
+ * Returns true if the deficits changed, and the number of classes looked at
+ * in *scanned.
+ */
+static bool drr_skip_rounds(struct drr_sched *q, unsigned int *scanned)
+{
+	unsigned int rounds = UINT_MAX;
+	struct drr_class *cl_next;
+	bool changed = false;
+	struct drr_class *cl;
+	unsigned int n = 0;
+
+	list_for_each_entry_safe(cl, cl_next, &q->active, alist) {
+		unsigned int pkt_len;
+		struct sk_buff *skb;
+
+		n++;
+		skb = cl->qdisc->ops->peek(cl->qdisc);
+		if (!skb)
+			goto out;
+		pkt_len = qdisc_pkt_len(skb);
+		/* A class that can already be served means no round is owed. */
+		if (pkt_len <= cl->deficit)
+			goto out;
+		rounds = min(rounds, DIV_ROUND_UP(pkt_len - cl->deficit,
+						  READ_ONCE(cl->quantum)));
+	}
+
+	/* One round is what the normal refill loop does. */
+	if (rounds == 1)
+		goto out;
+
+	list_for_each_entry(cl, &q->active, alist)
+		WRITE_ONCE(cl->deficit, cl->deficit +
+			   rounds * READ_ONCE(cl->quantum));
+	changed = true;
+out:
+	*scanned = n;
+	return changed;
+}
+
+/* Number of visits to an active class that cannot serve its head packet
+ * before drr_skip_rounds() is tried: the scan runs on the 8th visit, after
+ * 7 one-quantum refills.
+ */
+#define DRR_SKIP_ROUNDS_THRESH  8
+
 static struct sk_buff *drr_dequeue(struct Qdisc *sch)
 {
+	unsigned int next_scan = DRR_SKIP_ROUNDS_THRESH;
 	struct drr_sched *q = qdisc_priv(sch);
+	unsigned int visits = 0;
+	bool servable = false;
 	struct drr_class *cl;
 	struct sk_buff *skb;
 	unsigned int len;
+	u32 deficit;
 
 	if (list_empty(&q->active))
 		goto out;
@@ -402,7 +467,22 @@ static struct sk_buff *drr_dequeue(struct Qdisc *sch)
 			return skb;
 		}
 
-		WRITE_ONCE(cl->deficit, cl->deficit + READ_ONCE(cl->quantum));
+		if (unlikely(!servable && ++visits >= next_scan)) {
+			unsigned int scanned;
+			bool skipped = drr_skip_rounds(q, &scanned);
+
+			/* Bound scans by the visits since the last scan. */
+			next_scan = visits + scanned;
+			if (skipped) {
+				servable = true;
+				continue;
+			}
+		}
+
+		deficit = cl->deficit + READ_ONCE(cl->quantum);
+		WRITE_ONCE(cl->deficit, deficit);
+		if (len <= deficit)
+			servable = true;
 		list_move_tail(&cl->alist, &q->active);
 	}
 out:
-- 
2.43.0

