Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433106;
	b=DtTtJNuZo1Orj7hzrvdwGHev9QJ2RGvX8YsA+fl9sc/9NwmNyj7pnwZlU/yvbAs6TryP
	 2tX41NItadbOsireReSau9qnK3JdkNwJo1wdS0G16kEvX8D91VD2s20STr9w2LGz4l0O4
	 AtPN+h0PistdjETTb1V5BfMBwbPkoCCaMrX05HV4cFyJnCM7lvaZfWdyFvtarV+EzQS2D
	 d8kaMRZK63V7BdJEyFC95CUydijZJV+ct1V50lE+ZF+XimbCdHTRCKqHKUgEiBBchnUA0
	 iAVwtryEb4MqFT5lgz/gT7FO+CKsw8Ka8p/JXf10dZmNV8Yd6LTRfuF92aWQBGETmrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433106;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CfAKQRHSmvcRufNycAr0Dvy80xN7XALmY2wnY6gOhV4=;
	b=YiQyfKGC84mDM80bA1ntCcqdFLO6fxwoiAdEe0pC50CwmbiMXoA4tcfzX1Z0y+RlwX92
	 uW11dnTGBlN4njFpz4JiWAIbGWXJKe5YuV+oF/ca+56LDspOOoIBKMoS1XXNaGY4kdOBb
	 A0dqs9JXc/Cyd1CwUna9ba2U46AHAcu33abD1J8h7MNc/tFG+qGWA/GZnQl7WeW2R8Km6
	 Zko5E9BBqbi/aHtVflmWAI9p9mjFPP3ukZ1cG6gi2eqCnyZm1OM6/5q5waAYZK5sKt6Yz
	 34kFWUKfRcVczxaR7unYdnHpH4GpZWjmwlY3GbVmGGgzIx8zR6ydiQoVJNp7mTAmn8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xjv2NMHF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1C4606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xjv2NMHF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26C831F0092B;
	Sat,  5 Dec 2026 01:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796433106;
	bh=CfAKQRHSmvcRufNycAr0Dvy80xN7XALmY2wnY6gOhV4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Xjv2NMHFKxXLo1RMuJM5iATWKJzUXzGZYypgDiablri8gm3t3NLonbxScopOJXe+t
	 oZqhLMhRCLTfHk5VBJXQyJrZQCgIq2iXGVUt7mLNUT8zD30rJClFgSoHO8+lD3tsXy
	 VDNvAXP0cvFuJbrDTnVVEoTHnk8hpkNBo6nAcIZPI+doofYiA7Z6znrsOIk+WMDo+b
	 zeZ0vY9jLGBabToFkbEvepaKKtABuyObz8tf/SxqGPoR7ng2Fg8ms2nKxQgKmCqjyL
	 kNAe3+eoyXJTpSYaShUGBo5Y+8BO5RduYbIFCPDFdsmu8y7jrco53aySRRQPiC72Ek
	 imjM9Dm7Ci6DA==
Subject: Re: [PATCH net v2 1/2] tipc: reject service-range SYN sent from
 connection-oriented socket
From: netdev-bot+sashiko@kernel.org
To: tung.quang.nguyen@est.tech
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, jmaloy@redhat.com, horms@kernel.org,
 tipc-discussion@lists.sourceforge.net, willemb@google.com,
 astellman@stellman-greene.com
Date: Sat, 05 Dec 2026 01:11:45 +0000
Message-ID: <179643310566.3146.7461447303310470606@kernel.org>
In-Reply-To: <20261204003240.63452-2-tung.quang.nguyen@est.tech>
References: <20261204003240.63452-2-tung.quang.nguyen@est.tech>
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

- [Low] The commit message's reproducer and problem statement don't match
  the code.
- [Low] tipc: Fixes trailer cites initial merge instead of 0abd8ff21f19

--

tipc: reject service-range SYN sent from connection-oriented socket

This commit makes __tipc_sendmsg() return -EINVAL when a
connection-oriented socket tries to set up a connection to a
TIPC_SERVICE_RANGE destination. Before this change, such a send fell
through to tipc_sendmcast().

Closes: https://lore.kernel.org/netdev/20261129144901.90934-1-bugs@stellman-greene.com/

> The issue can be reproduced as follows:
> 1. Run a connection-oriented server that binds to a service range.
> 2. Run a connection-oriented client that binds to a service range, then sends an
>    implicit connection message to the server using sendto().
> 3. Read from the server socket. The server still receives the connection
>    message, which is unexpected behavior.

[Severity: Low]
Can step 2 of this reproducer trigger the bug?

On a connection-oriented socket, bind goes through
tipc_bind()->tipc_sk_bind()->__tipc_bind()->tipc_sk_publish(), which
does this:

net/tipc/socket.c:tipc_sk_publish() {
    ...
	tsk->published = true;
	return 0;
}

In __tipc_sendmsg(), the syn branch checks published before it gets to
the new service range check:

		if (tsk->published)
			return -EOPNOTSUPP;
		if (atype == TIPC_SERVICE_RANGE)
			return -EINVAL;

So a client that binds first gets -EOPNOTSUPP from sendto() whether or
not this patch is applied, and the server never receives anything.

The path this patch closes seems to be an unbound SOCK_STREAM or
SOCK_SEQPACKET client that calls sendto() or sendmsg() with a
TIPC_SERVICE_RANGE destination. The code change looks correct for that
case.

Should step 2 say that the client sends to a service range, rather than
binds to one?

> However, the current implementation allows a client to send a SYN or an implicit
> connection message using a service range.

Is the explicit SYN part of this sentence accurate? tipc_connect()
already rejects service ranges on connection-oriented sockets:

net/tipc/socket.c:tipc_connect() {
    ...
	} else if (dst->addrtype == TIPC_SERVICE_RANGE) {
		res = -EINVAL;
		goto exit;
	}
    ...
}

It looks like only the implicit connect through sendmsg() was open.

The second patch in the series, "tipc: reject SYN sent from a
connection-oriented socket to a datagram server", only changes
tipc_sk_filter_rcv(), so it does not affect this.

[ ... ]

> diff --git a/net/tipc/socket.c b/net/tipc/socket.c
> --- a/net/tipc/socket.c
> +++ b/net/tipc/socket.c
> @@ -1458,6 +1458,8 @@ static int __tipc_sendmsg(struct socket *sock, struct msghdr *m, size_t dlen)
>  			return -EISCONN;
>  		if (tsk->published)
>  			return -EOPNOTSUPP;
> +		if (atype == TIPC_SERVICE_RANGE)
> +			return -EINVAL;
>  		if (atype == TIPC_SERVICE_ADDR)
>  			tsk->conn_addrtype = atype;
>  		msg_set_syn(hdr, 1);

[Severity: Low]
Is b97bf3fd8f6a the right commit for the Fixes tag?

In the initial merge, send_msg() already refused TIPC_ADDR_MCAST (the
old name for TIPC_SERVICE_RANGE) on connection-oriented sockets:

    if (needs_conn) {
        res = -EOPNOTSUPP;
        goto exit;
    }

That guard survived e2dafe87d328 ("tipc: RDM/DGRAM transport uses new
fragmenting and sending functions"). That commit split the multicast
path out into tipc_sendmcast() and kept a sock->state != SS_READY test
there that returned -EOPNOTSUPP.

The protection appears to have been lost in 0abd8ff21f19 ("tipc: start
using the new multicast functions"). That commit rewrote
tipc_sendmcast() and dropped the SS_READY check without adding an
equivalent one in tipc_sendmsg(). That seems to be the first point
where an unconnected SOCK_STREAM or SOCK_SEQPACKET socket could reach
tipc_sendmcast() with a service range destination.

If that history is right, should the tag be:

Fixes: 0abd8ff21f19 ("tipc: start using the new multicast functions")

There is no runtime impact either way. However, blaming the initial
merge misleads anyone tracing where the regression came from. It also
misleads the tooling that uses the Fixes tag to decide which trees
need the backport.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204003240.63452-1-tung.quang.nguyen%40est.tech
