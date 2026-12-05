Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491284;
	b=myGA1rP0KsGay3yXopLQf19lz3vLkdAYVE4m32o0bCQ8i9Xm+Io695ildu69ifOYtoHy
	 cYN7mv2W6EpXYtHfT0aUxpOpQ+kqDQAoDtB0AHZUTxo1EkdSYoThr3gnuSHEIdLwGgENL
	 BnamHHq9nGCIrE8NEdvi2FSzRUCE/arndpGmXeJ9ek0m8MI/ZAe7pf/8Tk67b/R8iJQoQ
	 YEH/mK2zVfUK28ZP+L9yiPR6wwcLNTNFKcvofoR7Qo3qePkBDVdiWpa180/klm6hP1YDJ
	 cZ9Mb372RF61wbMs70OZ0cCTcqvhU+MF+8knpeHJEEvjN7Pb35X+9Np2BZjN2zMtGbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vDX02r0p4Sg1IjWm0aksZKvd47LV+xb3I4yCxWRt1mE=;
	b=NFCNX4VPTQ6ckjwR83EB1LKfhqaHwyG4glw+3l39oBrqmZ96C297f5ZMFVXsjeBaXbu9
	 m4iML3TaVg1JxJme25t4WYaAPZc0eV+sB3eJPCHAhDCaouiXyAX4vYiWf847Z76g/X8w+
	 d9De+VHkfvDMX5YNfjczpgLbbmw+mY48zqzlb36NRmbRkIaL9btaZrAEXvuqTpEV6zS8R
	 PVR9svfLBxKsgJbIBGuMBoBrDC+A/AvmKOjTNqD2FX1vfJf0ZdDHTcfsJPpenh3p5PQ44
	 noxXsg29lZD20XQCZBmMvo2ms1vSxSkLBtOBKOFafcn4knYCcB7sMFn/z1fn4C29Q7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=a8ArA+Gr;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD34606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=a8ArA+Gr
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f0220251c2so396738e0c.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796491283; x=1797096083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDX02r0p4Sg1IjWm0aksZKvd47LV+xb3I4yCxWRt1mE=;
        b=a8ArA+Gr2/IY0W4QqzdBCjhl12xrPAMo7QHVia8EN1ALd4w4Y50NU4bZZWL10+Cdfa
         ryD0U2LY07v6AYjCtGtlLvu9KmMF02jqgDAWkuYv58vaU8q6/SkTSqWRgEjb2PHxghAT
         k8TLx3zaRxOmHp9Hn0AZckGgxyouaxlOAXF1Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491283; x=1797096083;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vDX02r0p4Sg1IjWm0aksZKvd47LV+xb3I4yCxWRt1mE=;
        b=uIQ8RwDS5ajj/PxgbSe3A7Xq1m4sBgkJRxGriZKUxGYbdwOH9+lnNbXmn0JmfVGZsE
         O2bwkQjRKbu/1F0i2pxZt1KkbL3Pte97Y9UR27BWSuJfM5/kUHvTmSKPQxMTa1LEkZlC
         o8cMwCy6gSVTs4JRBICK3SjUYz1ChV4MbRwRSOSROqLllnnjnYG8L6HIn47w3fLlKObw
         /AA8qzu5M0u7QOznilMlqISA9xxs5EBXB8meEuoqVFTxwikOgvgGSFCGaEhJHFF+9wlO
         oeChek0fGsZHAmxfhskVNEBqfrk1iGHwGSeBlrV6hGk4mow7yyxlhka/D6SNrpTBdSbT
         VnZA==
X-Gm-Message-State: AB4q+uGnkToOFBkFkVgHIwHDNaCJTJbLtAEsqjOIsNnYSO0/4J+P/IRu
	Ygc2j0+0jL1i3i5j9RWMi4+9hRtQVqN8IXm6/XdKfgBsI3gJRkJSWMHd4QLrP8P+h/0fBnLM6j7
	TqlG1atuO
X-Gm-Gg: AZFdTZcVuwN5xeyHcf5EuvHGbZzumYB2rsIHuU2d4iF06SDUnlcfMLpjhpMf+/0pP8w
	SzVfVgRC8doV52KlrY63h/xiA2vv8zFIz7LvjOU8PX2FhY8vwdgAuwOWMSvKD3zFVV49HQ3RGfC
	46x69uVAgalFBH38NoEnm6+Ha1yzTXWHcfgB2QE8mgIS9iQThQYCS43DyppgFEMYtOWYl4/dQJQ
	5+zMRNBbysFAsLS63Ispf5JAYYupEjLqg5vRiOliJ4kVPtpUhf0MKPwh2ONmCmcWmXid7w1uRIu
	NNd1Zpks5TjU7nsk3aGLyeqJRbrJPB+aDanoT92A0h5xhBY44qUmc6okhHubC8JWkVWFfPaDoFH
	Azlx8GstiKl5aw63YBDVa2UlNferHSfWzxlZpgaoCzmOXgvzVC5/j4u7vTIlLtwRgrPD4ia8yhu
	C5DQQOXFrOMjBM4lQ+NzmUgLB9fmvJK8UBPW5rq65TtJkpP0jgXSml8Ncd8ZqA8n8IzbZCYsWSE
	VjKaARLYdPUDiM7ZDbZQbcZCAcdM7u6DZ27ETH4cEBgt74zG5LwLtr4jOhRjO3sakvfG4IeWxrO
	u5kv9LQ91QR3Nyo2Jo0zf3DpO0oU6ITWL/YN8hZl6I3ev+HG6igW6DuqnNp+wY/A8b7Td5ZF1e+
	X+P/hXqa+Cjgklq6XMctMfptcAlv60k1viLo5tOES6qVfukcWnVgVMza19XDrNhmRyfh/y75f
X-Received: by 2002:a05:6122:8716:b0:5f0:2026:4b35 with SMTP id 71dfb90a1353d-5f0202664ecmr3474294e0c.20.1796491282829;
        Sat, 05 Dec 2026 09:21:22 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.23.9])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3ecd41sm3852997e0c.12.2026.12.05.09.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:21:21 -0800 (PST)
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
	Jussi Kivilinna <jussi.kivilinna@mbnet.fi>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next v16 0/4] net/sched: cap the accounted backlog before it can wrap
Date: Sat,  5 Dec 2026 12:20:15 -0500
Message-ID: <QDISC-BA27.v16.r0.20261205113823@mojatatu.com>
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
       the packet's accounted length, saturate the fixed-removal helpers,
       and keep the tree reconciliation modular.  The ancestor-room check
       is shared by tbf, dualpi2 and netem; cake adds it in 4/4.

  4/4  cake: split cake_hash() into key extraction (on the unsegmented
       skb) and resolution (after admission), move the split-GSO path
       ahead of the resolution, and refuse a split an ancestor cannot
       absorb.

For the sashikos: net-next, no Cc: stable.  The aggregate wrap predates
every touched qdisc; 3/4 carries a Fixes: naming the size-table commit
that makes it reachable, which a net-next patch may carry.

1/4 and 2/4 are unchanged from v15 and carry no revision-history block.

Changes in v16:
  - the ancestor-room walk skips a parent that never books the counter
    (multiq, mq, mqprio), and the tree reconciliation does not debit it.
  - netem keeps the duplicate depth on every segment of a corrupt split,
    and the split reserves the segment sum on netem and each ancestor.
  - taprio's mirror saturates instead of wrapping, and a graft resyncs it.
  - the split headroom reserves twice the larger of the segment sum and
    the original length, not the growth alone.
  - the segment drop reason is tagged before a split list is freed at
    tbf, dualpi2, taprio's SDU drop and netem's limit and linearize arms.
  - the offload and non-work-conserving flags use a compare-and-swap.
  - 3/4 now also touches sch_multiq.c, sch_mq.c and sch_mqprio.c, so the
    Cc set is re-derived.
  - 3/4 and 4/4 carry the v15 -> v16 block; 1/4 and 2/4 are unchanged.


Jamal Hadi Salim (4):
  net/sched: cake: return the classifier result to the caller
  net/sched: cake: use a dedicated split-GSO list iterator
  net/sched: cap the accounted backlog before it can wrap
  net/sched: cake: hash before segmenting and reject an overlong split

 include/net/pkt_sched.h   |   3 +-
 include/net/sch_generic.h |  75 ++++++++++++++-
 net/sched/sch_api.c       |  66 +++++++++++--
 net/sched/sch_cake.c      | 191 ++++++++++++++++++++++++++------------
 net/sched/sch_cbs.c       |   6 ++
 net/sched/sch_choke.c     |   6 ++
 net/sched/sch_codel.c     |  16 ++--
 net/sched/sch_drr.c       |   6 ++
 net/sched/sch_dualpi2.c   |  30 +++++-
 net/sched/sch_etf.c       |   6 ++
 net/sched/sch_ets.c       |   6 ++
 net/sched/sch_fifo.c      |  15 ++-
 net/sched/sch_fq.c        |   6 ++
 net/sched/sch_fq_codel.c  |  11 ++-
 net/sched/sch_fq_pie.c    |   3 +-
 net/sched/sch_generic.c   |   9 ++
 net/sched/sch_gred.c      |   9 ++
 net/sched/sch_hfsc.c      |   6 ++
 net/sched/sch_hhf.c       |  23 ++++-
 net/sched/sch_htb.c       |  16 +++-
 net/sched/sch_mq.c        |   2 +-
 net/sched/sch_mqprio.c    |   2 +-
 net/sched/sch_multiq.c    |   2 +
 net/sched/sch_netem.c     |  85 ++++++++++++++++-
 net/sched/sch_pie.c       |   3 +-
 net/sched/sch_plug.c      |   3 +-
 net/sched/sch_prio.c      |   6 ++
 net/sched/sch_qfq.c       |   6 ++
 net/sched/sch_red.c       |  10 ++
 net/sched/sch_sfb.c       |   6 ++
 net/sched/sch_sfq.c       |  11 ++-
 net/sched/sch_skbprio.c   |  19 +++-
 net/sched/sch_taprio.c    | 165 +++++++++++++++++++++++++++-----
 net/sched/sch_tbf.c       |  32 ++++++-
 34 files changed, 736 insertions(+), 125 deletions(-)


base-commit: 19c484e12ed269c1ce734f049cc5ccf12cb93a20
-- 
2.43.0
