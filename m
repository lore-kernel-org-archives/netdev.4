Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523839;
	b=EbB2ynNjEQBt2Dh5UtLpyaqXBgEDzgfOXB+6JFhh7S141XGesN0nhp8GOUJG17Q5mfOq
	 9XEXV3OGa/6xRk4M/+owyEjwi/uFn9kpOZrezu7cHm3KlDb9DdWRisrHgYqjBMZJoJ1/D
	 hLSa58As5edDKTQWLBquCZ8G8Ye8sZwb0XsIXZMB7tqJBTJSeTJnLfq0Vm8MZs8tbJAut
	 dRpuOQkM3euW9Kx7QSLng7R+0vIcurngMKIJF74m2yMb5ZZJHahrspkbr8v38hOgnuVab
	 a24IZ4AKIcLUpOxqU59EvTHRoFDf7lJavQQ4SpMEEKg0OUUAMf4XUuy4SmtfVlTnEYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523839;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S7o/gwOxeA8zH9WG4qfTsf+r3vf81tD+JRk/lo/ECQc=;
	b=n/vY6C1irDP/4S3AS/Eh/yHO/V2C0QPJl2wyExxWd/ERHNNIfkFFLFMqMUPCnnC6kPf5
	 4dYO/VpP4KWm4F1U8Kwj5tksj0HkFcv7vxO/5EePgboMFNpKEKKeOc25P3+uQmg0FHVw7
	 oU4L9d+VWrTNjPw2ezK569hWqTRGT6c46uegXhtXRtY7deB2/hmh7xI8pcBP4LYUzORHZ
	 B/r8COkk2xOc9uWXIjCSq4cfUFdDeqNK/OwWzxs5QqKix2cxVqYymPkBUV6dElVoW0eKI
	 cYnFFptCJW0+RyEzrt1pV6nWJzDr7enTQy6rX6YgZpDJrGPx3hSLHkUFgop5dPT2Eow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nx2T7U5a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6B0606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 16:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nx2T7U5a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B3111F1F3D3;
	Thu, 17 Dec 2026 16:10:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523839;
	bh=S7o/gwOxeA8zH9WG4qfTsf+r3vf81tD+JRk/lo/ECQc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Nx2T7U5aK3LA1ZYPeeLdFQlZArg/ih+zAeAdgHpgx9YOfLTMbvjQMQ//L3Isib8Vx
	 tiNFHS6pGSU5P72Xnri9ZSMw5uBk4Txc2Cb1otYOGi5oMPyatuklVzJh2Cxg1EzkqB
	 Dyt61HtwECrdNGef7TV01l3+ra432gN1Zd73bVRTdEZXJ2OGwBJ4dhmcN49ZqldT3r
	 mHwn39rWqypcbfxqShRA4GfkarM7EqfpKQAzw7PJcX6z/zEjmB5fGP5AzxW0mK1v+z
	 RWYl5YYvqt3ksU3oec7lI/st2/jJgVPtmV5J7Ye8AWpUKzAvu0mhqP/jTabLb8uib3
	 IXkvywYw4q3NQ==
Subject: Re: [PATCH net] tcp: restore IPv6 operations when reconnecting a
 reused dual-stack socket
From: netdev-bot+sashiko@kernel.org
To: edumazet@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, kuniyu@google.com, ncardwell@google.com, horms@kernel.org,
 netdev@vger.kernel.org, manas@hacktron.ai
Date: Thu, 17 Dec 2026 16:10:38 +0000
Message-ID: <179752383812.3147.6699854147280056147@kernel.org>
In-Reply-To: <20261216155002.361760-1-edumazet@kernel.org>
References: <20261216155002.361760-1-edumazet@kernel.org>
X-sashiko-severity: Critical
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

Critical: 1 · High: 0 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] The fix is incomplete.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the same bug
  class (an IPv6 skb processed by tcp_v4_do_rcv()/tcp_v4_send_reset() on…

--

tcp: restore IPv6 operations when reconnecting a reused dual-stack socket

This patch makes the native IPv6 branch of tcp_v6_connect() restore
ipv6_specific, tcp_v6_do_rcv and tcp_sock_ipv6_specific. Before it, a
dual-stack socket could do a mapped connect, an AF_UNSPEC disconnect and
then a native IPv6 reconnect, and still keep the AF_INET receive path.
IPv6 segments then reached tcp_v4_send_reset(), and __ip_options_echo()
wrote past a stack buffer.

> diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
> index 4ffb91952f6cd..3d6bf5768d1af 100644
> --- a/net/ipv6/tcp_ipv6.c
> +++ b/net/ipv6/tcp_ipv6.c
> @@ -258,6 +258,23 @@ static int tcp_v6_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
>  		return err;
>  	}
>  
> +	/* A socket that was connected to an IPv4-mapped address and then
> +	 * disconnected keeps the mapped (AF_INET) operations: tcp_disconnect()
> +	 * does not restore them, and the mapped block above only reverts them
> +	 * on the tcp_v4_connect() error path.  Reconnecting to a native IPv6
> +	 * address must therefore restore the IPv6 operations, otherwise an
> +	 * IPv6 skb is processed by tcp_v4_do_rcv() / tcp_v4_send_reset(),
> +	 * confusing IPv6 header bytes for IPv4 options.
> +	 * Paired with READ_ONCE() in tcp_(get|set)sockopt().
> +	 */
> +	WRITE_ONCE(icsk->icsk_af_ops, &ipv6_specific);

[Severity: Critical]

Does this cover every way a reused socket can leave the mapped state? The
ops are only restored when the socket reconnects to a native IPv6 address.
What happens if the socket goes through listen() instead?

socket(AF_INET6, SOCK_STREAM)    /* IPV6_V6ONLY off */
connect(::ffff:a.b.c.d)          /* ipv6_mapped, tcp_v4_do_rcv */
connect(AF_UNSPEC)               /* tcp_disconnect() keeps them */
listen()

tcp_disconnect() does not touch icsk_af_ops, sk_backlog_rcv or
af_specific. __inet_stream_connect() leaves the socket SS_UNCONNECTED in
TCP_CLOSE, so __inet_listen_sk() accepts it. inet_csk_listen_start() does
not reset these fields either. As far as I can tell, the only places that
write them are tcp_v6_connect(), tcp_v6_mapped_child_init() and
tcp_v6_init_sock().

The listener still accepts native IPv6 peers, because ipv6_mapped keeps:

	.conn_request	   = tcp_v6_conn_request,
	.syn_recv_sock	   = tcp_v6_syn_recv_sock,

In the native branch of tcp_v6_syn_recv_sock(), tcp_create_openreq_child()
clones the child from the listener. Unlike tcp_v6_mapped_child_init(),
nothing then sets icsk_af_ops, sk_backlog_rcv or af_specific on it.

Wouldn't each accepted native IPv6 child then inherit ipv6_mapped and
tcp_v4_do_rcv from the listener?

If so, the child is sometimes owned by user (sendmsg(), setsockopt()).
While it is, tcp_v6_rcv() backlogs the remote peer's IPv6 segments, and
they are later drained like this:

__release_sock()
  sk_backlog_rcv()              /* tcp_v4_do_rcv */
    tcp_rcv_state_process()
    tcp_v4_send_reset()
      ip_send_unicast_reply()
        __ip_options_echo()

For example, data received after a FIN in CLOSE_WAIT or FIN_WAIT makes
tcp_rcv_state_process() return SKB_DROP_REASON_TCP_ABORT_ON_DATA. That
appears to give the same stack-out-of-bounds write as in the KASAN report.
Here the remote IPv6 peer controls the extension headers.

The child's transmit path would also go through ipv6_mapped:

__tcp_transmit_skb()
	err = INDIRECT_CALL_INET(icsk->icsk_af_ops->queue_xmit,
				 inet6_csk_xmit, ip_queue_xmit,

On a native IPv6 connection, this would call ip_queue_xmit().

The commit message says the fix puts the socket back "so a reused socket
is always put back into a consistent state", but the listen() path never
runs this code.

Would it be more complete to reset the ops in tcp_disconnect() or at
listen() time? Another option would be to set them explicitly in the
native branch of tcp_v6_syn_recv_sock().

> +	if (sk_is_mptcp(sk))
> +		mptcpv6_handle_mapped(sk, false);
> +	sk->sk_backlog_rcv = tcp_v6_do_rcv;

[Severity: High]

This isn't a bug introduced by this patch, but the same IPv6-as-IPv4
confusion looks reachable in the other direction through a race. Switching
sk_backlog_rcv per mode doesn't seem to close it.

For a segment of a native IPv6 connection, tcp_v6_rcv() looks up the
socket and takes a reference. It then runs xfrm6_policy_check(),
tcp_inbound_hash() and tcp_filter() without the socket lock, and only then
calls bh_lock_sock_nested(). Nothing re-checks the socket's family after
the lookup.

Suppose user space disconnects and does a mapped connect inside that
window:

CPU1 (softirq)                  CPU2 (user)
tcp_v6_rcv()
  lookup sk, take ref
  tcp_filter() ...
                                connect(AF_UNSPEC)
                                connect(::ffff:a.b.c.d)
                                  sk->sk_backlog_rcv = tcp_v4_do_rcv;
                                  tcp_v4_connect() -> TCP_SYN_SENT
  bh_lock_sock_nested()
  sock_owned_by_user() is true
  tcp_add_backlog()

tcp_add_backlog() only rejects TCPF_LISTEN | TCPF_CLOSE, so the stale IPv6
skb gets queued.

At release_sock(), sk_backlog_rcv() calls tcp_v4_do_rcv(). In SYN_SENT,
an ACK with an old ack_seq makes tcp_rcv_state_process() return a reason.
That leads to tcp_v4_send_reset() and __ip_options_echo().

The softirq has to stall long enough between the lookup and
bh_lock_sock_nested(), which seems easier to hit on PREEMPT_RT.

The reverse direction is safe because tcp_v6_do_rcv() has:

	if (skb->protocol == htons(ETH_P_IP))
		return tcp_v4_do_rcv(sk, skb);

Would keeping sk_backlog_rcv = tcp_v6_do_rcv for AF_INET6 sockets in both
modes close this, however the backlog and connect() interleave? A family
check on the v4 backlog path might also work.

> +#if defined(CONFIG_TCP_MD5SIG) || defined(CONFIG_TCP_AO)
> +	tp->af_specific = &tcp_sock_ipv6_specific;
> +#endif

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216155002.361760-1-edumazet%40kernel.org
