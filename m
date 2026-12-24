Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101522;
	b=I6ycG21KVi9Benm4bRsHAQ+oJVu/LAylG0OIGJyG7z+f0OHAMdNXtVFVD2x+OFprI4fU
	 KBSwbRA4LgDKP0RsMxHDFDLc8fBPQSY793AkXz40JVLYr9mzTDIY53d1n5D0okwzBqXQk
	 0yKxKd2fdFaJDPVSzxZ3UCaDVHb+XzI1vGXyodDG76xH4aOv9wOmAfeEsA0fotEIZiPAh
	 d/mPZaKr6s2DPuhgGjqyJzGcXi3dDYU/ggb+UOtQK3Ltawi4DuXDOyUfZ/RenNxhTPHDN
	 YTqPCAjLUunaphV7QjOyKPLA8lp9+crfhnvP/tSIjU4ptqBS9QwT+BvAScPy7YiHJ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101522;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2ZNNDgQ7QZQH2f5Q+8AONgRV1CnH5ncpq6I21UvOj5k=;
	b=UWhpfi6nQVtPVZgcLS9mMc0taD/kYS09/CXrXFLkL631kQ2ImGrksfTPb3Bgsg3w4K0U
	 JBmNuowCWn+Jdg90vke5S7aMrl/lnR3VScyAHDYect3DusM0F1wHtxM+Zu7K4k/57yRvQ
	 nVPukPjYO1QHG3fRcEi+EG5pV/X8N7DukEhrkziP9lq6gjYcF4NwNUtq9DuKGzXL3amQl
	 bz+U7819WLDixEjGykosHxy4ZzRdSbe2WYClWmzb5m0ArJIVg9a6xb7DIsYiebBUylPRB
	 70FzvD6qxeeZqdpHJSdN8QAWWu8Va4kwUvtB4UohsKap3tbS66Kjpvcb3yrxhWJpzvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lU7Hsvcg;
	arc=none smtp.remote-ip=91.218.175.11
Received: from out-11.mta0.migadu.com (out-11.mta0.migadu.com [91.218.175.11])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A819606A324
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 08:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A819606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lU7Hsvcg
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xAjP8B3dzN2uYabNEW+dz6bFyVyuE42l6xuH8c7BCWE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798101519; v=1; x=1798706319;
 b=lU7Hsvcg9bw6nD2qlxzCe4nHeIc1lIXvSKFgrMs8sfVIPvb0jkFBmmut52bcxXLFifcfAeIc
 6GVBwXOzv+PgnnEwfHVP14nsmMm+jVp3zpb8JjQGufxq1a0cTGlwUHHNcbV5L4AaDPpmoCDWd/j
 RlGwBigG8tJYMxWZW/1fSZ9M=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4aec82ccead0cfd4;
	Thu, 24 Dec 2026 08:38:39 +0000
X-Mizu-Trace-ID: 4aec82ccead0cfd4
X-Migadu-Flow: FLOW_OUT
Message-ID: <dc1e5c3a-0f7d-4e54-a7af-984c2b4be8ca@linux.dev>
Date: Thu, 24 Dec 2026 16:38:30 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] tcp: fix nasty UAF when listen() fails on a
 previously connected socket
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Dragos Tatulea <dtatulea@nvidia.com>, netdev@vger.kernel.org
References: <20261219162112.25733-1-juanagusnicco@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261219162112.25733-1-juanagusnicco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/20/26 12:21 AM, Juan Agustin Niccolini wrote:
> inet_csk_listen_start() sets TCP_LISTEN before calling get_port() and
> hash(). A socket that was hashed as a connection cannot listen: hash()
> rejects it since commit 8cc3aef0cb19 ("tcp: Do not allow buggy
> transitions between ehash and lhash2."), and get_port() fails when no
> port is free. Either way, the socket is in TCP_LISTEN for a while
> before listen() fails.
> 
> tcp_v4_rcv() and tcp_v6_rcv() test for TCP_LISTEN without the socket
> lock, so a SYN found while the socket was still connected can be
> handled as one for a listener during that window, and queues a request
> on it. The final ACK of that request goes through the same lockless
> test, so one that arrives during a second failed listen() is passed on
> to tcp_check_req(). If the socket has connected again by then,
> tcp_check_req() clones a live connection. tcp_create_openreq_child()
> does not reset the out-of-order queue, and as the parent is not
> listening, the child is destroyed at once, freeing the parent's
> out-of-order skbs:
> 
>   BUG: KASAN: slab-use-after-free in skb_rbtree_purge+0x2c/0x90
>   Read of size 8 at addr ff110000111219f8 by task listenclone/256
> 
> The parent still points to the freed skbs, and closing it frees them
> again, along with the pages they hold. The sender chooses those pages:
> with sendfile(), they are the page cache of a file it can only read.
> The second free then releases a page that the page cache still holds,
> and once the page is reused, reads of the file return whatever its new
> owner writes there. Any local user who can create user and network
> namespaces can widen the race enough to trigger it.
> 
> Fix this by rejecting such a socket before TCP_LISTEN is set. The check
> comes after reqsk_queue_alloc(), as mptcp_listen() drains the subflow's
> accept queue when listen() fails. A listen() that failed with
> EADDRINUSE now fails with EINVAL, as it already does when a port is
> free. After the failed listen(), getsockname() now shows the port left
> by the disconnect, where it used to show 0.
> 
> The check relies on unhashed_state, which inet_unhash() records when a
> socket leaves ehash. __inet_hash_connect() also takes a socket out of
> ehash, when it cannot allocate a bind2 bucket, without recording it, so
> record it there too.
> 
> Fixes: e994b2f0fb92 ("tcp: do not lock listener to process SYN packets")
> Cc: <stable@vger.kernel.org> # 8cc3aef0cb19: tcp: Do not allow buggy transitions between ehash and lhash2.
> Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>


Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>

> ---
> There is another bug in the other direction, connect() of a former
> listener, and Eric is fixing it here:
> https://lore.kernel.org/netdev/20261217160243.823744-1-edumazet@kernel.org/
> Idk if that one also causes a UAF. Eric didn't mention it and I didn't
> find a way.
> 
> I tested the patch on net bd2385ea3263. Without it, the reproducer hits
> the report above on the first try; with it, it never shows up in
> thousands of tries. The only other change I saw is that getsockname()
> after the failed listen() now shows the port left by the disconnect
> instead of 0. I also made the bind2 bucket allocation in
> __inet_hash_connect() fail with fault injection: listen() on that socket
> then succeeds without the patch and returns EINVAL with it.
> 
> It applies to 7.3, 6.18, 6.12, 6.6 and 6.1 with a 3-way merge.
> 
> I found it during an LLM-based audit looking for memory safety issues
> caused by concurrency bugs in core networking.
> 
>  net/ipv4/inet_connection_sock.c | 4 ++++
>  net/ipv4/inet_hashtables.c      | 1 +
>  2 files changed, 5 insertions(+)
> 
> diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
> index 1404f2132e84..2e3f78a2aee0 100644
> --- a/net/ipv4/inet_connection_sock.c
> +++ b/net/ipv4/inet_connection_sock.c
> @@ -1385,6 +1385,10 @@ int inet_csk_listen_start(struct sock *sk)
>  	sk->sk_ack_backlog = 0;
>  	inet_csk_delack_init(sk);
>  
> +	if (unlikely(icsk->unhashed_state &&
> +		     icsk->unhashed_state != TCP_LISTEN))
> +		return -EINVAL;
> +
>  	/* There is race window here: we announce ourselves listening,
>  	 * but this transition is still not validated by get_port().
>  	 * This socket enters to hash table only after validation is
> diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
> index 95b8cb300284..ab8884f739f1 100644
> --- a/net/ipv4/inet_hashtables.c
> +++ b/net/ipv4/inet_hashtables.c
> @@ -1234,6 +1234,7 @@ int __inet_hash_connect(struct inet_timewait_death_row *death_row,
>  	if (sk_hashed(sk)) {
>  		spinlock_t *lock = inet_ehash_lockp(hinfo, sk->sk_hash);
>  
> +		inet_csk(sk)->unhashed_state = sk->sk_state;
>  		sock_prot_inuse_add(net, sk->sk_prot, -1);
>  
>  		spin_lock(lock);

