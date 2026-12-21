Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812667;
	b=hRw5w0MooWmw6miKWNxuAzJMpPOGNm0uDZlWreuXZx1NzYehgt4fqySJTS0e8mIRhGnp
	 TkeMpkuxHl/jw/kYGF1DkxK7hPILB0BbH+ivX/aHr1PGNp7xlU9uMJvUhSX4XbU8463n+
	 F5OY+pCCXJjophrSniAEKNzj2yHuJ5rh6fd3PJBuqC1OXy9Q7tdDiULGSxAi+i5/YwzL1
	 N3yCL6c102n22oZ7ZrRFbbAecwqX0y4JSuY+t/R8vxJukOzwQT7lpoLjq8TRgAr/m9xrC
	 uoImkJTI2NaURz7ytM7QXOfKt0q4trkx9ajA8a6f+6YyKnvyxuOpG8wQwk6Nv4sFC8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rGuZgrjsVRPxnX4L9ZFbMFJ3LY16XGxBn0n5vU0GoVY=;
	b=HmsO1cUVs9J+ZrPpW0O3fZLbXfsYwsYuSaIXWYjL+ta0V3V+n+wyCH7GErfFWObGP+EK
	 7xI65ewkHOz55rTuLIBePI0rvi6a1iyWR5saEt7aUtNI2Gw/cKQXZGvJt5Hvv0tPRGSuS
	 Ke4bWdkVBGF9+o8dy4ORsZcppaymWTOASeKlwcFokBdzL71pDBFrfJlVCxNxfNuBENiFD
	 7AfALgVPOjLuIP4FZxi9CU7X0xdzLfy9QuG2r1lHsM9wEf7INEDS4fnYJfHKkWwTUcU9Y
	 LcrlMrw5egYoXBtuMVVdn68kIbaMLLqoKDZFCuCJSgKoNiPuZWrAnozUXH40LfX9GAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="FxT+/L53";
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396E6606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=FxT+/L53
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-560479d5bbfso39704521cf.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797812666; x=1798417466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGuZgrjsVRPxnX4L9ZFbMFJ3LY16XGxBn0n5vU0GoVY=;
        b=FxT+/L53xIuJM2e4gr99rzStIwNJA3/z/l/mF9vpXPDWmpENPXGUKjHjSPMPt3sl0F
         yyLz7exhy4lX2d/guqunZ8Pnz9jTVnK5eqyGTtlu4sAQquweNjJLpMqaobF1NH2VnL+X
         trzKO6H5aMhN7+tVzbPtAYjJUhzhymtQLcang=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812666; x=1798417466;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rGuZgrjsVRPxnX4L9ZFbMFJ3LY16XGxBn0n5vU0GoVY=;
        b=Hu5kVtrcciI7K4vZPVPsE4RUokrXxZ/4hoYb8+YQVAYEOEGfhgw8nqNaeX1iu6wpd6
         cNEil2uSWtCGpf5foUq5Z4qxNWmxLmhfXSZewy/VWHJRxiO4tn0EaCNbvHa4ZU652sMn
         waYBs+d3WO+7ARFEcHWDFeQBRhCBCUHYED+EYPo4U8/OBE1njXEzN2dbO2X6jwL3HXCs
         3aqV3pqD79Yz37H5LrtxCxn4V4oxs/+PRlAHn9FaK/EuJPvlroqNazi7AQzqdlYwrVin
         EAXNd8IZHKhxH/y6FCr1AJkVrf2kEkBHD5St4gNmUV/sRTSZH5UJMwMrYvugecmvUmQJ
         +usA==
X-Gm-Message-State: AB4q+uFAFyyFWRc2a3E2kEzchksDNTMDg9OarSuZzP2B61ulvc+UojoE
	9nDUzh5qPYkCZMTkUku8PeMdHXCZqF6FAW6inqNHQDnljlARwPo6Vs0BpPkoz5uKyT1ljkwHYAN
	KSif/Eg==
X-Gm-Gg: AZFdTZfUzl9xhzpZMchJ5whVto90lfBx5OAU5g0pcXEOa/yqRxTMd+ZXYODgnIF8Od9
	9Kac4xrdvqljOEf3VX2+KdUwN3dah5zektbxfI4/YsKgdVmo+hY+I1wgH+o0a0c4hJ6DwdEPJq9
	hAsp+t/Yy5FlvGLJf7tZiDkSWrdAVu+uJAgWpdhXXC5yYvbbtV9DyeISrMEQ5lrpcFnowLGtpYe
	Crbs+ST2yimxfIP2LA71ZpyF0SFOZF16OwRfCH0EDkVlJeyWuh9MtYfpAoRJb+DfAAE30pWozh2
	d/J73VLBx7sqUGKERUlwZ4cg39B5PC2xDXadaeBc7M741SlZvNc8RCzkRI59ySdnJxd58mWUa/h
	q4gpn8zaBFJFeTHCXIpMygwDUNy7HKx05JTQNdHacFX37/dJQRyX4dQC7jkNizbma3NTcAtz8pT
	WJHzYJwfIn1PWNrtiatXeOa0H/+RgLA5DQIZjAjRRI/Iy06+T/dGwpLvxdAY7OKMlvURYxT0Jkr
	xLYl0ODayRCkSHlWWfG9Jc4mtJyqq8KfSrKI7F45EBpgg4GsPS1hPdC9iO8Obs6sTBAV50YeVuA
	bmkoFZDnl1hLnE18BpgyVKsqWH9P4on8ntoO3WTqq2QORb6l9BKUbHFuXcW1mX3UWaWuM5TstL8
	i5WK1+Z3HfRYWfCmelbVUdDAyJCtFOvc1URv07Ied4C89UYyGWMjZRIg3gL46ubZB62tYDEeq3y
	XlaY33hI50zEQ4EyCH4ARwRFXuXNR/m1kCTNzt9GI6W0LH8tvi4rIeWcJGPU7sNJeFwBXDFPGfv
	lH5WJF7IVJw
X-Received: by 2002:a05:622a:1b92:b0:560:285b:6039 with SMTP id d75a77b69052e-5606a67d16emr107033831cf.45.1797812666146;
        Sun, 20 Dec 2026 16:24:26 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm50372441cf.19.2026.12.20.16.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:24:25 -0800 (PST)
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
Subject: [PATCH net-next v20 0/4] net/sched: cap the accounted backlog before it can wrap
Date: Sun, 20 Dec 2026 19:23:45 -0500
Message-ID: <QDISC-BA27.v20.r0.20261220192157@mojatatu.com>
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

v19 -> v20, from the Sashiko reviews of the v19 posting
(https://sashiko.dev/#/patchset/QDISC-BA27.v19.r0.20261217123841%40mojatatu.com,
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-BA27.v19.r0.20261217123841%40mojatatu.com):
 - qdisc_backlog_overflow() caps an accounted length above the requeue-chain
   reserve (QDISC_BULK_MAX), closing the unguarded requeue wrap on a
   non-dodgy GSO packet.
 - gred_offload_dump_stats() keeps the driver's per-VQ backlog and shared
   qlen deltas on offload teardown, skipping only the shared backlog add
   after the helper reconciled that counter; the teardown clears the flag
   and reconciles under the qdisc lock.
 - the bulk-chain bound applies only to shared-backlog qdiscs; bfifo and
   plug use the backlog guard; fifo/cls_api use the flag helpers; taprio
   saturates its mirror at U32_MAX and skips the dump resync lock on full
   offload; the backlog reconcile rebuilds the counter from queued packets
   and child backlogs, clamped to QDISC_MAX_BACKLOG, instead of zeroing it.
 - split segments get pkt_segs = 1; taprio counts a CN-accepted segment as
   enqueued; cake's reduce passes the signed segment count.
 - netem marks a corrupt-split GSO's tail segments only when the packet
   actually emitted a duplicate clone; cake's root-level ceiling is
   described as hardening.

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
 net/sched/cls_api.c       |   2 +-
 net/sched/sch_api.c       | 135 +++++++++++++++++++++++++--
 net/sched/sch_cake.c      | 191 ++++++++++++++++++++++++++------------
 net/sched/sch_cbs.c       |   3 +
 net/sched/sch_choke.c     |   3 +
 net/sched/sch_codel.c     |  22 +++--
 net/sched/sch_drr.c       |   3 +
 net/sched/sch_dualpi2.c   |  39 +++++++-
 net/sched/sch_etf.c       |   3 +
 net/sched/sch_ets.c       |   3 +
 net/sched/sch_fifo.c      |  16 +++-
 net/sched/sch_fq.c        |   3 +
 net/sched/sch_fq_codel.c  |   9 +-
 net/sched/sch_fq_pie.c    |   3 +-
 net/sched/sch_generic.c   |  33 +++++++
 net/sched/sch_gred.c      |  31 +++++--
 net/sched/sch_hfsc.c      |   3 +
 net/sched/sch_hhf.c       |  18 +++-
 net/sched/sch_htb.c       |  29 ++++--
 net/sched/sch_mq.c        |   2 +-
 net/sched/sch_mqprio.c    |   2 +-
 net/sched/sch_multiq.c    |   2 +
 net/sched/sch_netem.c     | 111 ++++++++++++++++++++--
 net/sched/sch_pie.c       |   3 +-
 net/sched/sch_plug.c      |   6 +-
 net/sched/sch_prio.c      |   3 +
 net/sched/sch_qfq.c       |   4 +
 net/sched/sch_red.c       |   5 +
 net/sched/sch_sfb.c       |   2 +
 net/sched/sch_sfq.c       |  11 ++-
 net/sched/sch_skbprio.c   |  14 ++-
 net/sched/sch_taprio.c    | 178 ++++++++++++++++++++++++++++++-----
 net/sched/sch_tbf.c       |  29 +++++-
 36 files changed, 902 insertions(+), 150 deletions(-)

base-commit: a554d29f6cf1fbed03afe95828eddf3984d7fdb4
-- 
2.43.0

