Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693276;
	b=K+EpQrkp3R21pI+KiiV52LvtRhAZVlCsigNmhevrW4WnqNLfkwxfUz/zzQGoL4NoT8Bo
	 ReFYS3YW+9wgzSTMMoEzUmfTldpie4AqP7Dv6DKdpgtRKYTy8vPCPho7CjZqBJq71tCkA
	 fY3fylqQlicnozODIdVOqzNaW/xHZmM4cuzLg4Om6cKTdS6w+Kurr+qBeRI5SCEKqsuW0
	 vKROktq0vAZASicot6lfEEWdPDJo9LZoq7H+KtdkQPQyYolgJfYrej35fs8bwcCRcq2mV
	 hDPCHRljNGvCwILMTdavGCmHihRLyz+pYeMcnEsnTOGhFORNQpTZtrb6FWNu1tL9c6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693276;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8ATWZaDZAgm7rmfzB1+Y5/MhaS5g4xAXu8cQPaUG5VU=;
	b=YMwg86EoexaiY67rpdm2bNLa5KB6lueQSUwtK31rUh0nDPdV93yKMtjxaIHvHwtYqMvc
	 9iGVlYVvzSTm3xTtK7ygX66AVGSKdnexaNxUUYxK0iJGaDgzHDG06rSu8UNOMaIB3rSq8
	 mE/QlgMXSwqav2k5k2tTWE2UHNzpxcCqPOr7vvA+bM2iOIgBrXiOQozLU+xcEiijAYecD
	 3mqDYW1gYsdBXivWBs9gP3JnHrVyHGIr13mTgAxmXtVPyx7MDWjaZdX/OAuQAtkEILf6j
	 er7GkB6A/Y56evLjbeXBlncf0cWysdezYll1NMKGntGsjS9fqSnGky1QJ04t6HsHhrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=j14I8h3y;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7FF606A334
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7FF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=j14I8h3y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797693266; bh=LSdVYK3JzDJIssMHG0FabfYAGT3WvoPJ7fPldMD111I=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=j14I8h3y7WyUve3w1XhPxbZDh1UL2fSWjp/YrBuNdZeU85z1TaevsnxR5jOwGaAfd
	 Wjv8HI+kG1DQkXAUSJuapjnGZZIJn0ARrEKD3sod35xF2Z3HpSDcn6gek7nSXpJpRS
	 Z1clVu+jYcdUqG54Iirx+p0jCllF2omjL0CdcagWJlxTBp9ljJhiwl9PQnVpAOwGg6
	 Zon/DMr9fp4pwSSi739LtocfWOP8TnbSZWaf2v0ndaijA0Xw/OlLUGC2A3Y1b5olcy
	 VJ8mGwKpkUYRpgLNqzeJE3HJN0cBGTUnytclhzZCLoevsNGtQQG59/X1/mJiMsLAMS
	 kkYYd56M/wAgg==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Willem de Bruijn <willemb@google.com>, Julius Bairaktaris
 <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, cake@lists.bufferbloat.net, Jonas =?utf-8?Q?K?=
 =?utf-8?Q?=C3=B6ppeler?=
 <j.koeppeler@tu-berlin.de>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri
 Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Victor Nogueira <victor@mojatatu.com>
Subject: Re: [PATCH net-next v3 0/3] net/sched: sch_cake: per-packet cost of
 a shaping CAKE
In-Reply-To: <willemb.24ae6bfccca21@google.com>
References: <20261212165936.4080290-1-julius@bairaktaris.de>
 <willemb.24ae6bfccca21@google.com>
Date: Sat, 19 Dec 2026 16:14:25 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87cxqxcnfy.fsf@toke.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Willem de Bruijn <willemb@google.com> writes:

> Julius Bairaktaris wrote:
>> These patches cut the work a shaping CAKE does per packet.
>>=20
>> Patch 1 lets the shaper's watchdog fire up to four packet times late,
>> bounded by an eighth of the smallest tin target and by 100 us, and keeps
>> it exact where one packet time, as the shaper charges it, is longer than
>> that bound. Patch 2 draws the dither of the flow quantum from a per-tin
>> prandom state instead of get_random_u16(). Patch 3 skips the flow
>> dissection and the host hashes for a packet whose flow already holds an
>> active queue.
>>=20
>> On a Xeon Gold 6209U forwarding TCP through an i40e NIC into one CAKE at
>> the default settings, Jonas K=C3=B6ppeler measured [2] that v2's patch 1=
 took
>> 10-18 % fewer busy cycles per packet with 1 or 4 NIC queues and 5-8 %
>> with 32 (v2 with and without patch 1, 3 runs each), and that with 128
>> flows on 32 queues get_random_u16(), which patch 2 replaces, took
>> 12-13 % of the busy cycles without the series. At the default target
>> and without an overhead setting, the slack of patch 1 is the same in v3.
>>=20
>> On a Xiaomi AX3600 (IPQ807x, 4x Cortex-A53) shaping PPPoE at
>> 320/168 Mbit/s with cake_mq on four queues (diffserv4, nat, 8 TCP
>> streams to a server, the series against the same kernel without it,
>> 3 runs each), throughput is unchanged (297.4 vs 295.7 Mbit/s down,
>> 157.4 vs 157.6 Mbit/s up), and the CPU used by the whole box (21.5 vs
>> 20.6 % down, 14.3 vs 13.0 % up), by the busiest core (29.0 vs 26.5 %,
>> 19.6 vs 17.1 %) and the latency under load differ by less than the
>> spread between runs. cake_mq divides the rate among the active queues,
>> so each of the four shapes at 80 or 42 Mbit/s, where one packet time
>> is longer than the bound of patch 1 and the timer stays exact: the
>> watchdog fired about 28000 times a second with and without the series.
>>=20
>> The series applies to net-next on its own. Jamal's "net/sched: cap the
>> accounted backlog before it can wrap" [1] rewrites cake_hash(), which
>> patch 3 changes, so whichever lands second is rebased onto the other.
>>=20
>> Tested under QEMU (KVM) on net-next: the cake and cake_mq tc-testing
>> cases give 45 of 46 with and without the series (4365 "Show CAKE class"
>> fails on both, 1 run). The runs for patches 1 and 3 are in their
>> messages and notes.
>>=20
>> Changes in v3:
>> - Dropped "keep short GSO aggregates whole" (Toke).
>> - Patch 1: the slack is bounded by an eighth of the smallest tin target,
>>   after Jonas K=C3=B6ppeler's report of a regression with the lan preset=
 [2]
>>   and Sashiko's review; the packet time is that of the charged frame
>>   length (Sashiko).
>> - Patch 3 (was 4): message gives a measurement after the change and the
>>   nat case (Sashiko).
>> - Rebased onto net-next 82560a7ce5dd.
>> - v2: https://lore.kernel.org/all/20261205151156.2702805-1-julius@bairak=
taris.de/
>>=20
>> I used Claude (Anthropic) to help write these patches.
>>=20
>> [1] https://lore.kernel.org/all/QDISC-BA27.v13.r0.20261127065026@mojatat=
u.com/
>> [2] https://lore.kernel.org/all/4b9f8cc5-e30e-4392-a8fe-ab45924e7a2c@tu-=
berlin.de/
>>=20
>> Julius Bairaktaris (3):
>>   net/sched: sch_cake: give the shaper timer slack
>>   net/sched: sch_cake: dither the flow quantum from a per-tin generator
>>   net/sched: sch_cake: skip the dissection for a packet of an active
>>     flow
>>=20
>>  net/sched/sch_cake.c | 148 ++++++++++++++++++++++++++++++++++---------
>>  1 file changed, 119 insertions(+), 29 deletions(-)
>>=20
>>=20
>> base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
>> --=20
>> 2.53.0
>>=20
>
> Could use a CAKE maintainer opinion

Sure, will take a look at v4.

-Toke
