Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707772;
	b=eJBZ86VDrUe+iak7Bc+7LYv8XFjlLa5iEstfsmRgJQG6aNdf9Y3EfqE6iu7K23yPiAdk
	 DK8+MsXNrXdQ1PnH8QES54swYH4sBxWoDZVca0pMInZLp9LtlS9HjzgtD9WVnBDuWkP7n
	 I1vjQt7FwcKlbIlP2vqpQGv9Kqz6p2Ka0FTjeKvD15yOm6EbjNXZ5YuqYpK54oAVIca32
	 Pu46Ml+YLa/QfBY3FVCcHaVKW+Zl7BpXWs4MbubZfC2m9EpKiAJmvQr+B20YdJnMmtsAs
	 r3g6JV3zqqWTeLpLrUvE25+W+9Xf5z8TpvBGvNYNuB/EB2I0C5Ik8lnSkGQ4TzAVtwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UARUHzgdxIrWgN6oOKBx4CI+L6WO++3hTcdylyQYnb8=;
	b=xGjxqL8Cpi+ZDsByywD0j4O/41QTBs+3IFnr3ec/w5IS48nbcaD8V8rYRb5d4SaouuLV
	 Qfces+rjDrKgbjIuurgnPORDH4Qn/uCpsMI0KbnxcS04lAgvVIr/QQz+YMYnZveiNzL5R
	 iFS85YsQeHWaFzxW9b4WuBbwd58zm02skJU1Pc5GeCOyfJFFlMtEMPGBoFvExwwcOdm+t
	 5Tgv3jWkW6Iaf1Frtt3Zdq1jzCAynjZDXsaDMaQ0YcDv7RqJxJ0yqyJWlfp7YI6wpSkHW
	 RDpY8Ei8b68CxiJ+ebgoMePKieRsRuGxx/0AezoTHeVnl95MS7vvB+X1Kjzd+5VBQ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Ur1/awms";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B9B606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 19:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B9B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ur1/awms
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949501b7900so8356885a.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797707770; x=1798312570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UARUHzgdxIrWgN6oOKBx4CI+L6WO++3hTcdylyQYnb8=;
        b=Ur1/awmsfNodS7/jHRHD1lmwlR+IgBevBmmRuZCF+SdprLzaFvwhpCf5EdN5UEd8Xu
         vzYTqAyR9Iye5fDMdOnVlQS8P5Mnt2M2k2vq33gQkOv00h5xH6Jk+2g8LYlq1HZPnMDL
         MKjuUCABtmrxBI//fNj+eMLan0jHFjjw03fseXW3BY1664WIAReV9RblBOI2OUM1yJNT
         adwDxd3zJEgOk83Hwnz+ELMZsP4C/qUSd0z3lLyTbpK2+5Lm8VtnwX6ZpXKGLX+Zzq5/
         K/qjJYD8t8sBaitlsD+iYH28bqx5GtJsz+Ivbtx3hyx0SL9HJhwCA+ULtyKMK1WYSmJM
         zViQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797707770; x=1798312570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UARUHzgdxIrWgN6oOKBx4CI+L6WO++3hTcdylyQYnb8=;
        b=vGZiU0gpNcWf6yboEqhjFx83MNQdXRZYZgWvaVSFdpPwNPHxtsv6e3UdgHuXT2SYWW
         XgMxRGXsn1Q33g/A0he/3tbrSQhgwdo9YjHEtJQv0AU8WmN8DOiFQTW34YZ6Oc3/NBl6
         HlkaGcpa28oXMt5GUXcHf59F6Jw5COJ1WthhElKZOmKP0nYco0pivtzqpO26/pGBLWio
         4Uyo6vmZIMk4D/O66FL46SUZBIgyf95+Kd58xC5XeB2BhZfhK0quv8KG6znsvUiKzrv6
         EcqIeJ+10VBL/KlHW0o6OXoFbsRyXpnwfvyIhvwpUNsrGMCSi68RaA80XgPkP4dtWCHh
         L8Rw==
X-Forwarded-Encrypted: i=1; AL+hErG9riXsnw9eOSkMn79KYISCcFvYU+280ytH7bThsZDW/Xz9K9wopsZK3K2nLPpuEaacGOpTRsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGay/rrn3yAVZzkQnvlNcaM6tXmQlMzbm/tO6qFegHi4frqK42P
	FxkWD6MqoU1JByMLcfMp25FAOgf+Z8QZm2E4xXwlpbvk/fJuL62kVvKGp6EeQEydIBO/
X-Gm-Gg: AZFdTZebIguWKfRCqgIgXB18uGTllc4kQBquWlPp/Ouc4C1Pc9Mn63bqEUa1+918bMd
	adLchoLGqq3Nvx7LdS6KgPJt7vmvDKN6rAtiNsP5fbQdjF0Aob37u4U7BOWO39sB1+fsMC/tNKz
	kgslisPXSvRQRsdYOnQGoM6XGPQKUUllzdWzYg0JC/tte8545fpyGEwp1UWhH2HqX2v2Fj4QHaP
	//kak93QZ3gvWWL6yep5aU7OsHX3cx5QmiTNVXX5HFDqo6FTDQ+Wg2Ed9xo5KGaGN5HG411ahFT
	tmFmZVbziMtbYxfuSwJs1tTrrTdEJ0EZIRlUB5yiHLXGKaxvC0bTI27HAIddYOMBHuh9n3YS7nh
	a2K3FhIaUIonYg19FzFJfq/7KaNKJcumsqFtVg1Wl6neW0+iiaEiRmoFsaiPRGEhlaIgDuEd9en
	wSb9t0VrV3uGs+JYHzeSviSeZ1Gc1BRBU+E6JTT/2aQv8I+JHQWO0aBFWw2vYTkKDzKsN4/l6ws
	F+0wzuTRMC5oBQErgqx0gxKmAKrIJFENCqiwL58mZ2LTcASbZ2sdG0H7QHWmxKfCn3LuDODACPk
	CI6THDkfHQAm26iAHhS3CMmNbKU9ZOGA
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-951ddaab6e7mr415490885a.2.1797707770430;
        Sat, 19 Dec 2026 11:16:10 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm184231285a.5.2026.12.19.11.16.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:16:10 -0800 (PST)
From: Xin Yi Hsu <xy@heapracer.io>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/sched: defer mini_Qdisc_pair publication until attach
Date: Sat, 19 Dec 2026 19:16:08 +0000
Message-ID: <20261219191608.130920-1-xy@heapracer.io>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

When replacing an attached ingress or clsact qdisc A with a new qdisc B,
qdisc_create() runs B's ->init() before qdisc_graft() destroys A.  Both
ingress_init() and clsact_init() currently initialize B's mini_Qdisc_pair
with p_miniq pointing directly at the device's live tcx_entry->miniq slot
and then call tcf_block_get_ext().  When B binds to an already-populated
shared block, tcf_chain0_head_change_cb_add() immediately invokes
mini_qdisc_pair_swap() on B (and subsequent concurrent lockless filter
updates arrive via tcf_chain0_head_change()), publishing B's embedded
mini_Qdisc into tcx_entry->miniq while A is still attached.

Because A and B are bound to different shared blocks, concurrent RTNL-less
filter requests on A's block (e.g. flower) serialize on A's block->lock
while B's initial callback in tcf_chain0_head_change_cb_add() runs under
B's chain0->filter_chain_lock and subsequent callbacks run under B's
block->lock (or B fails in qdisc_create() / qdisc_graft() and rolls back
via ->destroy() + qdisc_free_rcu()).  This aliases tcx_entry->miniq
across two Qdiscs and leads to:

1. A KASAN slab-use-after-free write in mini_qdisc_pair_swap(): A's
   lockless swap reads miniq_old pointing to B's embedded mini_Qdisc,
   waits in synchronize_rcu_expedited() (or is preempted) while B is
   aborted and freed via qdisc_free_rcu(), and then writes
   miniq_old->rcu_state = start_poll_synchronize_rcu() into the freed
   Qdisc slab.
2. Persistent filter blackholing: if B fails creation or grafting, B's
   ->destroy() clears tcx_entry->miniq to NULL even though A remains
   attached; conversely, on a successful replacement, qdisc_graft()
   destroys A after B's ->init(), clearing B's already-published
   tcx_entry->miniq to NULL.

Commit 84ad0af0bccd ("net/sched: qdisc_destroy() old ingress and clsact
Qdiscs before grafting") intended to prevent old and new qdiscs from
sharing the per-device miniq pointer, but could not prevent B from
publishing into it during ->init() before qdisc_graft() runs.

Fix this by keeping each newly initialized mini_Qdisc_pair pointed at a
private miniq_staging slot during ->init() while saving the destination
live slot in p_miniq_live.  Only after qdisc_graft() has destroyed the
old qdisc and grafted the new one does ->attach() invoke
mini_qdisc_pair_attach(), which under block->lock switches p_miniq to
p_miniq_live and publishes any staged mini_Qdisc.  (As before, there
remains a brief window between qdisc_destroy(old) and ->attach() where
tcx_entry->miniq is NULL, but replacement no longer leaves filters
persistently blackholed.)

If qdisc creation or grafting fails before ->attach(), ->destroy() only
touches the private miniq_staging slot, leaving the currently installed
qdisc's software tcx_entry->miniq slot undisturbed.  Keeping the 3-arg
mini_qdisc_pair_init() signature preserves backportability, and
mini_qdisc_pair_inited() becomes true in ->init() and remains true
whether or not ->attach() runs, preserving init/destroy rollback
symmetry.

Testing and tooling disclosure:
This bug was identified and analyzed with AI-assisted tooling and
reproduced on an unmodified v7.4-rc7 KASAN kernel without fault
injection.  This patch was built with W=1 (0 warnings) on v7.4-rc7 with
KASAN, PROVE_LOCKING, DEBUG_MUTEXES, and DEBUG_ATOMIC_SLEEP enabled, and
verified in QEMU/KVM across 20,000 replacement cycles of the private
unprivileged userns reproducer with no KASAN or lockdep warnings (kernel
selftests were not run).  The patch and changelog were drafted with AI
assistance and reviewed by the author.  Per
Documentation/process/security-bugs.rst, the reproducer is omitted here
and available privately to maintainers upon request.

Fixes: 51ab2994c387 ("net: sched: allow ingress and clsact qdiscs to share filter blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---

 include/net/sch_generic.h  |  5 +++++
 net/sched/sch_api.c        |  9 ++++++---
 net/sched/sch_generic.c    | 29 ++++++++++++++++++++++++++---
 net/sched/sch_ingress.c    | 17 +++++++++++++++++
 4 files changed, 54 insertions(+), 6 deletions(-)

diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
index 1acaadb3e2cf..c0e869ab4c97 100644
--- a/include/net/sch_generic.h
+++ b/include/net/sch_generic.h
@@ -1523,13 +1523,18 @@ static inline void mini_qdisc_qstats_cpu
 struct mini_Qdisc_pair {
 	struct mini_Qdisc miniq1;
 	struct mini_Qdisc miniq2;
+	/* Private staging slot before attach; __rcu only matches p_miniq. */
+	struct mini_Qdisc __rcu *miniq_staging;
 	struct mini_Qdisc __rcu **p_miniq;
+	struct mini_Qdisc __rcu **p_miniq_live;
 };
 
 void mini_qdisc_pair_swap(struct mini_Qdisc_pair *miniqp,
 			  struct tcf_proto *tp_head);
 void mini_qdisc_pair_init(struct mini_Qdisc_pair *miniqp, struct Qdisc *qdisc,
 			  struct mini_Qdisc __rcu **p_miniq);
+void mini_qdisc_pair_attach(struct mini_Qdisc_pair *miniqp,
+			    struct tcf_block *block);
 void mini_qdisc_pair_block_init(struct mini_Qdisc_pair *miniqp,
 				struct tcf_block *block);
 
diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index f36c41224bcc..75e027b58525 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -1217,14 +1217,17 @@ static int qdisc_graft(struct net_device
 		} else {
 			old = dev_graft_qdisc(dev_queue, NULL);
 
-			/* {ingress,clsact}_destroy() @old before grafting @new to avoid
-			 * unprotected concurrent accesses to net_device::miniq_{in,e}gress
-			 * pointer(s) in mini_qdisc_pair_swap().
+			/* {ingress,clsact}_destroy() @old before grafting and
+			 * attaching @new so @old clears tcx_entry->miniq and
+			 * unregisters its chain0 callbacks before @new takes
+			 * ownership of the slot via ->attach().
 			 */
 			qdisc_notify(net, skb, n, classid, old, new, extack);
 			qdisc_destroy(old);
 
 			dev_graft_qdisc(dev_queue, new);
+			if (new && new->ops->attach)
+				new->ops->attach(new);
 		}
 
 skip:
diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
index d2e0d20f3ba1..77499aa0642c 100644
--- a/net/sched/sch_generic.c
+++ b/net/sched/sch_generic.c
@@ -1626,8 +1626,10 @@ EXPORT_SYMBOL(psched_ppscfg_precompute);
 void mini_qdisc_pair_swap(struct mini_Qdisc_pair *miniqp,
 			  struct tcf_proto *tp_head)
 {
-	/* Protected with chain0->filter_chain_lock.
-	 * Can't access chain directly because tp_head can be NULL.
+	/* Initial cb_add runs under chain0->filter_chain_lock before attach;
+	 * subsequent swaps and cb_del hold block->lock, which also serializes
+	 * mini_qdisc_pair_attach().  Can't access chain directly because
+	 * tp_head can be NULL.
 	 */
 	struct mini_Qdisc *miniq_old =
 		rcu_dereference_protected(*miniqp->p_miniq, 1);
@@ -1679,6 +1681,27 @@ void mini_qdisc_pair_init(struct mini_Qd
 	miniqp->miniq2.cpu_qstats = qdisc->cpu_qstats;
 	miniqp->miniq1.rcu_state = get_state_synchronize_rcu();
 	miniqp->miniq2.rcu_state = miniqp->miniq1.rcu_state;
-	miniqp->p_miniq = p_miniq;
+	RCU_INIT_POINTER(miniqp->miniq_staging, NULL);
+	miniqp->p_miniq = &miniqp->miniq_staging;
+	miniqp->p_miniq_live = p_miniq;
 }
 EXPORT_SYMBOL(mini_qdisc_pair_init);
+
+/* Redirect an initialized mini_Qdisc_pair from its private staging slot to the
+ * live destination slot once the caller exclusively owns *p_miniq_live.
+ */
+void mini_qdisc_pair_attach(struct mini_Qdisc_pair *miniqp,
+			    struct tcf_block *block)
+{
+	struct mini_Qdisc *miniq;
+
+	mutex_lock(&block->lock);
+	miniq = rcu_dereference_protected(miniqp->miniq_staging,
+					  lockdep_is_held(&block->lock));
+	RCU_INIT_POINTER(miniqp->miniq_staging, NULL);
+	miniqp->p_miniq = miniqp->p_miniq_live;
+	if (miniq)
+		rcu_assign_pointer(*miniqp->p_miniq, miniq);
+	mutex_unlock(&block->lock);
+}
+EXPORT_SYMBOL(mini_qdisc_pair_attach);
diff --git a/net/sched/sch_ingress.c b/net/sched/sch_ingress.c
index c3e18bae8fbf..5ecab1b2048e 100644
--- a/net/sched/sch_ingress.c
+++ b/net/sched/sch_ingress.c
@@ -109,6 +109,13 @@ static int ingress_init(struct Qdisc *sc
 	return 0;
 }
 
+static void ingress_attach(struct Qdisc *sch)
+{
+	struct ingress_sched_data *q = qdisc_priv(sch);
+
+	mini_qdisc_pair_attach(&q->miniqp, q->block);
+}
+
 static void ingress_destroy(struct Qdisc *sch)
 {
 	struct ingress_sched_data *q = qdisc_priv(sch);
@@ -163,6 +170,7 @@ static struct Qdisc_ops ingress_qdisc_op
 	.priv_size		=	sizeof(struct ingress_sched_data),
 	.static_flags		=	TCQ_F_INGRESS | TCQ_F_CPUSTATS,
 	.init			=	ingress_init,
+	.attach			=	ingress_attach,
 	.destroy		=	ingress_destroy,
 	.dump			=	ingress_dump,
 	.ingress_block_set	=	ingress_ingress_block_set,
@@ -289,6 +297,14 @@ static int clsact_init(struct Qdisc *sch
 	return tcf_block_get_ext(&q->egress_block, sch, &q->egress_block_info, extack);
 }
 
+static void clsact_attach(struct Qdisc *sch)
+{
+	struct clsact_sched_data *q = qdisc_priv(sch);
+
+	mini_qdisc_pair_attach(&q->miniqp_ingress, q->ingress_block);
+	mini_qdisc_pair_attach(&q->miniqp_egress, q->egress_block);
+}
+
 static void clsact_destroy(struct Qdisc *sch)
 {
 	struct bpf_mprog_entry *ingress_entry, *egress_entry;
@@ -339,6 +355,7 @@ static struct Qdisc_ops clsact_qdisc_ops
 	.priv_size		=	sizeof(struct clsact_sched_data),
 	.static_flags		=	TCQ_F_INGRESS | TCQ_F_CPUSTATS,
 	.init			=	clsact_init,
+	.attach			=	clsact_attach,
 	.destroy		=	clsact_destroy,
 	.dump			=	ingress_dump,
 	.ingress_block_set	=	clsact_ingress_block_set,
-- 
2.47.0
