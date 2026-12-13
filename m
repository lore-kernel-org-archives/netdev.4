Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163284;
	b=Kb1P3KI208A7hDSRc3OLNtaVGIE2LO4yEvsnxaWWHIOMgun6UhLTVde/9Tyf5UReAujh
	 9HTLnFfm+ffc1pXZKNQtGVF2pAUNbY5BsS6CzSY6tRVgF4cIV9hElN8UGFPx8JENPqPTG
	 ZMybJ+QCw7UYCVbvJlT7rYDwtdstTS50DgYZI3VTmxzzwd4cSN6EV2bx9IS2ZVb6JtU6X
	 OieN09qkoQsg42ZtP1s+J3olX5m8CErCm2Fj4VDTk266FRNQLNoedAxeCpbsAjdrE6kwI
	 w8p9MWDDevuAlCnAqL7ek7mRGGKmdNmJk6Qo9rlQcaG5psCzhnNPNhV2eB717fci7sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=X9h9tPaROOedvb+NGg7T/pK1o2GLaVSje+F5iVGoSmE=;
	b=ZpWnNReyIVy6A2TJneYNNQLCvw8+kMkcEcVSP4VVSDBuPDBVsWBjjmbymLo3SH3KY+ny
	 F+87w5iMWTm5n8gDjF4A9IFgRJi36nJtaWKpPwANpx+VTZpprs9R/qZht+1EFAiGw3OJn
	 USfpGwJ44FPXF97LYB9yKglAD5a6emx7gzJKPjyPb8ZEhXr9p72KAEnp6ja2EOnra5xrR
	 Gr72+99u8CMf+DVMDWP5bc7jXwMj4oL2Gjr0cc6TR+TPncRTtY5O5sFQ/R1JkX1bbILF/
	 ErT68TGwOBhpy3itKZ0BKTWQxajx4KEMGO84l91+TQ2onpfggAUyHtFEwC5Pe4vpDeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=SrOx9tPR;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD57F606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 12:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD57F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=SrOx9tPR
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55f19d45cf4so4639021cf.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797163283; x=1797768083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X9h9tPaROOedvb+NGg7T/pK1o2GLaVSje+F5iVGoSmE=;
        b=SrOx9tPR0LwJw1kkx7Bo0HOvzWZdZ6j+64WlkFopcpGIMtJnl+OD5khiCzOu/dMK8H
         BiD5X+T+TXtq0Dx6DYzqqC5sIaoP6M4t4hBWlls0/Oz9mDss3NqnJvBWexYgO+60Vhno
         YsEJY8T525mdd6pHulP8ca2bupZH9A+Qjrx+E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163283; x=1797768083;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X9h9tPaROOedvb+NGg7T/pK1o2GLaVSje+F5iVGoSmE=;
        b=OuytJ0K5Mwk017E7Kc4aTQ+O7255Zk3An+Lnc50+A36eb7h1B6lOY6lYpDV9eQZSZQ
         bgNy6rK6kdremZAw4yfLLW4PLX0mba/j5gtW8a8CiN63CcIX+KPQYyEQPK1J0Pj/Bt9m
         fHnO18lk7POh+/7FbLLqUTdVkNTBL8+PuypDqJ+LdFWTqMN5xMLi82+2ZBhqHJw+jCN5
         Hjpl5eqg7vUt/IYxUVjVy8GcdXovV74AdGUgZsfUOqV/jQEZCnZjWT8RRnChxBaDlJw2
         jyUaQi0CS+D6oUOuylQBmuTEg2KD+WEN/UvsaAD/ji2iq/sbsvK2fwtT7PxKSZPjwbkP
         DdCw==
X-Gm-Message-State: APuU4Z+vgDq2Na6yGAzkY25A6LYruCsB8A0oFUfmTbte92jwIqhQdCIh
	DblUL5z2ox8mYgKuAsOjHCukLcfbcTUm/vYWAir1dE3DITWdMiblRSmc+Prrag4nJzH8olFNi1Z
	omfzuLw==
X-Gm-Gg: AZFdTZdFdVY0i20FS1qDYb3I6SDFe7CintlCfxM2UpUGBnBp8eiJxB3O4Z6H0sPO0La
	U5QZE6ZYq2dJVTkUDlH/ijZzEKfBM1xiP6BkP3bBUtVLOz9ernn7WI7PEmJvtELa4rAb6+g/jUE
	D/YDBks/LtZj0YzDF0eTpryGey3EQeEVgSAvybeD+Sn8Rl/i/tL/DNEVHV8gRfwv9CaJUscJJV8
	3t/IsjSAyuYwoQQIVm0D4ClZ9u/oCQEMHnB7BTX8c+POb2AXbAWybW+P7gOEBhgNMwT7wGEKkAA
	8VhyLTVhvJz6yAKDnl5HRZGX2x+f0o0T2A6qZI8WQ5ZyKrxcWZ8MRsL0xDTbXzntONKsI9my2ND
	47mKlvOF9ZGT5SkCNjp4D2zQJmFtVgMagGPDYrmvid5ZAPffJEnxol2NEh6SXnvbopZWlVaTnTY
	0PF72c4y5BSEtSsVXsrcvQsW1gRTTUP1QNLvasZ2FATJB0NkstilgF5P/tmYPfGfvZ4WYWum6Q9
	W/PD9eShNKgFCL71A+fVJLMMxZFdlHdHxKjA6kDqy24+hfN+ehBF3BBcPC5Hv+S2nbenMkZYQV/
	StKCLNnGP8/nhjfEvhfjyYtJs2qr5B5gdcnt2BkyjBXSRWOwMC4BvjBDgbFLxYGvDc+Y/bkGjWG
	vNbHDc77R97z1SeWkffCQKclxPp7avwh9peEaITeCRDny6QJ62a7wLerfqIpSbIcOdr+KPIqz/J
	EvrerKa6ui9O352UeEcr5hjl0L17aS8CtXAl7rp8pxU6rLvGn7OR4eVqOCIUVmiDs=
X-Received: by 2002:ac8:5705:0:b0:537:c47b:f904 with SMTP id d75a77b69052e-55ea9d99560mr65669491cf.29.1797163282660;
        Sun, 13 Dec 2026 04:01:22 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd62944sm14359521cf.19.2026.12.13.04.01.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:01:22 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Willem de Bruijn <willemb@google.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	cake@lists.bufferbloat.net,
	Victor Nogueira <victor@mojatatu.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v18 0/4] net/sched: cap the accounted backlog before it can wrap
Date: Sun, 13 Dec 2026 07:00:49 -0500
Message-ID: <QDISC-BA27.v18.r0.20261213053114@mojatatu.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series bounds the shared qdisc backlog (sch->qstats.backlog) so that
it cannot wrap mod 2^32.  A qdisc with per-CPU statistics books into
cpu_qstats and is outside this guard (stats-only).

  1/4  cake: classifier refactor: cake_tcf_classify() returns its result
       to the caller.

  2/4  cake: use a dedicated split-GSO list iterator.

  3/4  the fix: drop at enqueue once the stored backlog cannot represent
       the packet's accounted length, book a segmented list by each
       segment's share so a requeue re-books exactly what the dequeue
       removed, and keep the tree reconciliation modular.  The
       ancestor-room check is shared by tbf, dualpi2 and netem; cake adds
       it in 4/4.

  4/4  cake: split cake_hash() into key extraction (on the unsegmented
       skb) and resolution (after admission), move the split-GSO path
       ahead of the resolution, and refuse a split an ancestor cannot
       absorb.

Changes in v18, from the Sashiko review of the v17 posting
(https://sashiko.dev/#/patchset/QDISC-BA27.v17.r0.20261210000809%40mojatatu.com)
and Toke Høiland-Jørgensen's review:
  - Account a segmented GSO list by each segment's share of the parent's
    length.  __copy_skb_header() copied the whole packet's accounted
    length onto every segment, so a requeue booked it once per segment;
    the saturating add that stood in for that then discarded bytes the
    per-segment decrements still removed, leaving the counter below what
    was queued and letting the enqueue guard admit the difference.  The
    requeue now re-books exactly the length the dequeue removed.  (gemini
    3/4, Critical)
  - Reserve one split copy, not two, and reserve the segment sum: the
    original is not booked on the ancestors yet, and the reduce's `len`
    term cancels against the parent's later booking.  The reservation is
    bounded at `QDISC_MAX_BACKLOG`, not `U32_MAX`, so a split cannot park
    the counter above the guard's ceiling.  (Toke)
  - Keep the tree reconciliation modular: the signed apply has to cancel
    the pre-book a splitting child makes for an ancestor that has not
    booked yet, so a clamp at 0 turns the transient into a permanent
    overstatement.  (gemini 3/4's 0-clamp suggestion, refuted)
  - Classify before the ceiling test in htb, drr, ets, hfsc, qfq, prio, sfq
    and sfb, so a terminal tc verdict still consumes its packet at the
    ceiling instead of being replaced by the guard's drop.
  - Mark taprio's dequeue as a mirror transaction and iterate
    num_tx_queues (immutable) when resyncing, so a resync cannot run with
    a snapshot open or against a shrinking queue count.  (gemini 3/4,
    Medium)
  - Netem's duplicate pre-book no longer needs a saturating add; the
    enqueue guard already bounds that counter.
  - 1/4 and 2/4 are unchanged from v17 and carry no revision-history
    block.

net-next, no Cc: stable: the fix is a shared-accounting change that adds
observable refusals and drops.  3/4 carries a Fixes: naming the size-table
commit that makes the wrap reachable, which documents origin without
requesting a backport.


Jamal Hadi Salim (4):
  net/sched: cake: return the classifier result to the caller
  net/sched: cake: use a dedicated split-GSO list iterator
  net/sched: cap the accounted backlog before it can wrap
  net/sched: cake: resolve the flow only after the split is admitted

 include/net/pkt_sched.h   |   3 +-
 include/net/sch_generic.h |  93 ++++++++++++++++-
 net/core/dev.c            |  27 +++++
 net/sched/sch_api.c       |  63 +++++++++++-
 net/sched/sch_cake.c      | 189 ++++++++++++++++++++++++-----------
 net/sched/sch_cbs.c       |   3 +
 net/sched/sch_choke.c     |   3 +
 net/sched/sch_codel.c     |  16 +--
 net/sched/sch_drr.c       |   3 +
 net/sched/sch_dualpi2.c   |  41 +++++++-
 net/sched/sch_etf.c       |   3 +
 net/sched/sch_ets.c       |   3 +
 net/sched/sch_fifo.c      |   9 +-
 net/sched/sch_fq.c        |   3 +
 net/sched/sch_fq_codel.c  |  11 ++-
 net/sched/sch_fq_pie.c    |   3 +-
 net/sched/sch_generic.c   |   9 ++
 net/sched/sch_gred.c      |   6 ++
 net/sched/sch_hfsc.c      |   3 +
 net/sched/sch_hhf.c       |  20 +++-
 net/sched/sch_htb.c       |  27 +++--
 net/sched/sch_mq.c        |   2 +-
 net/sched/sch_mqprio.c    |   2 +-
 net/sched/sch_multiq.c    |   2 +
 net/sched/sch_netem.c     | 111 +++++++++++++++++++--
 net/sched/sch_pie.c       |   3 +-
 net/sched/sch_plug.c      |   3 +-
 net/sched/sch_prio.c      |   3 +
 net/sched/sch_qfq.c       |   4 +
 net/sched/sch_red.c       |   7 ++
 net/sched/sch_sfb.c       |   2 +
 net/sched/sch_sfq.c       |  11 ++-
 net/sched/sch_skbprio.c   |  16 ++-
 net/sched/sch_taprio.c    | 203 ++++++++++++++++++++++++++++++++++----
 net/sched/sch_tbf.c       |  29 +++++-
 35 files changed, 805 insertions(+), 131 deletions(-)


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.43.0

