Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529470;
	b=0QadKN9jBtzk3YwLsCtin+otrc17udU0DAT2hAbIAgKQw21jP8dq+y8CPnAVzU1JrKM8
	 948gjcP/Kkddn8ouyWN/+h3lH7x4nHz33CEkBTcFPPHXJVZiNyNd9oi00U/iyCIscIcxS
	 UUF3b62ma60ZAXbe8iyJFwVTBCNxRHgavHJ22GxZJ7Km3uO6NujhTK2paZu3aRexm1C71
	 MRdW0fZCAtwNt7kl1snhu4E+LKaADwff5IJu0W+xzQeZdB2/E4pf0tf3OwekLr8h2NbUd
	 ICVpdRnQK9H/YTd7+1cxgL0W4FtuWL5wwL9gw0IT5hmgx3xh7LVjjZrtCDaJRPFv2Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qz5c0o2bn3sJj8emMpX48hZB2CheXwcCHOYYG3e+hIM=;
	b=SzJB41HIPiTF8bOQGpOy/Wr0YMXAHYh/asDkFH/5L8OtdsAOYqJisGl4qixYDsRCyDsM
	 qNU/WLI0sILcPoXRieURobgOm+IG89Q/0YU8jpb2s4zRrixBPIwC5fIu0qMogT2EQbzsQ
	 /MUKHrJGu6Aj+YM58R2GzQ8i6mScAV8X2oaPlQHcg9S7wTxDrrls/qLeRLcLu2zE8OdcI
	 wNmAYZchenkMJHPjH14caXrx0LPCqLowDsZDjJd0he00U9vLiu6L56lZTdYyIe8QYICWZ
	 /BuNZ3I6W+7vBY1JM6DyOaRttHQ44ppORnOf4x1GXw5OTFWW1PmJANlWkaNKMplWIZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=YN05Wekl;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B8B606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=YN05Wekl
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-949589c1495so92369085a.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797529468; x=1798134268; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qz5c0o2bn3sJj8emMpX48hZB2CheXwcCHOYYG3e+hIM=;
        b=YN05WeklSXbfMPNPHsoDGt1ViTh84Lgx7LSUnEgjOL1LvYbGIZ3e+ovtMAjeH+LUvz
         /aEj7qkknSUxr1bXdIAP/UQRB5vs6vJILoW2qOfZGsIhWG7fsSpNYwys84REUYps41Pe
         2N+qgdtBjfaBz7O7tFvY814/cYhcaTngmo+ik=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529468; x=1798134268;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qz5c0o2bn3sJj8emMpX48hZB2CheXwcCHOYYG3e+hIM=;
        b=zj2bxXMGY3OfhtBkf5Efg4MztOgkZV82ajoxr81TbQSZWrUZRUJtEzRXGDRJDcvZXl
         oYrJZ9d06tvBE6GoxXDQdKKKeF4A9fbVvHMgvWWfe0Os0BBBUCifvMDCEMIe/YTwXR+l
         757ZGpoRoMrnOGLtQg14sajePtLrk8mFDLXMqsphAsGe32QMEvUYhBgzKIUWTwAgEEC+
         bMmDHDyAL6ciMdFyjbLbxnMUz+vwOogS+sVCJIeifnCWXEpLK0UZtYtVt+1Jz/PqwntR
         wk4nsPBziihqRybWsoVrX/t1TWxNN0OOGJ4ukPA/hfH7WG6OA4n8hFivdsQUzXg3iUww
         NhAg==
X-Gm-Message-State: AB4q+uGQvcD63Os9gR7nK2bNd6RF/kJfFrBkD0hRB/bIcgf5sxgRKGDn
	WQ7glD1/r5AY3rZnbagUj2nuMWGVkyYTfboh+ZspH6ckICtREMQiMKeDdznxJDafVaWZkIpGBp2
	hP4fQvw==
X-Gm-Gg: AZFdTZdBbwHMimVOpSzA4ZYXHi2+z13/cV5s62lPJ1yxZUZlNusYW8UrV0EjTdPbBWv
	wHtINZifTZFwkG8Tqg6X0GlF1RgFfycoA9xW/T9G2IjZA8X6N9JQqZy9z+twS27J+JXTnawLzvp
	vO7TiCkg+vUKudEP2WkrO1SxiF1l7XvVK3Jp2w93WeASGk0i9DHes43x5bWa4nsAH4kKTNuFbiC
	TH0UQBVVo1G2H7wcefyuazHEa+EAc9sTtMjKE9QjmpGHgoOsS8yypQHegrsuXpTO1LrkLak5B9E
	P+H8uW1njn4UFOsjMvr4VDaqPp42L7m01c30T6eE7X96dxdnEsQ8OSljMyoURSiQan/z4V0F73O
	ObR0VKRMKeeeSTnoDmMr+OJkx0dShD6tJric5PtvhcUWpdEoi/icY87FNeqQBcoZ/Bzar0dGrsT
	MS2OKfQN70Hjz+SUewXACXRGV5eIg5QyvWUMYpQpBcPk+/CNKF08Y/vPr52o5m0DcuUh4NABagp
	TD9wd+FccHLBd1hCtC1PSD4H+prWgR75NwSjgrzef5XFnStXgWUsVyeY063f51vaKU4wjXPDKk9
	wGzTJyi6Y6e8gQX6faFQ4eQDwTrPEOYCyKibGSBgVtVr8pQYMaHO/KS1UtVLvoWRsWvtyEfauAJ
	ORzaSE5S1eX61Hmj+DxRY5kdRWmX2H/pEv3IdNa9w+l0q9jblS/rklHM3qDU0Y64V1vmK7fwan4
	jpvEtF1ihGPsjJH1zSLPlC
X-Received: by 2002:a05:620a:9371:b0:94a:5471:55a2 with SMTP id af79cd13be357-94f13e1cb75mr358762285a.79.1797529468494;
        Thu, 17 Dec 2026 09:44:28 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554674sm461717185a.16.2026.12.17.09.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:44:27 -0800 (PST)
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
Subject: [PATCH net-next v19 0/4] net/sched: cap the accounted backlog before it can wrap
Date: Thu, 17 Dec 2026 12:43:52 -0500
Message-ID: <QDISC-BA27.v19.r0.20261217123841@mojatatu.com>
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

v18 -> v19, from the Sashiko review of the v18 posting
(https://sashiko.dev/#/patchset/QDISC-BA27.v18.r0.20261213053114%40mojatatu.com):
 - The split reservation reserves a second copy where a duplicate can
   also be booked (netem's clone, tbf's duplicating child); cake and
   dualpi2 keep one, which is what v18 got wrong in both directions.
   (gemini 3/4 Medium, nipa 3/4 Medium)
 - validate_xmit_skb_list() recognises the fraglist segmentation arm by
   skb->prev: skb_segment_list() reuses the original skb, so those
   segments kept the parent's length and a requeue booked it once each.
   (gemini 3/4 Critical, nipa 3/4 High)
 - A bulk chain is bounded by accounted bytes against the room the
   ceiling reserves, so a requeue cannot re-book 64 MiB on top of a full
   queue.  (gemini 3/4 Critical, nipa 3/4 Critical)
 - The offload state is published once after ndo_setup_tc() and the
   counter is reconciled when the offload goes away, so a driver's
   wrapped subtraction cannot black-hole software TX.  (gemini 3/4 High,
   nipa 3/4 High)
 - taprio's reconcile callback is removed: every enqueue below a taprio
   runs inside its mirror transaction, so it could never run.  (nipa 3/4
   Medium)
 - A refused netem split counts one drop for the packet; racing flag
   writers use the cmpxchg helpers; a fully offloaded taprio accepts a
   pass-through child.
 - 3/4 defers cake's split path to 4/4, and both now carry a Fixes:, so
   a Fixes:-driven backport takes the pair rather than leaving cake's
   split unbounded.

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
observable refusals and drops.  3/4 and 4/4 carry a Fixes: naming the
size-table commit that makes the wrap reachable and the cake commit that
introduced the split, documenting origin without requesting a backport.

Jamal Hadi Salim (4):
  net/sched: cake: return the classifier result to the caller
  net/sched: cake: use a dedicated split-GSO list iterator
  net/sched: cap the accounted backlog before it can wrap
  net/sched: cake: resolve the flow only after the split is admitted

 include/net/pkt_sched.h   |   5 +-
 include/net/sch_generic.h |  95 ++++++++++++++++++-
 net/core/dev.c            |  31 +++++++
 net/sched/sch_api.c       | 100 ++++++++++++++++++--
 net/sched/sch_cake.c      | 191 ++++++++++++++++++++++++++------------
 net/sched/sch_cbs.c       |   3 +
 net/sched/sch_choke.c     |   3 +
 net/sched/sch_codel.c     |  22 +++--
 net/sched/sch_drr.c       |   3 +
 net/sched/sch_dualpi2.c   |  41 +++++++-
 net/sched/sch_etf.c       |   3 +
 net/sched/sch_ets.c       |   3 +
 net/sched/sch_fifo.c      |   9 +-
 net/sched/sch_fq.c        |   3 +
 net/sched/sch_fq_codel.c  |  11 ++-
 net/sched/sch_fq_pie.c    |   3 +-
 net/sched/sch_generic.c   |  28 ++++++
 net/sched/sch_gred.c      |   6 ++
 net/sched/sch_hfsc.c      |   3 +
 net/sched/sch_hhf.c       |  20 +++-
 net/sched/sch_htb.c       |  29 ++++--
 net/sched/sch_mq.c        |   2 +-
 net/sched/sch_mqprio.c    |   2 +-
 net/sched/sch_multiq.c    |   2 +
 net/sched/sch_netem.c     | 116 +++++++++++++++++++++--
 net/sched/sch_pie.c       |   3 +-
 net/sched/sch_plug.c      |   3 +-
 net/sched/sch_prio.c      |   3 +
 net/sched/sch_qfq.c       |   4 +
 net/sched/sch_red.c       |   7 ++
 net/sched/sch_sfb.c       |   2 +
 net/sched/sch_sfq.c       |  11 ++-
 net/sched/sch_skbprio.c   |  16 +++-
 net/sched/sch_taprio.c    | 190 ++++++++++++++++++++++++++++++++-----
 net/sched/sch_tbf.c       |  32 ++++++-
 35 files changed, 865 insertions(+), 140 deletions(-)


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.43.0

