Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954894;
	b=FDEy8aXG+G3wfDx78ZNapKYPLhwz+ndl5bWCnLoteZAYcxkbaf1gaLu7RNIXn484iZrC
	 3OoHaPwx9opHFB8e3UXxNlkrZlp/FdAnyJDCY1iAguQWd6ndvatMHNqcb5U1eZ1fpnkhD
	 eiTzZRE0J9lssZOlvTOY8pa6vD2e8E9GRX8W0q8P5DJtYrgD2cbMs1xIa9UShHLlfWrHs
	 X1Y6xelrOvS80sLM4c/q3NVlB/PuJ9mllOZn+MINEz3iQgMtpeVpPwIZ+n1hz0fpZGw9C
	 JQzEfCS5saCO4s3OB8NNeFfBk1doUofxNb8n27YmmJ2nTReiTKG5qJnqW17UgeYBcyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954894;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HA/sgn1qeyyiPhHAPXjYbkch/xnGFyyEAririsWWdBQ=;
	b=Mw7iw2N0UKBjwo76iA3bt55hmxX6fvPvGoYtWRbmFFontgJSo3UJTGCSejHpmyYzxfgI
	 KSlsBiUjk8Urs+rtmmkKBynax90FQaiYpFqlTBECCWBkf35oobviMpTE2ei/cFozexNEk
	 JIg/7ySyoNdSHTAW32riCkWtkdHeTrwg+GrbzaRk0+xbTXawxzc3yXkrvLYLmotMyGDPi
	 qkI/zPxno0ut23kZsnSlMYsfBBkYf85GwR0mgdpd+zTAFj+qeV9G57GbH0di0p33klDtA
	 psfdEbb0iXqpKXbs3wv/ILiK7V7+XA1GiNkaw9GIePqB33H/OIb0y0Pbc6X9tn4Nfiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6WIuNWt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7A7606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6WIuNWt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E0C1F0092B;
	Fri, 11 Dec 2026 02:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954894;
	bh=HA/sgn1qeyyiPhHAPXjYbkch/xnGFyyEAririsWWdBQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=e6WIuNWtAm+YBenCFaGaLhsPS2ezk0kP3f8P0m9Kg2qT6JNNWpp2zemclVDcTkahv
	 vgrA0k33XNWFsrpAuRT7YiZhufDZKBFaWydUNPSM3Qnm1KCpLTZUavB6+Feyah6J5B
	 +oHwM0LD9Io4B9tbuTpHIqdhcWlU0gOEb+4N2yjmgVe2yPc31qLNbQFjxPMNS+5dpz
	 VA0KMIag8HYLpOwYL1oWIu7kqPI4NJWSZ4wJbj8QiN9qVg5thV5WyjDMMjOxl0kr3T
	 NSCa3YJfld2DBSRhBTcO0Iv9P+VtuRsFddSx2YKQY9C2Kc6QJ0nwbtMzKvm/xJMkOw
	 PUbCSlqIMlO/w==
Subject: Re: [PATCH net] ipv6: ioam6: skip inline insertion when the payload
 would not fit
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: justin.iurman@gmail.com, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, alice.kernel@fastmail.im
Date: Fri, 11 Dec 2026 02:08:12 +0000
Message-ID: <179695489287.3148.1830049818507480628@kernel.org>
In-Reply-To: <20261209020744.3733546-1-sashal@kernel.org>
References: <20261209020744.3733546-1-sashal@kernel.org>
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

- [Medium] To avoid the 16-bit payload_len wrap, the new check in
  ioam6_output() (net/ipv6/ioam6_iptunnel.c, do_inline label) stops IOAM…

--

ipv6: ioam6: skip inline insertion when the payload would not fit

This patch makes ioam6_output() skip inline IOAM insertion when the
resulting IPv6 payload length would be larger than IPV6_MAXPLEN. The goal
is to stop the 16-bit payload_len store in ioam6_do_inline() from wrapping
on BIG TCP packets, which no longer start with a Hop-by-Hop jumbo header.

> diff --git a/net/ipv6/ioam6_iptunnel.c b/net/ipv6/ioam6_iptunnel.c
> index e8be0d922f746..9363c3e86cb01 100644
> --- a/net/ipv6/ioam6_iptunnel.c
> +++ b/net/ipv6/ioam6_iptunnel.c
> @@ -375,8 +375,12 @@ static int ioam6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
>  	switch (ilwt->mode) {
>  	case IOAM6_IPTUNNEL_MODE_INLINE:
>  do_inline:
> -		/* Direct insertion - if there is no Hop-by-Hop yet */
> -		if (ipv6_hdr(skb)->nexthdr == NEXTHDR_HOP)
> +		/* Direct insertion - if there is no Hop-by-Hop yet and the
> +		 * payload length still fits in the IPv6 header
> +		 */
> +		if (ipv6_hdr(skb)->nexthdr == NEXTHDR_HOP ||
> +		    skb->len - sizeof(struct ipv6hdr) +
> +		    ipv6_optlen(&ilwt->tuninfo.eh) > IPV6_MAXPLEN)
>  			goto out;

[Severity: Medium]

Does this turn off IOAM inline instrumentation for every BIG TCP aggregate
over 64K? On a host with BIG TCP enabled, most bulk TCP data would now
leave without IOAM. This applies to inline mode, and to auto mode for
locally generated packets.

Right now IOAM does get inserted into these packets. That works whenever
software GSO segments them, because ipv6_gso_segment() rewrites
payload_len for each segment.

The tree already has a helper for lengths above IPV6_MAXPLEN:

include/linux/ipv6.h:ipv6_set_payload_len() {
	ip6->payload_len = len <= IPV6_MAXPLEN ? htons(len) : 0;
}

The receive side already handles payload_len == 0 for GSO TCP skbs:

include/linux/ipv6.h:ipv6_payload_len() {
	...
	return (len || !skb_is_gso(skb) || !skb_is_gso_tcp(skb)) ?
		len :
		skb->len - skb_network_offset(skb) - sizeof(struct ipv6hdr);
}

ip6_rcv_core() gets pkt_len from ipv6_payload_len(). A receiver across
veth would therefore trim such a packet to the correct length.

calipso_skbuff_setattr() had the same problem: it inserts a Hop-by-Hop
header into a packet that may be BIG TCP. Commit 8070ed578b6b ("calipso:
keep BIG TCP payload_len in calipso_skbuff_setattr()") fixed that with the
helper instead of skipping the packet:

net/ipv6/calipso.c:calipso_skbuff_setattr() {
	...
		/* 0 above IPV6_MAXPLEN (BIG TCP), the real length otherwise */
		ipv6_set_payload_len(ip6_hdr, skb->len - sizeof(*ip6_hdr));
	...
}

Could ioam6_do_inline() use ipv6_set_payload_len() for GSO TCP skbs in
place of the raw store below?

net/ipv6/ioam6_iptunnel.c:ioam6_do_inline() {
	...
	hdr->payload_len = cpu_to_be16(skb->len - sizeof(*hdr));
	...
}

The skip would then only be needed when a payload_len of 0 can't be read
back, i.e. non-GSO skbs or non-TCP GSO skbs pushed past 64K.

Also, pkt_cnt is incremented before this check. Would the skipped packets
also skew the configured k/n insertion rate?

The commit message describes the change as:

  "Skip inline insertion when the resulting payload would not fit in
  payload_len, the same way we skip packets that already have a
  Hop-by-Hop header."

It doesn't say that packets which carry IOAM today will stop carrying it,
or why ipv6_set_payload_len() wasn't used. Since this is tagged for
stable, could the message mention the lost coverage?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209020744.3733546-1-sashal%40kernel.org
