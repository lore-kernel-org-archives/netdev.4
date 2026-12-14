Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243062;
	b=Auh/PH0VQ1qHsRKAy5nxMMCHTSf+DOP+RUkpneZbrmQdhkyx+GgyNEIxe/8Sl8/VdGlk
	 3xXR5VgSyI859sa0W2uEuqTWJPo59iVU023a9QkAI7/aL0raHgwBknq+SvnghWI8CDXi0
	 ndJGFopmYQsnhsVYb7XALa76yq5RrGheKnHYKiy5+qPks9FjQX06gu9bsOcr9BpN+N70v
	 uKN2oXjBUwAAJgfL68Sz8JX6BnYVkshWCLEMCmILNFxK3aVoDqC/uXfonqh+l9rojaW5k
	 EWZ2yZ9lrRLIE1N7fLl36+hQ22crEB0uxWPUZxGxgbbSlUmqlw4UZuIK+P3jQRRxSvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243062;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rQeuYGf9aInUUn+12EwEWPoGmhpJv59QAfYCAWt+a48=;
	b=TQOuineHPjui7ZJy5V7cbOVqAmG114RtUeRM0XNKrsqzVXVgORbJAiB96QC2EGDJVq2e
	 t8qm0i7RV8viwxFkNe3g9UE4KWlAnAYy+dGp2ae8nipF6nu7XcJUMk33lag8UjodgShNq
	 rY79yHXp7Npp39D3+oxGIQ4wVVtGDoFjYzh1Evf/OtrKDR8nryG7V/4AS1Hy3sRxJz8a5
	 9zS6dpf+NX9tGmFWn4/5eyrvAFp6mTm0HMLjtRO+KWHfoogyiCni+mwT+axgRs2IKPrye
	 RuMu7/gkH51yGoJdS10rEfLbFAR01wQu3haEElN+lhrsRa2ID4ZI0xWF+iPlURrjcvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXWkhqSm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04041606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXWkhqSm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0909E1F01564;
	Mon, 14 Dec 2026 10:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243061;
	bh=rQeuYGf9aInUUn+12EwEWPoGmhpJv59QAfYCAWt+a48=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AXWkhqSmhdqnrJiamjSwW1KPfsWpWv4rP27LsZSLlsjeBPDWclFQb74NvZbPn+qgP
	 xPn/oP2916mjl7sIsn4EruaKEpR09gSX2lFzXfEdpqLTcnOTNVrI1XNzHYZjuemESe
	 AXbNcZNUlix26uNCaHvEUMTNc0zujuy0qbjAfIv2Gv6tEZHnYPQnFh0zEO9/2C4pcb
	 dS0ZSNN3I7j/BS1aVqNJl+dtSh5d4NUu266w1P1vFiFofgRPseBp0grgrBAG3oDSkY
	 rNN+/Rc93Gq6kBUPEWoN+ABZzJWVrflC2m88W8eFFa42M+3YYW33+UNyOwqiQCZnkV
	 f9h2eg6gyayYw==
Subject: Re: [PATCH net v2] ipv4: ignore ICMP errors for IPv6 sockets that
 never send IPv4
From: netdev-bot+sashiko@kernel.org
To: juanagusnicco@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, ncardwell@google.com, kuniyu@google.com,
 nicoyip.dev@gmail.com, jiayuan.chen@linux.dev, fmancera@suse.de,
 echoowall@gmail.com, imv4bel@gmail.com, netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 10:11:00 +0000
Message-ID: <179724306057.3136.3854959343599859368@kernel.org>
In-Reply-To: <20261210092521.16999-1-juanagusnicco@gmail.com>
References: <20261210092521.16999-1-juanagusnicco@gmail.com>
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

- [Medium] The patch has Fixes: 1da177e4c3f4 and Cc: stable, and the
  notes under the --- line say v2 "applies to all stable branches".
- [Low] The new comment in tcp_v4_err() (net/ipv4/tcp_ipv4.c:567-570)
  says the tcp_sk_sends_ipv6() check is "Checked under the lock because…

--

ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4

This patch makes tcp_v4_err(), udp_err() and __udp4_lib_err_encap() ignore
ICMPv4 errors that resolve to IPv6 sockets which never send IPv4, such as
sockets hashed with the LOOPBACK4_IPV6 placeholder. It also makes
ipv4_sk_update_pmtu() leave a cached route of another family alone, so an
IPv4 rtable is no longer read as an rt6_info in ip6_xmit().

Link: https://lore.kernel.org/netdev/avFvW7nn7GIZmZ-a@v4bel/

> diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
> index 525b9baf0f38e..31c0f75ad8d0d 100644
> --- a/net/ipv4/tcp_ipv4.c
> +++ b/net/ipv4/tcp_ipv4.c
> @@ -490,6 +490,23 @@ void tcp_ld_RTO_revert(struct sock *sk, u32 seq)

[ ... ]

> +static bool tcp_sk_sends_ipv6(const struct sock *sk)
> +{
> +#if IS_ENABLED(CONFIG_IPV6)
> +	if (sk->sk_family != AF_INET6)
> +		return false;
> +	if (sk->sk_state == TCP_NEW_SYN_RECV)
> +		return inet_reqsk(sk)->rsk_ops->family == AF_INET6;
> +	return READ_ONCE(inet_csk(sk)->icsk_af_ops)->net_header_len ==
> +	       sizeof(struct ipv6hdr);
> +#else
> +	return false;
> +#endif
> +}

[ ... ]

> @@ -542,6 +564,16 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
>  	}
>  
>  	bh_lock_sock(sk);
> +	/* Checked under the lock because connect() can switch icsk_af_ops.
> +	 * If the user owns the socket, the PMTU update is deferred and uses
> +	 * the ops current when it releases it.
> +	 */

[Severity: Low]
Is this comment accurate when the user owns the socket?

tcp_v6_connect() switches icsk_af_ops while it owns the socket through
lock_sock(). It does not hold the bh spinlock at that point:

net/ipv6/tcp_ipv6.c:tcp_v6_connect() {
    ...
	/* Paired with READ_ONCE() in tcp_(get|set)sockopt() */
	WRITE_ONCE(icsk->icsk_af_ops, &ipv6_mapped);
    ...
	if (err) {
		...
		/* Paired with READ_ONCE() in tcp_(get|set)sockopt() */
		WRITE_ONCE(icsk->icsk_af_ops, &ipv6_specific);
    ...
}

So when sock_owned_by_user(sk) is true, bh_lock_sock() does not exclude
connect(), and the READ_ONCE() in tcp_sk_sends_ipv6() can race with these
writes.

This doesn't look like a functional problem. tcp_v4_mtu_reduced(),
do_redirect() and tcp_done_with_error() only run when the socket is not
owned. Still, the second sentence covers only the deferred PMTU update. It
leaves out the other things that happen in the owned case: ip_icmp_error()
queueing in SYN_SENT/SYN_RECV, and the sk_err_soft write.

Could the comment say that the lock only excludes connect() when the
socket is not owned? Also, should the WRITE_ONCE() pairing comments in
tcp_v6_connect() mention the new lockless reader in tcp_v4_err()?

> +	if (unlikely(tcp_sk_sends_ipv6(sk))) {
> +		bh_unlock_sock(sk);
> +		sock_put(sk);
> +		__ICMP_INC_STATS(net, ICMP_MIB_INERRORS);
> +		return -ENOENT;
> +	}

[ ... ]

> diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
> index a736f0483f22a..10fb54148d743 100644
> --- a/net/ipv4/udp.c
> +++ b/net/ipv4/udp.c

[ ... ]

> @@ -964,6 +975,8 @@ int udp_err(struct sk_buff *skb, u32 info)
>  			       iph->saddr, uh->source, skb->dev->ifindex,
>  			       inet_sdif(skb), NULL);
>  
> +	if (sk && unlikely(inet6_sk_no_ipv4_addr(sk)))
> +		sk = NULL;

[Severity: Medium]
The patch has Fixes: 1da177e4c3f4 and Cc: stable, and the notes say "v2
applies to all stable branches". Would a straight backport fix the same
problem in the stable trees that still have DCCP?

In those trees, dccp_v4_err() in net/dccp/ipv4.c looks up the socket the
same way, and inet_match() does not check sk_family:

net/dccp/ipv4.c:dccp_v4_err() {
    ...
	sk = __inet_lookup_established(net, &dccp_hashinfo, iph->daddr,
				       dh->dccph_dport, iph->saddr,
				       ntohs(dh->dccph_sport),
				       inet_iif(skb), 0);
    ...
}

A hashed IPv6 DCCP socket holds the same LOOPBACK4_IPV6 placeholder, so it
can be found through the hash-collision route that the commit message
describes. On ICMP_FRAG_NEEDED:

dccp_v4_err()
  dccp_do_pmtu_discovery()
    inet_csk_update_pmtu()
      __sk_dst_check(sk, 0)    /* usually NULL for the cached rt6_info */
      inet_csk_rebuild_route()
        sk_setup_caps()        /* caches an IPv4 rtable */

Then on the next transmit:

dccp_send_sync()
  inet6_csk_xmit()
    __sk_dst_check(sk, np->dst_cookie)  /* ipv4_dst_check() returns rtable */
    ip6_xmit()                          /* reads it as an rt6_info */

This looks like the same out-of-bounds read the commit message reports for
TCP. DCCP has been removed from this tree, so the upstream patch is
complete as written. The gap only shows up in backports.

There is also the udp_err() hunk. It is written against the function body
after UDP-Lite was removed. In older trees this logic lives in
__udp4_lib_err(skb, info, udptable), and the lookup passes udptable.
Wouldn't this hunk fail to apply there as-is?

Should the stable notes be updated, or should a matching DCCP change be
provided for the trees that still have it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210092521.16999-1-juanagusnicco%40gmail.com
