Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263976;
	b=mNmPDQdvOobOLqKH/xwW6y7DJ297bb+xxsOW6dKmn1YLDWjfjLWoa2Uh10bLM4104YZk
	 DBYr8PNqw4UofaX4WSR0cEuajM6cgRCE+6Ta/Z7I5oDpbT67ZEY+9fRj5/cFW5BTAaM2m
	 gXVuBnzo+VtNYpPIG2oJ2JAG69uu5Pkt9kxMBdzrfDXUFiinM1cU0DZvXzb/mH/Oo1omO
	 EhHIQNZnf7+eQAmavCg59EF3ANO7kjMMnqLGlp8jHorqn0GlZ26NsIHVPiPvikQm0nnTU
	 CWQduY6Ao0nFZeTCWf2iNohQEKo0y2yW8dKrBN+e/ZUCFzj4CPHeixIa+G0PXQ70sDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N4uGlfing0cpmieaZYn0l9Brl1DyQbsLw0DZrYTDRk4=;
	b=GkzotcR6N0CTgu/KToZhP9el4WlNZouLnRcXv+8hN7SSjbzMUPwc8UYjfVKDSThV6c1o
	 hrqXjFzKeg7eFWIqgy0DjjWiIhHshGmoQcRabBMt/gDxWhdF117fRstnRoNOltahXEKAD
	 Vq4fCHt1nMJjpQD5W4ckS3suubWJUb+Aa0VVq31Vd+P8V/UI1O+9vO5NwQKMuhYvKvDTx
	 UKEfQpwh1yJqmR064oZ6syNjfGGK5SryVC+OSOiHrfwVkjSNw5FDbD4nMvkySHHXr4fun
	 jwInVr10Q2UdzTIiGT8yI4NKmqwyyhc6s3bXXyLLGh3IgPNYo3UX53nbYDqn3j8VxgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=V2bcwnxj;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C542606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C542606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=V2bcwnxj
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2982167c88.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797263976; x=1797868776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4uGlfing0cpmieaZYn0l9Brl1DyQbsLw0DZrYTDRk4=;
        b=V2bcwnxjwDHj91Lb+gOrnpjOFoTWO9zDJGHFxuXKozfLMkkvbP9OUuTLfMAZ0qEwpk
         iWas50y3UvIJ4uFsLACRecYRCXj7rM+5+juLlCohrNIfT/6YK/+U1Jfe0xSoKJQNvNri
         si62gUpAk7fSmgMy71ZfkYjg/qWB/soyNRrhk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263976; x=1797868776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N4uGlfing0cpmieaZYn0l9Brl1DyQbsLw0DZrYTDRk4=;
        b=mnIq7YKJjvy6Uty32LbNVpbPiR8DD5Fa9HjuhFGdw4xN8qLMLhbKU9b/IWzXMb8tX9
         phxmgnsgkbiGHbH2oxYr27b52jErUQJM7u/biBMAfaAKaS3YeRcxg5ee2lsJzzEGnIBe
         Y/p36mrHhyPkb88Hqcql7Z/kmf0t8i30dphGnDHi5KT1jYke6p1WTUhMvl5fxbJfHazE
         W08tOSe38MasbT3HOBAr1S4J8kfY4EU+WQgEj3bhDZ3bBa4xf3d2VG4/Zc8WxFiEaRV6
         /PiDwJ5vCZh+givqSV7yHWd6MDk4iGDllOZdgmjNT2oiwn3hXMASlbgJmR+ey81IysuA
         qJ/A==
X-Gm-Message-State: APuU4Z8k9SjSNkuaIyxiYvBUX2uvsuBfPSI04JMwfJiUF1wgNnwPVwvH
	K8fLnEy/LVOXGb78s+07hydnqWMmIMbji33uF9Oh90n4CiOw7/9a7/qYLbqceiwaamRbNtowCI+
	lasKYJQ==
X-Gm-Gg: AZFdTZcaLk3fdYUsRP7xxDVdyXkfFy42ZfwHL0f42h0JzFHTyM4YUE3atdggT49DxHC
	q5rx3sE7OiYFks1lRu3slGj4NMlaw8TYD8GxXcPMfR+VMp0DgAvjLX+QT+htE8PiD0CPIgFKAkX
	XEUbPhtGn/8rCvW9fjmdwyLI45P6RfdHEVXTbf76686FC52zAJMVgckPJVFViV6LCf5FTrNW5Do
	G7WgxneKJb38S10EWnYbTVMigraXq+aVvaGG1FvzFI2/4d0tafZy0cu/HYZuexS7/zkYe6Q9g44
	TOuGps9FlyhXT9lSgbdsJ6hWceX7VlSvu8h/L/s2JIVqRVHItxBXF4AN6mO+On/0QdSgImL3k3I
	53CfFUg9E9diqBTnn7E6rAm3syb+MguQ1JEwEpG22+du/oLcoU1U1THkaNWeaiV0tucz4JYKC4L
	FZzXCZ5c0hrB2AHpSE8QQ6gviY/IFTClzPwFPMCv64i1JhciQ+cURvIYEU7Yhq9zMZ07t8uWBVR
	EFoeJGVf6rAK1I46MdWayImPi/Hx/R2J8r85VKsa/wGZy5GnBuu3rQDhwfQyvvfGLKmtWvHJqFU
	+h1C5oak3OBijm/GNX1UEHsZ7WMkHQqzx9ddft/3C0Q2Mg6jEjmcr2ldUWB9eXUFg8aW5bvPjy/
	6YA==
X-Received: by 2002:a05:701a:6982:10b0:1b7:7bba:4245 with SMTP id a92af1059eb24-1b77bba43a5mr812032c88.4.1797263975551;
        Mon, 14 Dec 2026 07:59:35 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm22276067c88.15.2026.12.14.07.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:59:35 -0800 (PST)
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
Subject: [PATCH net-next v4 4/6] net/sched: drr: skip empty rounds in the deficit refill loop
Date: Mon, 14 Dec 2026 12:59:15 -0300
Message-ID: <QDISC-TIAE.v4.r0.20261214094809-4@mojatatu.com>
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

The issue: drr_dequeue() refills the head class one quantum per iteration
until its packet fits the deficit. With a quantum of 256 and a size table
that inflates the packet length to QDISC_PKT_LEN_MAX (1 MiB), one dequeue
over 16384 backlogged classes spins under the qdisc lock with BH disabled
for about a second.

The Fix: while no class of the active list can be served, a round gives
every class one of its own quanta and leaves the list order unchanged, so
the rounds still owed can be computed from the current head and added to
every class in one pass. drr_skip_rounds() does that once this dequeue
call has refilled the head class DRR_SKIP_ROUNDS_THRESH times.

A class can have its own quantum, so the scan derives the rounds for each
class with one divide and keeps the smallest. It stops at the first class
that can already be served, and at the first class whose child returns
NULL from peek(); drr_dequeue() already handles that case on its own.

After a bulk refill the head class is re-examined once before the loop
falls back to one-quantum refills, so a child that exposes a longer head
once its deficit is positive costs one more pass, not N * 4096.

Some context: a class quantum is changed under the tree lock, the same
lock the dequeue path holds, so the rounds and the refill come from one
snapshot. With 8192 classes held behind the root tbf, the longest
dequeue goes from 538 ms to 0.75 ms (541 ms to 3.9 ms in total).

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
v3 -> v4:
- one patch per qdisc. This is the drr part of the combined patch; the
  ets part is dropped (see the cover letter).
- the `first` tracking and its fix-ups are gone: the rounds are derived
  from the current head and added to every class in one pass.
- the scan aborts on a class whose child returns NULL from peek(), since
  drr_dequeue() handles that case itself, instead of skipping the entry
  and walking on.
- the scan is bounded by a dequeue-local refill counter instead of a
  repeat after every bulk refill.

 net/sched/sch_drr.c | 69 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 68 insertions(+), 1 deletion(-)

diff --git a/net/sched/sch_drr.c b/net/sched/sch_drr.c
index 8621d057edd9..af2c99992a7f 100644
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
@@ -369,9 +376,59 @@ static int drr_enqueue(struct sk_buff *skb, struct Qdisc *sch,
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
+	bool changed = false;
+	struct drr_class *cl;
+	unsigned int n = 0;
+
+	list_for_each_entry(cl, &q->active, alist) {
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
+	list_for_each_entry(cl, &q->active, alist)
+		WRITE_ONCE(cl->deficit, cl->deficit +
+			   rounds * READ_ONCE(cl->quantum));
+	changed = true;
+out:
+	*scanned = n;
+	return changed;
+}
+
+/* Number of one-quantum refills in drr_dequeue() before drr_skip_rounds()
+ * is tried.
+ */
+#define DRR_SKIP_ROUNDS_THRESH  8
+
 static struct sk_buff *drr_dequeue(struct Qdisc *sch)
 {
+	unsigned int next_skip = DRR_SKIP_ROUNDS_THRESH;
 	struct drr_sched *q = qdisc_priv(sch);
+	unsigned int refills = 0;
 	struct drr_class *cl;
 	struct sk_buff *skb;
 	unsigned int len;
@@ -402,6 +459,16 @@ static struct sk_buff *drr_dequeue(struct Qdisc *sch)
 			return skb;
 		}
 
+		if (unlikely(++refills >= next_skip)) {
+			unsigned int scanned;
+			bool skipped = drr_skip_rounds(q, &scanned);
+
+			/* Bound the cost of scans to the number of refills. */
+			next_skip = refills + scanned;
+			if (skipped)
+				continue;
+		}
+
 		WRITE_ONCE(cl->deficit, cl->deficit + READ_ONCE(cl->quantum));
 		list_move_tail(&cl->alist, &q->active);
 	}
-- 
2.43.0

