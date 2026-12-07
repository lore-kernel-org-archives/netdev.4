Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640527;
	b=zJFzNgWlqsx8XG/DjoYbO1AlbZyLM13nkBS1ZYYALzBgnMqAJCiIw/FivqnbUDvpEE9k
	 mnY9p67LiOx06OjhAok0obt1h4kcjr7CNvntTOhOTGO7s4Ne6rEWiUY98UJrPl4zWZ6yd
	 xymX3/jYnAnuMIZqoMpfIlUxYD4c1xdQFIb8/6A2MiK/SRhGelC59AtqCeNPRBH9dxCnY
	 yBXgD8GB6JVQN346rMmQbii0yvjU48lVW0RlEClCSWSIMBVEtyalfPdmu+rvkeCIi7hWI
	 WS2firvfe/8oXHLAs4RjMiB/W0LgP4JUq2Muub0CWjLpV3lA1Sx3qSXhqsRHkLLqEoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640527;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oAQyu/wcj2GqmMLdsxUQgXynnmZiz7oe17vYbgSM7ic=;
	b=bLcFfbXv/2NrBDdzFriHADeiCkRbLiGV9LbFTse2yILRmsc2mh7veRhinT7I75ckozG/
	 XgxhttMXQtdTC7RABdz1USyuW8P1wgosx4QbQwxfq2KT/m55bE9yDvWIXCHB+oOGa9X2g
	 E66BTGdU4mNiMkI0eCyc6JjVbMbVSfaDXlA0Y/byRRNBL4h+4g+eGFmKad0Cch7TsK5DM
	 NHRQooSZLNtlD5mMyRcYWSRBTh+EsB4DKOX+C5DZ4ZmzVYWkWDhA21CPtuzivV+k4E6Jx
	 G84l9ugeMvr/cdtJI4lanv2caWfp7AYlrTFMUx1F/sA4ZRaXiwpirbi+kkwsrWK2jpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pCougXGB;
	arc=none smtp.remote-ip=95.215.58.77
Received: from mta1.migadu.com (out-77.mta1.migadu.com [95.215.58.77])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F008606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F008606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pCougXGB
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CMCbRPERlIpovTduckjHqWdNbqfUZRPnI9p8VicoH64=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796640524; v=1; x=1797245324;
 b=pCougXGBQYICBw0pVDz7m6Jkd2jFgzcR9mIK5HKn8306KDtr+Gx7TFQBf6dwqAJ6ZTq3khE2
 IXbO1Eg7KXv/dKZoMjVZ2QMFzU0bqJYQ0tOPyfyOCJBUk4ldbfADKUVTdy8IxCjPymPAd5tpNNj
 WzEgyMMLQT26l91ojOcSYQIc=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2c77bf75339c6faf;
	Mon, 07 Dec 2026 10:48:44 +0000
X-Mizu-Trace-ID: 2c77bf75339c6faf
X-Migadu-Flow: FLOW_OUT
Message-ID: <dce8c962-396c-4ac8-aece-c27926dd6a54@linux.dev>
Date: Mon, 7 Dec 2026 18:48:33 +0800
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
Subject: Re: [PATCH net v2] tcp: fix scheduler starvation in
 tcp_sendmsg_locked()
To: Tahsin Erdogan <tahsin@meta.com>, netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, "David S. Miller"
 <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Ray Zhang <sgzhang@google.com>,
 Joe Damato <joe@dama.to>, stable@vger.kernel.org
References: <20261206112432.2391601-1-tahsin@meta.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261206112432.2391601-1-tahsin@meta.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/6/26 7:24 PM, Tahsin Erdogan wrote:
> On a non-preemptible kernel, a large TCP send can keep a CPU executing
> within tcp_sendmsg_locked() long enough to trigger the soft-lockup
> watchdog:
>
>   watchdog: BUG: soft lockup - CPU#0 stuck for 22s! [repro:139]
>   Call trace:
>    skb_free_head
>    ...
>    virtnet_poll_tx
>    __napi_poll
>    net_rx_action
>    handle_softirqs
>    ...
>    __local_bh_enable_ip
>    __release_sock
>    __sk_flush_backlog
>    tcp_sendmsg_locked
>    tcp_sendmsg
>    ...
>    __sys_sendto
>
> Every 16 newly allocated SKBs, tcp_sendmsg_locked() calls
> sk_flush_backlog(). Incoming ACKs processed there release enough send
> memory for the send loop to continue, but flushing the backlog does not
> guarantee a scheduling point.
>
> Commit 16c610162d1f ("net: call cond_resched() less often in
> __release_sock()") reduced the cond_resched() checks from every backlog
> SKB to once every 16 SKBs, but left two gaps. First, the final SKB of
> each backlog pass was not counted. A pass containing a single SKB
> therefore did not advance the counter. Second, the counter was local to
> one __release_sock() invocation, so separate invocations that each
> processed fewer than 16 counted SKBs could not call cond_resched().
>
> Commit c4e4056b2135 ("net: count last skb of each sk_backlog pass in
> __release_sock()") fixed the first gap by counting every SKB across all
> passes within one invocation. However, the counter still resets between
> separate sk_flush_backlog() calls. If each call processes fewer than 16
> SKBs, none reaches the 16-SKB count needed to call cond_resched().
>
> Repeated calls that each consume a short backlog can avoid cond_resched()
> indefinitely. Fix this in __release_sock() by calling cond_resched() at
> least once for every non-empty invocation without restoring the old
> per-SKB frequency. If the first backlog batch contains fewer than 16
> SKBs, call cond_resched() when that batch ends and use its SKB count to
> space subsequent calls 16 SKBs apart.
>
> Keeping this policy in __release_sock() covers all backlog-draining
> callers and keeps cond_resched() at the existing point where the socket
> spinlock is released and bottom halves are enabled.
> We have observed this soft lockup repeatedly in production and reproduced
> it on demand on arm64 hardware. It is also reproducible on v6.18.66 with
> CONFIG_PREEMPT_NONE in an arm64 QEMU guest using two TCP connections over
> separate virtio NICs. A single 1.5 GiB send runs on CPU 0 while the second
> connection continuously sends from CPU 1. RX interrupts for both NICs are
> delivered to CPU 0, and the QEMU peers ACK every received segment. The
> watchdog reports CPU 0 stuck for 22 seconds, with 84-85% of its time spent
> in softirq context. Since v6.18.66 includes the backlog-pass fix, this
> confirms that fix alone does not prevent the lockup. With this change, the
> 1.5 GiB send completes without triggering the watchdog.
>
> PREEMPT_NONE is unavailable on arm64 starting with v7.0, so this arm64
> reproducer does not apply to current upstream. The fix remains relevant to
> affected stable branches.
>
> Fixes: 16c610162d1f ("net: call cond_resched() less often in __release_sock()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tahsin Erdogan <tahsin@meta.com>
> ---
> v2:
>   - move the fix to __release_sock(), avoiding cond_resched() from
>     BH-disabled tcp_sendmsg_locked() callers
>   - guarantee at least one call per non-empty invocation, then space
>     subsequent calls 16 SKBs apart
>   - update the commit message to describe the new policy
> v1: https://lore.kernel.org/netdev/20261205012134.1218271-1-tahsin@meta.com/
>
>  net/core/sock.c | 18 +++++++++++++++++-
>  1 file changed, 17 insertions(+), 1 deletion(-)
>
> diff --git a/net/core/sock.c b/net/core/sock.c
> index 5ed63d2d8976..8dfe80ed7f6c 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c
> @@ -3334,8 +3334,12 @@ void __release_sock(struct sock *sk)
>  	__acquires(&sk->sk_lock.slock)
>  {
>  	struct sk_buff *skb, *next;
> +	int last_resched_nb = 0;
>  	int nb = 0;
>  
> +	/* Call cond_resched() at least once per non-empty backlog drain.
> +	 * Space subsequent calls 16 SKBs apart.
> +	 */



It also adds back a cond_resched() for small backlogs, which is what
16c610162d1f tried to avoid.



Since 7dadeaa6e851 ("sched: Further restrict the preemption modes"),
PREEMPT_NONE is only left for ARCH_NO_PREEMPT archs (alpha, hexagon,
m68k), and the plan is to get rid of cond_resched() eventually.

16c610162d1f landed in 6.18, so in practice only 6.18.y needs this.

I'd rather look forward and not touch the cond_resched() policy in
__release_sock() upstream. How about a 6.18.y only patch?

>  	while ((skb = sk->sk_backlog.head) != NULL) {
>  		sk->sk_backlog.head = sk->sk_backlog.tail = NULL;
>  
> @@ -3350,10 +3354,22 @@ void __release_sock(struct sock *sk)
>  
>  			skb = next;
>  
> -			if (!(++nb & 15))
> +			if (++nb - last_resched_nb == 16) {
>  				cond_resched();
> +				last_resched_nb = nb;
> +			}
>  		} while (skb);
>  
> +		if (!last_resched_nb) {
> +			/* The first batch had fewer than 16 SKBs, so
> +			 * cond_resched() was not called. Call it now to ensure
> +			 * at least one call, even if the backlog is not
> +			 * refilled.
> +			 */
> +			cond_resched();
> +			last_resched_nb = nb;
> +		}
> +
>  		spin_lock_bh(&sk->sk_lock.slock);
>  	}
>  
>
> base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2

