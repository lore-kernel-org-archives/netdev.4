Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855651;
	b=No7KUDcNMpbAOaRyjBLnW2XobMvg9DH2tufpwy1SUzbFAFiOWYV5uqxp9RPdkc2XKzcD
	 fnzSEqqKCtxVfc6FlAqfBbI8L3ke5nYvSGPBgxjqnnmthVqxm2ht+aj2grqyszGY5VEuB
	 +H+MHXkdF856qkQr21lUdlppcGViXRZLEOaXC6Nch4yi6T9cu/lzuOgQZI9Ny65Lf8lcN
	 EejIdRf5Vg01Jx2P3Ga69Dt7eR8MNApHt3lgMML/zuqoEK9GS2BygGl3vzHaeDuuo0/dv
	 IyXvxP182lh9DenlgRo10uxCA8v1KPOyYH2olTlWF+ssp6FGdi3L1ZtlapBLBb6SkfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855651;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XUv4j14hpPGBOihGDlP2LUqBr3ey02Wclbe5f0bd3Bk=;
	b=ikxRldDSrWGWlZWrSG80UTpjl2q2CXpEBQfRoRNdRT4n70lzcof1bbR5ARm1sU6AY02r
	 7HASMH3Yu3j0kWRgoHs7V4AvUAlUrSjsNwU7pDwD+Mxt1LrbpnBTW6pE0UE4WcYRUlMIH
	 1wO6M8Z3aWNC2ruJt3ATdC39TI+i2e22o/heNEt35iuu2zQKO1CXi0mp6M2JDbBnZohlJ
	 WRqbKdvuQz/c9TAhG5rnKBfBMN0fHaWKtNU4qkbR4vVH0Dk2JkZBXSsXx0HklnOzm8edd
	 CVyfD4Z4k2g5fstGwVxVsEwV4WN/qzdGwPoN19Gm7hZ8HW7tXdGOyjX9Q1HITUUp1Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiTbVw5z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89A0606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiTbVw5z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3EF01F000D9;
	Mon, 21 Dec 2026 12:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855651;
	bh=XUv4j14hpPGBOihGDlP2LUqBr3ey02Wclbe5f0bd3Bk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HiTbVw5zPOnhpUqbuIdmEqoUrEOgQvOxRHSJM52xdYq75zLZnnzNu8lHYCse0kpQq
	 U8uyCbOEv3/FgYOVS9+rlY9gCU4Iz1VVVPnKN96GZvjaJHxiIp3ZS/LURuTmCraddt
	 hRLvf9+ptGDVB0vg3UsM0qYaaLY1ViuiZOQh+TR2iVpViuVweqD3yRQvH92TfqenrL
	 1cNkRv8PUpD83IJSoX5nx+TrprLn3rIL6OV/DY4wFcLZoKcqpI8aPz2DoThGqyQJ2d
	 WGZIqTShj8vHpG3/uMswUK8HejPKW81wI6LMzMsrn132B32cguYvv5fpvsAON19ke0
	 II2C1yRQBy+gw==
Subject: Re: [PATCH net v6] tls: avoid blocking sends from workqueue context
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org,
 sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, vakul.garg@nxp.com,
 jiayuan.chen@linux.dev, syzbot+ca1345cca66556f3d79b@syzkaller.appspotmail.com,
 ncardwell@google.com, kuniyu@google.com
Date: Mon, 21 Dec 2026 12:20:50 +0000
Message-ID: <179785565024.3147.18365735962223264770@kernel.org>
In-Reply-To: <20261217-tls-close-nowait-v6-1-d07151fc657c@certik.com>
References: <20261217-tls-close-nowait-v6-1-d07151fc657c@certik.com>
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

- [Medium] The new helper tls_sw_tx_records_retry()
  (net/tls/tls_sw.c:475-487) re-arms the TX delayed work one jiffy later…
- [Low] In net/tls/tls_main.c, tls_sk_proto_close() computes no_waiter
  from current->flags & (PF_KTHREAD | PF_IO_WORKER | PF_POSTCOREDUMP |…

--

tls: avoid blocking sends from workqueue context

This patch adds MSG_DONTWAIT when tx_work_handler() pushes records. It
also adds a one-tick retry helper for -EAGAIN while the TCP queues are
empty, and makes software TX close from kthreads, io_uring workers and
exiting tasks use a zero timeout, with an abortive close if encrypted
records remain.

Link: https://lore.kernel.org/netdev/20260227063231.168520-1-jiayuan.chen@linux.dev/

> diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
> index d24e86e7f42d9..7ed51569f65c6 100644
> --- a/net/tls/tls_main.c
> +++ b/net/tls/tls_main.c

[ ... ]

> @@ -356,14 +358,19 @@ static void tls_sk_proto_cleanup(struct sock *sk,

[ ... ]

>  static void tls_sk_proto_close(struct sock *sk, long timeout)
>  {
>  	struct inet_connection_sock *icsk = inet_csk(sk);
>  	struct tls_context *ctx = tls_get_ctx(sk);
> -	long timeo = sock_sndtimeo(sk, 0);
> -	bool free_ctx;
> +	bool no_waiter = ctx->tx_conf == TLS_SW &&
> +		(current->flags & (PF_KTHREAD | PF_IO_WORKER |
> +			   PF_POSTCOREDUMP | PF_EXITING));

[Severity: Low]

This works at this revision, but could this check get a comment
explaining why PF_POSTCOREDUMP is included?

include/linux/sched.h documents the flag only in terms of coredumps:

#define PF_POSTCOREDUMP		0x00000008	/* Coredumps should ignore this task */

It covers the io_uring cancellation close only because two things hold
today. First, synchronize_group_exit() sets the flag for every exiting
task. Second, do_exit() runs in this order:

do_exit()
    synchronize_group_exit(tsk, code);   /* sets PF_POSTCOREDUMP */
    ...
    io_uring_files_cancel();
    ...
    exit_signals(tsk);                   /* sets PF_EXITING */

Someone could later set the flag only when signal->core_state is
non-NULL, or move io_uring_files_cancel() earlier. Either change would
silently send the io_uring cancel close in an ordinary exiting task back
to the sock_sndtimeo() pending-writer wait and the positive SO_LINGER
wait.

Right now this reasoning only lives in the commit message. Would a short
comment here make the dependency visible?

> +	long timeo = no_waiter ? 0 : sock_sndtimeo(sk, 0);
> +	bool free_ctx, abort = false;

[ ... ]

> diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> index 5f02d03a2d9c2..3ffc4c81ecdda 100644
> --- a/net/tls/tls_sw.c
> +++ b/net/tls/tls_sw.c

[ ... ]

> @@ -476,6 +472,19 @@ int tls_tx_records(struct sock *sk, int flags)
>  	return rc;
>  }
>  
> +static void tls_sw_tx_records_retry(struct sock *sk,
> +				    struct tls_sw_context_tx *ctx,
> +				    int flags, int extra_flags)
> +{
> +	int ret = tls_tx_records(sk, flags, extra_flags);
> +
> +	if (ret != -EAGAIN || !tcp_rtx_and_write_queues_empty(sk))
> +		return;
> +
> +	set_bit(BIT_TX_SCHEDULED, &ctx->tx_bitmask);
> +	mod_delayed_work(system_percpu_wq, &ctx->tx_work.work, 1);
> +}

[Severity: Medium]

What bounds this retry? tx_work_handler() calls this helper with
MSG_DONTWAIT. If the empty-queue -EAGAIN persists, the work re-arms
itself every jiffy until close, with no limit and no backoff.

Can that state be made persistent? With an empty write queue,
tcp_sendmsg_locked() takes this path:

new_segment:
	if (!sk_stream_memory_free(sk))
		goto wait_for_space;

and tcp_stream_memory_free() returns:

	return (notsent_bytes << wake) < tcp_notsent_lowat(tp);

When the per-socket value is 0, tcp_notsent_lowat() falls back to the
per-netns net.ipv4.tcp_notsent_lowat sysctl. That sysctl uses
proc_douintvec with no lower bound. If it is set to 0, the check fails
even with zero unsent bytes. tcp_sendmsg_locked() then returns -EAGAIN
while tcp_rtx_and_write_queues_empty() is true.

A user who owns a network namespace could:

1. Queue TLS records behind a closed window.
2. Set tcp_notsent_lowat to 0.
3. Let the peer drain.

The ACKs reach tls_write_space()->tls_sw_write_space(), which schedules
the worker. From then on it loops like this:

tx_work_handler()
  tls_sw_tx_records_retry(sk, ctx, -1, MSG_DONTWAIT)
    tls_tx_records()
      tls_push_sg()
        tcp_sendmsg_locked()   /* -EAGAIN, queues empty */
    set_bit(BIT_TX_SCHEDULED, ...)
    mod_delayed_work(system_percpu_wq, ..., 1)

Each affected socket then runs a work item on system_percpu_wq HZ times
per second until close. The CPU time is charged to kworkers rather than
to the user's cgroup.

Before this patch the worker slept in sk_stream_wait_memory() here.
Should this retry be bounded or backed off, so the sleep does not become
an unbounded poll?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-tls-close-nowait-v6-1-d07151fc657c%40certik.com
