Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700755;
	b=l6Gg9CV6xoQhh2jPHpFc+axHZVwmxkJvgk5sKiBSXXZu+6KFKIOMa3g+P336xGrZPUDX
	 x7vFQE+uQcl2y8zpLqthKZ+KrdQUsYk31tbgeAAV9cfFI1AusMlSIMdT2PI5J469yTPpi
	 re7pBAYmPEdsNoMtsYoolEVmy0hNB2nCagGbhdE16+ew2zb0ikWDYH5lrFeK2/dJ/+wLj
	 0upYR0fk/LC/LWWpocDzMRJmdKgwAssrn/wg/ufkzi5hr03GNcteCnjSQrMQZ6qVQ4mXW
	 +a24O0Jz6YwhYMNCrFUl2cTxh/kwzGfheB4OBpCfrBvM5y5gzlVj7s0/+1rcCV6yJWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700755;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qxrmMNSDSKpbpmZ+fkqNSrMXZrdFeB8QI/O1mevsngw=;
	b=E30WxGQ/5QWLXIBl0z8+4wbEOaJuum0xr1hkiEYRUuaSb8fcvmsg5r5MepPVK4LIRdIq
	 fmmaQgc7uu8NfTP5U8nzOHfKH3VzLf8OP/b9STzFz+fBe7T0rVo2uLEP3KEr3c5sEwNlU
	 8XFroyNc09D/3Ea7HvdarEl6iYFsG6oHAqe5dDGM5Qf71u1B6FP590Cd5Z/H8s7YjEzyQ
	 IMG+zXup/vq2vNQydxXRJnK10c6+bz7I8OTAVxCGLf/z+AF4vKZjkL+F0cNrqnoJ/0D3h
	 4b6utdi7W9RPaAXMhi3WStgLYYcVjoh6vPqLCldTMj7n3QAm4uS6ciTqWcHb1dFT8OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b="M/RMqDH5";
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03481606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03481606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=M/RMqDH5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797700753; bh=qxrmMNSDSKpbpmZ+fkqNSrMXZrdFeB8QI/O1mevsngw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=M/RMqDH5kVyQR1BffKWFwBV3+L08TPsjNPnPI9nQt907NP0oWKSdai0FUxfCOps4C
	 uP/OkarFgUj/K269Ku+86/HumXopbHPLOk30zUtmV9fUiLi9BiUGg47+DmTQLt6kYG
	 LXA/F375h2AmJtwOnD9DYApUnpyXR55yhFHgCY0Ex7wEK5Kb4TEgh2BuS47Cu+BnHU
	 g3NDVkJJMzuuc/jF2sI2wK2JYTIMSbzubPddUwUau2A9zSwh0TyGQUQGjvMUhgZDH0
	 kaVrElwezm+bUzaVWEZLvHCjWIGNuiHjQ3Q7Xj6v3M4BpxAAX/Vo3dOFBF3l+tyZSz
	 ObaEehYJsYt0g==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, cake@lists.bufferbloat.net, Jonas =?utf-8?Q?K?=
 =?utf-8?Q?=C3=B6ppeler?=
 <j.koeppeler@tu-berlin.de>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri
 Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Victor Nogueira <victor@mojatatu.com>
Subject: Re: [PATCH net-next v4 3/4] net/sched: sch_cake: dither the flow
 quantum from a per-tin generator
In-Reply-To: <20261218195718.2840290-4-julius@bairaktaris.de>
References: <20261218195718.2840290-1-julius@bairaktaris.de>
 <20261218195718.2840290-4-julius@bairaktaris.de>
Date: Sat, 19 Dec 2026 18:19:12 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87v74pb33j.fsf@toke.dk>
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

Julius Bairaktaris <julius@bairaktaris.de> writes:

> CAKE adds a random 16-bit value to every flow quantum it hands out, so
> that the scaled quantum does not accumulate a rounding error. That is a
> get_random_u16() each time a flow's deficit is refilled or a sparse flow
> is activated, about once per full-sized packet of a bulk flow, while the
> dithering needs no more than a uniform value.
>
> Draw the value from a prandom state in the tin instead, seeded from
> get_random_u64() when the qdisc is created. The tin is only touched
> under the qdisc lock, so the state needs no locking of its own.
>
> On a Xeon Gold 6209U forwarding TCP through an i40e NIC into one CAKE,
> with 128 flows on 32 queues, get_random_u16() took 12-13 % of the busy
> cycles in Jonas K=C3=B6ppeler's measurement (Link).
>
> Link: https://lore.kernel.org/all/4b9f8cc5-e30e-4392-a8fe-ab45924e7a2c@tu=
-berlin.de/
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

Acked-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
