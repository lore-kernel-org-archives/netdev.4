Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263965;
	b=JEqHja3cggmN2hVLzIFTDi7+D2vWoW90aNszOC2x3K6bAPWAx8bySmweysAQopkJelwY
	 bHgBTuyr73xCEjAXFxWzHeoVJwduTpSEV2Mg6ReWfw5ePPTd30SbHAlmcZBdRjEN6STeP
	 IX6FZCD67nQvOhfPvUoAnpUqsZ9oFP5m2aLXD1lgfZXSAXTUrMC+5y/Kd63HzJYEB2+Xn
	 jaNVRmz+1kA45nCl0Gw86aaWNpNslAQT9GHWNfzQ5YhMUHaBf0E8KR19LA26hqrREkid9
	 dr+7rBfIiGdnwdohCnM8ay9prbbG9N9A+6BHkIlws4+8eHS75P1j9ceVlPSs9jH7fNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rrPfNAfqUX2WKtZzbJlCLf+47Uvz8QjTV2+jOSBJGZc=;
	b=BRgvpQIBGmRpjGNHG+odoQx1kNTp2ulD12EBrXRTyaECZbS+rBbpfogzGapT8obeIgX8
	 jW7eKZ25CbEDoNAXscsE7LKBx7nvUkL5wreOthceTbec69jy4fA4NtGmGVjqmJoFsSz6m
	 VIlxihVQnEazWe7Tk8AL0l37oSH1+26hEx6QBIh57RTYFaU8l2zbpre36k4wVJJUEWmfA
	 JOtE//5sZTKyrOvEtjTG+GrW0CNnxksJnrCmEMDxN7ylsjK5Tq+tTULbaG39BuV6vj2t4
	 iJXkGSYH708RYORqAiBYLjJk9DZMue0qDEeanZh7ovuPvWqf+64x0Wn+8nU56DH4xzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Los2mnD1;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91850606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91850606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Los2mnD1
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso6296132c88.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797263964; x=1797868764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rrPfNAfqUX2WKtZzbJlCLf+47Uvz8QjTV2+jOSBJGZc=;
        b=Los2mnD1ux4gtbIglzUmLx8pBcox2U99gKv4/SsdLtUDDmEe+3XGJBogjnsZiVeXEK
         t2kz+o7qjQDWVRaQfDyCPHTpginqTga8MJaphw4I/BlBFdII3v0u3pzqFhTHQsSq0WbK
         zWPP/LDYnEHoBbcFkraJTHiwy87DCdiXri8pM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263964; x=1797868764;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrPfNAfqUX2WKtZzbJlCLf+47Uvz8QjTV2+jOSBJGZc=;
        b=PC11yn9OyGhcv5pP7zqDi/xvXEqI4OR5y9Mhxh8l/s2R4Sjca4iQXUCqlBXrXaA+us
         0pQoB2a+RgErb8a8WkZCLe+JFqAlU+hLWYNm6rLLj7Q8H8OOIPh2nfkdEE7Pld82AKpG
         hRU5JW5kooo/HerU9ORvKqgMaq/UllxatuseULfbajWkCr4u/i5gqPLQmxmmBLBx9gm1
         TOutOpHxvf4uNhhXN5fIe2xgJUEqeuoEnONjtfOZAJfMNZ3jhEJzXI7DyHJW4gklyn/R
         +tNioUpDx5YprpZOte1DnJQ8j5Ja3gwFdSLSGPCgDNAjNDFgGp01TnZK9k1VhBDT4iNP
         CisA==
X-Gm-Message-State: APuU4Z/oQnMSSldMl3Hp5dOY4EjvMt6ZFuyVvxTvDP1HKzTDPB1biAav
	sw+GnRqGJh54YvVDCgPUDR6Yf2x1rQfPxgXOqkwKgTm9fNvdcM1Dne5/RTct2oLoLWPWPObdZ5S
	eovY9Lw==
X-Gm-Gg: AZFdTZekp9MA7OSEi/IywxogrEKFU8YTtExahv6tfK9tJhBwbsxv6IdKdRukiqlVbcM
	A6hlU/MEbAFDHjTC3F93SUsG6VrIE1EUqd0JwwN6SeoufMDz3Jsm5c3dcbDbEwkPs3LTkPHGM0N
	8xyFpkZ/lJjzJ9c3744jAUxBg5Vys4QADIYwJHbCypNlonVfq0ADbZ2munPr7gi8XQOB3VKrFxe
	Zy8jQ29g702DB3fU8/L/WPQ+jEtSfTlQHNbJivyc2V3tilRtxJtB6ZPV0YS+TAlctmqvg9Z7ur/
	8byxjOjbWCvVFOQXYNJD9SD/NtE/jUVTbv+/d/mab9cngjasEdJ8XM1JVTG2boAZySQ/8L/NaBI
	uDVSrwyhRQby1AQwTJ7+PQv0s/+EhgRyp/3YahNvZq8+JTV11EOm3V4zJwqXnPuThXly6YpRpay
	BAA7yI14d+hVO+7LGY2tOIoUu5knBOPxQxndzLydExMZ5C3cuSKFpj/u4xi44icCqfx53V/yWoF
	AB0WJARg8MC3aPe0a2TJaxquP3ETQOaeS3hl0LwbDbCWlEpDBhfdYKKYRp4gY5/SBn93JKtJGIo
	vLRdm/PR+J/B83KD6qdK65p49RoT2/4+psmuHExFR9FRwzI9YQTkT0sY
X-Received: by 2002:a05:7022:b1c1:20b0:1b5:3616:5961 with SMTP id a92af1059eb24-1b621ab33dcmr5327035c88.4.1797263963410;
        Mon, 14 Dec 2026 07:59:23 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm22276067c88.15.2026.12.14.07.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:59:22 -0800 (PST)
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
Subject: [PATCH net-next v4 0/6] net/sched: bound the deficit-refill dequeue loops
Date: Mon, 14 Dec 2026 12:59:11 -0300
Message-ID: <QDISC-TIAE.v4.r0.20261214094809@mojatatu.com>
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

The shape follows the fq proposal Eric Dumazet made on the v3 posting.

As long as no entity can be served, a round gives one quantum to every
entity and leaves the list order unchanged. The rounds still owed can
therefore be computed from the current head at any time and added to all
of them in one pass.

An empty flow gets the credit it would have had when detached and is
detached on its normal visit. A dequeue-local refill counter bounds the
scans: scan after a few refills, then allow the next only after as many
refills as entities the last scan looked at.

This is a net-next series. The one-quantum refill is each qdisc's original
design, and the observed effect is a long BH-disabled stall, not a crash,
a use-after-free or an OOM, so there is no regression to anchor and no
stable backport.

1/6 fq, 2/6 fq_codel, 3/6 fq_pie, 4/6 drr and 5/6 sfq, one patch per
qdisc. 6/6 adds the DRR tests for the refill result, the service order
and the inflated-packet arithmetic.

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

 net/sched/sch_drr.c                           |  69 ++++++++++-
 net/sched/sch_fq.c                            |  82 ++++++++++++++
 net/sched/sch_fq_codel.c                      |  81 ++++++++++++-
 net/sched/sch_fq_pie.c                        |  78 +++++++++++++
 net/sched/sch_sfq.c                           |  68 ++++++++++-
 .../tc-testing/tc-tests/qdiscs/drr.json       | 109 ++++++++++++++++++
 6 files changed, 484 insertions(+), 3 deletions(-)

base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
-- 
2.43.0

