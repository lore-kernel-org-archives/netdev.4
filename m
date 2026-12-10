Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882162;
	b=w8JJfTD8IX/OTJnfJEt4jsjybcfdGga+y8w/fa9xHWIgEKI90/ta+smDmiZCVf7riRMm
	 RNyaO5BDD/LvP9uX1sZ/YAQ13rEX+BC+styd1US7l9vpUd7hC7URjzoOsAmie2oYcNZt5
	 jXLm9CxaNL22WItKTzhQsfWX+YvVPuL2nUGJNJPAJIgQS66/lMsV1K1yulsqjwL38cphI
	 ZXRW6krtBeyWhKereE6VUY/Hj6uF8WI3+VX/krQV9xmPSiDFzh0sKXttpuZKkRi6GHd4G
	 rjOCHv+hUltCUjtbvAnSSQRAs8lizDXcjfVYL22SJC6x+bRsYred2nJi8HzFBV3qVOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qzHzFMR5dPPM8GRfgiE6+34z6RkHEsTeoq9F1WHduYU=;
	b=tvf2aUaffcH8xizI8HHbhV2bL6TLloXte/7VVxZdBpkFRbKI3UC3B5+aitbTqLs6On9p
	 sxp91voWRHdejvuRlMEb/k7BxjzCpCd/DTZg6akivdb7SUFCIfUhaOpJYa9sM2tcoIFpj
	 CWBBevrbwKzlG4EuboCyJzRQWugS0KSF/pvMeqEdSx0nzhaC8RHQZvF59uwXRhLL5Dcf9
	 aWhl/2LHr2aN43VycyJ7u+XQ+Jza1M25cR/dzJwWb3HRDXyeOzbppa3Md1x4QUT9K2Hjx
	 Db7o0c+tCpxPyBzEnY3R8NPXX3hp7elPHAdjQNpbIlruHffGASwCm9iiU7UCt5JGh0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=GBiB00Yd;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E458606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E458606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=GBiB00Yd
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f034f191cbso450017e0c.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 21:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796882160; x=1797486960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qzHzFMR5dPPM8GRfgiE6+34z6RkHEsTeoq9F1WHduYU=;
        b=GBiB00Ydcu9t0VQjLBtuNIlKsoy2aJWSnav6U0uloEhBeJbi7drnkjuWt9bIe8JYUc
         TFeKE89f9lR1+9Ma2Ze0A1uCjtbFkmY0mouHro/TaIF4HXirczUklfR98j5kTWewNgPu
         OzC1C7lm6v+xQED7GbL86Y6MYTsXNk2ykgWa0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882160; x=1797486960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qzHzFMR5dPPM8GRfgiE6+34z6RkHEsTeoq9F1WHduYU=;
        b=D6pFBVx+Kj7Or4Uuyfg6yI45AP2cA0Ptmr/1mOsln8rqr1pvAoUuEj2AeZ50/LzSEq
         HrlJ+1dfg96gT1VwBJTGK9x5/Ro/D2IRwUyZJQ742yZvQwT+JLe159ExEcVtLWXLTYd2
         jw8M1+YUlwBM6GOmn5v1Bh2ENV0Kk3Ghct3Zn/Pm08ltnrqPHIUoJYOEucUDJICNlxl+
         dxYhN85/PaH+2ifweugCEFc19IgxBjCqceYh23hfKrjWmOt90TRGB5DefjSd8rny5seB
         EL7S+9DL7FALYImYwhLeH/SViiIgK1EjJKERu7Hj362ZZ9hYdGtuJUAP6H0c2pZk78OG
         0+Vw==
X-Gm-Message-State: AB4q+uEkSg5Bt02hamgyPB4tyOmHbLOz0ZZm8sBue3IqMT7+9lyyl0Tl
	AHj0jhH09VKjknkqfGbL907Ubw2JrvgBWbpg0KeS2zpbbvqjdTStx6gzgdWv0CGOG2gyvvcoSiR
	RCSfJhA==
X-Gm-Gg: AZFdTZf+IWxBOsYLKLuk0UM0C5zRnWhzsCC3YM13svsuSPlwdXeYN+0AaNKoWksL22d
	i3kN+QtG47AEdk40tc7PDc2H7LqGySTK4QvP6tkWIXkKO4RmP090qjF+nz305PxuYMBOxR8THNQ
	h1zNezfmk+KS4/Qvuplbci5x+e85erYwi8zWI2ALbHS3BtyphHsPY/lInQKOVYnVmHCL9cSX3XF
	Fv3AfslqtLO63nXbebC8f+tr8W/hT2JALzhJdoo3AQgewdw8HpYBtW4Xie5/Iobo4IruhkPvEpw
	/K2DnalQfFpAexnJ0vlFTez6SM2s4mQ/PwP0yfBkVItoLxQyx7MUA988FgF+eZJ+EfJE5zBFGEd
	ruTelgWTlWQ8R3hxKsBiSqVwi9tlm6Z4K9a73AMCS207udWlW/r43Egx8khgMPnOGzAZokXg3Yd
	D2D+5gCG8I3O4uvmwXgYUWYruNGbwNyzFdszum47iUYDKW6HUdasKzlNfJnLqmeoD/QphX/WwuC
	o6KQPodXYj+4UPPD8jB/rWvewtvznO/dUEdjJLNWSKmKxCv5hV7KX8KMD7sQsAKc8QEZK8IAYQa
	EDYNwnNjsoUM9t0ZITfmXe9dc1Yhqdv8TmHGFFYmkmZMAVhKQsUHCSWpNo4JjuO5c72cMpkKBK4
	lKPzFy1rOAfgmQzot27vgYpHduW7SzxUAQ871w5BSJg/124Taj7+COj6bxFcPUIQgFerdc2i4tx
	kRxzy1R03DR88ws7Ruj6mwNCq5J40xrgK7UtQre7aZYXb2fDItRioGalAFE3lFqQ3sOncQCAkQ5
	slCEvjHCzNvCQ==
X-Received: by 2002:ac5:cdeb:0:b0:5f0:42dd:c464 with SMTP id 71dfb90a1353d-5f05bd53a19mr641207e0c.2.1796882159366;
        Wed, 09 Dec 2026 21:55:59 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0530ad2dbsm1582187e0c.17.2026.12.09.21.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:55:57 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	cake@lists.bufferbloat.net,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v17 3/4] net/sched: cap the accounted backlog before it can wrap
Date: Thu, 10 Dec 2026 00:55:18 -0500
Message-ID: <QDISC-BA27.v17.r0.20261210000809-3@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
References: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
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

The issue: every built-in qdisc that books into the shared 32-bit
sch->qstats.backlog can be made to wrap it.  A size table inflates
qdisc_pkt_len() to QDISC_PKT_LEN_MAX, and a BIG TCP aggregate adds the
headers replicated per segment, so a few thousand packets wrap the
counter.  An AQM then reads a small backlog and drops the wrong flow; in
fq_codel it can pick an empty flow and dereference NULL.

The Fix: drop at enqueue once the stored backlog cannot represent the
packet's accounted length.  QDISC_MAX_BACKLOG leaves room for one packet
and a netem duplicate of it; a larger wire estimate is tested against the
room that remains.  The writers below the ceiling saturate so its
precondition holds, and the tree reconciliation stays modular, so a child
that compensates before its parent has booked still cancels.

An offloaded qdisc is exempt, because its counter carries hardware bytes
the core does not own.  The test is coarse on purpose: it keys on
TCQ_F_OFFLOADED, not on whether the counter holds hardware bytes right
now.  An exact latch would have to follow the driver's own writes to the
counter, and the stats path still makes those; that is a separate change.

Qdiscs that book into per-CPU statistics are outside the ceiling too: the
shared counter stays zero there, the per-CPU counters are stats-only, and
no AQM reads them.

htb_init() reaches the same state through htb_offload(), so it needs no
second setter.

taprio mirrors its child's net change, so it rebuilds from the children
plus the packets it parks on itself in ->dump(), reporting one qlen and
backlog sample.  htb bumps q->overlimits, which htb_dump() copies over the
qstats field.

Software and txtime-assist taprio keep that mirror live, clamped to [0,
QDISC_MAX_BACKLOG] and resynced at dump, at graft, before the guard
refuses, and before a descendant's split reservation is refused. Full-
offload taprio publishes nothing and keeps a zero counter, like mq and
mqprio; it is not marked TCQ_F_NO_BACKLOG because a qdisc's flag is static
while taprio's mirror is live in two of its three modes.

A splitting child that crosses a software taprio therefore reads a
snapshot that can lag the last update by one window: that can mis-admit or
wrongly refuse a split within the window, but it cannot read a counter
wrapped low and refuse a split that has room.

The ancestor-room check covers a split whose segments would grow an
ancestor past the room: tbf, dualpi2 and netem's corrupt split here; cake
gets it in the next patch.  It reserves two copies, because a duplicate
books its clone twice.

Some context: qdisc_pkt_len() stays truthful, so BPF wire_len, act_police
and the HTB/TBF shapers read the real length.

Nine user-visible changes come with it.  netem books the original before
its duplicate clone re-enters the root, and plug's limit test counts
qdisc_pkt_len(), so it follows a size table.  hhf and skbprio reconcile
the packet they evict on the CN path.  taprio refuses a pass-through child
it cannot mirror, and netem refuses its duplicate when an ancestor has no
room, counting it in overlimits.

taprio stops counting a child's drops as its own and reports qlen and
backlog from the child mirror. red tests its child's counter as well as
its own, since it feeds that backlog into its average. A corrupt-split GSO
under duplication now yields the split plus exactly one clone: its re-
entering tail segments can no longer be duplicated again.

Conditions to recreate the bug:
  # Attach a held tun fd with TUNSETIFF(IFF_TUN | IFF_NO_PI |
  # IFF_BACKPRESSURE) and never read it, so the tx queue stays stopped and
  # the packets park in the root qdisc, then:
  ip link set tun0 txqueuelen 32 up
  ip addr add 10.99.0.1/24 dev tun0
  tc qdisc add dev tun0 root handle 1: stab overhead 2000000000 \
      fq_codel flows 1 limit 20000 ecn
  # send 6000 packets: the counter wraps and the unfixed kernel reports
  # a wrapped backlog, while the fixed one drops at the ceiling.  Setup
  # needs CAP_NET_ADMIN in a user namespace of its own (unshare -Urn); the
  # payload itself does not.

Fixes: 175f9c1bba9b ("net_sched: Add size table for qdiscs")
Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/20260818101130.16203-1-jhs@mojatatu.com/
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260818101130.16203-1-jhs@mojatatu.com
Link: https://lore.kernel.org/netdev/CANn89iLfMJV7ancKH1Gjzzm7ZUG-gKcrczkJjJEWN5sCuWd-ug@mail.gmail.com/
Link: https://lore.kernel.org/netdev/CANn89i+GOFH_8g+vSV0jUj0aBqLYVWuFOrHuDggZu9kPC_m6tQ@mail.gmail.com/
Link: https://lore.kernel.org/netdev/87a4oottcj.fsf@toke.dk/
Link: https://lore.kernel.org/netdev/87pkxks68f.fsf@toke.dk/
Link: https://lore.kernel.org/netdev/179231932946.3135.7497478990186385688@kernel.org/
Link: https://lore.kernel.org/netdev/179269577131.3135.3967915390403138015@kernel.org/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v16 -> v17 (Sashiko review of the v16 posting:
https://sashiko.dev/#/patchset/QDISC-BA27.v16.r0.20261205113823%40mojatatu.com):
  - Requeue a GSO segment list with a saturating add; the enqueue ceiling
    cannot bound a requeue that adds pkt_len per segment.  (gemini 3/4,
    High)
  - Do not publish the taprio mirror in full-offload mode: that data path
    bypasses taprio, so nothing would ever decrement the value.  (gemini
    3/4, High)
  - Clamp the taprio mirror and resync at the ceiling, and refuse at the
    boundary, so a saturated mirror reads as full rather than "there is
    room".  (gemini 3/4, Medium)
  - Unbook netem's NET_XMIT_CN drop modulo instead of clamping, so a
    temporarily wrapped child counter cancels.  (gemini 3/4, Medium)
  - Refuse a pass-through child (multiq) under taprio; the mirror cannot
    see its subtree.  (gemini 3/4, Medium)
  - Skip netem's duplicate reservation when an ancestor has no room, and
    account the refused duplicate like the split refusal.  (gemini 3/4,
    Medium)
  - Exempt an offloaded tbf from the split self-check, let the ancestor
    walk apply its own per-parent exemption, and read the qdisc flags with
    READ_ONCE.  (gemini 3/4)
  - Refuse the netem duplicate with the sibling's overlimit accounting
    and drop reason, deferring its free.
  - sfq computes its signed net change in s64.
  - Keep qdisc_offload_dump_helper() at upstream's clear/probe/set shape
    and route its flag updates through the compare-and-swap helpers.


 include/net/pkt_sched.h   |   3 +-
 include/net/sch_generic.h |  96 +++++++++++++++++-
 net/sched/sch_api.c       |  62 +++++++++++-
 net/sched/sch_cake.c      |   9 +-
 net/sched/sch_cbs.c       |   6 ++
 net/sched/sch_choke.c     |   6 ++
 net/sched/sch_codel.c     |  16 +--
 net/sched/sch_drr.c       |   6 ++
 net/sched/sch_dualpi2.c   |  42 +++++++-
 net/sched/sch_etf.c       |   6 ++
 net/sched/sch_ets.c       |   6 ++
 net/sched/sch_fifo.c      |  15 ++-
 net/sched/sch_fq.c        |   6 ++
 net/sched/sch_fq_codel.c  |  11 ++-
 net/sched/sch_fq_pie.c    |   3 +-
 net/sched/sch_generic.c   |  14 ++-
 net/sched/sch_gred.c      |   9 ++
 net/sched/sch_hfsc.c      |   6 ++
 net/sched/sch_hhf.c       |  23 ++++-
 net/sched/sch_htb.c       |  15 ++-
 net/sched/sch_mq.c        |   2 +-
 net/sched/sch_mqprio.c    |   2 +-
 net/sched/sch_multiq.c    |   2 +
 net/sched/sch_netem.c     | 117 ++++++++++++++++++++--
 net/sched/sch_pie.c       |   3 +-
 net/sched/sch_plug.c      |   3 +-
 net/sched/sch_prio.c      |   6 ++
 net/sched/sch_qfq.c       |   6 ++
 net/sched/sch_red.c       |  10 ++
 net/sched/sch_sfb.c       |   6 ++
 net/sched/sch_sfq.c       |  14 ++-
 net/sched/sch_skbprio.c   |  19 +++-
 net/sched/sch_taprio.c    | 198 ++++++++++++++++++++++++++++++++++----
 net/sched/sch_tbf.c       |  34 ++++++-
 34 files changed, 711 insertions(+), 71 deletions(-)

diff --git a/include/net/pkt_sched.h b/include/net/pkt_sched.h
index 90d3e7943b19..d24e52ef1f43 100644
--- a/include/net/pkt_sched.h
+++ b/include/net/pkt_sched.h
@@ -12,7 +12,6 @@
 
 #define DEFAULT_TX_QUEUE_LEN	1000
 #define STAB_SIZE_LOG_MAX	30
-#define QDISC_PKT_LEN_MAX	(1 << 20)	/* 1 MiB */
 
 struct qdisc_walker {
 	int	stop;
@@ -290,7 +289,7 @@ static inline void qdisc_warn_nonwc(const char *txt, struct Qdisc *qdisc)
 	if (!(qdisc->flags & TCQ_F_WARN_NONWC)) {
 		pr_warn("%s: %s qdisc %X: is non-work-conserving?\n",
 			txt, qdisc->ops->id, qdisc->handle >> 16);
-		qdisc->flags |= TCQ_F_WARN_NONWC;
+		qdisc_flag_set(qdisc, TCQ_F_WARN_NONWC);
 	}
 }
 
diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
index 1acaadb3e2cf..e53602d56541 100644
--- a/include/net/sch_generic.h
+++ b/include/net/sch_generic.h
@@ -92,6 +92,7 @@ struct Qdisc {
 #define TCQ_F_NOLOCK		0x100 /* qdisc does not require locking */
 #define TCQ_F_OFFLOADED		0x200 /* qdisc is offloaded to HW */
 #define TCQ_F_DEQUEUE_DROPS	0x400 /* ->dequeue() can drop packets in q->to_free */
+#define TCQ_F_NO_BACKLOG	0x800 /* does not book qstats.backlog */
 
 	u32			limit;
 	const struct Qdisc_ops	*ops;
@@ -142,6 +143,31 @@ struct Qdisc {
 	long privdata[] ____cacheline_aligned;
 };
 
+/* flags is read and written from different contexts (a dump, a parent's
+ * dequeue); a plain read-modify-write can lose a bit to an interleaved
+ * writer, so TCQ_F_OFFLOADED and TCQ_F_NO_BACKLOG go through a
+ * compare-and-swap.
+ */
+static inline void qdisc_flag_set(struct Qdisc *q, unsigned int flag)
+{
+	unsigned int old, new;
+
+	do {
+		old = READ_ONCE(q->flags);
+		new = old | flag;
+	} while (cmpxchg(&q->flags, old, new) != old);
+}
+
+static inline void qdisc_flag_clear(struct Qdisc *q, unsigned int flag)
+{
+	unsigned int old, new;
+
+	do {
+		old = READ_ONCE(q->flags);
+		new = old & ~flag;
+	} while (cmpxchg(&q->flags, old, new) != old);
+}
+
 static inline void qdisc_refcount_inc(struct Qdisc *qdisc)
 {
 	if (qdisc->flags & TCQ_F_BUILTIN)
@@ -321,6 +347,13 @@ struct Qdisc_ops {
 	int			(*init)(struct Qdisc *sch, struct nlattr *arg,
 					struct netlink_ext_ack *extack);
 	void			(*reset)(struct Qdisc *);
+	/* Rebuild qstats.backlog/q.qlen from the queues -- a mirror parent
+	 * that samples its children's counters.  Called with the qdisc
+	 * lock held, before a backlog-room refusal is final: a child's
+	 * ->change()/->reset() can move the mirrored value with no callback
+	 * into the parent.
+	 */
+	void			(*reconcile_backlog)(struct Qdisc *sch);
 	void			(*destroy)(struct Qdisc *);
 	int			(*change)(struct Qdisc *sch,
 					  struct nlattr *arg,
@@ -734,7 +767,9 @@ void qdisc_reset(struct Qdisc *qdisc);
 void qdisc_destroy(struct Qdisc *qdisc);
 void qdisc_put(struct Qdisc *qdisc);
 void qdisc_put_unlocked(struct Qdisc *qdisc);
-void qdisc_tree_reduce_backlog(struct Qdisc *qdisc, int n, int len);
+void qdisc_tree_reduce_backlog(struct Qdisc *qdisc, int n, s64 len);
+/* Is there room for @extra more bytes on every ancestor of @sch? */
+bool qdisc_ancestors_backlog_room(struct Qdisc *sch, u64 extra);
 
 static inline void dev_reset_queue(struct net_device *dev,
 				   struct netdev_queue *dev_queue,
@@ -775,7 +810,7 @@ static inline int
 qdisc_offload_dump_helper(struct Qdisc *q, enum tc_setup_type type,
 			  void *type_data)
 {
-	q->flags &= ~TCQ_F_OFFLOADED;
+	qdisc_flag_clear(q, TCQ_F_OFFLOADED);
 	return 0;
 }
 
@@ -915,6 +950,31 @@ static inline unsigned int qdisc_pkt_len(const struct sk_buff *skb)
 	return qdisc_skb_cb(skb)->pkt_len;
 }
 
+#define QDISC_PKT_LEN_MAX	BIT(20)	/* 1 MiB */
+
+/* Room for a 1 MiB packet and a netem duplicate of it. */
+#define QDISC_MAX_BACKLOG	(U32_MAX - 2 * QDISC_PKT_LEN_MAX)
+
+/* Would this packet's accounted length wrap sch->qstats.backlog?  GSO can
+ * exceed QDISC_PKT_LEN_MAX, so compare against the real headroom; an
+ * offloaded counter carries hardware bytes the core does not own.
+ */
+static inline bool qdisc_backlog_overflow(const struct Qdisc *sch,
+					  const struct sk_buff *skb)
+{
+	u32 len = qdisc_pkt_len(skb);
+	u32 backlog;
+
+	if (unlikely(READ_ONCE(sch->flags) & TCQ_F_OFFLOADED))
+		return false;
+
+	backlog = READ_ONCE(sch->qstats.backlog);
+	if (likely(len <= QDISC_PKT_LEN_MAX))
+		return backlog >= QDISC_MAX_BACKLOG;
+	/* The duplicate a netem child books means one enqueue can add twice. */
+	return (u64)backlog + 2 * (u64)len > U32_MAX;
+}
+
 static inline unsigned int qdisc_pkt_segs(const struct sk_buff *skb)
 {
 	u32 pkt_segs = qdisc_skb_cb(skb)->pkt_segs;
@@ -991,13 +1051,28 @@ static inline void qdisc_bstats_update(struct Qdisc *sch,
 
 static inline void qstats_backlog_sub(struct Qdisc *sch, u32 val)
 {
-	WRITE_ONCE(sch->qstats.backlog, sch->qstats.backlog - val);
+	u32 backlog = READ_ONCE(sch->qstats.backlog);
+
+	/* Saturate: an offload update can leave the counter short. */
+	WRITE_ONCE(sch->qstats.backlog, backlog > val ? backlog - val : 0);
+}
+
+/* Apply a signed net change: positive removes, negative grows. */
+static inline void qdisc_qstats_backlog_apply(struct Qdisc *sch, s64 delta)
+{
+	u32 backlog = READ_ONCE(sch->qstats.backlog);
+
+	WRITE_ONCE(sch->qstats.backlog, (u32)(backlog - delta));
 }
 
 static inline void qdisc_qstats_backlog_dec(struct Qdisc *sch,
 					    const struct sk_buff *skb)
 {
-	qstats_backlog_sub(sch, qdisc_pkt_len(skb));
+	u32 backlog = READ_ONCE(sch->qstats.backlog);
+	u32 len = qdisc_pkt_len(skb);
+
+	/* An offload update can leave the counter short; saturate. */
+	WRITE_ONCE(sch->qstats.backlog, backlog > len ? backlog - len : 0);
 }
 
 static inline void qdisc_qstats_cpu_backlog_dec(struct Qdisc *sch,
@@ -1011,6 +1086,19 @@ static inline void qstats_backlog_add(struct Qdisc *sch, u32 val)
 	WRITE_ONCE(sch->qstats.backlog, sch->qstats.backlog + val);
 }
 
+/* The enqueue guard bounds what one enqueue may book, but a requeue adds a
+ * whole GSO segment list at once.  Saturate that path so the counter can
+ * never wrap; a saturated value still blocks further enqueues until the
+ * counter drains below the ceiling.
+ */
+static inline void qstats_backlog_add_saturating(struct Qdisc *sch, u32 val)
+{
+	u32 backlog = READ_ONCE(sch->qstats.backlog);
+
+	WRITE_ONCE(sch->qstats.backlog,
+		   backlog > U32_MAX - val ? U32_MAX : backlog + val);
+}
+
 static inline void qdisc_qstats_backlog_inc(struct Qdisc *sch,
 					    const struct sk_buff *skb)
 {
diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index f36c41224bcc..265edfb46634 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -844,7 +844,7 @@ static int qdisc_alloc_handle(struct net_device *dev, u32 *handlep)
 	return 0;
 }
 
-void qdisc_tree_reduce_backlog(struct Qdisc *sch, int n, int len)
+void qdisc_tree_reduce_backlog(struct Qdisc *sch, int n, s64 len)
 {
 	const struct Qdisc_class_ops *cops;
 	unsigned long cl;
@@ -877,20 +877,74 @@ void qdisc_tree_reduce_backlog(struct Qdisc *sch, int n, int len)
 			cops->qlen_notify(sch, cl);
 		}
 		WRITE_ONCE(sch->q.qlen, sch->q.qlen - n);
-		qstats_backlog_sub(sch, len);
+		/* A pass-through parent never booked these bytes. */
+		if (!(READ_ONCE(sch->flags) & TCQ_F_NO_BACKLOG))
+			qdisc_qstats_backlog_apply(sch, len);
 		__qdisc_qstats_drop(sch, drops);
 	}
 	rcu_read_unlock();
 }
 EXPORT_SYMBOL(qdisc_tree_reduce_backlog);
 
+/* Room left for @extra bytes on every ancestor of @sch; a split's growth
+ * reaches them without passing their own enqueue guard.
+ */
+bool qdisc_ancestors_backlog_room(struct Qdisc *sch, u64 extra)
+{
+	struct Qdisc *p = sch;
+	u32 parentid;
+
+	if (!extra)
+		return true;
+
+	rcu_read_lock();
+	while ((parentid = p->parent)) {
+		if (parentid == TC_H_ROOT)
+			break;
+
+		/* Cross NOPARENT: a mirror parent still books the child's
+		 * growth.  A pass-through parent never books it, so its
+		 * counter cannot be pushed over by this delta.
+		 */
+		p = qdisc_lookup_rcu(qdisc_dev(p), TC_H_MAJ(parentid));
+		if (!p)
+			break;
+
+		/* Hardware bytes are not ours to bound. */
+		if (unlikely(READ_ONCE(p->flags) &
+			     (TCQ_F_OFFLOADED | TCQ_F_NO_BACKLOG)))
+			continue;
+
+		if (unlikely((u64)READ_ONCE(p->qstats.backlog) + extra >
+			     QDISC_MAX_BACKLOG)) {
+			/* A mirror parent's counter can lag a child's
+			 * ->change()/->reset(): the child's own tree reduce
+			 * stops at TCQ_F_NOPARENT.  Refresh before refusing
+			 * on a stale value.
+			 */
+			if (p->ops->reconcile_backlog) {
+				p->ops->reconcile_backlog(p);
+				if ((u64)READ_ONCE(p->qstats.backlog) + extra <=
+				    QDISC_MAX_BACKLOG)
+					continue;
+			}
+			rcu_read_unlock();
+			return false;
+		}
+	}
+	rcu_read_unlock();
+
+	return true;
+}
+EXPORT_SYMBOL(qdisc_ancestors_backlog_room);
+
 int qdisc_offload_dump_helper(struct Qdisc *sch, enum tc_setup_type type,
 			      void *type_data)
 {
 	struct net_device *dev = qdisc_dev(sch);
 	int err;
 
-	sch->flags &= ~TCQ_F_OFFLOADED;
+	qdisc_flag_clear(sch, TCQ_F_OFFLOADED);
 	if (!tc_can_offload(dev) || !dev->netdev_ops->ndo_setup_tc)
 		return 0;
 
@@ -899,7 +953,7 @@ int qdisc_offload_dump_helper(struct Qdisc *sch, enum tc_setup_type type,
 		return 0;
 
 	if (!err)
-		sch->flags |= TCQ_F_OFFLOADED;
+		qdisc_flag_set(sch, TCQ_F_OFFLOADED);
 
 	return err;
 }
diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 43b82c2b21ed..c555d51fd4ce 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -1783,6 +1783,13 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		return ret;
 	}
 
+	/* Drop before touching the hash or shaper state. */
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	/* choose flow to insert into */
 	b = cake_select_tin(sch, skb);
 	idx = cake_hash(b, skb, q->config->flow_mode, flow_override,
@@ -1982,7 +1989,7 @@ static s32 cake_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 
 	if (same_flow) {
 		qdisc_tree_reduce_backlog(sch, prev_qlen - 1,
-					  prev_backlog - len);
+					  (s64)prev_backlog - (s64)len);
 		return NET_XMIT_CN;
 	}
 	qdisc_tree_reduce_backlog(sch, prev_qlen, prev_backlog);
diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 1c93469c56e3..3c018ef70e23 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -92,6 +92,12 @@ static int cbs_child_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	unsigned int len = qdisc_pkt_len(skb);
 	int err;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	err = child->ops->enqueue(skb, child, to_free);
 	if (err != NET_XMIT_SUCCESS)
 		return err;
diff --git a/net/sched/sch_choke.c b/net/sched/sch_choke.c
index 73d3e673dc7b..9ce02273b624 100644
--- a/net/sched/sch_choke.c
+++ b/net/sched/sch_choke.c
@@ -215,6 +215,12 @@ static int choke_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	struct choke_sched_data *q = qdisc_priv(sch);
 	const struct red_parms *p = &q->parms;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	choke_skb_cb(skb)->keys_valid = 0;
 	/* Compute average queue usage (see RED) */
 	q->vars.qavg = red_calc_qavg(p, &q->vars, sch->q.qlen);
diff --git a/net/sched/sch_codel.c b/net/sched/sch_codel.c
index a1ba2e355f2d..78c5d72d6406 100644
--- a/net/sched/sch_codel.c
+++ b/net/sched/sch_codel.c
@@ -116,15 +116,17 @@ static struct sk_buff *codel_peek(struct Qdisc *sch)
 static int codel_qdisc_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 			       struct sk_buff **to_free)
 {
-	struct codel_sched_data *q;
+	struct codel_sched_data *q = qdisc_priv(sch);
 
-	if (likely(qdisc_qlen(sch) < sch->limit)) {
-		codel_set_enqueue_time(skb);
-		return qdisc_enqueue_tail(skb, sch);
+	if (unlikely(qdisc_qlen(sch) >= sch->limit) ||
+	    unlikely(qdisc_backlog_overflow(sch, skb))) {
+		WRITE_ONCE(q->drop_overlimit, q->drop_overlimit + 1);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
 	}
-	q = qdisc_priv(sch);
-	WRITE_ONCE(q->drop_overlimit, q->drop_overlimit + 1);
-	return qdisc_drop_reason(skb, sch, to_free, QDISC_DROP_OVERLIMIT);
+
+	codel_set_enqueue_time(skb);
+	return qdisc_enqueue_tail(skb, sch);
 }
 
 static const struct nla_policy codel_policy[TCA_CODEL_MAX + 1] = {
diff --git a/net/sched/sch_drr.c b/net/sched/sch_drr.c
index 8621d057edd9..eeef304f76a7 100644
--- a/net/sched/sch_drr.c
+++ b/net/sched/sch_drr.c
@@ -342,6 +342,12 @@ static int drr_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	struct drr_class *cl;
 	int err = 0;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	cl = drr_classify(skb, sch, &err);
 	if (cl == NULL) {
 		if (err & __NET_XMIT_BYPASS)
diff --git a/net/sched/sch_dualpi2.c b/net/sched/sch_dualpi2.c
index 79eba7209e3d..32645fe9609f 100644
--- a/net/sched/sch_dualpi2.c
+++ b/net/sched/sch_dualpi2.c
@@ -392,6 +392,7 @@ static int dualpi2_enqueue_skb(struct sk_buff *skb, struct Qdisc *sch,
 	struct dualpi2_skb_cb *cb;
 
 	if (unlikely(qdisc_qlen(sch) >= sch->limit) ||
+	    unlikely(qdisc_backlog_overflow(sch, skb)) ||
 	    unlikely((u64)q->memory_used + skb->truesize > q->memory_limit)) {
 		qdisc_qstats_overlimit(sch);
 		if (skb_in_l_queue(skb))
@@ -431,6 +432,20 @@ static int dualpi2_enqueue_skb(struct sk_buff *skb, struct Qdisc *sch,
 	return qdisc_enqueue_tail(skb, sch);
 }
 
+static void dualpi2_mark_overlimit(struct sk_buff *skb)
+{
+	tcf_set_qdisc_drop_reason(skb, QDISC_DROP_OVERLIMIT);
+}
+
+/* True when a segmented GSO packet fits without pushing this qdisc or an
+ * ancestor past the ceiling.
+ */
+static bool dualpi2_split_room(struct Qdisc *sch, u64 reserve)
+{
+	return (u64)READ_ONCE(sch->qstats.backlog) + reserve <= U32_MAX &&
+	       qdisc_ancestors_backlog_room(sch, reserve);
+}
+
 /* By default, dualpi2 will split GSO skbs into independent skbs and enqueue
  * each of those individually. This yields the following benefits, at the
  * expense of CPU usage:
@@ -467,6 +482,26 @@ static int dualpi2_qdisc_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		cnt = 0;
 		byte_len = 0;
 		orig_len = qdisc_pkt_len(skb);
+		{
+			struct sk_buff *seg;
+			u64 slen = 0;
+			u64 reserve;
+
+			skb_list_walk_safe(nskb, seg, next)
+				slen += seg->len;
+
+			/* The original was not booked on the ancestors yet,
+			 * and a duplicate can book a second copy.
+			 */
+			reserve = 2 * max_t(u64, slen, orig_len);
+			if (unlikely(!dualpi2_split_room(sch, reserve))) {
+				consume_skb(skb);
+				qdisc_qstats_overlimit(sch);
+				skb_list_walk_safe(nskb, seg, next)
+					dualpi2_mark_overlimit(seg);
+				return qdisc_drop_all(nskb, sch, to_free);
+			}
+		}
 		skb_list_walk_safe(nskb, nskb, next) {
 			skb_mark_not_on_list(nskb);
 
@@ -496,7 +531,8 @@ static int dualpi2_qdisc_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 			 * backlog, compensate this if any nskb is enqueued.
 			 */
 			qdisc_tree_reduce_backlog(sch, 1 - cnt,
-						  orig_len - byte_len);
+						  (s64)orig_len -
+						  (s64)byte_len);
 		}
 		consume_skb(skb);
 		return cnt > 0 ? NET_XMIT_SUCCESS : err;
@@ -797,7 +833,7 @@ static int dualpi2_change(struct Qdisc *sch, struct nlattr *opt,
 {
 	struct nlattr *tb[TCA_DUALPI2_MAX + 1];
 	struct dualpi2_sched_data *q;
-	int old_backlog;
+	u32 old_backlog;
 	int old_qlen;
 	int err;
 
@@ -941,7 +977,7 @@ static int dualpi2_change(struct Qdisc *sch, struct nlattr *opt,
 	WRITE_ONCE(q->c_head_ts, head_enqueue_time(sch));
 	WRITE_ONCE(q->l_head_ts, head_enqueue_time(q->l_queue));
 	qdisc_tree_reduce_backlog(sch, old_qlen - qdisc_qlen(sch),
-				  old_backlog - sch->qstats.backlog);
+				  (s64)old_backlog - (s64)sch->qstats.backlog);
 
 	sch_tree_unlock(sch);
 	return 0;
diff --git a/net/sched/sch_etf.c b/net/sched/sch_etf.c
index aaafcf640bc7..a534b11eadd0 100644
--- a/net/sched/sch_etf.c
+++ b/net/sched/sch_etf.c
@@ -168,6 +168,12 @@ static int etf_enqueue_timesortedlist(struct sk_buff *nskb, struct Qdisc *sch,
 	ktime_t txtime = nskb->tstamp;
 	bool leftmost = true;
 
+	if (unlikely(qdisc_backlog_overflow(sch, nskb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(nskb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	if (!is_packet_valid(sch, nskb)) {
 		report_sock_error(nskb, EINVAL,
 				  SO_EE_CODE_TXTIME_INVALID_PARAM);
diff --git a/net/sched/sch_ets.c b/net/sched/sch_ets.c
index 6cc902a03838..7f74f79ea6b6 100644
--- a/net/sched/sch_ets.c
+++ b/net/sched/sch_ets.c
@@ -420,6 +420,12 @@ static int ets_qdisc_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	struct ets_class *cl;
 	int err = 0;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	cl = ets_classify(skb, sch, &err);
 	if (!cl) {
 		if (err & __NET_XMIT_BYPASS)
diff --git a/net/sched/sch_fifo.c b/net/sched/sch_fifo.c
index 1b6388d50967..85c97e60032f 100644
--- a/net/sched/sch_fifo.c
+++ b/net/sched/sch_fifo.c
@@ -29,6 +29,12 @@ static int bfifo_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 static int pfifo_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 			 struct sk_buff **to_free)
 {
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	if (likely(sch->q.qlen < READ_ONCE(sch->limit)))
 		return qdisc_enqueue_tail(skb, sch);
 
@@ -43,6 +49,12 @@ static int pfifo_tail_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	if (unlikely(READ_ONCE(sch->limit) == 0))
 		return qdisc_drop(skb, sch, to_free);
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	if (likely(sch->q.qlen < READ_ONCE(sch->limit)))
 		return qdisc_enqueue_tail(skb, sch);
 
@@ -52,7 +64,8 @@ static int pfifo_tail_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	qdisc_qstats_drop(sch);
 	qdisc_enqueue_tail(skb, sch);
 
-	qdisc_tree_reduce_backlog(sch, 0, prev_backlog - sch->qstats.backlog);
+	qdisc_tree_reduce_backlog(sch, 0, (s64)prev_backlog -
+				  (s64)sch->qstats.backlog);
 	return NET_XMIT_CN;
 }
 
diff --git a/net/sched/sch_fq.c b/net/sched/sch_fq.c
index a282812c192e..03d06b65ed03 100644
--- a/net/sched/sch_fq.c
+++ b/net/sched/sch_fq.c
@@ -628,6 +628,12 @@ static int fq_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	u64 now;
 	u8 band;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	band = fq_prio2band(q->prio2band, skb->priority & TC_PRIO_MAX);
 	if (unlikely(q->band_pkt_count[band] >= sch->limit)) {
 		q->stat_band_drops[band]++;
diff --git a/net/sched/sch_fq_codel.c b/net/sched/sch_fq_codel.c
index e0fcda26ff62..68d508d622c1 100644
--- a/net/sched/sch_fq_codel.c
+++ b/net/sched/sch_fq_codel.c
@@ -201,6 +201,15 @@ static int fq_codel_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	}
 	idx--;
 
+	/* Drop before the flow is touched, so a dropped packet cannot
+	 * create or update flow state.
+	 */
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		q->drop_overlimit++;
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	codel_set_enqueue_time(skb);
 	flow = &q->flows[idx];
 	flow_queue_add(flow, skb);
@@ -243,7 +252,7 @@ static int fq_codel_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	 */
 	if (ret == idx) {
 		qdisc_tree_reduce_backlog(sch, prev_qlen - 1,
-					  prev_backlog - pkt_len);
+					  (s64)prev_backlog - (s64)pkt_len);
 		return NET_XMIT_CN;
 	}
 	qdisc_tree_reduce_backlog(sch, prev_qlen, prev_backlog);
diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
index a5e2a83efb67..358f245ee6f8 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -155,7 +155,8 @@ static int fq_pie_qdisc_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	memory_limited = q->memory_usage > q->memory_limit + skb->truesize;
 
 	/* Checks if the qdisc is full */
-	if (unlikely(qdisc_qlen(sch) >= sch->limit)) {
+	if (unlikely(qdisc_qlen(sch) >= sch->limit) ||
+	    unlikely(qdisc_backlog_overflow(sch, skb))) {
 		q->stats.overlimit++;
 		goto out;
 	} else if (unlikely(memory_limited)) {
diff --git a/net/sched/sch_generic.c b/net/sched/sch_generic.c
index d2e0d20f3ba1..67f5e60f1f9f 100644
--- a/net/sched/sch_generic.c
+++ b/net/sched/sch_generic.c
@@ -216,7 +216,10 @@ static inline void dev_requeue_skb(struct sk_buff *skb, struct Qdisc *q)
 			qdisc_qstats_cpu_qlen_inc(q);
 		} else {
 			q->qstats.requeues++;
-			qdisc_qstats_backlog_inc(q, skb);
+			/* A segment list re-adds pkt_len per segment, past what
+			 * the enqueue guard bounded; do not let it wrap.
+			 */
+			qstats_backlog_add_saturating(q, qdisc_pkt_len(skb));
 			qdisc_qlen_inc(q);
 		}
 
@@ -824,6 +827,15 @@ static int pfifo_fast_enqueue(struct sk_buff *skb, struct Qdisc *qdisc,
 	unsigned int pkt_len = qdisc_pkt_len(skb);
 	int err;
 
+	/* qdisc_clear_nolock() can strip TCQ_F_CPUSTATS on graft, after which
+	 * this books the shared (u32) backlog; guard it like the others.
+	 */
+	if (unlikely(qdisc_backlog_overflow(qdisc, skb))) {
+		qdisc_qstats_overlimit(qdisc);
+		return qdisc_drop_reason(skb, qdisc, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	err = skb_array_produce(q, skb);
 
 	if (unlikely(err)) {
diff --git a/net/sched/sch_gred.c b/net/sched/sch_gred.c
index f3d9a7252949..de96badff654 100644
--- a/net/sched/sch_gred.c
+++ b/net/sched/sch_gred.c
@@ -170,6 +170,15 @@ static int gred_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	unsigned long qavg = 0;
 	u16 dp = tc_index_to_dp(skb);
 
+	/* Per-VQ limits don't bound the total: every VQ adds into the
+	 * same u32 backlog, so check it before picking a VQ.
+	 */
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	if (dp >= t->DPs || (q = t->tab[dp]) == NULL) {
 		dp = t->def;
 
diff --git a/net/sched/sch_hfsc.c b/net/sched/sch_hfsc.c
index e64df0642923..8b7075b17a0d 100644
--- a/net/sched/sch_hfsc.c
+++ b/net/sched/sch_hfsc.c
@@ -1568,6 +1568,12 @@ hfsc_enqueue(struct sk_buff *skb, struct Qdisc *sch, struct sk_buff **to_free)
 	int err;
 	bool first;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	cl = hfsc_classify(skb, sch, &err);
 	if (cl == NULL) {
 		if (err & __NET_XMIT_BYPASS)
diff --git a/net/sched/sch_hhf.c b/net/sched/sch_hhf.c
index fca20c50c97c..6706b33ccadc 100644
--- a/net/sched/sch_hhf.c
+++ b/net/sched/sch_hhf.c
@@ -373,9 +373,16 @@ static int hhf_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		       struct sk_buff **to_free)
 {
 	struct hhf_sched_data *q = qdisc_priv(sch);
-	enum wdrr_bucket_idx idx;
+	unsigned int len = qdisc_pkt_len(skb);
 	struct wdrr_bucket *bucket;
 	unsigned int prev_backlog;
+	enum wdrr_bucket_idx idx;
+
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
 
 	idx = hhf_classify(skb, sch);
 
@@ -409,11 +416,21 @@ static int hhf_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	/* Return Congestion Notification only if we dropped a packet from this
 	 * bucket.
 	 */
-	if (hhf_drop(sch, to_free) == idx)
+	if (hhf_drop(sch, to_free) == idx) {
+		/* The parent does not book this packet on CN, so pass the net
+		 * change on instead.
+		 */
+		qdisc_tree_reduce_backlog(sch, 0,
+					  (s64)prev_backlog -
+					  (s64)sch->qstats.backlog -
+					  (s64)len);
 		return NET_XMIT_CN;
+	}
 
 	/* As we dropped a packet, better let upper stack know this. */
-	qdisc_tree_reduce_backlog(sch, 1, prev_backlog - sch->qstats.backlog);
+	qdisc_tree_reduce_backlog(sch, 1,
+				  (s64)prev_backlog -
+				  (s64)sch->qstats.backlog);
 	return NET_XMIT_SUCCESS;
 }
 
diff --git a/net/sched/sch_htb.c b/net/sched/sch_htb.c
index 1ba67b121de4..257fe5dfaf87 100644
--- a/net/sched/sch_htb.c
+++ b/net/sched/sch_htb.c
@@ -625,10 +625,19 @@ static inline void htb_deactivate(struct htb_sched *q, struct htb_class *cl)
 static int htb_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		       struct sk_buff **to_free)
 {
-	int ret;
-	unsigned int len = qdisc_pkt_len(skb);
 	struct htb_sched *q = qdisc_priv(sch);
-	struct htb_class *cl = htb_classify(skb, sch, &ret);
+	unsigned int len = qdisc_pkt_len(skb);
+	struct htb_class *cl;
+	int ret;
+
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		/* htb_dump() copies this over sch->qstats.overlimits. */
+		WRITE_ONCE(q->overlimits, q->overlimits + 1);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
+	cl = htb_classify(skb, sch, &ret);
 
 	if (cl == HTB_DIRECT) {
 		/* enqueue to helper queue */
diff --git a/net/sched/sch_mq.c b/net/sched/sch_mq.c
index 5a6b14557d85..d0756e4b1f31 100644
--- a/net/sched/sch_mq.c
+++ b/net/sched/sch_mq.c
@@ -99,7 +99,7 @@ int mq_init_common(struct Qdisc *sch, struct nlattr *opt,
 		qdisc->flags |= TCQ_F_ONETXQUEUE | TCQ_F_NOPARENT;
 	}
 
-	sch->flags |= TCQ_F_MQROOT;
+	sch->flags |= TCQ_F_MQROOT | TCQ_F_NO_BACKLOG;
 	return 0;
 }
 EXPORT_SYMBOL_NS_GPL(mq_init_common, "NET_SCHED_INTERNAL");
diff --git a/net/sched/sch_mqprio.c b/net/sched/sch_mqprio.c
index 6ced7008ef5c..1deec020ecca 100644
--- a/net/sched/sch_mqprio.c
+++ b/net/sched/sch_mqprio.c
@@ -424,7 +424,7 @@ static int mqprio_init(struct Qdisc *sch, struct nlattr *opt,
 	for (i = 0; i < TC_BITMASK + 1; i++)
 		netdev_set_prio_tc_map(dev, i, qopt->prio_tc_map[i]);
 
-	sch->flags |= TCQ_F_MQROOT;
+	sch->flags |= TCQ_F_MQROOT | TCQ_F_NO_BACKLOG;
 	return 0;
 }
 
diff --git a/net/sched/sch_multiq.c b/net/sched/sch_multiq.c
index 66df30939aa5..b58e9454345b 100644
--- a/net/sched/sch_multiq.c
+++ b/net/sched/sch_multiq.c
@@ -255,6 +255,8 @@ static int multiq_init(struct Qdisc *sch, struct nlattr *opt,
 	for (i = 0; i < q->max_bands; i++)
 		q->queues[i] = &noop_qdisc;
 
+	sch->flags |= TCQ_F_NO_BACKLOG;
+
 	return multiq_tune(sch, opt, extack);
 }
 
diff --git a/net/sched/sch_netem.c b/net/sched/sch_netem.c
index 1dc2924890eb..f68de7be2d56 100644
--- a/net/sched/sch_netem.c
+++ b/net/sched/sch_netem.c
@@ -446,10 +446,39 @@ static struct sk_buff *netem_segment(struct sk_buff *skb, struct Qdisc *sch,
 		qdisc_drop(skb, sch, to_free);
 		return NULL;
 	}
+
 	consume_skb(skb);
 	return segs;
 }
 
+static void netem_mark_overlimit(struct sk_buff *skb)
+{
+	tcf_set_qdisc_drop_reason(skb, QDISC_DROP_OVERLIMIT);
+}
+
+/* The split replicates headers per segment, so the sum outgrows what the
+ * guard admitted; refuse it if an ancestor has no room.
+ */
+static bool netem_split_over_ceiling(struct Qdisc *sch,
+				     const struct sk_buff *skb,
+				     const struct sk_buff *segs,
+				     unsigned int prev_len)
+{
+	const struct sk_buff *seg;
+	u64 slen, reserve;
+
+	slen = skb ? skb->len : 0;
+	for (seg = segs; seg; seg = seg->next)
+		slen += seg->len;
+
+	/* The original was not booked on the ancestors yet, and a
+	 * duplicate can book a second copy of the segment sum.
+	 */
+	reserve = 2 * max_t(u64, slen, prev_len);
+	return (u64)READ_ONCE(sch->qstats.backlog) + reserve > U32_MAX ||
+	       !qdisc_ancestors_backlog_room(sch, reserve);
+}
+
 /*
  * Insert one skb into qdisc.
  * Note: parent depends on return value to account for queue length.
@@ -467,6 +496,12 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	unsigned int prev_len = qdisc_pkt_len(skb);
 	int count = 1;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	/* Do not fool qdisc_drop_all() */
 	skb->prev = NULL;
 
@@ -517,6 +552,8 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	 */
 	if (q->corrupt && q->corrupt >= get_crandom(&q->corrupt_cor, &q->prng)) {
 		if (skb_is_gso(skb)) {
+			struct sk_buff *seg;
+
 			skb = netem_segment(skb, sch, to_free);
 			if (!skb) {
 				WRITE_ONCE(q->allocation_errors, q->allocation_errors + 1);
@@ -526,6 +563,25 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 			segs = skb->next;
 			skb_mark_not_on_list(skb);
 			qdisc_skb_cb(skb)->pkt_len = skb->len;
+
+			if (unlikely(netem_split_over_ceiling(sch, skb, segs,
+							      prev_len))) {
+				if (skb2) {
+					netem_mark_overlimit(skb2);
+					__qdisc_drop(skb2, to_free);
+				}
+				qdisc_qstats_overlimit(sch);
+				qdisc_drop_reason(skb, sch, to_free,
+						  QDISC_DROP_OVERLIMIT);
+				while (segs) {
+					seg = segs->next;
+					skb_mark_not_on_list(segs);
+					qdisc_drop_reason(segs, sch, to_free,
+							  QDISC_DROP_OVERLIMIT);
+					segs = seg;
+				}
+				return NET_XMIT_DROP;
+			}
 		}
 
 		skb = skb_unclone_full(skb, GFP_ATOMIC);
@@ -537,7 +593,8 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		if (skb_linearize(skb) ||
 		    (skb->ip_summed == CHECKSUM_PARTIAL && skb_checksum_help(skb))) {
 			WRITE_ONCE(q->allocation_errors, q->allocation_errors + 1);
-			qdisc_drop(skb, sch, to_free);
+			qdisc_drop_reason(skb, sch, to_free,
+					  QDISC_DROP_GENERIC);
 			skb = NULL;
 			goto finish_segs;
 		}
@@ -550,11 +607,17 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	}
 
 	if (unlikely(sch->q.qlen >= sch->limit)) {
+		struct sk_buff *seg;
+
 		/* re-link segs, so that qdisc_drop_all() frees them all */
 		skb->next = segs;
+		for (seg = skb; seg; seg = seg->next)
+			tcf_set_qdisc_drop_reason(seg, QDISC_DROP_OVERLIMIT);
 		qdisc_drop_all(skb, sch, to_free);
-		if (skb2)
+		if (skb2) {
+			tcf_set_qdisc_drop_reason(skb2, QDISC_DROP_OVERLIMIT);
 			__qdisc_drop(skb2, to_free);
+		}
 		return NET_XMIT_DROP;
 	}
 
@@ -567,8 +630,25 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		struct Qdisc *rootq = qdisc_root_bh(sch);
 
 		skb2->tc_depth++; /* prevent duplicating a dup... */
-		rootq->enqueue(skb2, rootq, to_free);
-		skb2 = NULL;
+		/* The clone re-enters before this packet is booked; pre-book
+		 * it so a guard cannot admit two, and undo below.  The
+		 * reservation must not push an ancestor past the ceiling.
+		 */
+		if (unlikely(!qdisc_ancestors_backlog_room(sch, prev_len))) {
+			netem_mark_overlimit(skb2);
+			__qdisc_drop(skb2, to_free);
+			qdisc_qstats_overlimit(sch);
+			skb2 = NULL;
+		} else {
+			qstats_backlog_add_saturating(sch, prev_len);
+			qdisc_qlen_inc(sch);
+			qdisc_tree_reduce_backlog(sch, 0, -(s64)prev_len);
+			rootq->enqueue(skb2, rootq, to_free);
+			qdisc_tree_reduce_backlog(sch, 0, prev_len);
+			qstats_backlog_sub(sch, prev_len);
+			qdisc_qlen_dec(sch);
+			skb2 = NULL;
+		}
 	}
 
 	qdisc_qstats_backlog_inc(sch, skb);
@@ -643,8 +723,10 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	}
 
 finish_segs:
-	if (skb2)
+	if (skb2) {
+		tcf_set_qdisc_drop_reason(skb2, QDISC_DROP_GENERIC);
 		__qdisc_drop(skb2, to_free);
+	}
 
 	if (segs) {
 		unsigned int len, last_len;
@@ -656,6 +738,13 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 		while (segs) {
 			skb2 = segs->next;
 			skb_mark_not_on_list(segs);
+			/* Only a re-entering segment has to be marked a
+			 * duplicate, and tc_depth is shared with
+			 * act_mirred's recursion budget, so spend just one
+			 * and only when duplication is armed.
+			 */
+			if (q->duplicate && !segs->tc_depth)
+				segs->tc_depth = 1;
 			qdisc_skb_cb(segs)->pkt_len = segs->len;
 			last_len = segs->len;
 			rc = qdisc_enqueue(segs, sch, to_free);
@@ -669,7 +758,8 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 			segs = skb2;
 		}
 		/* Parent qdiscs accounted for 1 skb of size @prev_len */
-		qdisc_tree_reduce_backlog(sch, -(nb - 1), -(len - prev_len));
+		qdisc_tree_reduce_backlog(sch, -(nb - 1),
+					  -((s64)len - (s64)prev_len));
 	} else if (!skb) {
 		return NET_XMIT_DROP;
 	}
@@ -726,6 +816,17 @@ static void netem_erase_head(struct netem_sched_data *q, struct sk_buff *skb)
 	}
 }
 
+/* A child returns NET_XMIT_CN after evicting a packet; its modular reduce can
+ * leave this counter temporarily wrapped, so unwind it the same way instead
+ * of clamping (a clamp would lose the cancellation).
+ */
+static void netem_unbook_cn(struct Qdisc *sch, unsigned int pkt_len)
+{
+	qdisc_qstats_backlog_apply(sch, pkt_len);
+	qdisc_qlen_dec(sch);
+	qdisc_tree_reduce_backlog(sch, 1, pkt_len);
+}
+
 static struct sk_buff *netem_dequeue(struct Qdisc *sch)
 {
 	struct netem_sched_data *q = qdisc_priv(sch);
@@ -777,9 +878,7 @@ static struct sk_buff *netem_dequeue(struct Qdisc *sch)
 				if (err != NET_XMIT_SUCCESS) {
 					if (net_xmit_drop_count(err))
 						qdisc_qstats_drop(sch);
-					qstats_backlog_sub(sch, pkt_len);
-					qdisc_qlen_dec(sch);
-					qdisc_tree_reduce_backlog(sch, 1, pkt_len);
+					netem_unbook_cn(sch, pkt_len);
 				}
 				goto tfifo_dequeue;
 			}
diff --git a/net/sched/sch_pie.c b/net/sched/sch_pie.c
index 3b7863ffd284..2a5fc493a7e5 100644
--- a/net/sched/sch_pie.c
+++ b/net/sched/sch_pie.c
@@ -89,7 +89,8 @@ static int pie_qdisc_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	struct pie_sched_data *q = qdisc_priv(sch);
 	bool enqueue = false;
 
-	if (unlikely(qdisc_qlen(sch) >= sch->limit)) {
+	if (unlikely(qdisc_qlen(sch) >= sch->limit) ||
+	    unlikely(qdisc_backlog_overflow(sch, skb))) {
 		WRITE_ONCE(q->stats.overlimit, q->stats.overlimit + 1);
 		goto out;
 	}
diff --git a/net/sched/sch_plug.c b/net/sched/sch_plug.c
index b60ddfee6a68..5654e5310fb5 100644
--- a/net/sched/sch_plug.c
+++ b/net/sched/sch_plug.c
@@ -89,7 +89,8 @@ static int plug_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 {
 	struct plug_sched_data *q = qdisc_priv(sch);
 
-	if (likely((u64)sch->qstats.backlog + skb->len <= q->limit)) {
+	if (likely((u64)sch->qstats.backlog + qdisc_pkt_len(skb) <=
+		   q->limit)) {
 		if (!q->unplug_indefinite)
 			q->pkts_current_epoch++;
 		return qdisc_enqueue_tail(skb, sch);
diff --git a/net/sched/sch_prio.c b/net/sched/sch_prio.c
index 79437c587e7e..11f9354f57c2 100644
--- a/net/sched/sch_prio.c
+++ b/net/sched/sch_prio.c
@@ -72,6 +72,12 @@ prio_enqueue(struct sk_buff *skb, struct Qdisc *sch, struct sk_buff **to_free)
 	struct Qdisc *qdisc;
 	int ret;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	qdisc = prio_classify(skb, sch, &ret);
 #ifdef CONFIG_NET_CLS_ACT
 	if (qdisc == NULL) {
diff --git a/net/sched/sch_qfq.c b/net/sched/sch_qfq.c
index 3e2b40bea668..6c2288baf6e2 100644
--- a/net/sched/sch_qfq.c
+++ b/net/sched/sch_qfq.c
@@ -1237,6 +1237,12 @@ static int qfq_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	struct qfq_aggregate *agg;
 	int err = 0;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	cl = qfq_classify(skb, sch, &err);
 	if (cl == NULL) {
 		if (err & __NET_XMIT_BYPASS)
diff --git a/net/sched/sch_red.c b/net/sched/sch_red.c
index d7598214270b..738868f08a2e 100644
--- a/net/sched/sch_red.c
+++ b/net/sched/sch_red.c
@@ -76,6 +76,16 @@ static int red_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	unsigned int len;
 	int ret;
 
+	/* RED feeds the child backlog into red_calc_qavg() and books the
+	 * packet on its own counter, so both must have room for it.
+	 */
+	if (unlikely(qdisc_backlog_overflow(sch, skb) ||
+		     qdisc_backlog_overflow(child, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	q->vars.qavg = red_calc_qavg(&q->parms,
 				     &q->vars,
 				     child->qstats.backlog);
diff --git a/net/sched/sch_sfb.c b/net/sched/sch_sfb.c
index ed39869199c0..7e8edb481edc 100644
--- a/net/sched/sch_sfb.c
+++ b/net/sched/sch_sfb.c
@@ -296,6 +296,12 @@ static int sfb_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	u32 slot = q->slot;
 	int ret = NET_XMIT_SUCCESS | __NET_XMIT_BYPASS;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	if (unlikely(sch->q.qlen >= q->limit)) {
 		qdisc_qstats_overlimit(sch);
 		WRITE_ONCE(q->stats.queuedrop,
diff --git a/net/sched/sch_sfq.c b/net/sched/sch_sfq.c
index 8bbcfc9e85d9..3c454cf14cfb 100644
--- a/net/sched/sch_sfq.c
+++ b/net/sched/sch_sfq.c
@@ -351,6 +351,12 @@ sfq_enqueue(struct sk_buff *skb, struct Qdisc *sch, struct sk_buff **to_free)
 	struct sk_buff *head;
 	int delta;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	hash = sfq_classify(skb, sch, &ret);
 	if (hash == 0) {
 		if (ret & __NET_XMIT_BYPASS)
@@ -426,8 +432,8 @@ sfq_enqueue(struct sk_buff *skb, struct Qdisc *sch, struct sk_buff **to_free)
 
 		/* We know we have at least one packet in queue */
 		head = slot_dequeue_head(slot);
-		delta = qdisc_pkt_len(head) - qdisc_pkt_len(skb);
-		qstats_backlog_sub(sch, delta);
+		delta = (s64)qdisc_pkt_len(head) - (s64)qdisc_pkt_len(skb);
+		qdisc_qstats_backlog_apply(sch, delta);
 		WRITE_ONCE(slot->backlog, slot->backlog - delta);
 		qdisc_drop_reason(head, sch, to_free, QDISC_DROP_FLOW_LIMIT);
 
@@ -466,7 +472,9 @@ sfq_enqueue(struct sk_buff *skb, struct Qdisc *sch, struct sk_buff **to_free)
 	 * from this flow.
 	 */
 	if (qlen != slot->qlen) {
-		qdisc_tree_reduce_backlog(sch, 0, dropped - qdisc_pkt_len(skb));
+		qdisc_tree_reduce_backlog(sch, 0,
+					  (s64)dropped -
+					  (s64)qdisc_pkt_len(skb));
 		return NET_XMIT_CN;
 	}
 
diff --git a/net/sched/sch_skbprio.c b/net/sched/sch_skbprio.c
index 52abfb4015a3..c321df3b1d40 100644
--- a/net/sched/sch_skbprio.c
+++ b/net/sched/sch_skbprio.c
@@ -70,11 +70,18 @@ static int skbprio_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 {
 	const unsigned int max_priority = SKBPRIO_MAX_PRIORITY - 1;
 	struct skbprio_sched_data *q = qdisc_priv(sch);
-	struct sk_buff_head *qdisc;
 	struct sk_buff_head *lp_qdisc;
+	struct sk_buff_head *qdisc;
+	unsigned int to_drop_len;
 	struct sk_buff *to_drop;
 	u16 prio, lp;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	/* Obtain the priority of @skb. */
 	prio = min(skb->priority, max_priority);
 
@@ -113,10 +120,11 @@ static int skbprio_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	lp_qdisc = &q->qdiscs[lp];
 	to_drop = __skb_dequeue_tail(lp_qdisc);
 	BUG_ON(!to_drop);
+	to_drop_len = qdisc_pkt_len(to_drop);
 	qdisc_qstats_backlog_dec(sch, to_drop);
 	qdisc_drop(to_drop, sch, to_free);
 
-	q->qstats[lp].backlog -= qdisc_pkt_len(to_drop);
+	q->qstats[lp].backlog -= to_drop_len;
 	q->qstats[lp].drops++;
 	q->qstats[lp].overlimits++;
 
@@ -133,6 +141,13 @@ static int skbprio_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	if (prio > q->highest_prio)
 		q->highest_prio = prio;
 
+	/* The parent does not book this packet on CN, so pass the net
+	 * change on instead.
+	 */
+	qdisc_tree_reduce_backlog(sch, 0,
+				  (s64)to_drop_len -
+				  (s64)qdisc_pkt_len(skb));
+
 	return NET_XMIT_CN;
 }
 
diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 5a1dca9d5e9d..eda9669c4422 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -123,6 +123,10 @@ struct taprio_sched {
 	u32 max_sdu[TC_MAX_QUEUE]; /* save info from the user */
 	u32 fp[TC_QOPT_MAX_QUEUE]; /* only for dump and offloading */
 	u32 txtime_delay;
+	/* Child whose net change the in-flight enqueue mirror is
+	 * accounting; see taprio_enqueue_one().
+	 */
+	struct Qdisc *mirror_child;
 };
 
 struct __tc_taprio_qopt_offload {
@@ -585,10 +589,112 @@ static bool taprio_skb_exceeds_queue_max_sdu(struct Qdisc *sch,
 	return exceeds;
 }
 
+/* Rebuild from the children plus what we parked on ourselves; a child's
+ * ->change() drop never reaches us.  Callers hold qdisc_lock(sch).
+ */
+static void taprio_resync_backlog(struct Qdisc *sch)
+{
+	struct taprio_sched *q = qdisc_priv(sch);
+	struct net_device *dev = qdisc_dev(sch);
+	struct sk_buff *skb;
+	u64 backlog = 0;
+	int qlen = 0;
+	int i;
+
+	/* In full-offload mode the netdev TX queues see the children directly,
+	 * so this qdisc's data path never runs and nothing would ever
+	 * decrement a published mirror.  Publishing the sum here left a frozen
+	 * high value that descendant splits crossing TCQ_F_NOPARENT refused
+	 * forever.
+	 */
+	if (FULL_OFFLOAD_IS_ENABLED(q->flags))
+		return;
+
+	for (i = 0; i < dev->real_num_tx_queues; i++) {
+		struct Qdisc *child = q->qdiscs[i];
+
+		if (!child || child == &noop_qdisc)
+			continue;
+		backlog += READ_ONCE(child->qstats.backlog);
+		qlen += qdisc_qlen_lockless(child);
+	}
+
+	skb_queue_walk(&sch->gso_skb, skb) {
+		backlog += qdisc_pkt_len(skb);
+		qlen++;
+	}
+	skb_queue_walk(&sch->skb_bad_txq, skb) {
+		backlog += qdisc_pkt_len(skb);
+		qlen++;
+	}
+
+	/* Clamp at the ceiling, not at U32_MAX: the next unguarded add (a
+	 * requeue of a segment list) needs headroom, and a value already at
+	 * U32_MAX leaves none.
+	 */
+	WRITE_ONCE(sch->qstats.backlog,
+		   (u32)min_t(u64, backlog, QDISC_MAX_BACKLOG));
+	WRITE_ONCE(sch->q.qlen, qlen);
+}
+
+/* Resync only when the guard would refuse; the queue count can shrink. */
+static void taprio_reconcile_backlog(struct Qdisc *sch)
+{
+	/* qdisc_ancestors_backlog_room() calls this from the enqueue path
+	 * with the root lock held, before refusing a descendant's growth on
+	 * a mirror that a child's control plane may have moved.
+	 */
+	taprio_resync_backlog(sch);
+}
+
+static bool taprio_backlog_overflow(struct Qdisc *sch,
+				    const struct sk_buff *skb)
+{
+	struct taprio_sched *q = qdisc_priv(sch);
+
+	if (!qdisc_backlog_overflow(sch, skb))
+		return false;
+
+	if (!q->mirror_child)
+		taprio_resync_backlog(sch);
+	return qdisc_backlog_overflow(sch, skb);
+}
+
+/* The child cannot correct us (TCQ_F_NOPARENT); mirror its net change. */
+static void taprio_mirror_child(struct Qdisc *sch, struct Qdisc *child,
+				u32 backlog_before, int qlen_before)
+{
+	s64 backlog;
+
+	/* Saturate instead of wrapping: a peek() can grow the child by
+	 * more than there is room for, and a wrapped-low value would tell
+	 * the guard there is room.
+	 */
+	backlog = (s64)READ_ONCE(sch->qstats.backlog) +
+		  (s64)READ_ONCE(child->qstats.backlog) - (s64)backlog_before;
+	if (backlog < 0)
+		backlog = 0;
+	else if (backlog > (s64)QDISC_MAX_BACKLOG)
+		backlog = QDISC_MAX_BACKLOG;
+	WRITE_ONCE(sch->qstats.backlog, (u32)backlog);
+	WRITE_ONCE(sch->q.qlen,
+		   sch->q.qlen + (int)(qdisc_qlen(child) - qlen_before));
+}
+
 static int taprio_enqueue_one(struct sk_buff *skb, struct Qdisc *sch,
 			      struct Qdisc *child, struct sk_buff **to_free)
 {
 	struct taprio_sched *q = qdisc_priv(sch);
+	struct Qdisc *mirror_prev;
+	u32 backlog;
+	int qlen;
+	int ret;
+
+	if (unlikely(taprio_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
 
 	/* sk_flags are only safe to use on full sockets. */
 	if (skb->sk && sk_fullsock(skb->sk) && sock_flag(skb->sk, SOCK_TXTIME)) {
@@ -600,10 +706,21 @@ static int taprio_enqueue_one(struct sk_buff *skb, struct Qdisc *sch,
 			return qdisc_drop(skb, sch, to_free);
 	}
 
-	qdisc_qstats_backlog_inc(sch, skb);
-	qdisc_qlen_inc(sch);
+	/* Snapshot before the handoff: the child may free the skb or evict
+	 * another packet, and a netem duplicate re-enters this qdisc.
+	 */
+	if (q->mirror_child == child)
+		return qdisc_enqueue(skb, child, to_free);
+
+	mirror_prev = q->mirror_child;
+	q->mirror_child = child;
+	backlog = READ_ONCE(child->qstats.backlog);
+	qlen = qdisc_qlen(child);
+	ret = qdisc_enqueue(skb, child, to_free);
+	taprio_mirror_child(sch, child, backlog, qlen);
+	q->mirror_child = mirror_prev;
 
-	return qdisc_enqueue(skb, child, to_free);
+	return ret;
 }
 
 static int taprio_enqueue_segmented(struct sk_buff *skb, struct Qdisc *sch,
@@ -620,29 +737,31 @@ static int taprio_enqueue_segmented(struct sk_buff *skb, struct Qdisc *sch,
 		return qdisc_drop(skb, sch, to_free);
 
 	skb_list_walk_safe(segs, segs, nskb) {
+		unsigned int seg_len = segs->len;
+
 		skb_mark_not_on_list(segs);
-		qdisc_skb_cb(segs)->pkt_len = segs->len;
+		qdisc_skb_cb(segs)->pkt_len = seg_len;
 		qdisc_skb_cb(segs)->pkt_segs = 1;
-		slen += segs->len;
 
 		/* FIXME: we should be segmenting to a smaller size
 		 * rather than dropping these
 		 */
 		if (taprio_skb_exceeds_queue_max_sdu(sch, segs))
-			ret = qdisc_drop(segs, sch, to_free);
+			ret = qdisc_drop_reason(segs, sch, to_free,
+						QDISC_DROP_GENERIC);
 		else
 			ret = taprio_enqueue_one(segs, sch, child, to_free);
 
-		if (ret != NET_XMIT_SUCCESS) {
-			if (net_xmit_drop_count(ret))
-				qdisc_qstats_drop(sch);
-		} else {
+		/* SDU drops count taprio's; child drops count the child's. */
+		if (ret == NET_XMIT_SUCCESS) {
+			slen += seg_len;
 			numsegs++;
 		}
 	}
 
 	if (numsegs > 1)
-		qdisc_tree_reduce_backlog(sch, 1 - numsegs, len - slen);
+		qdisc_tree_reduce_backlog(sch, 1 - numsegs,
+					  (s64)len - (s64)slen);
 	consume_skb(skb);
 
 	return numsegs > 0 ? NET_XMIT_SUCCESS : NET_XMIT_DROP;
@@ -743,8 +862,10 @@ static struct sk_buff *taprio_dequeue_from_txq(struct Qdisc *sch, int txq,
 	struct net_device *dev = qdisc_dev(sch);
 	struct Qdisc *child = q->qdiscs[txq];
 	int num_tc = netdev_get_num_tc(dev);
-	struct sk_buff *skb;
+	struct sk_buff *skb = NULL;
 	ktime_t guard;
+	u32 backlog;
+	int qlen;
 	int prio;
 	int len;
 	u8 tc;
@@ -752,18 +873,26 @@ static struct sk_buff *taprio_dequeue_from_txq(struct Qdisc *sch, int txq,
 	if (unlikely(child == &noop_qdisc))
 		return NULL;
 
+	/* Mirror the child's net change, not just the skb handed up: it can
+	 * drop inside peek() and dequeue(), and cannot correct us itself.
+	 */
+	backlog = READ_ONCE(child->qstats.backlog);
+	qlen = qdisc_qlen(child);
+
 	if (TXTIME_ASSIST_IS_ENABLED(q->flags))
 		goto skip_peek_checks;
 
 	skb = child->ops->peek(child);
 	if (!skb)
-		return NULL;
+		goto out;
 
 	prio = skb->priority;
 	tc = netdev_get_prio_tc_map(dev, prio);
 
-	if (!(gate_mask & BIT(tc)))
-		return NULL;
+	if (!(gate_mask & BIT(tc))) {
+		skb = NULL;
+		goto out;
+	}
 
 	len = qdisc_pkt_len(skb);
 	guard = ktime_add_ns(taprio_get_time(q), length_to_duration(q, len));
@@ -772,22 +901,26 @@ static struct sk_buff *taprio_dequeue_from_txq(struct Qdisc *sch, int txq,
 	 * guard band ...
 	 */
 	if (gate_mask != TAPRIO_ALL_GATES_OPEN &&
-	    !taprio_entry_allows_tx(guard, entry, tc))
-		return NULL;
+	    !taprio_entry_allows_tx(guard, entry, tc)) {
+		skb = NULL;
+		goto out;
+	}
 
 	/* ... and no budget. */
 	if (gate_mask != TAPRIO_ALL_GATES_OPEN &&
-	    taprio_update_budgets(entry, len, tc, num_tc) < 0)
-		return NULL;
+	    taprio_update_budgets(entry, len, tc, num_tc) < 0) {
+		skb = NULL;
+		goto out;
+	}
 
 skip_peek_checks:
 	skb = qdisc_dequeue_peeked(child);
+out:
+	taprio_mirror_child(sch, child, backlog, qlen);
 	if (unlikely(!skb))
 		return NULL;
 
 	qdisc_bstats_update(sch, skb);
-	qdisc_qstats_backlog_dec(sch, skb);
-	qdisc_qlen_dec(sch);
 
 	return skb;
 }
@@ -2286,6 +2419,8 @@ static int taprio_init(struct Qdisc *sch, struct nlattr *opt,
 		if (i < dev->real_num_tx_queues)
 			qdisc_hash_add(qdisc, false);
 
+		/* Same contract as a grafted child (see taprio_graft()). */
+		qdisc->flags |= TCQ_F_ONETXQUEUE | TCQ_F_NOPARENT;
 		q->qdiscs[i] = qdisc;
 	}
 
@@ -2359,6 +2494,16 @@ static int taprio_graft(struct Qdisc *sch, unsigned long cl,
 	if (!new)
 		new = &noop_qdisc;
 
+	/* taprio mirrors a child's backlog; a pass-through child (multiq)
+	 * books nothing itself, so its subtree would vanish from the mirror
+	 * and an unmirrored requeue could wrap this qdisc's counter.
+	 */
+	if (new != &noop_qdisc && (new->flags & TCQ_F_NO_BACKLOG)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "taprio cannot mirror a pass-through qdisc");
+		return -EOPNOTSUPP;
+	}
+
 	if (dev->flags & IFF_UP)
 		dev_deactivate(dev, false);
 
@@ -2382,6 +2527,11 @@ static int taprio_graft(struct Qdisc *sch, unsigned long cl,
 	if (new != &noop_qdisc)
 		new->flags |= TCQ_F_ONETXQUEUE | TCQ_F_NOPARENT;
 
+	/* A replaced child can park or free packets the mirror counted. */
+	spin_lock_bh(qdisc_lock(sch));
+	taprio_resync_backlog(sch);
+	spin_unlock_bh(qdisc_lock(sch));
+
 	if (dev->flags & IFF_UP)
 		dev_activate(dev);
 
@@ -2562,6 +2712,11 @@ static int taprio_dump(struct Qdisc *sch, struct sk_buff *skb)
 	struct nlattr *nest, *sched_nest;
 	u32 txtime_delay;
 
+	/* Resync here: tc_fill_qdisc() samples qlen before ->dump_stats(). */
+	spin_lock_bh(qdisc_lock(sch));
+	taprio_resync_backlog(sch);
+	spin_unlock_bh(qdisc_lock(sch));
+
 	mqprio_qopt_reconstruct(dev, &opt);
 
 	nest = nla_nest_start_noflag(skb, TCA_OPTIONS);
@@ -2715,6 +2870,7 @@ static struct Qdisc_ops taprio_qdisc_ops __read_mostly = {
 	.change		= taprio_change,
 	.destroy	= taprio_destroy,
 	.reset		= taprio_reset,
+	.reconcile_backlog	= taprio_reconcile_backlog,
 	.attach		= taprio_attach,
 	.peek		= taprio_peek,
 	.dequeue	= taprio_dequeue,
diff --git a/net/sched/sch_tbf.c b/net/sched/sch_tbf.c
index 58c9687efb0f..07d4da4168c7 100644
--- a/net/sched/sch_tbf.c
+++ b/net/sched/sch_tbf.c
@@ -221,6 +221,31 @@ static int tbf_segment(struct sk_buff *skb, struct Qdisc *sch,
 	if (IS_ERR_OR_NULL(segs))
 		return qdisc_drop(skb, sch, to_free);
 
+	{
+		struct sk_buff *seg;
+		u64 slen = 0;
+		u64 reserve;
+
+		skb_list_walk_safe(segs, seg, nskb)
+			slen += seg->len;
+
+		/* The original was not booked on the ancestors yet, and a
+		 * duplicate can book a second copy of the segment sum.
+		 */
+		reserve = 2 * max_t(u64, slen, prev_len);
+		if (unlikely((!(READ_ONCE(sch->flags) & TCQ_F_OFFLOADED) &&
+			      (u64)READ_ONCE(sch->qstats.backlog) + reserve >
+				      U32_MAX) ||
+			     !qdisc_ancestors_backlog_room(sch, reserve))) {
+			consume_skb(skb);
+			qdisc_qstats_overlimit(sch);
+			skb_list_walk_safe(segs, seg, nskb)
+				tcf_set_qdisc_drop_reason(seg,
+							  QDISC_DROP_OVERLIMIT);
+			return qdisc_drop_all(segs, sch, to_free);
+		}
+	}
+
 	nb = 0;
 	skb_list_walk_safe(segs, segs, nskb) {
 		skb_mark_not_on_list(segs);
@@ -239,7 +264,8 @@ static int tbf_segment(struct sk_buff *skb, struct Qdisc *sch,
 	WRITE_ONCE(sch->q.qlen, sch->q.qlen + nb);
 	qstats_backlog_add(sch, len);
 	if (nb > 0) {
-		qdisc_tree_reduce_backlog(sch, 1 - nb, prev_len - len);
+		qdisc_tree_reduce_backlog(sch, 1 - nb,
+					  (s64)prev_len - (s64)len);
 		consume_skb(skb);
 		return NET_XMIT_SUCCESS;
 	}
@@ -255,6 +281,12 @@ static int tbf_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 	unsigned int len = qdisc_pkt_len(skb);
 	int ret;
 
+	if (unlikely(qdisc_backlog_overflow(sch, skb))) {
+		qdisc_qstats_overlimit(sch);
+		return qdisc_drop_reason(skb, sch, to_free,
+					 QDISC_DROP_OVERLIMIT);
+	}
+
 	if (qdisc_pkt_len(skb) > q->max_size) {
 		if (skb_is_gso(skb) &&
 		    skb_gso_validate_mac_len(skb, q->max_size))
-- 
2.43.0

