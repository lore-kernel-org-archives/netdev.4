Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229673;
	b=YJ/p7A+ToB2zjupwKnrDsvc87hH29qlKzVLIq15hzuqKH0zbsrgrUp++7rOWgMAy3dWl
	 VBKvqHmFA9hrCyJ+XIpZn+Pkpjyyc+OTwCM1pp0qN+BYH5LPMj4wipxxKxtoA0XIzyiEz
	 Alkeper+wNPJ5/kT4EKX7mEX8Bl3FaR0uyZcXUZeoVrVkRYA1VP5RwirQNp5rWRSbtQcq
	 OyMlsJqwnPVNLFZI1WLUvuNCdT7YQQt+0+9McjqEUIaBFvuZMq6UBar38Cg8RFBEJyky7
	 8t1JrNdgqjWertUHqulGtXitnoxNiuzknjjurTC0JOnbS563Y+BwYtAaGT527cPJgLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229673;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EgR3iqIdbePNczcEDmmg8ClClK38koxCuLjDgEGmIf4=;
	b=ppgDISkagOs4hxoqfajRgZ0ZgLRxZn1lSInffivC0QU1ueuFLl2pl0eB2VK6+1UatdzS
	 ngbaFFnKMh3KCAYy9CzG/N0Cnyq3Vxv/grwloKsf0KAAsXLbRTaW8DCEAUMn7WZjgK7Nh
	 sEoX/+bzdih3GoFWw/doXBUMvh3O04J3qAl2dd0PNgCK2C2Ov0mouasCzJiRBPyJGHGYr
	 6/ngU+NEnFpyBa6IcKZI69uiQfifSRYpGp5O+HXrXIXCZVOsjMk8id4ixjZazEDt7LLd+
	 r9H1TojodLoesehWUmoNHKdXZ0pdkGS/7ajXU8RK/Z71BX51zK7dAJYt/Rq5uvJyU7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqpzOt5A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E737606A32F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqpzOt5A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CF9B1F01565;
	Mon, 14 Dec 2026 06:27:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229673;
	bh=EgR3iqIdbePNczcEDmmg8ClClK38koxCuLjDgEGmIf4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iqpzOt5AzKbH+dTQZPBbJA63VC0rPDXHwd2q4toHY1zfDeez4Xrobtc9L2FbN1Ssv
	 h2NMe1kXimlD9y6Kn4pOSb+nvSR4xoXGXK3anP7IcwoemWZIeBLk01W2uxAhMVV7eO
	 So+WMiMhQO3M+sRH6SevtlhqVmgVgIqG1+U6Alsl0/tu/fZNVnrhh1DNvzVUaBY1J7
	 R4CZXX8oaHrYyGvMMP1sK6hcDS8zDRzdfRQJda2g3rfntRVpgFCoZVxfsQ3OeUW1jo
	 kRQcOx6mDIkR1HMSgKXdawb6tQ0YGcHc/uWMgF5ksfrmrl44lGSPJCt/ZsJ26D8Ah6
	 Xc/1H1FVjndcQ==
Subject: Re: [PATCH net-next v17 1/4] net/sched: cake: return the classifier
 result to the caller
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 jiri@resnulli.us, stephen@networkplumber.org, vinicius.gomes@intel.com,
 toke@toke.dk, victor@mojatatu.com, bjorn@kernel.org, sashiko-bot@kernel.org
Date: Mon, 14 Dec 2026 06:27:51 +0000
Message-ID: <179722967182.3136.14993566487788774@kernel.org>
In-Reply-To: <QDISC-BA27.v17.r0.20261210000809-1@mojatatu.com>
References: <QDISC-BA27.v17.r0.20261210000809-1@mojatatu.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The comment above cake_tcf_classify() in net/sched/sch_cake.c
  says that a true return means "a terminal TC action wants the packet…

--

net/sched: cake: return the classifier result to the caller

This patch splits cake_classify() so that a new helper,
cake_tcf_classify(), only runs the optional external classifier. It
returns the filter's flow and host overrides to the caller. cake_enqueue()
then selects the tin and computes the flow hash itself, to prepare for
later accounting changes.

Link: https://lore.kernel.org/netdev/179269577009.3135.5221412623031392098@kernel.org/

> diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> index af8d820053962..2eed13ece6c88 100644
> --- a/net/sched/sch_cake.c
> +++ b/net/sched/sch_cake.c
> @@ -1717,18 +1717,25 @@ static struct cake_tin_data *cake_select_tin(struct Qdisc *sch,
>  	return &qd->tins[tin];
>  }
>  
> -static u32 cake_classify(struct Qdisc *sch, struct cake_tin_data **t,
> -			 struct sk_buff *skb, int flow_mode, int *qerr)
> +/* Run the qdisc's optional external classifier. Returns true when a
> + * terminal TC action wants the packet dropped, with the reason in *qerr;
> + * the caller must drop the skb. Otherwise *flow and *host hold the
> + * filter's overrides (0 if none).
> + */

[Severity: Low]
This isn't a bug, but is this comment accurate for every true return?

cake_tcf_classify() also returns true for TC_ACT_STOLEN, TC_ACT_QUEUED
and TC_ACT_TRAP:

	case TC_ACT_STOLEN:
	case TC_ACT_QUEUED:
	case TC_ACT_TRAP:
		*qerr = NET_XMIT_SUCCESS | __NET_XMIT_STOLEN;
		fallthrough;
	case TC_ACT_SHOT:
		return true;

In those cases no action asked for a drop. An action took the packet. Only
TC_ACT_SHOT leaves *qerr as NET_XMIT_SUCCESS | __NET_XMIT_BYPASS.

Also, *qerr holds a NET_XMIT return code, not a drop reason. Later patches
in this series use real qdisc drop reasons (qdisc_drop_reason(),
tcf_set_qdisc_drop_reason(), QDISC_DROP_*), so the two could be mixed up.

cake_enqueue() already treats the two cases differently. It counts a drop
only when __NET_XMIT_BYPASS is set:

	if (ret & __NET_XMIT_BYPASS)
		qdisc_qstats_drop(sch);
	__qdisc_drop(skb, to_free);

The code is correct, but a later change that follows the comment could
count stolen packets as drops.

The same wording is still there at the end of the series.
"net/sched: cake: resolve the flow only after the split is admitted"
rewords it to "true means a terminal drop with the reason in *qerr".

Could the comment say that true means the packet must not be enqueued,
either because it was shot or because an action stole or queued it, and
that *qerr holds the NET_XMIT return value?

> +static bool cake_tcf_classify(struct Qdisc *sch, struct sk_buff *skb,
> +			      u16 *flow, u16 *host, int *qerr)
>  {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-BA27.v17.r0.20261210000809%40mojatatu.com
