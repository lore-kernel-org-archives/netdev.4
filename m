Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703533;
	b=uoJwYNDPwGoNZMByN77Bo6Sr6DhLOrhfWEezZf0klp5rFMgSOAAnl9KkmY8I6MCcZE9P
	 Y3FCpt3O3uv6nYWG7V1vb+Ar+tFcdqLUaKYBoylj2wQvkP3so3PcPE/gx5vkAPHgHmAOw
	 vRVVIdVzwV1lRlgr8TvTCneJxQY6l2zJS7VB+L7HlfBhi7t8Vex1XuqHc2oDqeElFfC/c
	 RlDUA+PY3XsIHSPap2X1nFMsjEzbpOLO0V7AcebXFEdXdwUmQGmA4dH4rA0GCvhHK3Siw
	 RJ/BemIPtbOZfla+HTD2lvBsn4Y21u/2RJY5d3MDQJKV3algXwInokDFQkYEe/5N9Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703533;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8RvJDzTxE95LfmITJLWL34xxMly4Po2XRX29u2UnQZM=;
	b=NJbWKclCFuBZNPBhhkbi6VShfJ5akEEFnaDNPBMi99on+wq2CMaH0hWhjTGWy4MOYb9g
	 TdZrkRxQesxLzC+gDhRN6AW6iU6zzNvT2vPwEvQIyaE51WFuFsXgBg+nvQn7U83WPHeAR
	 b7j4fAC4BwTWqWSliQMUXzNQWc864Ql2xKBqSe/Pron0Ja/oaT8SiRoC+gc0LcXPWkvVW
	 iJpyANOJBnBsukuGPTxv6AkQ8yh4p8k7zQfEStYNy7evgiLuvaz9XIpqMR8Ykpat9JWA1
	 KM3up59ok85F3Xemb0dJR8IC4r5x9CdtCHDa8jq5RhawYYWcyL81yEiI9X/kd3prprA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVuTbZ5Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5F4606A33B
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVuTbZ5Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365A21F0092B;
	Tue,  8 Dec 2026 04:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703532;
	bh=8RvJDzTxE95LfmITJLWL34xxMly4Po2XRX29u2UnQZM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VVuTbZ5YUn2mehUAd1T9Dvenji0XITjCJi2KLOsujpPa1wXbV2A7B+dYCB6/Mj/Xz
	 XnRih6cFGeYUfXJxTeJk1ipLZjpaVRBedOUgeZ+sCayD6ZHQ8ayT4Ry+DoWMpC+dT3
	 W63qED/eNriw3uI/72RRuf8KwtDqgwKrICyVqzapTtYnXcsLRbYdvMmLQ4VQVE3Nh5
	 kBMFfjgOY8FVemulXDLsB26UmfXWSQMkopPQQrp/lmACv5RU21VUfeWlMnFvv6Thvh
	 swKv57qrCpZyUDKGrAdpeW/RxMZJscSDGer6EqM+p8x8jzWru/UpJgdE77lsq1JKst
	 RmEkKrwWrZZkw==
Subject: Re: [PATCH v2 net-next 08/10] tcp: Introduce Generic PLB.
From: netdev-bot+sashiko@kernel.org
To: kuniyu@google.com
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org
Date: Tue, 08 Dec 2026 04:18:51 +0000
Message-ID: <179670353177.3148.7699337179100472227@kernel.org>
In-Reply-To: <20261207031505.1813000-9-kuniyu@google.com>
References: <20261207031505.1813000-9-kuniyu@google.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] tcp: missing plb_stale_hops reset in tcp_rate_gen() causes
  premature decay
- [Low] The new ip-sysctl.rst entry for tcp_plb_loss_rehash_prob presents
  this sysctl as the only switch for Generic PLB ("Setting this to 0…
- [Low] In tcp_rate_gen() (net/ipv4/tcp_input.c), the new Generic PLB
  peak-rate update evaluates `(u64)(tp->plb_max_rate + (tp->plb_max_rate…

--

tcp: Introduce Generic PLB.

This commit adds Generic PLB, a PLB mechanism that works with any
congestion control. It considers a rehash on every 5th loss recovery
(Fast Recovery or TLP loss recovery). The rehash probability comes from
how far the current delivery rate has dropped below a tracked peak rate
(tp->plb_max_rate), with an exploratory floor, and is controlled by the
new per-netns sysctl net.ipv4.tcp_plb_loss_rehash_prob (default 128).

Link: https://gist.github.com/q2ven/c04b56477dea4d1a58f5eadc4b07f9e0

> diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
> index 17e0d1ea08d8c..fc02cec147e60 100644
> --- a/Documentation/networking/ip-sysctl.rst
> +++ b/Documentation/networking/ip-sysctl.rst

[ ... ]

> @@ -1437,6 +1437,30 @@ tcp_plb_cong_thresh - INTEGER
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
> +	upon rehash or RTO.

[Severity: Low]
Should this entry mention that Generic PLB also needs txrehash enabled
on the socket (net.core.txrehash / SO_TXREHASH)?

The rehash goes through tcp_plb_check_rehash_loss() -> tcp_plb_rehash()
-> __sk_rethink_txhash_reset_dst() -> sk_rethink_txhash(). The last of
these only rehashes when:

include/net/sock.h:sk_rethink_txhash() {
	if (sk->sk_txhash && sk->sk_txrehash == SOCK_TXREHASH_ENABLED) {
	...
}

With net.core.txrehash=0 or SO_TXREHASH disabled, the feature looks
enabled at the default of 128 but never repaths. It still updates
plb_max_rate in tcp_rate_gen() and still counts recoveries.

The "reset upon rehash or RTO" wording has the same dependency.
tcp_write_timeout() only calls tcp_plb_update_state_upon_rto() when the
rethink succeeds:

net/ipv4/tcp_timer.c:tcp_write_timeout() {
	...
	if (__sk_rethink_txhash_reset_dst(sk)) {
		tcp_plb_update_state_upon_rto(sk);
	...
}

So in that configuration plb_loss_recoveries is not reset on RTO. The
commit message mentions net.core.txrehash=1 only as an analogy.

Could the documentation state this dependency?

> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> index d2445dc259324..87c28b30ba914 100644
> --- a/net/ipv4/tcp_input.c
> +++ b/net/ipv4/tcp_input.c
> @@ -1831,6 +1831,18 @@ static void tcp_rate_gen(struct sock *sk, u32 delivered, u32 lost,
>  		tp->rate_delivered = rs->delivered;
>  		tp->rate_interval_us = rs->interval_us;
>  		tp->rate_app_limited = rs->is_app_limited;
> +
> +		if (READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_plb_loss_rehash_prob) &&
> +		    (u64)tp->rate_delivered << 20 >
> +		    (u64)(tp->plb_max_rate + (tp->plb_max_rate >> 3)) * tp->rate_interval_us) {
> +			u64 new_rate;
> +
> +			new_rate = div_u64((u64)tp->rate_delivered << 20, tp->rate_interval_us);
> +			if (!tp->plb_max_rate)
> +				tp->plb_max_rate = new_rate;
> +			else
> +				tp->plb_max_rate += (new_rate - tp->plb_max_rate) >> 3;
> +		}
>  	}
>  }

[Severity: Medium]
Does plb_stale_hops need to be cleared when tcp_rate_gen() records a
new peak?

The commit message says plb_stale_hops counts consecutive rehashes
that do not recover to within ~15% of the peak, and that decay only
starts after two of them. However, only two places clear it:
tcp_disconnect() and tcp_plb_check_rehash_loss() itself. The latter
only runs its evaluation on every 5th loss recovery.

Consider a flow that has already reached plb_stale_hops == 2 and has
decayed plb_max_rate. It then rehashes onto a healthy, faster path:

- tcp_rate_gen() sees samples above 9/8 of the decayed peak and
  raises plb_max_rate.
- plb_stale_hops stays at 2. tcp_plb_rehash() reset
  plb_loss_recoveries, and if fewer than 5 recoveries happen on the
  healthy path, no evaluation runs to clear it.

Later that path degrades. The first evaluation that sees
deficit >= 38 and successfully rehashes goes straight to the else
branch here. It cuts the freshly learned plb_max_rate by 1/8 on the
first degraded hop, instead of after two consecutive stale hops.
This erodes the good-path memory that the stale-hop counter is meant
to protect during exploration on asymmetric ECMP.

Would it make sense to reset plb_stale_hops whenever tcp_rate_gen()
raises plb_max_rate? plb_stale_hops is not in the tcp_sock_write_rx
group. Still, that branch only fires when the peak grows by more
than 1/8, so the extra write should be rare. Or is carrying the
count across a new peak intended?

[Severity: Low]
Can the multiplication in this comparison wrap?

plb_max_rate is stored as (packets/us) << 20 and can grow to about
2^52. rate_interval_us is a u32. Once plb_max_rate reaches about 2^32,
a later accepted sample with a long interval can push this product past
2^64:

  (plb_max_rate + (plb_max_rate >> 3)) * rate_interval_us

If the wrapped value is below rate_delivered << 20, the test passes even
though new_rate < plb_max_rate. Then this line underflows:

  tp->plb_max_rate += (new_rate - tp->plb_max_rate) >> 3;

It adds roughly 2^61 to plb_max_rate, and the value stays there until
tcp_disconnect().

tcp_plb_check_rehash_loss() has the same unchecked product:

	max_rate = tp->plb_max_rate * tp->rate_interval_us;

If plb_max_rate has wrapped or been corrupted, the deficit computed from
it is meaningless. rate_prob is then usually pinned at 255, so the flow
would rehash on almost every 5th loss recovery.

This is unlikely to happen. It first needs an inflated rate sample, for
example from rate over-estimation with spuriously retransmitted skbs or
from optimistic ACKs sent by a misbehaving peer. It only affects path
selection for that one connection. Memory safety is not affected, since
deficit uses mul_u64_u64_div_u64() and rate_prob is clamped.

Would it help to check new_rate > plb_max_rate before subtracting, or to
use mul_u64_u64_div_u64() or check_mul_overflow() for these products?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207031505.1813000-1-kuniyu%40google.com
