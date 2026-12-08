Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.149.7.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733177;
	b=PC4qVKGtROHd+wv9W2qjyz7mFwFNrcCTMlrpRHpidp7RfxQNVeiuou1IAiq6FV/bXeXJ
	 nkiIE5CH6Sw1y0Z039U3MW7TB/2pDDqlxkn3j9y4JBt2wb12kaR6ZKGrFVbK0JawAT1RT
	 8S7as0hCjWe3XoNvr95El29oowPxU83NedA78amFCqdyHM4meiv/TKiULq8KgzK+U4Z+U
	 9ZKjbZ9CAUf+r1pRp7qdihfn5U3gZIO9+brEI++K4yjLBXvswcMAzv0fyQjqlY3DMgFJg
	 88k1gCb4+GhWlxzFOjV4vXbSXVUc/GrGt7v7c+mKICn9IAny68d/CJjVy4KTQJuAIJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733177;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:CC:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QVWwaOYVecgpx8nBQADLPO0+gJQKoi+2uqGu2eypOlY=;
	b=Vc89WkNJGieFtpFaAkJorHG0NSBAZyFfPrLZgPi1aCLHOphh1VzRMQddgOkWZG2eSYLg
	 q62ZyVaz8Cg9/6pY+6ncibCul6XWHQqaWxyjtFbFP9C/OYgcP/TJ5ycsg/A1+DnZ6Rvjs
	 OnQrNGQFzpeOQxd+WkNc8NCnYRYYdrmmXc2TFmX7HJ6ZVkPtyailF8pD+NlK4cEmVFrLS
	 dqhJ53IG7PGGUqwfM8F818/0OFzTRxFqDqr5BmAs8lx6BzBFrhSiqVfg3cc6nn2O0WKx3
	 wLS5YnSGuCSqwDpgLdLk4R8BhGTHdIlbtPSUt/IpZaLJjE9Je6HliUb1TbYBBCt2E+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-berlin.de;
	spf=pass smtp.mailfrom=tu-berlin.de;
	dkim=pass header.d=tu-berlin.de header.i=@tu-berlin.de header.a=rsa-sha256 header.s=dkim-tub26 header.b=cmIjISFH;
	arc=none smtp.remote-ip=130.149.7.70
Received: from mailrelay.tu-berlin.de (mailrelay.tu-berlin.de [130.149.7.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1D8606A33B
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1D8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tu-berlin.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-berlin.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tu-berlin.de header.i=@tu-berlin.de header.a=rsa-sha256 header.s=dkim-tub26 header.b=cmIjISFH
DKIM-Signature: v=1; a=rsa-sha256; c=simple/relaxed;
  d=tu-berlin.de; s=dkim-tub26; t=1796733175;
  h=message-id:date:mime-version:from:subject:to:cc:
   references:in-reply-to:content-transfer-encoding;
  bh=QVWwaOYVecgpx8nBQADLPO0+gJQKoi+2uqGu2eypOlY=;
  b=cmIjISFH+DjyFuRPuSOWutogC8knYjKMT4/9hPYtXPf37GFNOwAa/U9S
   enBQiC+3MzgJh62nKlt8V1Jw8tnEiIw0KeVIXCyRAzfHbJ9JK9C/i+blk
   b2Zk6fGQxwdbAfhSVTC0HCO3fdwaeh03F9n6MCLtwmpn3Dk2eK0+XLEZT
   0Mdi20jf+8URxHIos8I/M4yv/Q6Q9by+OC8E3As2NW8ncjNwNbgGpLM7g
   i5aMvQnMRb3sEHxYss3NmqLg534sdZnxhuQl5CUGfEH2Q1pDsvbLZj6mx
   qKKRA+4LjLQME6aQl3HGGaKEjPPNA+MBXWxuV/3kQ5k77MlTX80jvIIGG
   g==;
X-CSE-ConnectionGUID: YRDy7Kz8SPmDRx17/Eo8Ig==
X-CSE-MsgGUID: cj+WIH7VSIyXa+k2FoAv4w==
X-IronPort-AV: E=Sophos;i="6.29,85,1794870000"; 
   d="scan'208";a="70535702"
Received: from postcard.tu-berlin.de (HELO mail.tu-berlin.de) ([141.23.12.142])
  by mailrelay.tu-berlin.de with ESMTP; 08 Dec 2026 13:32:47 +0100
Message-ID: <4b9f8cc5-e30e-4392-a8fe-ab45924e7a2c@tu-berlin.de>
Date: Tue, 8 Dec 2026 13:32:45 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>
Subject: Re: [Cake] [PATCH net-next v2 0/4] net/sched: sch_cake: per-packet
 cost of a shaping CAKE
To: Julius Bairaktaris <julius@bairaktaris.de>,
	=?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
CC: <netdev@vger.kernel.org>, <cake@lists.bufferbloat.net>, Jamal Hadi Salim
	<jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Victor Nogueira
	<victor@mojatatu.com>
References: <20261205151156.2702805-1-julius@bairaktaris.de>
Content-Language: en-US
Autocrypt: addr=j.koeppeler@tu-berlin.de; keydata=
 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
In-Reply-To: <20261205151156.2702805-1-julius@bairaktaris.de>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 16:11, Julius Bairaktaris via Cake wrote:
> These patches cut the work a shaping CAKE does per packet.
> 
> Patch 1 lets the shaper's watchdog fire up to four packet times late,
> capped at 100 us, and keeps it exact where one packet time is longer
> than the cap.
> 
> Patch 2 draws the dither of the flow quantum from a per-tin prandom
> state instead of get_random_u16().
> 
> Patch 3 keeps a GSO aggregate whole in its flow queue while its wire
> time is short against the AQM target, and splits it at dequeue when
> COBALT may act on it. Patch 4 skips the flow dissection and the host
> hashes for a packet whose flow already holds an active queue.
> 
> The series applies to net-next on its own. Jamal's "net/sched: cap the
> accounted backlog before it can wrap" [1] rewrites the classification
> and the split-GSO path of cake_enqueue() that patches 3 and 4 change, so
> whichever lands second is rebased onto the other. The split that patch 3
> adds at dequeue refuses only to wrap CAKE's own backlog here; with both
> applied it needs the ancestor check that [1] adds to the split at
> enqueue as well, which goes in with that rebase.
> 
> Each patch now carries its numbers from a Xiaomi AX3600 router
> (IPQ8074, OpenWrt's 6.18 kernel). Tested under QEMU (KVM) on net-next:
> the cake and cake_mq tc-testing cases pass (46 of 46, 1 run); forwarded
> TCP that veth GRO turns into frame lists goes through cake with
> split-gso at 900 Mbit/s and a 300 KB memory limit with the backlog back
> at zero afterwards and no warnings (1 run); each v2 fix has its own
> reproduction, which fails on v1 and passes on v2 (in the patch notes).
> 
> Changes in v2:
> - Patch 1: no slack below about 121 Mbit/s, where it only added delay;
>    message no longer compares with sch_fq (Sashiko).
> - Patch 2: message states the call rate (Sashiko).
> - Patch 3: buffer_used no longer wraps on a split whose segments carry
>    less truesize (Sashiko, and a soft lockup a user of a downstream build
>    hit); the autorate window is left alone by a split (Sashiko, and our
>    own review); the parents count every memory-limit drop; only
>    aggregates queued whole are split later; WRITE_ONCE() for flow->head;
>    comment and message corrected (all Sashiko); SCTP (GSO_BY_FRAGS)
>    aggregates are not kept whole (Sashiko's review against the
>    development tree); nothing is kept whole without a rate; a failed
>    split corrects the tin's packet count.
> - Patch 4: message names the miss cost and the nat case (Sashiko).
> - Rebased onto net-next d5cf954cebe4.
> - Two older bugs Sashiko's review led to, an autorate window that wraps
>    when the ACK filter drops a longer ACK and the overhead of an SCTP GSO
>    packet, are sent to net as their own series.
> - v1: https://lore.kernel.org/all/20261129151144.2194312-1-julius@bairaktaris.de/Hi,

I tested v2 on an Intel Xeon Gold 6209U (20 cores, 40 threads, 2.1 GHz)
with an Intel XXV710 25G NIC (i40e), two hosts back to back. The DUT
forwards (the other host sends TCP, GRO/GSO/TSO on in all cases), both
ports with 1 queue (IRQ on CPU 0), 4 queues (CPUs 0-3) or 32 queues
(CPUs 0-31), through one root CAKE (diffserv3, split-gso). Kernel:
net-next d5cf954cebe4 as the base, 30 s per run. Values are the median
(min-max) of 3 runs.

1) rtt 1ms (lan, target 50 us) with a 1 ms path RTT (netem on the ACK
    path), 1 Gbit/s, rate in Mbit/s:

   1 queue:

   flows            base              v2
   1 cubic      494 (424-516)     109 (108-116)    -78%
   1 BBR        716 (716-717)     665 (662-666)     -7%
   8 cubic      955 (955-955)     898 (894-899)     -6%

   4 queues:

   flows            base              v2
   1 cubic      461 (392-472)     116 (108-121)    -75%
   1 BBR        713 (712-714)     651 (650-652)     -9%
   8 cubic      958 (958-959)     914 (907-914)     -5%

   32 queues:

   flows            base              v2
   1 cubic      401 (389-538)     119 (118-123)    -70%
   1 BBR        712 (711-713)     652 (651-660)     -8%
   8 cubic      959 (958-959)     919 (913-920)     -4%

This is a regression from patch 1. At 1 Gbit/s the slack is four packet
times, 48 us, almost the whole 50 us target. When the watchdog fires
that late, the catch-up burst can drain the queue; CAKE then resets the
shaper to "now" and the time it still owed is lost. The late wakeup also
adds sojourn time, which the 50 us target turns into more drops.

2) Default rtt, ping in ms:

   1 queue:

   case                base                 v2
   1G, 1 flow   p50  0.063 (0.062-0.065)  0.164 (0.154-0.192)
                p99  0.126 (0.123-0.128)  0.672 (0.623-0.686)
   1G, 8 flows  p99  0.170 (0.125-0.180)  0.303 (0.291-0.447)
   330M, 1 flow p99  0.212 (0.210-0.216)  0.412 (0.359-0.485)

   4 queues:

   case                base                 v2
   1G, 1 flow   p50  0.140 (0.078-0.144)  0.135 (0.134-0.186)
                p99  0.251 (0.122-0.261)  0.647 (0.647-0.659)
   1G, 8 flows  p99  0.186 (0.170-0.222)  0.311 (0.283-0.381)
   330M, 1 flow p99  0.144 (0.115-0.266)  0.543 (0.407-0.590)

   32 queues:

   case                base                 v2
   1G, 1 flow   p50  0.085 (0.079-0.090)  0.141 (0.129-0.149)
                p99  0.130 (0.129-0.143)  0.625 (0.605-0.746)
   1G, 8 flows  p99  0.248 (0.180-0.345)  0.296 (0.288-0.349)
   330M, 1 flow p99  0.155 (0.124-0.158)  0.368 (0.310-0.540)

This comes from patch 3: a ping waits behind a whole 64 KB GRO
aggregate, about 0.52 ms of wire time at 1 Gbit/s, within the 625 us
bound of the patch but visible. The same holds at 330 Mbit/s: without
patch 3 the ping p99 is close to the base level, without patch 1 it
barely changes.

3) Default rtt, rate in Mbit/s:

   1 queue, 5 Gbit/s configured:

   flows           base                 v2
   8           5001 (5001-5001)    5000 (5000-5000)       0%
   128         4537 (4476-4556)    5000 (5000-5000)     +10%

   1 queue, 20 Gbit/s configured:

   flows           base                 v2
   8           9656 (9642-9693)   16549 (16474-16621)    +71%
   128         7118 (7111-7142)   11830 (11716-11934)    +66%

   4 queues, 5 Gbit/s configured:

   flows           base                 v2
   8           5001 (5001-5001)    5000 (5000-5000)       0%
   128         2453 (2448-2476)    4221 (4193-4228)     +72%

   4 queues, 20 Gbit/s configured:

   flows           base                 v2
   8          10138 (9862-11460)  19985 (19967-20002)    +97%
   128         2474 (2473-2476)    4228 (4208-4248)     +71%

   32 queues, 5 Gbit/s configured:

   flows           base                 v2
   8           5003 (3912-5003)    5000 (5000-5000)       0%
   128          709 (705-713)      1132 (1132-1136)     +60%

   32 queues, 20 Gbit/s configured:

   flows           base                 v2
   8           4017 (3750-4647)   19903 (19371-19980)   +395%
   128          704 (704-707)      1132 (1120-1144)     +61%

This is the big win (given GRO is enabled). With 8 flows, patch 3 keeps
the GRO aggregates whole and the root lock is taken once per aggregate
instead of once per segment; CAKE then reaches the 20 Gbit/s shaper rate
with 4 and 32 queues (16.5 Gbit/s with 1 queue). With 128 flows the gain
is patch 2: with 32 queues base tops out at about 0.7 Gbit/s, where
get_random_u16() took 12-13 % of the busy cycles under the root lock; v2
reaches about 1.1 Gbit/s.

   busy cycles per sent packet, default rtt:

   1 queue:

   case            base                  v2
   1G, 1 flow    11450 (11276-11459)    5973 (5700-5988)    -48%
   1G, 8 flows   14422 (14316-14576)    9235 (9190-9555)    -36%
   5G, 8 flows    6717 (6593-6732)      4463 (4422-4472)    -34%
   5G, 128        7788 (6106-7893)      6887 (5439-6917)    -12%
   20G, 8 flows   3700 (3424-3703)      2164 (2143-2177)    -42%
   20G, 128       4965 (4953-4979)      2951 (2857-2976)    -41%

   4 queues:

   case            base                  v2
   1G, 1 flow    11299 (11231-11311)    6261 (5919-6429)    -45%
   1G, 8 flows   17785 (17628-18880)   11286 (10675-12269)  -37%
   5G, 8 flows   11628 (11375-11711)    5829 (5347-5990)    -50%
   5G, 128       30232 (28010-30347)   17342 (17059-18005)  -43%
   20G, 8 flows   7374 (6995-8159)      3866 (3766-3921)    -48%
   20G, 128      29969 (29429-30798)   17375 (16898-17595)  -42%

   32 queues:

   case            base                  v2
   1G, 1 flow     9390 (8726-10605)     5825 (5731-6042)    -38%
   1G, 8 flows   16374 (15622-16472)   11479 (11109-12661)  -30%
   5G, 8 flows    9676 (9173-10303)     5409 (4639-5587)    -44%
   5G, 128       27553 (27531-27747)   20541 (20248-20864)  -25%
   20G, 8 flows  10212 (9148-10929)     4079 (3730-4148)    -60%
   20G, 128      27816 (27444-28094)   20352 (20086-20700)  -27%

Mostly patch 3 with few flows and patch 2 with 128 flows; at 1 Gbit/s
with 8 flows about a third of it is patch 1 with 1 and 4 queues (see 4).

4) Patch 1 alone: v2 without patch 1 vs v2, default rtt, busy cycles
    per packet:

   1 queue:

   case            without P1              v2
   330M, 1 flow  17140 (16202-17493)   14964 (14002-15142)  -13%
   1G, 8 flows   10941 (10785-11067)    9146 (9124-9471)    -16%
   5G, 8 flows    5158 (5068-5191)      4438 (4406-4509)    -14%

   4 queues:

   case            without P1              v2
   330M, 1 flow  17784 (17316-18101)   14946 (14941-15019)  -16%
   1G, 8 flows   13505 (12569-13805)   11043 (10835-11106)  -18%
   5G, 8 flows    6256 (6064-6534)      5658 (5387-5801)    -10%

   32 queues:

   case            without P1              v2
   330M, 1 flow  16817 (14728-17036)   15900 (11287-15912)   -5%
   1G, 8 flows   12334 (11854-13115)   11479 (11109-12661)   -7%
   5G, 8 flows    5867 (5546-6210)      5409 (4639-5587)     -8%

With 1 and 4 queues the saving is clear of the noise at all three rates
(10-18 %); with 32 queues it is smaller (5-8 %) and the ranges overlap.
So patch 1 trades a 10-18 % saving for the regression in 1). (At least
in my test setup :) )

Best,
Jonas>
> I used Claude (Anthropic) to help write these patches.
> 
> [1] https://lore.kernel.org/all/QDISC-BA27.v13.r0.20261127065026@mojatatu.com/
> 
> 
> Julius Bairaktaris (4):
>    net/sched: sch_cake: give the shaper timer slack
>    net/sched: sch_cake: dither the flow quantum from a per-tin generator
>    net/sched: sch_cake: keep short GSO aggregates whole
>    net/sched: sch_cake: skip the dissection for a packet of an active
>      flow
> 
>   net/sched/sch_cake.c | 357 ++++++++++++++++++++++++++++++++++++++++---
>   1 file changed, 332 insertions(+), 25 deletions(-)
> 
> 
> base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d



