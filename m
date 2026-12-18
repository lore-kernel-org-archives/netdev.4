Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625185;
	b=TofD38C9bvJVL6rU1lbkBsQySfmVyCzvpHqWTJDC+baeQNY8ymzjpyqxkoVnmN9ZX2ti
	 E1d6+2/sbgtX3Pajyw6n/a6RjNLSeM6Ta/oPljt6FwGdyd0obRL8TmQN7oJzZxvVM70MC
	 gcLogwEN3kzfOMZZ2Kje/cYf2GyBYGxrLYcQUm1t2ZDW0g5nERH8CkyYzNs1g5qeLVKVK
	 fTe0MgaT4r87Az12ibF/vcsAAyy8Zts6qOzNRqeKRBfBmQvh5lZ42ADq+9eT6CHSeXUaq
	 7ax3Zmj3O29iH7pofxqYqUv2jlj8lhm92leLfJBt79iJT8RWw5IiLe8XR8O50rZ6t5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=jDSucPfWLkT+I61MgFcKCUovXt0vEAG0cVBTZKFzGtk=;
	b=KP+fg6INFl4sOrOhJdscnGk0Jq2Q3ogKjK/64Pi11eDRN9U58AQMKL8jaIYNIxvixNbQ
	 q49NSL1YI5ths3tw79ShPm9/R5VKsyABxiwsMGRmhxWWIWsZcrdkz8Sr8O2v6dgwil7jn
	 0NbX7KSTzrN2UbjW1R6w53nARroqhsOQPV/ycDEQXtxHr9yQBTbBJIhdLL1nP8dh6uzNU
	 2dtChHHZ1jaRabmm5BN5F6MItTqsgh+iuH5zMhElDYwDkpbGh4d3WQzTqSeDoN1LADANJ
	 MeLUvfc/ahArf0V94FUvuh6HD0+IxfY8ft5MiknG4naSS334aWHsw1jMUN33UHTqLAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="f4IZ9P/m";
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27161606A33B
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27161606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f4IZ9P/m
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9243262d34fso20540546d6.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797625184; x=1798229984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jDSucPfWLkT+I61MgFcKCUovXt0vEAG0cVBTZKFzGtk=;
        b=f4IZ9P/mMn7TWEA1c31F/dMo6cMCwffl8HrADhM8yOI1Ds8hqLKu3q70rI148Qb7Kd
         pjxUkXaHdPEIs9tSsYBmqMWuaq/sU7DVYRpdFCZtJoC17S6SFbK9fqT8XWHMFU7c8c3a
         mM+ZK1dqWSnbYn4D/NFpBGlIAx6exOWCDveQRZOmC+L3XcGwSTKfc1uGcSutmlgCNK1q
         TzbJBkk7r6Dd+jLOeYAt1O9h9p54XOMoiaqiCg0V3als5/yUWkwbMNZUmKmReyPnNryh
         krayTi1ulTnaQ757pobAc9G7SXFqE4y2EUgaHQ7xL89r4SXu5yR2CSRZKHNl7+H4MVng
         zjQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625184; x=1798229984;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jDSucPfWLkT+I61MgFcKCUovXt0vEAG0cVBTZKFzGtk=;
        b=ub8d60IyvClYA7coFGgGRegLMa8BU5kKgHQZLeQtCyqtqSMyZj4Du2usbUux9nPh1Z
         Ln7OAlQ0MpZptMvtq2mrOOpKe/kzrpMOskQl+hsZmGExIGXIuXbHL4NuQ6aXyC5AAm19
         iMc2xHWs5XNYht7wXx1459QO91kFL8LiIoREdCzhFghKbpVKqNI7MLdK3wRbSAb/qHSf
         apgq6CjKZod66HSMJoUBLZPFjE1XpxbXHmpHqCeOLeAd1+16Dr0Kf1HSN8sPfWiruO0T
         HbBkMisFxsvV2WYeWFsgLXilCDcLgz+0poss0pN+M911WYATdrgM63YpP+96vYRdU30l
         k3/w==
X-Gm-Message-State: AB4q+uHRUe6DrzmZecKEBLHyOvJcBvwKfj0w87aU2/7h2uu+qL7mHrw6
	u05ybY4zRSipiM87Z/3R/QJZZZ37izsUN79fG8t1qcoAlPL7iCGvsNLvaN8RJARsiAUdLd4A06S
	omWKP4RK6YQ==
X-Received: from qvbqn14.prod.google.com ([2002:a05:6214:570e:b0:921:d5e6:6e19])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:62d1:10b0:921:21ee:1643
 with SMTP id 6a1803df08f44-92469839b06mr15906126d6.0.1797625183997; Fri, 18
 Dec 2026 12:19:43 -0800 (PST)
Date: Fri, 18 Dec 2026 15:19:42 -0500
In-Reply-To: <20261212165936.4080290-1-julius@bairaktaris.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212165936.4080290-1-julius@bairaktaris.de>
Message-ID: <willemb.24ae6bfccca21@google.com>
Subject: Re: [PATCH net-next v3 0/3] net/sched: sch_cake: per-packet cost of a
 shaping CAKE
From: Willem de Bruijn <willemb@google.com>
To: Julius Bairaktaris <julius@bairaktaris.de>, 
	"=?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?=" <toke@toke.dk>
Cc: netdev@vger.kernel.org, cake@lists.bufferbloat.net, 
	"=?UTF-8?B?Sm9uYXMgS8O2cHBlbGVy?=" <j.koeppeler@tu-berlin.de>, Jamal Hadi Salim <jhs@mojatatu.com>, 
	Jiri Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Victor Nogueira <victor@mojatatu.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Julius Bairaktaris wrote:
> These patches cut the work a shaping CAKE does per packet.
>=20
> Patch 1 lets the shaper's watchdog fire up to four packet times late,
> bounded by an eighth of the smallest tin target and by 100 us, and keeps
> it exact where one packet time, as the shaper charges it, is longer than
> that bound. Patch 2 draws the dither of the flow quantum from a per-tin
> prandom state instead of get_random_u16(). Patch 3 skips the flow
> dissection and the host hashes for a packet whose flow already holds an
> active queue.
>=20
> On a Xeon Gold 6209U forwarding TCP through an i40e NIC into one CAKE at
> the default settings, Jonas K=C3=B6ppeler measured [2] that v2's patch 1 =
took
> 10-18 % fewer busy cycles per packet with 1 or 4 NIC queues and 5-8 %
> with 32 (v2 with and without patch 1, 3 runs each), and that with 128
> flows on 32 queues get_random_u16(), which patch 2 replaces, took
> 12-13 % of the busy cycles without the series. At the default target
> and without an overhead setting, the slack of patch 1 is the same in v3.
>=20
> On a Xiaomi AX3600 (IPQ807x, 4x Cortex-A53) shaping PPPoE at
> 320/168 Mbit/s with cake_mq on four queues (diffserv4, nat, 8 TCP
> streams to a server, the series against the same kernel without it,
> 3 runs each), throughput is unchanged (297.4 vs 295.7 Mbit/s down,
> 157.4 vs 157.6 Mbit/s up), and the CPU used by the whole box (21.5 vs
> 20.6 % down, 14.3 vs 13.0 % up), by the busiest core (29.0 vs 26.5 %,
> 19.6 vs 17.1 %) and the latency under load differ by less than the
> spread between runs. cake_mq divides the rate among the active queues,
> so each of the four shapes at 80 or 42 Mbit/s, where one packet time
> is longer than the bound of patch 1 and the timer stays exact: the
> watchdog fired about 28000 times a second with and without the series.
>=20
> The series applies to net-next on its own. Jamal's "net/sched: cap the
> accounted backlog before it can wrap" [1] rewrites cake_hash(), which
> patch 3 changes, so whichever lands second is rebased onto the other.
>=20
> Tested under QEMU (KVM) on net-next: the cake and cake_mq tc-testing
> cases give 45 of 46 with and without the series (4365 "Show CAKE class"
> fails on both, 1 run). The runs for patches 1 and 3 are in their
> messages and notes.
>=20
> Changes in v3:
> - Dropped "keep short GSO aggregates whole" (Toke).
> - Patch 1: the slack is bounded by an eighth of the smallest tin target,
>   after Jonas K=C3=B6ppeler's report of a regression with the lan preset =
[2]
>   and Sashiko's review; the packet time is that of the charged frame
>   length (Sashiko).
> - Patch 3 (was 4): message gives a measurement after the change and the
>   nat case (Sashiko).
> - Rebased onto net-next 82560a7ce5dd.
> - v2: https://lore.kernel.org/all/20261205151156.2702805-1-julius@bairakt=
aris.de/
>=20
> I used Claude (Anthropic) to help write these patches.
>=20
> [1] https://lore.kernel.org/all/QDISC-BA27.v13.r0.20261127065026@mojatatu=
.com/
> [2] https://lore.kernel.org/all/4b9f8cc5-e30e-4392-a8fe-ab45924e7a2c@tu-b=
erlin.de/
>=20
> Julius Bairaktaris (3):
>   net/sched: sch_cake: give the shaper timer slack
>   net/sched: sch_cake: dither the flow quantum from a per-tin generator
>   net/sched: sch_cake: skip the dissection for a packet of an active
>     flow
>=20
>  net/sched/sch_cake.c | 148 ++++++++++++++++++++++++++++++++++---------
>  1 file changed, 119 insertions(+), 29 deletions(-)
>=20
>=20
> base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
> --=20
> 2.53.0
>=20

Could use a CAKE maintainer opinion

