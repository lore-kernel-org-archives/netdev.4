Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857724;
	b=LJt8Y/zubfJ4s2VWSVNPsFiaKrWJpdgAekfJu25uYMTD6xA6dN6Nh+zAfvcpG4zsLpX5
	 SocnEDdoQfCb7irhNrtQrMXJ0fN68vgrqD8jOfHS8BpjFe8nLM94NU1cI4AU5PdsKn+sA
	 WBFAredTQhbw5xLC96g5omNV1rTqlzSEMnk1tJhWTvdD1CPsEJOCcrBcXiCHwRBZhxQR8
	 +RKc7YsR5LEPEv1DKplAEM2Y8hCwzpKcYIuMNgiuFU4PjNmx7nPSYjE072XWZcviaR7iZ
	 P9I2jQO4KyfmaudTt7ol/DZ3CAADwNb2ocaT0X1+OKemNcbe22qTug+pLTP5GsSpsYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nFkcrynALwaVeLQV96a5SvwS186sKPLBGmjI9gSWgyU=;
	b=U2s53OSXkxREIdzMLkfkcm9SOIeOQ2Vlx7OAv2r1ElJmEXeVFtv3t+WHmOOvnQ6A4O7V
	 hlrmc1TBlm6LEhqlEwHN42YHn1oB3Ox7dTN9qwxjmSZ8p4HozHbyqj+KK3bbmXuOAsi0E
	 2Td9Pg6TplCgcNFm98b3AC98oc22yJeHp5HjVifxMwCqxH84fAHwVgBN4waqZXEKKn7v/
	 QgiACNhqp8tBQEWHHucXO+bb8N8MhLSRSkEuGrKE0bMxB7zSB8bcxieLD+2MEXl59U10P
	 pMzpbckXDnWqXW5Sf8ehPsbDvY8N+cuUOELvJfISL0tBaRwBfYSm91TFmzjoAZxbuVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=aOFBXi3f;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EF4606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=aOFBXi3f
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so4241146c88.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 04:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797857723; x=1798462523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nFkcrynALwaVeLQV96a5SvwS186sKPLBGmjI9gSWgyU=;
        b=aOFBXi3fnF5DyybyknY5tKWV2M0JjPIZsoAYliVBqd+UuBlVZPAQyeTIqjMBGHyj62
         yMkOno5E9ykQYXDQYsV+3RticNjTWGAS3uJGDVxQVjjaE8vI8S2fjVGErqqe0whNhJGY
         h+m+M2YDdrF3+ZHWoctz86ZDWKh5/Q5YDLib8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857723; x=1798462523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFkcrynALwaVeLQV96a5SvwS186sKPLBGmjI9gSWgyU=;
        b=Vo3WBhGW41xYgx5elcPBV+4liSlp1k7RjqPoIWCR+SRarO1dN5OT5HvOTfmW5BduFh
         celFt2bIcgxYIXYTmIr9MPmmF7sCPDzhOsCuRED0EqgxtCHW33d4PSmjHPuHPVx/zOpO
         zFdzJNwu8vtyTMV1mi91ekiS88R5xseIXNr+uNOCT3hdm/puMV/9Nf9Jkipdq4Pk8yfK
         f+CFNlIu/IYYUTEa9Iq3/3txSyS2EkhRpNp2XXoFwzkEeJOkDAMelwbENObW2Ga2GpMS
         AB9VDYmFuKcm+TwteQMwVyLnnQidLN2PUcmM7LVfxKUC6YqNuRFyKRCVHbv38WKY3SP3
         IQVg==
X-Gm-Message-State: AB4q+uE5Pp/c7pJ42jOEHwUZWsrpXJDN5pvTKitLMQwFB76Loz5eTlBT
	aDas2QK7CSqMmY7IJCONuft0g6h9h+3HBcMn4bI1QActf9FWS0JyrLzoRpQnUEsFVYDANB5cNzs
	KG7k=
X-Gm-Gg: AZFdTZfeYWCgm0fMExnJ3LxC3G+JqOWqoxVmZzcaVgwW8I9Qp0oyj0Ir/ixMsjvXL5+
	UaTLBQM3FsAD4oNP1iaJ+G/preCkK5Z2diw7fxYLvYfXxee7g2ogRblvVKMQyu5dtCKu3zSQJsu
	PfnLj3pJYBA5indqoL6Ggshnnb/GeHYAGMnZ6YCd89vVv3Eo06yAV075NhbhezA5CSI0zbmgB+9
	5uEFJv1yuqz7aRHqXAJ66Qy2cgcEKLh9RMrTFgFV0IhFz0SErD6zKRyMfov0hFX5oWBkE+9hZok
	ERU7kyAOfdIa34paMaWNIWO4JdlBMPkALDPTTZxwMLIPo/ORI/0nHGyVkMbuYjkGayDJ2zgs+Fq
	Q1L/jzktwomMhrSZkZWuxXZT82f46OayvKtBaMelBi/saM3ZhGkV3YVTc71wy+ql6IlaFSreLnQ
	udtfE+z/J4k7ZaN09kIT4yTuHoiPkkhCaq7Gm6AsY6dwR+HorR1NyGsKor72hODqr90JBzZUNYe
	5L9jUJa/CWjCOeSlIKW20R7QLOOb3G8ri+xX/PG4/10Pw2keyXcHam0iRQDCs860p/TK1Qv9JaF
	b2J1ta4GmSsF3MomFCLcjhk9ZfZ0l/wjgPCqxDnibBrO1vkPQ9siTPwD
X-Received: by 2002:a05:701a:cbe2:20b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1c151249667mr7025906c88.26.1797857723272;
        Mon, 21 Dec 2026 04:55:23 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::2000])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm28870792c88.11.2026.12.21.04.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:55:22 -0800 (PST)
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
	sashiko-bot <sashiko-bot@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v5 0/6] net/sched: bound the deficit-refill dequeue loops
Date: Mon, 21 Dec 2026 09:55:10 -0300
Message-ID: <QDISC-TIAE.v5.r0.20261218103652@mojatatu.com>
X-Mailer: git-send-email 2.56.1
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

DRR, sfq, fq, fq_codel and fq_pie refill the head entity one quantum at a
time until it can send. With a size table that inflates packets to 1 MiB
and a quantum of 256, a single dequeue over N entities can loop N * 4096
times under the qdisc lock. This series skips the rounds in which nothing
can send, so a stalled round costs O(N).

Measured on a 2-vCPU VM at 8192 backlogged entities, the longest single
dequeue and the total time in the dequeue function go from:

    fq        11.2 ms -> 45 us      165 ms -> 4.0 ms
    fq_codel  72.7 ms -> 84 us       75 ms -> 2.9 ms
    fq_pie    74.2 ms -> 49 us       77 ms -> 3.0 ms
    sfq       70.7 ms -> 56 us       76 ms -> 5.3 ms
    drr        538 ms -> 0.75 ms    541 ms -> 3.9 ms

The shape follows the fq proposal Eric Dumazet made on the v3 posting. As
long as no entity can be served, a round gives one quantum to every entity
and leaves the list order unchanged. The rounds still owed can therefore
be computed from the current head at any time and added to all of them in
one pass.

An empty flow gets the credit it would have had when detached and is
detached on its normal visit. A dequeue-local visit counter bounds the
scans: scan on the 8th visit to an uncredited entity, then allow the next
only after as many visits as entities the last scan looked at, and stop
scanning once a one-quantum refill in the same call has made a non-empty flow
of the same band servable; the suppression is set only when the refilled
flow stays on the scanned band's old_flows and is cleared if it leaves the
list unserved.

The bulk pass skips the gaps between credit levels, not the levels
themselves. fq_pie, drr and sfq serve the first eligible entity, so a
dequeue call is O(N); in fq a throttled flow and in fq_codel an AQM-dropped
flow can still cost one pass per level. A per-call cap for those two is
left for a follow-up.

This is a net-next series. The one-quantum refill is each qdisc's original
design, and the observed effect is a long BH-disabled stall, not a crash,
a use-after-free or an OOM, so there is no regression to anchor and no
stable backport.

1/6 fq, 2/6 fq_codel, 3/6 fq_pie, 4/6 drr and 5/6 sfq, one patch per
qdisc. 6/6 adds the DRR tests for the refill result, the service order,
the per-class quantum rounds and the inflated-packet arithmetic.

v4 -> v5:
- suppress the skip-rounds scan for the rest of the call once a one-quantum
  refill leaves a non-empty flow of the same band servable (only when the
  flow stays on the scanned band's old_flows; cleared when it leaves the list
  unserved); count visits only on the old list and reword the 8th-visit
  threshold.
- after a successful bulk refill, drr and sfq no longer rescan in the same
  call.
- return before the second pass when the credit add is one quantum.
- state each site's actual bound instead of claiming all dequeue work is
  bounded; no Fixes: tag (net-next hardening).
- drr: the commit says drr_change_class() now takes the tree lock.
- tests: wait for the first packet instead of a fixed sleep, assert
  backlog/qlen and per-class deficits, use quantum 300 for 6b1d, and add
  d8e1 for two classes with different quanta.
- review: Sashiko gemini
  (https://sashiko.dev/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com)
  and nipa
  (https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com)

v3 -> v4:
- one patch per qdisc.
- the round tracking (first/scanned) is gone: the rounds are derived from
  the current head, so the throttle, drop and detach paths are untouched.
- empty flows are credited as if detached and left in the list for their
  normal visit; for fq_codel this also keeps the CoDel reset done by
  codel_dequeue() where it was.
- the scans are bounded by a dequeue-local refill counter.
- drr aborts a scan on a NULL child peek, as its dequeue loop already
  handles that case.
- ETS is left alone; it has at most 16 bands, so it was never that slow.
  Its test goes with it.

v1 -> v2:
- fq, fq_codel and fq_pie moved to their own patch (2/3).
- empty flows are credited and removed as the old loop would.
- tests reworded, ETS case added.
v2 -> v3:
- drr: a class quantum change takes the tree lock, so the round count and
  the refill use one snapshot.
- the skip is repeated after a bulk refill, so a child that exposes a
  longer head or changes state leaves the fast path after one more pass
  instead of falling back to the one-quantum loop for the rest of the
  dequeue.

cake_dequeue() has the same one-quantum refill, but its dithered quantum
makes the right fix a different one; it is not part of this series.

v4: https://lore.kernel.org/netdev/QDISC-TIAE.v4.r0.20261214094809@mojatatu.com/
v3: https://lore.kernel.org/netdev/QDISC-TIAE.v3.r0.20261109173518@mojatatu.com/
v2: https://lore.kernel.org/netdev/QDISC-TIAE.v2.r0.20261015163454@mojatatu.com/
v1: https://lore.kernel.org/netdev/QDISC-TIAE.v1.20261008110502@mojatatu.com/

Victor Nogueira (6):
  net/sched: fq: skip empty rounds in the deficit refill loop
  net/sched: fq_codel: skip empty rounds in the deficit refill loop
  net/sched: fq_pie: skip empty rounds in the deficit refill loop
  net/sched: drr: skip empty rounds in the deficit refill loop
  net/sched: sfq: skip empty rounds in the deficit refill loop
  selftests: tc-testing: pin the DRR deficit refill semantics

 net/sched/sch_drr.c                           |  84 +++++++++++-
 net/sched/sch_fq.c                            |  94 +++++++++++++-
 net/sched/sch_fq_codel.c                      |  96 +++++++++++++-
 net/sched/sch_fq_pie.c                        |  86 ++++++++++++
 net/sched/sch_sfq.c                           |  77 ++++++++++-
 .../tc-testing/tc-tests/qdiscs/drr.json       | 122 ++++++++++++++++++
 6 files changed, 552 insertions(+), 7 deletions(-)

base-commit: 06497eda6e95608178ea0fa6a64214e4936ebee2
-- 
2.43.0

