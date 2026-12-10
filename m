Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882154;
	b=iBcrc7iv5V8CzDHY2I5EJDQ4rrh6Z96YIcdFTgQKLqoUGz5w4c+Wy6UIftgHudCl3MHa
	 4WCev1Abemamt8i5HEr59zME6fIyxu5PxlmgHbbh8+vDcz7olRNekickcM5lG5DiaspoX
	 AgmbT3HZeaCslBoikartkeGklb9RwBpNaPgNLlpB1YSnRReP/PjN5ZHzPVr2nPb/uJLTY
	 ACtwtoqnfWiuByen+X+M0I7kDj9fFxcAe7un/eDQElPePdAYvqn3xRNdcoSG4FKIybmdu
	 NWwtkaFcAU+yC2lP6o1Iwr6cyG27qjY1/h0+2qBUdRs4lFD2O0MjKT5hpe1In66sbDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mL2219L+mLMOd9p1oof0gDxWooHT5yrjG2IGidNdsho=;
	b=iSGcUvwld4y9Du6YSjZMNt9WDVWPWIOOupL7cYyeEfZmBSJwtAuwGScjc8PzWmV0YHyu
	 lzxut9dWRJydqKkM2uzq0Rd1uiTRN3y5OUnV9/YM7br4Ou/4jJKmCMLoRdm+OTwWM2hrU
	 +eg9q4lh6/zjaI6nVx7pAPGg41W9TbmiLQZTG92XDc0lP9QTQ66K0VouL0S7wqU+++Rmg
	 pRmQ3SbcWI4bycez0YLUqDW3ULYNfb6NJNS4k2BpmcrNC6ZnbgCdiHLck4xQGI0YHtOPf
	 a93uCw5lSaL46zp9/QLKc+dKMJr++tR3PByk+j7aAWcQRDrVDBPv/ZZCZ87e5muo0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=zKh6riSF;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFF4606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=zKh6riSF
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5ea969fafeeso639838e0c.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 21:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796882153; x=1797486953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mL2219L+mLMOd9p1oof0gDxWooHT5yrjG2IGidNdsho=;
        b=zKh6riSF03UdfN/v/bsZrH6xb3wpjEGjpsz5jsSH6RAMu43tRlOmnC2zPJdMxJLRyP
         GUwJ5ux/JD6pkCJRirLXHnMq3uc3iMoZVQQp1fr0cLRfkszrd/72bEOyxKJh7IVp/NtJ
         Mze8JmBWwb4RW1cm9ZwXqBCCNmwug/nxeOOpc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882153; x=1797486953;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mL2219L+mLMOd9p1oof0gDxWooHT5yrjG2IGidNdsho=;
        b=Ue+23gYVz6UNG/i2IAtwj/+FQBXztHNqGl2xqgFVDDKkPPGXsxzAjisNTZk6LK9X1m
         Iwuijnsk6gRReneZOGZGuwqtszhSDme8JBYYJuFRiN0w8LBvbG9EbguMwhKTJVQLAQ99
         aKc7Cy8hdqhyaVCBTJ7TcTGgg/u9pA+DBi02AM1fw62MjIz894MspRlxs2pOwnJ/+a7X
         pjhuvhAD5501scBNzC4KHHTbwj8xtOdxY46oBcuZ6wXknI3Ng010bM9gsSCowdoO1ASN
         cgvLTuLFDhFdhbixkByaQWKnlFQ9y1b0npi5Jm0yOPrfIm8LZvHNratXe1kf3wv2OxNj
         yOrw==
X-Gm-Message-State: AB4q+uHGU+QSAwqHITkfDMFkcnn20Iys/0oM0gwPe/LD9xzlL0a5M73E
	sKUBj6rS1zPX2kiBe3Rjodpyvn0ZewYH416dM2J5rpVHD5METmaE/fdj4xj1/ezsP9xm0Y4IHgC
	uwoABRg==
X-Gm-Gg: AZFdTZe195pMTm4IBfGq6KWQrfs22ZpuwqQnITRHdiIzqQUdDQKjCCPtdAYsgwBvBzQ
	Kxo+xpJ6obz3Fg91pffxncxklOXo2Dp5TWl7ywpmCNW1cTxh+OJT4N14PoXqIdohzW9QqpLXlrW
	BxDufoFclp8qD3PJUsUV/nqb1ihPIA6x1enlpA9EuQsePV9FJevo4r4c8Rn/Mhw25fHFPKMw2Mp
	02Kk3HcGbb2Wyz2BubEJcOA/NKZkSm8Ny9d7VTqf+OG5pWC191MLANywTqLpFpE9U4ae9b9nqjy
	MXGkss/2K1jpalOumM71BGDUwEVBtiSJFrduFd8UuV0MM1+SuCjypOoR7iuEMdiyx26AWYzeYyE
	sEANVm9nVtopcCssrC1BoxtHdl5GDHj3CiCwk5/S+F3KMJwBA8OwJkugecobvsSLMnEWY1hlMQv
	wkXUiAgT3sTGp0YRb1HOmIh801ZUYlOShlcbMLoiGoetNSiOg8S5LKkVi5kHcefkIbO3u6sWRjF
	K3sMWnLND5jZU5Pg4EHHJNp2NluWT3mn4pwSyosSPhbPaQr/veK1uGtFIdSNu0/h9PhxOTmXW/P
	WrQ1eRTILAT4xAFrnYM5LxnIqc7RUZ/RGxHDsuC4migGtH3WGMUbf/8hiAQgih0PlEiQPLmMq0m
	hu/mWy6cucJBJQiHLAf8k29VVgl7EnLc3pHF6hIp/rFwaq06fhhOWehzVKxv2GEcO679FW5PVja
	oXKlocVeRucWMa6Dg04fCyj2tD+zzvYaYTAvDvrpC8nN+7RCUTdvL3pab8Zo3usxI=
X-Received: by 2002:a05:6123:146:b0:5f0:460c:c4b4 with SMTP id 71dfb90a1353d-5f0532f219bmr2438051e0c.15.1796882152735;
        Wed, 09 Dec 2026 21:55:52 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0530ad2dbsm1582187e0c.17.2026.12.09.21.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:55:52 -0800 (PST)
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
Subject: [PATCH net-next v17 0/4] net/sched: cap the accounted backlog before it can wrap
Date: Thu, 10 Dec 2026 00:55:15 -0500
Message-ID: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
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

Changes in v17, from the Sashiko review of the v16 posting
(https://sashiko.dev/#/patchset/QDISC-BA27.v16.r0.20261205113823%40mojatatu.com):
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
  - Rebase onto net-next (19c484e12ed2 -> 83b32e3aedf0); 1/4 and 2/4 are
    unchanged from v16 and carry no revision-history block.
  - Keep qdisc_offload_dump_helper() at upstream's clear/probe/set shape
    and route its flag updates through the compare-and-swap helpers.

net-next, no Cc: stable: the fix is a 34-file shared-accounting change
that adds observable refusals and drops.  3/4 carries a Fixes: naming the
size-table commit that makes the wrap reachable, which documents origin
without requesting a backport.

Jamal Hadi Salim (4):
  net/sched: cake: return the classifier result to the caller
  net/sched: cake: use a dedicated split-GSO list iterator
  net/sched: cap the accounted backlog before it can wrap
  net/sched: cake: resolve the flow only after the split is admitted

 include/net/pkt_sched.h   |   3 +-
 include/net/sch_generic.h |  89 +++++++++++++++++-
 net/sched/sch_api.c       |  51 +++++++++-
 net/sched/sch_cake.c      | 191 ++++++++++++++++++++++++++------------
 net/sched/sch_cbs.c       |   6 ++
 net/sched/sch_choke.c     |   6 ++
 net/sched/sch_codel.c     |  16 ++--
 net/sched/sch_drr.c       |   6 ++
 net/sched/sch_dualpi2.c   |  42 ++++++++-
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
 net/sched/sch_netem.c     | 117 +++++++++++++++++++++--
 net/sched/sch_pie.c       |   3 +-
 net/sched/sch_plug.c      |   3 +-
 net/sched/sch_prio.c      |   6 ++
 net/sched/sch_qfq.c       |   6 ++
 net/sched/sch_red.c       |  10 ++
 net/sched/sch_sfb.c       |   6 ++
 net/sched/sch_sfq.c       |  14 ++-
 net/sched/sch_skbprio.c   |  19 +++-
 net/sched/sch_taprio.c    | 188 ++++++++++++++++++++++++++++++++-----
 net/sched/sch_tbf.c       |  34 ++++++-
 34 files changed, 809 insertions(+), 127 deletions(-)


base-commit: 83b32e3aedf0b12c2f07f35819d3c227132c17a5
-- 
2.43.0

