Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515270;
	b=1sNJBefkKO56Xhxqzp417MxtDACz01slNFCAp7fl1weM/q8zVgTEAYH46yKBzuAWv8Ub
	 mb/pTTFzPRAzJN5uvvnipQDQfFYTriupOLs3GEO7UrSjR34Dg6hVGhrm0CUB5Clh55wNa
	 uXJdXcga3g9CcoRAV9IUHtmlIBo4hzORhVpDgzwRUPz6S2tc8P4EiY91gDVTnEjvo9a4q
	 cshY5aE/TT8CYUN//WPqtEnFZpk8SIfmN8RBrSzt9d5Dge/ClVnH/11uku9t66RtIlujM
	 kOj8awykjXjktHQJFfJUimv5tmwQbHb6Wl5yt9fznUa6fw9xB5n/Yuo0QBFjsc3rdzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515270;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=t60quoPbXvQhjZfNAVSkxTYkqN2lGElFNGJuGizdhY4=;
	b=EyyXcRdn584XXu7R7YwuelOlJV2Vd7uMDC97o0dqp1wNw5ml+CIFLAKDAGF2imzvOFEn
	 +9OQmWy6cmyVeCO21SOdkURQR5/dFMbChcdBWN0BisY+fJgKGbqgHuiIK6nfPBtDV/Zp6
	 etLIL5PHWeXJ8RsikwX39aykZoJ8mdF3VlIqjUh2w6o7bJJEE6Q1Ux/TwokMcrAbO4Yv0
	 s6nW8BVGl4jYJeOlc4xVP3KpAtbOyWyqX9IVzHuL5L8dpRpcoMu75qScC9V1gLz6dzJZr
	 DUcBWPn9GdzlxXdrjsb3feRAvZPuMhV59x2eX/DtpOKgVVKxlfpILEpPdL3TEwKdV7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffZVABhF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C247F606A32E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffZVABhF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FDA71F01567;
	Thu, 17 Dec 2026 13:47:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515269;
	bh=t60quoPbXvQhjZfNAVSkxTYkqN2lGElFNGJuGizdhY4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ffZVABhFXEBPIbj/T5y3Th7scA0DoEuy9ffaKqmqG28DgpNS5E+80NIotFeFHQ3mH
	 d/OIWG7k76xEcFsmYHwOH0242q+2PBxrs4DHHxpIhqZmbvmkXY754yVM8w4o+tmBRQ
	 xsrHBMcRxGmlnfqBHNw6HoLwSDn/yyIhhVMwrUbHhDKoFszleflKTEe9DPq6u2SNgt
	 sEyHFZ3wxSIGWuRgsWVpLsEnTE0couM2bt5asCCl4YPu/uFXjqHEjUtoFOyDiMTI99
	 XsdZlhFzXvpG4Jee1Q2Jc3cb9gpR+5NWDf7W3LCQ/7X7SXU2FYhMXkdU3o7r8XV2Lh
	 Hqk/RSFGsRdpA==
Subject: Re: [PATCH net] tcp: do not grow skbs past sk_gso_max_size in
 tcp_write_xmit()
From: netdev-bot+sashiko@kernel.org
To: edumazet@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, kuniyu@google.com, ncardwell@google.com, horms@kernel.org,
 netdev@vger.kernel.org, manas@hacktron.ai
Date: Thu, 17 Dec 2026 13:47:48 +0000
Message-ID: <179751526859.3147.14558217331185939450@kernel.org>
In-Reply-To: <20261216130234.222068-1-edumazet@kernel.org>
References: <20261216130234.222068-1-edumazet@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In tcp_write_xmit() (net/ipv4/tcp_output.c, lines 3095-3097),
  the new cap `limit = min(limit, sk->sk_gso_max_size)` is not rounded…

--

tcp: do not grow skbs past sk_gso_max_size in tcp_write_xmit()

This patch caps the size that tcp_write_xmit() asks tcp_grow_skb() to
reach at sk_gso_max_size. The cap keeps TCP_SKB_CB(skb)->tcp_gso_segs
(16 bits) from overflowing when the MSS shrinks later. It also adds a
DEBUG_NET_WARN_ON_ONCE() in tcp_set_skb_tso_segs() to catch other cases.

> diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
> index aebf26a86863b..a69dd5bb8cfd2 100644
> --- a/net/ipv4/tcp_output.c
> +++ b/net/ipv4/tcp_output.c

[ ... ]

> @@ -3084,7 +3086,15 @@ static bool tcp_write_xmit(struct sock *sk, unsigned int mss_now, int nonagle,
>  				break;
>  		}
>  		cwnd_quota = min(cwnd_quota, max_segs);
> -		missing_bytes = cwnd_quota * mss_now - skb->len;
> +		limit = cwnd_quota * mss_now;
> +		/* tcp_min_tso_segs or ca_ops->tso_segs() can ask for more
> +		 * than sk_gso_max_size bytes. Do not build such skbs:
> +		 * GSO_MAX_SIZE is 65535 * TCP_MIN_GSO_SIZE, so that
> +		 * tcp_gso_segs (16 bits) can not overflow if MSS shrinks.
> +		 */
> +		if (cwnd_quota > 1)
> +			limit = min(limit, sk->sk_gso_max_size);
> +		missing_bytes = limit - skb->len;

[Severity: Medium]
Should this cap be rounded down to a multiple of mss_now?

Before this patch, the grow target was always cwnd_quota * mss_now, a
whole number of segments. When the new cap applies, tcp_grow_skb() fills
the head skb to exactly sk_gso_max_size bytes, and that usually ends in
a partial segment.

For a skb that is not the write queue tail, tcp_mss_split_point() returns
early once the window allows it:

net/ipv4/tcp_output.c:tcp_mss_split_point() {
    ...
	max_len = mss_now * max_segs;

	if (likely(max_len <= window && skb != tcp_write_queue_tail(sk)))
		return max_len;
    ...
}

The returned value is >= skb->len, so tso_fragment() never trims the
partial segment. Only the tail skb goes through the partial = needed %
mss_now trimming. The runt is therefore sent in the middle of the
stream. The next skb then starts at an unaligned sequence, gets grown
to sk_gso_max_size again, and the same thing happens on each burst.

The cap only applies when cwnd_quota * mss_now > sk_gso_max_size. Since
tcp_tso_autosize() floors bytes / mss_now, that comes down to min_tso
(or ca_ops->tso_segs()) times mss_now going over sk_gso_max_size. Two
examples, with sk_gso_max_size = 65215:

  mss 1448 with tcp_min_tso_segs >= 46. The per-netns sysctl is enough,
  and so is a BPF ca_ops->tso_segs() that returns a large value.
  tcp_xmit_size_goal() builds 45 * 1448 = 65160 byte skbs. Each one is
  grown by 55 bytes, so every burst is 45 full segments plus a 55 byte
  runt.

  mss_now above about 32.6K with the default tcp_min_tso_segs of 2.
  This can come from a large MTU virtual link or from an mss bounded by
  tcp_bound_to_half_wnd(). tcp_tso_autosize() returns 2 and limit
  becomes 65215. With MTU 64000, each burst is 63948 + 1267 bytes,
  which nearly doubles the packet count compared to before.

Every such skb also makes tcp_minshall_update() set tp->snd_sml:

net/ipv4/tcp_output.c:tcp_minshall_update() {
    ...
	if (skb->len < tcp_skb_pcount(skb) * mss_now)
		tp->snd_sml = TCP_SKB_CB(skb)->end_seq;
}

Under Nagle, that can hold back a later partial tail skb in
tcp_nagle_check() and tcp_minshall_check(). The commit message does not
mention this change on the wire.

Would something like this keep the tcp_gso_segs overflow fix without
creating the runts?

	limit = min(limit, max(rounddown(sk->sk_gso_max_size, mss_now),
			       mss_now));

Capping cwnd_quota at sk_gso_max_size / mss_now would also work.

>  		if (missing_bytes > 0)
>  			tcp_grow_skb(sk, skb, missing_bytes);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216130234.222068-1-edumazet%40kernel.org
