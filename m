Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145119;
	b=GI50FbqoPPd0IlMnY2p8i23EAfKTLgPan6hwNfyDeN0hJZzwGoeGATVx5mUXTzQWuIMJ
	 fVBHE9Egs4VwE4Jhhx4jwCENM34jSNaG980ya51ZsijEPY/d902L3jQHmlNvI6Des5HIw
	 YAUryRR97akNS7j7zrGzFlqbOFNjeA3GwwTjEYM+jhHdiN+dgTxhueUbjTfLedD0C4w+S
	 RC8UWjJ6TQp3nImOKEDizHCMyG9S9NiAQjJA8SIHJ/EWg3vBN+/1UAE9iYp6tF2bdPa0Z
	 +J7c1r39PdMyDvQvdgsaPRjYii0RGVwiI9zx/IU3uIW7xt2sB5ArKKeMaMaf/+sdujg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZEuFe0ZKzl/Q2nd8S2jaBtzU9jUZASElM2cS0iOzhsg=;
	b=YoW0ezzr4onVkfC0dhctZptX9+9AiTgP2zgD1ewgV7Y5gBh9K5s4tu+FvKNcVlFaJC5x
	 qQ3nqYGxR7NR7zK+1ipE0tJi0iQiXpygmKPIj5sQ761MvyGykwmf/E5hiJZGY4wY0rbOV
	 VpF/YygEIHoDDET97UrfSx8GOvdWOpqgRB+RMPN3QDFxbuhvAL4HOoBR8BfBuXDV11VpE
	 nSrRwhTn/5evS9TA6cW/HKEdTeLPumgwccK26SpJW2RHZOiOttGGMSyRM2oioLE9o75fR
	 ex49GTvPdKy7Eqcs8uh2TakL8SLZO9VrFgcr2uLcHDya+MyWu2HHe8UjcPAwSJCTolQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="WHy/l2MS";
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B51606A324
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 20:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4B51606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=WHy/l2MS
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-924bb787515so26312286d6.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798145118; x=1798749918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEuFe0ZKzl/Q2nd8S2jaBtzU9jUZASElM2cS0iOzhsg=;
        b=WHy/l2MScLlYCohKFZ+nlsWOANdyES+AVaiL/lvDVy3ZImAbAADQA+8O6i2FiQT5RL
         G3j8qqZEZRzoNSSVSYDm3pnCNSXj97hzNQoZVU6qU64tl8i2soRcZ54cZpuXQYEHxnD6
         xjpR145O2qxPgxKoMw3OQGoeSno35k6PvrvHs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145118; x=1798749918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEuFe0ZKzl/Q2nd8S2jaBtzU9jUZASElM2cS0iOzhsg=;
        b=GRKwtIjZ5zLoHVhXgrR5eCStt1/ew99w5+vcOo1zZ45D7v3WhEytoFYFfXyP5LqvFT
         77x9NCi/+bXFGJiTrCeWAQmd16SifYMcJgypI/lQEwM3Me6HTRibzeKZY+JEX0iDv9ZC
         RLExngd7mJ749kdo10PoaswBr+R9K11yBPCl2VIW540re7cfZkEfY38De2l3NKOoOot/
         NBsByJOWUx/FjNGGlHynWT9NP1sqMVvxjlfc7MvKW04/EXWEvYdnAU1hCjEUb6RV0dd4
         Wd13fkRK0rl/tXOq+tPWd1CK1YBCdkYmcu2/Ji5obvXEb+3R6s0ipY2OHdeAcZ6IhUje
         ogWg==
X-Gm-Message-State: AB4q+uFrq2jC/xARC0x4bgklpobe3g3ddda68RFWqyZosCR7dhT8wH+9
	X204ijiLf/JkDeRa8CLHAbr7INbCQ//Lw66yf3KyCExDAGb9meONBBUhZMzx9PGSQ8K3Giwalzv
	5DmQjKg==
X-Gm-Gg: AZFdTZfc5pm8DYWzQpPQQjCeT9jkkY6BuKubywy385yzCt7ry84C+yYKXIDfzqH3U4p
	ckc8xm80NFKYcQwGFEWqae0pCoSchlWKCS7N2IXOyxdu6CwGH1bbxUknsbkmayXxd1h4iPrR6rY
	JMtBJv9tzIjDuxE0Jvg001epejqwOQ0LGO839aIU/Avxck6fX0UyD6hashdTwu15X73A+8Cx5+C
	bdFGJ0fPsIaUMgmZ2Oks2AuRaBM/UL1rQBQv5wT4ML+c2tEwUJFEC6LpUXXUGuiXtA2gNr2dU0D
	YUnIevLgtnMDX55rfIye1npTrtuU1R8o/LfHanODut6y2uHmATW2Wb8++NYLW50YVqUtKSjhOev
	uvx4Xz8Z5Tfp0QJwxMt91LbYf8PmHHwcKQyctbeR+4moYXza1B+eX9aKkmnmkkCoL9IipclCIIq
	RRxVvXsNGzjkK7tvDpnMPymHzkAalPFz4gGwxzwP2R3pM3256NYeQCM54go4AkGZnetH2R921g/
	YYlakLVrZ4I+7EjtF8acJkgM5aF1HNZ6v9IyhEOmd4+FyX35Y++xpKn2opYY+FtSUM6qivt+MSO
	ZWkEUJu8i2l5bNHLdZMPzxx+vJ2XfD+9udywJ/42kqBiJzWShVoyCT7L0svGnC2IMrCYIZ2paD/
	RjUXKb7kp5OL4PnEh8nIM7TBeuayDeyGNGIWo1iQhUy/q1pP9LKUL3QPjG2fDop8f0Av7NB87xE
	ix2XCBCdS/QkXDFh9KACx8wUIGZ2qzZ4Dd189ngGpIBA==
X-Received: by 2002:a05:6214:19cb:b0:921:33fd:c96c with SMTP id 6a1803df08f44-9249fc72118mr170988586d6.9.1798145117803;
        Thu, 24 Dec 2026 12:45:17 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm9567666d6.11.2026.12.24.12.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:45:17 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	stable@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net 2/2] net/sched: stop qdisc_tree_reduce_backlog() at a detached parent
Date: Thu, 24 Dec 2026 15:44:57 -0500
Message-ID: <SER-QDTR.v1.r0.20261224151213-2@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-QDTR.v1.r0.20261224151213@mojatatu.com>
References: <SER-QDTR.v1.r0.20261224151213@mojatatu.com>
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

This is a followup of commit 47e8dbb6e763 ("net/sched: do not reset queues
in graft operations") as reported by Sashiko.

The issue:
Since commit 47e8dbb6e763 ("net/sched: do not reset queues in graft
operations") a deleted or replaced qdisc tree keeps its packets until it
is destroyed. In that window a child's timer, e.g. sfq_perturbation(), can
still call qdisc_tree_reduce_backlog(). The parent lookup by handle then
either finds nothing and hits the WARN_ON_ONCE(), or finds a new qdisc that
reused the handle and reduces its counters by packets it never held.

The Fix:
Only walk up to a parent whose class leaf is still the child, and drop the
WARN_ON_ONCE() since a missing parent is now expected. To keep live trees
working with this check, qdisc_replace(), prio_tune() and multiq_tune() now
purge a child before unlinking it from its class, as tbf_change() and
ets_qdisc_change() already do. A missing parent or a classless parent stops
the walk.

The class lookup and leaf check now run at every level on every drop
instead of only when the child becomes empty; classful lookups are O(1) or
short hash walks, well below the existing qdisc_lookup_rcu() cost.

Conditions to recreate the bug:
Use a KASAN kernel booted with panic_on_warn=1 and nohz=off, with the SFQ
perturb timer reset locking fix applied so the reset UAF does not mask this
window. Open 1024 NETLINK_ROUTE sockets subscribed to RTNLGRP_TC to widen
the notification window in qdisc_graft(), then on four dummy devices add a
TBF root (rate 100kbit burst 4k limit 100m) and an SFQ child (perturb 1
flows 1024 divisor 1024 depth 127 limit 100000), queue 40000 UDP datagrams
across 1024 destination ports, busy wait 150-350 ms pinned to one CPU per
device, and delete the root qdisc. The SFQ perturb timer fires after the
parent has been unlinked and before the child reset, reaching
qdisc_tree_reduce_backlog() with the parent gone. This needs CAP_NET_ADMIN
(root, or netns-local CAP_NET_ADMIN in a user namespace).

Fixes: 47e8dbb6e763 ("net/sched: do not reset queues in graft operations")
Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261106161455.2412769-1-edumazet%40kernel.org
Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261106161455.2412769-1-edumazet%40kernel.org
Link: https://lore.kernel.org/netdev/20261106161455.2412769-1-edumazet@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 include/net/sch_generic.h |  2 +-
 net/sched/sch_api.c       | 13 +++++++++----
 net/sched/sch_multiq.c    | 11 +++++------
 net/sched/sch_prio.c      |  6 +++---
 4 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
index 07fce017061f..484ae2a5b641 100644
--- a/include/net/sch_generic.h
+++ b/include/net/sch_generic.h
@@ -1392,9 +1392,9 @@ static inline struct Qdisc *qdisc_replace(struct Qdisc *sch, struct Qdisc *new,
 
 	sch_tree_lock(sch);
 	old = *pold;
-	*pold = new;
 	if (old != NULL)
 		qdisc_purge_queue(old);
+	*pold = new;
 	sch_tree_unlock(sch);
 
 	return old;
diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index c3ea91560b90..04245b53f11a 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -847,6 +847,7 @@ static int qdisc_alloc_handle(struct net_device *dev, u32 *handlep)
 void qdisc_tree_reduce_backlog(struct Qdisc *sch, int n, int len)
 {
 	const struct Qdisc_class_ops *cops;
+	struct Qdisc *child;
 	unsigned long cl;
 	u32 parentid;
 	bool notify;
@@ -863,17 +864,21 @@ void qdisc_tree_reduce_backlog(struct Qdisc *sch, int n, int len)
 		/* Notify parent qdisc only if child qdisc becomes empty. */
 		notify = !sch->q.qlen;
 		/* TODO: perform the search on a per txq basis */
+		child = sch;
 		sch = qdisc_lookup_rcu(qdisc_dev(sch), TC_H_MAJ(parentid));
-		if (sch == NULL) {
-			WARN_ON_ONCE(parentid != TC_H_ROOT);
+		/* Stop if child was detached from its parent, e.g. its tree
+		 * was deleted or replaced but not yet destroyed.
+		 */
+		if (!sch || !sch->ops->cl_ops)
 			break;
-		}
 		cops = sch->ops->cl_ops;
+		cl = cops->find(sch, parentid);
+		if (!cl || cops->leaf(sch, cl) != child)
+			break;
 		if (notify && cops->qlen_notify) {
 			/* Note that qlen_notify must be idempotent as it may get called
 			 * multiple times.
 			 */
-			cl = cops->find(sch, parentid);
 			cops->qlen_notify(sch, cl);
 		}
 		WRITE_ONCE(sch->q.qlen, sch->q.qlen - n);
diff --git a/net/sched/sch_multiq.c b/net/sched/sch_multiq.c
index 66df30939aa5..dd2438ac6b5c 100644
--- a/net/sched/sch_multiq.c
+++ b/net/sched/sch_multiq.c
@@ -191,16 +191,16 @@ static int multiq_tune(struct Qdisc *sch, struct nlattr *opt,
 		return -ENOMEM;
 
 	sch_tree_lock(sch);
-	q->bands = qopt->bands;
-	for (i = q->bands; i < q->max_bands; i++) {
+	for (i = qopt->bands; i < q->max_bands; i++) {
 		if (q->queues[i] != &noop_qdisc) {
 			struct Qdisc *child = q->queues[i];
 
-			q->queues[i] = &noop_qdisc;
 			qdisc_purge_queue(child);
+			q->queues[i] = &noop_qdisc;
 			removed[n_removed++] = child;
 		}
 	}
+	q->bands = qopt->bands;
 
 	sch_tree_unlock(sch);
 
@@ -218,12 +218,11 @@ static int multiq_tune(struct Qdisc *sch, struct nlattr *opt,
 			if (child) {
 				sch_tree_lock(sch);
 				old = q->queues[i];
+				if (old != &noop_qdisc)
+					qdisc_purge_queue(old);
 				q->queues[i] = child;
 				if (child != &noop_qdisc)
 					qdisc_hash_add(child, true);
-
-				if (old != &noop_qdisc)
-					qdisc_purge_queue(old);
 				sch_tree_unlock(sch);
 				qdisc_put(old);
 			}
diff --git a/net/sched/sch_prio.c b/net/sched/sch_prio.c
index 79437c587e7e..f4bfbf104bf5 100644
--- a/net/sched/sch_prio.c
+++ b/net/sched/sch_prio.c
@@ -207,12 +207,12 @@ static int prio_tune(struct Qdisc *sch, struct nlattr *opt,
 
 	prio_offload(sch, qopt);
 	sch_tree_lock(sch);
+	for (i = qopt->bands; i < oldbands; i++)
+		qdisc_purge_queue(q->queues[i]);
+
 	q->bands = qopt->bands;
 	memcpy(q->prio2band, qopt->priomap, TC_PRIO_MAX+1);
 
-	for (i = q->bands; i < oldbands; i++)
-		qdisc_purge_queue(q->queues[i]);
-
 	for (i = oldbands; i < q->bands; i++) {
 		q->queues[i] = queues[i];
 		if (q->queues[i] != &noop_qdisc)
-- 
2.43.0

