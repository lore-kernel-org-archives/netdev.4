Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700668;
	b=S+aiTy50AzqTF4uKbFTe1gFX11719TWLXlxrdpEVmbR2SxPVLhejuWBa5xmHPEJIcYCv
	 Rbtqmck4YhyRqOyYHYWUQL+h/OeJinmjdIdxGAhUkmYUrlvUoSrRs+gAHOaJCb3PnC5rz
	 GidgY6YhysWsOjxYacdYqCG8FPh55NNnTjfpB6zilLmIV/QwFGxS/LJGgM5CrfZmviQ6g
	 41c5NQu7JaIsNFSvzKT7EPx44pD//oMMi+xPiRCrCGg8V2W6f0BczijxDbkyavdi6tlyX
	 c8P8O29lmzjIFdqQLoQ1hwt2OOQviEd8FLEDjta6B1SFG+oMtyjKexJPveBOakqc4mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700668;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type;
	bh=QIYCSBPHcbJZ05X+q+OImWdvBk+2Bo0I9oFSF4DzDhA=;
	b=tvyAR2YYASSE66iGUoEkombqK6S3ONJ+O6STHDtNz7+VlL5qwcMOEQFGes3RXDk9I6T/
	 ZbNpgKcxuWvw9IJdZr6pHeyTteXv6+IeWihth58nRHK6TpeGbCCF0liqdi0sIQanjaBc0
	 bFk8kto6JWOJokTYFYbLYCkCowkera5Wf6bn0Ao9OVOLEqr2vET4bZiSD0agri6hmu55h
	 OqLcwptnlMlRH4xrlhFEt67714OZWutM+RCG6hRRMybUn2JyHdifsU5/LtZkwx6q+QfZw
	 QZBN8NyNocJgCCbthKTKb2jfaSVkvpBFlcIzbdhu13nvbpsCeDEmfrPCFVZTVaAnJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=XTrgN9c8;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF315606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF315606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=XTrgN9c8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797700665; bh=hiraatz+RIn3cQdWhjHtxpdvtUUrojn+5l45+5lOkhs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=XTrgN9c8UV4wBvfERye91QcxG2eF3zslZ5NnQQiHnuVhjMYXZi185RtBTrzWL4PUo
	 B3ohV8pmrR/lWkYOdG5a8vBe9v789IVcMjqOX+EvKkHy1f9IToyAPFJXeEVe0m/nho
	 J4/QSxztVBHADp7fxE/NRPpVwgfupWNHfCInyQDQtNvATtvlAGEQvrS5xuzZHIbkTq
	 Lycsatbl0WUyL6jq4cF+qCCpA5wUNDU491n+p52fYdlim8VqsDQavSVh5PNN1mbRyQ
	 phAWYRFjY3hFKrNXt9HsZeFNjR8QqZeMK34FMg/ogJfX/W++figWmVpYl8GzGXJZXl
	 IyihMXtVT5NVA==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, cake@lists.bufferbloat.net, Jonas =?utf-8?Q?K?=
 =?utf-8?Q?=C3=B6ppeler?=
 <j.koeppeler@tu-berlin.de>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri
 Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Victor Nogueira <victor@mojatatu.com>
Subject: Re: [PATCH net-next v4 2/4] net/sched: sch_cake: give the shaper
 timer slack
In-Reply-To: <20261218195718.2840290-3-julius@bairaktaris.de>
References: <20261218195718.2840290-1-julius@bairaktaris.de>
 <20261218195718.2840290-3-julius@bairaktaris.de>
Date: Sat, 19 Dec 2026 18:17:45 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87y09lb35y.fsf@toke.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Julius Bairaktaris <julius@bairaktaris.de> writes:

> When the shaper holds the next packet back, CAKE arms its watchdog for
> the exact time that packet may leave. At a few hundred Mbit/s that is a
> timer interrupt, a softirq and a qdisc run for nearly every packet.
>
> Let the timer fire up to four packet times late, so that it sends a few
> packets per wakeup. The shaper keeps its rate, since it sends what it
> owes once the timer runs. Every packet the shaper holds back can wait
> that much longer, and COBALT counts the wait as sojourn, so the slack is
> bounded by an eighth of the smallest target of the tins and by 100 us.

"so the slack..." implies that the choice of bounds follow logically
from the first bit of that sentence. I don't think it does. So where do
the one-eighth and 100us come from?

[..]

> @@ -2661,6 +2679,27 @@ static void cake_configure_rates(struct Qdisc *sch, u64 rate, bool rate_adjust)
>  
>  	qd->rate_ns   = qd->tins[ft].tin_rate_ns;
>  	qd->rate_shft = qd->tins[ft].tin_rate_shft;
> +
> +	/* Waking the shaper for every packet costs a timer interrupt and a
> +	 * softirq each. Let the timer fire up to four packet times late, so
> +	 * that it sends a few packets per wakeup; the shaper still meets its
> +	 * rate, since it catches up on what it owes. Every packet the shaper
> +	 * holds back waits up to the slack longer, and COBALT counts that
> +	 * wait as sojourn, so the slack is kept to an eighth of the smallest
> +	 * target of the tins, and to 100 us. A packet time is that of a full
> +	 * frame as the shaper charges it. Where it is longer than the bound, a
> +	 * late wakeup would still send one packet only, so the timer stays
> +	 * exact.
> +	 */

You're repeating the commit message here; that's what 'git blame' is
for. Just drop the comment.

-Toke
