Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774881;
	b=BtLvkKOIux3WuTKzIZsEo3OLUiDsTHDivWHYs0Pt7H4/mNedUDSphUCe+iA246GH2xIu
	 IKGtgcipzW/J3I4zRgy3G/2kMKzFF8U79utazdCXyv0xuEWUripH95mSyfqRSv7F2CiIj
	 s0RShqlYTd8jU/bkrvxXXdTxHbuuaTDH2+fJQpybaYzKqgZLIYBRyjg9KuknKQA6rthI1
	 C4br6109zol4434CaNtc/QoLPJtN1l8pdJwouUCBKRAOQ1gGhL77LXknXHj7GeAum9f4j
	 edmLxC1IrPDIjz+fHa7iTrsyfrAvIm4viMXbxrSke+J0YOZo+AjkREeSY+th6mFIVgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774881;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YfPRwuIt/ZXRiV0jQhIP+P0bSQDNxjJmzqqBSXBqco8=;
	b=KL80wPpcILLfOo5zzOZfq4oeFE/+0We7xtbz7GqELScDS4rNIk1QVsEwGnVvWoy2ZHJq
	 CvYt0JkbnaB2+z25KgQjIGUMCr4NVu9ns1hM0hJrd9avK4uYB0f8WeYd7+qMEWVRw8JL4
	 JiFngImUcXcX0qRdsbO0nmE04k+c54YgbS9OGy7AFrGJjjGglEabuW0qsr75OnPLA+L7j
	 Ok3u7GIGogDfGgVIUx12/c1AJrWgiEmNE2GyxoaHbDsEuJplEX/ualxzpbDFxnXgZfmXK
	 OAzt8II3EsKvBYcBR7EVJERW7pKsmLpghX5y7KuQKkq4K/HxPnMBlfXnnS5nZUYsu6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzPier9I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC27606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 00:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzPier9I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5631B1F0092B;
	Wed,  9 Dec 2026 00:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774881;
	bh=YfPRwuIt/ZXRiV0jQhIP+P0bSQDNxjJmzqqBSXBqco8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fzPier9Ik8GvV6ZszOTxWGppR46IqoKosqb5Rm6F603uSH8MzGhq587mB3pklprOF
	 dJpSBTfn075RM9ZIuOA4biAF0w5/CmmPRQiayveKkezAalE97ZQ+/s0zVIPfw5nUR+
	 ukLiUTIaaHDqrPCtruM2i3wsop4dS/SZKGmfuWUzBQaTOWCWH95COLC/o25TqCzRQF
	 Y3+XVvaC1OwI1Ro4wDypg9igvoEecy5F9//+GPB/SQ2nBIwQuohBlBbp12sRDg5XZA
	 b9ncSd2gV8PgNaNgn48iYnV0QO1pCspgDWM8FIfb9R/nU8gm8BT6I9H9gLV/08tzqd
	 9kCVaFjT8NfVw==
Subject: Re: [PATCH net] ipv6: ignore IPv4 routes cached in IPv6 sockets
From: netdev-bot+sashiko@kernel.org
To: juanagusnicco@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, ncardwell@google.com, kuniyu@google.com,
 jiayuan.chen@linux.dev, fmancera@suse.de, echoowall@gmail.com,
 imv4bel@gmail.com, netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 00:07:59 +0000
Message-ID: <179677487965.3148.1981771929950526847@kernel.org>
In-Reply-To: <20261206170540.85663-1-juanagusnicco@gmail.com>
References: <20261206170540.85663-1-juanagusnicco@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] inet6_sk_dst_check() (include/net/ip6_route.h, added by this
  patch) clears an IPv4 route it finds in the cache with…

--

ipv6: ignore IPv4 routes cached in IPv6 sockets

The patch adds an inet6_sk_dst_check() helper. It wraps __sk_dst_check()
and drops the cached route if it is not an AF_INET6 route. The helper
replaces __sk_dst_check() in inet6_csk_xmit(), inet6_sk_rebuild_header()
and the NDISC_REDIRECT handling in tcp_v6_err().

Link: https://lore.kernel.org/netdev/avFvW7nn7GIZmZ-a@v4bel/

> diff --git a/include/net/ip6_route.h b/include/net/ip6_route.h
> index 95f936be32c6c..526e88c00b33d 100644
> --- a/include/net/ip6_route.h
> +++ b/include/net/ip6_route.h
> @@ -266,6 +266,18 @@ static inline void ip6_dst_store(struct sock *sk, struct dst_entry *dst,
>  #endif
>  }
>  
> +/* Drop the cached route if an IPv4 ICMP handler stored an IPv4 one. */
> +static inline struct dst_entry *inet6_sk_dst_check(struct sock *sk)
> +{
> +	struct dst_entry *dst = __sk_dst_check(sk, inet6_sk(sk)->dst_cookie);
> +
> +	if (dst && unlikely(dst->ops->family != AF_INET6)) {
> +		__sk_dst_reset(sk);
                ^^^^

[Severity: High]
Is __sk_dst_reset() safe here for the L2TP over UDP/IPv6 tunnel socket,
which the commit message lists as the third route?

__sk_dst_reset() goes through __sk_dst_set(), which reads, stores and
releases as three separate steps:

include/net/sock.h:__sk_dst_set() {
    ...
	old_dst = rcu_dereference_protected(sk->sk_dst_cache,
					    lockdep_sock_is_held(sk));
	rcu_assign_pointer(sk->sk_dst_cache, dst);
	dst_release(old_dst);
}

That is only safe if every writer of sk_dst_cache holds the socket lock.

For the tunnel socket, l2tp_xmit_core() takes only sk->sk_lock.slock
before it calls inet6_csk_xmit():

l2tp_xmit_core()
    spin_lock_nested(&sk->sk_lock.slock, L2TP_DEPTH_NESTING);
    l2tp_xmit_queue()
        inet6_csk_xmit()
            inet6_sk_dst_check()
                __sk_dst_reset()

At the same time, udpv6_sendmsg() on the same connected socket calls
ip6_sk_dst_lookup_flow() before lock_sock(). The non-corked fast path
never takes the lock at all. On the ip6_sk_dst_lookup_flow() path,
sk_dst_check()/ip6_sk_dst_check() reject the IPv4 route. Then
ip6_sk_dst_store_flow()->ip6_dst_store()->sk_setup_caps()->sk_dst_set()
stores a new route with xchg().

Could the following interleaving happen after a forged ICMPv4 Frag Needed
has stored IPv4 rtable A in the tunnel socket?

CPU0 (L2TP data path, slock held)
inet6_sk_dst_check()
    __sk_dst_check() returns A
    __sk_dst_set(sk, NULL)
        old_dst = A

CPU1 (userspace send() on the tunnel fd)
udpv6_sendmsg()
    ip6_sk_dst_lookup_flow()
        rejects A, looks up B
        sk_dst_set(sk, B)
            xchg() returns A
            dst_release(A)

CPU0
        rcu_assign_pointer(sk->sk_dst_cache, NULL)
        dst_release(A)

In that case A would be released twice. It could then be freed while the
IPv4 FIB nexthop or exception cache still points to it. B's cache
reference would also leak, because the slot is overwritten with NULL.

lockdep_sock_is_held() is satisfied by the slock on CPU0, so lockdep does
not catch this.

The obsolete-dst branch inside __sk_dst_check() already has the same
non-atomic pattern on this socket. This new branch, however, can be
triggered on demand by a remote ICMPv4 packet.

Would sk_dst_reset(sk), which uses xchg(), be a better fit here? The
branch is unlikely(), and the change would also be correct for the TCP
callers.

> +		return NULL;
> +	}
> +	return dst;
> +}
> +
>  void ip6_sk_dst_store_flow(struct sock *sk, struct dst_entry *dst,
>  			   const struct flowi6 *fl6);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206170540.85663-1-juanagusnicco%40gmail.com
