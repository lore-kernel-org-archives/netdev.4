Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937002;
	b=RDt1CJDk6r7OMV15p/Th0iiPKeVVO8KBKWS42c4oVuDxjmMUKrvy1smVvRcCL8FGuf/v
	 qI/vZqVubr6sTMw2H/4zBfZfj+DA0g7Ja09QDF2UM5uNRSXBIC+AcJhH0elnojidmFnNm
	 pAMuIKLUD6b4OKwrjZQMFocptsFi6GFZ9IOm58I3KVZ1atd5bQ+/N33sTUmotJoaiT330
	 T6hP0hNe9sakjhLvjDDPokijBNQRb3B6lMUQEYzYqzNoTBj7TMN1fJozss38FzF9GQiXz
	 AfzLmdxq4Bp6gPUSqeO2XxdCD+xnpG+fibNPtWuiOGhUJOQGnzFp4w2iJINRCgR2IOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937002;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=v7jBMq0gbp4RtScuIKWmH22l1+pDrSDpWMvMPu5cdA0=;
	b=3K0hZkpDzfUJjThljYwsDkH52eEIb88lNS2rmU8CwSXSv05YeWvyrN0S0g578utkhO6m
	 rGhitp120qOw41vMB+jzbKxvRrEZI9nrupaaRCADYS4GyTWCa4iS9STR424hYd/qIkMiR
	 9DqZOXmgGtmIyE6nXcQdxPdz1b9AgBpemD7sc/UlZv7NXLRpDCjwQvER65LI3J42YkSVv
	 A1cGBBm0gnmGfiFlgi9TYcsrJ7gHcFWMN5i5+CcM3bdKUPuXvWWJiRmXQg82HhOu+Yx3Y
	 UfZ9WS9k3gHjK7ThqkJOlPOF7EoxDp7tQBV//FrnOweRNmuAofoIrHoIE0Ayqoo/0/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHxzrih7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2677606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHxzrih7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855351F00A04;
	Thu, 10 Dec 2026 21:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937002;
	bh=v7jBMq0gbp4RtScuIKWmH22l1+pDrSDpWMvMPu5cdA0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BHxzrih7IV3ltxa5lbqQSyTpPi3HlQdspmUWz81XOBNriMK+ZeXnCr/S4cLHtQoRB
	 vYI9AgwqfnY7jppk0qli11PHAF776e/VJUWKJefSNqbab+n9QQwV910qOQLcqduZff
	 DsmGKxIWbtdiXBjG/rjequO2tc9KDGuacKfdJieuQesmyG354wzNBB3F3nJG6/h64T
	 mW/etMI/uzEcnBSASm7EHSjsTg//bib22jbTU6g5aSK9ynnoB/lVBtReCRPkLcuVFO
	 lDOOBiKkZRm/+D5ZZksVRF8Z7A4JoBlv6NR/GWayOXXvOefyKFmBg9kVztsY25OnfX
	 0EJnbx41ctBwA==
Subject: Re: [PATCH v3 net-next 08/10] tcp: Introduce Generic PLB.
From: netdev-bot+sashiko@kernel.org
To: kuniyu@google.com
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 21:10:01 +0000
Message-ID: <179693700103.3148.6731362652962504022@kernel.org>
In-Reply-To: <20261209030745.2198852-9-kuniyu@google.com>
References: <20261209030745.2198852-9-kuniyu@google.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Generic PLB (on by default, tcp_plb_loss_rehash_prob=128)
  measures delivery-rate regression against tp->plb_max_rate.
- [Low] The new tcp_plb_loss_rehash_prob entry in
  Documentation/networking/ip-sysctl.rst uses "rehash" for both PLB and…

--

tcp: Introduce Generic PLB.

This commit adds Generic PLB, a PLB mode that works with any congestion
control. It rehashes a flow based on loss recoveries and on how far the
delivery rate has dropped below the flow's peak rate. It adds the per-netns
sysctl tcp_plb_loss_rehash_prob, enabled by default at 128.

Link: https://gist.github.com/q2ven/c04b56477dea4d1a58f5eadc4b07f9e0

> diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
> index 17e0d1ea08d8c..acac6ddf2a632 100644
> --- a/Documentation/networking/ip-sysctl.rst
> +++ b/Documentation/networking/ip-sysctl.rst

[ ... ]

> @@ -1437,6 +1437,33 @@ tcp_plb_cong_thresh - INTEGER
>  
>  	Default: 128
>  
> +tcp_plb_loss_rehash_prob - INTEGER
> +	Base probability for Generic PLB repathing, mapped from [0, 1]
> +	to [0, 255].  Setting this to 0 disables Generic PLB.
> +
> +	Unlike tcp_plb_enabled which relies on ECN signals, Generic PLB
> +	is congestion-control-agnostic and evaluates repathing on every
> +	5th loss recovery (Fast Recovery or TLP loss recovery), reset
> +	upon PLB or RTO rehash.
> +
> +	The repath probability scales quadratically with delivery rate
> +	regression relative to the flow's peak delivery rate (matching
> +	the base probability at a 50% rate drop), bounded below by an
> +	exploratory floor (1/2 of the base probability for the first
> +	two rehashes and 1/8 thereafter).  Larger values make repathing
> +	more aggressive.

[Severity: Low]

Which rehashes count toward "the first two rehashes" here?

This entry also says the counter is reset "upon PLB or RTO rehash", so it
calls RTO events rehashes too. However, tcp_plb_check_rehash_loss() picks
the floor from tp->plb_rehash alone:

    if (tp->plb_rehash < 2)
        floor = base_prob >> 1;

tp->plb_rehash is only incremented in tcp_plb_rehash(). RTO rehashes are
counted in tp->timeout_rehash by tcp_write_timeout(), so they never lower
the floor.

tcp_get_info() also reports both counters as one value, and TCP_NLA_REHASH
does the same:

    info->tcpi_rehash = tp->plb_rehash + tp->timeout_rehash;

A user watching tcpi_rehash would expect the floor to drop after any two
rehashes. Could the text say "the first two PLB rehashes" instead?

[ ... ]

> diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
> index 59e4fe3bfaf14..27301fa1e07a6 100644
> --- a/net/ipv4/tcp_plb.c
> +++ b/net/ipv4/tcp_plb.c

[ ... ]

> @@ -96,6 +98,68 @@ void tcp_plb_check_rehash_ecn(struct sock *sk)
>  }
>  EXPORT_SYMBOL_GPL(tcp_plb_check_rehash_ecn);
>  
> +void tcp_plb_check_rehash_loss(struct sock *sk)
> +{

[ ... ]

> +	/* self-normalise MSS-per-usec rate, using the highest
> +	 * observed rate.  More regression, more rehash.
> +	 */
> +	rate_prob = 0;
> +	cur_rate = (u64)tp->rate_delivered << 20;
> +	max_rate = tp->plb_max_rate * tp->rate_interval_us;
> +	if (max_rate > cur_rate) {
> +		u64 deficit;
> +
> +		deficit = mul_u64_u64_div_u64(max_rate - cur_rate,
> +					      1 << 8, max_rate);
> +		rate_prob = (4 * base_prob * deficit * deficit) >> 16;
> +		rate_prob = min_t(u32, rate_prob, 255);
> +
> +		/* Don't decay plb_max_rate if the regression is
> +		 * under 15% (38/256).
> +		 */
> +		if (deficit < 38)
> +			tp->plb_stale_hops = 0;
> +		else
> +			degraded = true;
> +	} else {
> +		tp->plb_stale_hops = 0;
> +	}
> +
> +	if (tp->plb_rehash < 2)
> +		floor = base_prob >> 1;
> +	else
> +		floor = base_prob >> 3;
> +
> +	prob = max(rate_prob, floor);
> +	if (get_random_u32_below(255) >= prob)
> +		return;
> +
> +	if (!tcp_plb_rehash(sk))
> +		return;
> +
> +	if (degraded) {
> +		if (tp->plb_stale_hops < 2)
> +			tp->plb_stale_hops++;
> +		else
> +			tp->plb_max_rate -= tp->plb_max_rate >> 3;
> +	}
> +}

[Severity: Medium]

If a flow's rate drops because of competition and not because of a bad
path, can it end up rehashing at every evaluation?

tcp_rate_gen() only ever raises plb_max_rate:

    tp->plb_max_rate += (new_rate - tp->plb_max_rate) >> 3;

The only decrease is the 7/8 decay above. It needs a successful
tcp_plb_rehash(), deficit >= 38, and plb_stale_hops already at 2. Nothing
based on time or rounds ages the peak.

Two ordinary cases can push cur_rate / plb_max_rate below about 0.29:

  - more flows join a shared bottleneck, e.g. incast onto one receiver
    downlink, where every ECMP path shares that bottleneck
  - an earlier overestimated sample inflated the peak

Below that ratio, deficit is about 181 or more, and with the default
base_prob of 128:

    rate_prob = (4 * base_prob * deficit * deficit) >> 16;

saturates at 255. get_random_u32_below(255) only returns values in
[0, 254], so every 5th loss recovery rehashes for certain. Each one
changes txhash and, on IPv6, calls __sk_dst_reset().

Take a flow at 1/10 of its solo peak. It needs 2 certain rehashes to bring
plb_stale_hops to 2, then about 8 more decays before rate_prob leaves
saturation. After that it keeps rehashing at a falling rate. None of this
helps, because every path shares the same bottleneck.

The commit message mentions the "all paths share lower bandwidth" case.
None of the benchmarks cover a shared bottleneck or a drop to fair share,
though. Has the cost of these forced rehashes been measured?

Separately, the field comment in include/linux/tcp.h says:

    u64	plb_max_rate;	/* PLB est. recent max rate

The code applies no recency window, and the comment in this function says
"highest observed rate". Should the field comment be fixed, or should the
peak be aged over time?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209030745.2198852-1-kuniyu%40google.com
