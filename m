Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736963;
	b=mpuOywSsvPWGyK8I+kokRW9Pohm+5niWxW4phJUj/ErVzEy9J2042XDkYdmj+V4bhrXC
	 ccAQALSj1o3t1OgdpX1+gpGBdev130caJXvB6htS6ioP7yUp+QqBfLuo4UJVbdO/8OAcx
	 PN6t3ubsLimda9Ffok2zGNjQbZYggnP3fsfh/DZ5LSS0YHxvGE4ENUVjO+NcRl4rSkzbY
	 6YVUhUCQDkXQKFwgt/+sqsGpQs+U8EYecGKlwQ5nQbbwWQLlppVo4YBzJwzO6EI5ldskG
	 IDUTvt/lTEIjwXQo5ekTNVGM4B5qXopgxUZZohhBZ7b0XNvB2D7ozU/Zcqa45NgSwDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736963;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GIOP64QGfAdZBaSpPqvAeoG4UW6STsiixNuJ4Pk+K2w=;
	b=jwuh+pjY7fb8n44OQvFFjDMKSKOQomW0QeOSUpuWY5JViy2+zuQ1OS2BG+Xa+i+OLpKE
	 6Yne+E1nfK7Y/TgM/6+DOMmYkUgsl24Q9czPoORY+mFh1FwKsZxB/UrZ+laQ/oOzexsNp
	 cYCHzb7iioxmXVD8AzBIOMaiKtHwt9JJN+QxLOEy8aIqHKGljY2G4lKvYbDWoAlpSAsz7
	 ij9S9MbkksZpmwpKH6q2AAcHVhiYNiaLCSqu2dPkAXrBtsjtxjYyohV4HAIPbhuwWKvNp
	 mH8dmPbRRPH3a5FrDtP/17zV3VG8U96UBcZ0h54JlqC/PWin+0POYaNjEnnG952l+Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFzQUQtF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC29F606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFzQUQtF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB901F000C4;
	Thu, 31 Dec 2026 17:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736963;
	bh=GIOP64QGfAdZBaSpPqvAeoG4UW6STsiixNuJ4Pk+K2w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MFzQUQtFhrECt2sz9CCkSu4VLovzNxfn4szCTYrCvZ48DKIhJ7eKsDtKyHedC4gEv
	 ZtcwcVrnr9+Gng6rFH6NTAAUjcqL+FBIw5kZH1TcvPhHArs3zZibhmuXLIxQ528mEP
	 O8leDRYMBmEKDC3kv9veq1sRpj6+kIQXeazdHQL1ikUPPdgRm71ddxafX2NoyYEbVZ
	 nbgnEsxXejbd9cyG4YoDmtm7C75fRWPv9bOIF8f/YIB1MZGy9UgKVcd6kYvL/19koT
	 s9dfwggNjvXdUaE7ytoJFhEIky34NLxKhf6Eab/8c11y2/UvSj4Y+CmMmhPR5Q3VKv
	 N494ABsA2tujA==
Subject: Re: [PATCH v2] tcp: roccet: fix pre-init path and initial pacing
From: netdev-bot+sashiko@kernel.org
To: haoruiqiang@kaihong.com
Cc: edumazet@kernel.org, ncardwell@google.com, netdev@vger.kernel.org,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, t.fuechsel@gmx.de,
 lukas.prause@ikt.uni-hannover.de
Date: Thu, 31 Dec 2026 17:09:22 +0000
Message-ID: <179873696252.2435140.13952241154880143107@kernel.org>
In-Reply-To: <20261229020747.2605965-1-haoruiqiang@kaihong.com>
References: <20261229020747.2605965-1-haoruiqiang@kaihong.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The new early return in tcp_cong_control()
  (net/ipv4/tcp_input.c:3917) applies to every ->cong_control user, but…
- [Medium] The commit message says that after this change "the first data
  flight is paced", but this does not hold with the default initial…
- [Low] The commit message lists ->cwnd_event_tx_start among the ROCCET
  callbacks that "can also run before ->init()" and says its slow-start-…
- [Low] The new comment in tcp_cong_control()
  (net/ipv4/tcp_input.c:3912-3916) says "The private area is zeroed…
- [Low] Documentation/networking/net_cachelines/inet_connection_sock.rst
  is now out of date for icsk_ca_initialized.
- [Low] On a passive TCP Fast Open connection, ROCCET can keep the pacing
  rate computed from the nominal 1 ms RTT after the handshake has…

--

tcp: roccet: fix pre-init path and initial pacing

This commit makes tcp_cong_control() return early when the congestion control
->init() callback has not run yet, so that ->cong_control() no longer sees a
zeroed private area while the SYN-ACK is processed. It also sets an initial
sk_pacing_rate in roccet_init(), with a 1 ms RTT fallback when no RTT sample
is available.

Link: https://lore.kernel.org/all/20261215054147.3563120-1-haoruiqiang@kaihong.com/

> Other ROCCET callbacks can also run before ->init():

[ ... ]

> - ->cwnd_event_tx_start has a slow-start-after-idle branch that can
>   rewrite snd_ssthresh, snd_cwnd and ca->state without checking
>   epoch_start.

[Severity: Low]
This isn't a runtime bug, but can this branch actually be reached before
->init()?

In net/ipv4/tcp_roccet.c:roccet_cwnd_event_tx_start() it is guarded by:

	if (!tp->packets_out &&
	    READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_slow_start_after_idle) &&
	    delta >= inet_csk(sk)->icsk_rto) {

tcp_connect_queue_skb() adds the SYN, and any Fast Open SYN-data, to
packets_out before the skb is transmitted.

CA_EVENT_TX_START is only raised from tcp_event_data_sent(), when
tcp_packets_in_flight(tp) == 0, so it doesn't seem to fire on the normal or
Fast Open connect paths.

Even if the branch did run, tcp_init_metrics() resets snd_ssthresh,
tcp_init_transfer() sets snd_cwnd, and roccet_init() calls roccet_reset().

Could this item be dropped, or could the message say why it is safe to leave
this callback unguarded?

> Before: dmesg logs "TCP ROCCET: Recorded curr_min_rtt is 0" once.
> After: the message is gone and the first data flight is paced.

[Severity: Medium]
Is the first data flight really paced with the default initial window?

roccet_init() now sets sk_pacing_rate, but
net/ipv4/tcp_output.c:tcp_update_skb_after_send() only advances the pacing
timestamp once ten data segments have been sent:

	/* Original sch_fq does not pace first 10 MSS
	...
	if (rate != ~0UL && rate && tp->data_segs_out >= 10) {

tcp_init_cwnd() returns TCP_INIT_CWND, which is 10, unless the route
configures an initial window. The whole default initial window can then be
sent with no pacing delay between its segments.

Would it be more accurate to say that the pacing rate is initialized before
the first flight, which affects TSO sizing and segments after the tenth?

> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> index ac236ec958a8a..60e6af3a43f73 100644
> --- a/net/ipv4/tcp_input.c
> +++ b/net/ipv4/tcp_input.c
> @@ -3909,6 +3909,13 @@ static void tcp_cong_control(struct sock *sk, u32 ack, u32 acked_sacked,
>  	const struct inet_connection_sock *icsk = inet_csk(sk);
>  
>  	if (icsk->icsk_ca_ops->cong_control) {
> +		/*
> +		 * The private area is zeroed until ->init() runs.  ACKs can
> +		 * reach this path before that, for example the SYN-ACK before
> +		 * tcp_finish_connect().
> +		 */

[Severity: Low]
This isn't a runtime bug, but is the private area really still zeroed when
tcp_cong_control() handles the SYN-ACK?

Earlier in the same tcp_ack() call, tcp_clean_rtx_queue() invokes
->pkts_acked with no icsk_ca_initialized check:

tcp_ack()
  tcp_clean_rtx_queue()
    icsk->icsk_ca_ops->pkts_acked()
      roccet_acked()
        ca->last_rtt = ca->curr_rtt;
        ca->curr_rtt = sample->rtt_us;
        ...
        ca->delay_min = delay;
  tcp_cong_control()

roccet_state() can also fill the area through roccet_reset() when new_state
is TCP_CA_Loss. The commit message itself notes that ->pkts_acked records RTT
samples before ->init().

Could the comment say that ->init() has not initialized the private area yet,
rather than that the area is zeroed?

> +		if (!icsk->icsk_ca_initialized)

[Severity: Low]
This isn't a bug, but should
Documentation/networking/net_cachelines/inet_connection_sock.rst be updated
for this new read of icsk_ca_initialized in tcp_cong_control()?

The field is now tested on the ACK receive path for every congestion control
that provides ->cong_control. Its row has an empty fastpath_rx_access column
and does not list tcp_cong_control among the users.

> +			return;

[Severity: Medium]
Can this early return in tcp_cong_control() leave sk_pacing_rate at its ~0UL
default for ->cong_control users other than ROCCET?

On active open, tcp_rcv_synsent_state_process() calls tcp_ack() before
tcp_finish_connect(). Before this patch, ->cong_control() ran at that point
and could write a finite rate. Now nothing sets the rate on the SYN-ACK, and
only roccet_init() gained a replacement.

BBR seeds the rate in bbr_init(), but two in-tree BPF examples appear to
depend on the SYN-ACK update.

In tools/testing/selftests/bpf/progs/tcp_ca_write_sk_pacing.c,
write_sk_pacing_init() enables pacing without setting a rate:

	sk->sk_pacing_status = SK_PACING_NEEDED;

and the only writer of the rate is write_sk_pacing_cong_control():

	sk->sk_pacing_rate = min(rate, sk->sk_max_pacing_rate);

In tools/testing/selftests/bpf/progs/bpf_cc_cubic.c, bpf_cubic_init() only
calls cubictcp_init(), and the rate is updated by tcp_update_pacing_rate() at
the end of bpf_cubic_cong_control().

For these, the rate would stay at ~0UL until the first data ACK. In the
meantime tcp_update_skb_after_send() never advances the pacing timestamp, and
TSO autosizing uses its upper cap.

The commit message says the early return "must not leave sk_pacing_rate
uninitialized", but it only covers ROCCET.

Could core code seed the rate for everyone, for example by calling
tcp_update_pacing_rate(sk) before returning here? If not, should the
->cong_control description in include/net/tcp.h document that ->init() must
set the rate, and should the BPF examples be updated?

>  		icsk->icsk_ca_ops->cong_control(sk, ack, flag, rs);
>  		return;
>  	}
> diff --git a/net/ipv4/tcp_roccet.c b/net/ipv4/tcp_roccet.c
> index 0be2d2d790e8e..20866baa13a44 100644
> --- a/net/ipv4/tcp_roccet.c
> +++ b/net/ipv4/tcp_roccet.c

[ ... ]

> @@ -294,6 +296,11 @@ static void roccet_init(struct sock *sk)
>  	if (initial_ssthresh)
>  		WRITE_ONCE(tcp_sk(sk)->snd_ssthresh, initial_ssthresh);
>  
> +	/* The control path does not run before ->init() has finished, so the
> +	 * pacing rate for the first flight has to be set here.
> +	 */
> +	roccet_update_pacing_rate(sk);

[Severity: Low]
On a passive Fast Open connection, can the rate computed here from the 1 ms
fallback still be in use after the handshake has produced a real RTT sample?

tcp_fastopen_create_child() runs ->init() while processing the SYN, when
tp->srtt_us is still 0:

tcp_fastopen_create_child()
  tcp_init_transfer()
    roccet_init()
      roccet_update_pacing_rate()

If the server sends no data before the final handshake ACK, tcp_ack() takes
this path and does not reach ->cong_control():

	if (!prior_packets)
		goto no_queue;

In the TCP_SYN_RECV case, tcp_rcv_state_process() then measures the RTT with
tcp_synack_rtt_meas(). It does not re-run ->init() for a Fast Open child, and
it skips the generic update:

	if (!inet_csk(sk)->icsk_ca_ops->cong_control)
		tcp_update_pacing_rate(sk);

The first server data flight would then use the 1 ms based rate until the
first data ACK. With a measured RTT of 40 ms, that is about 40 times the rate
the measurement would give.

The rate in this case was ~0UL before the patch, so this is still an
improvement. Would it make sense to refresh the rate once the RTT sample is
available?

> +
>  	cmpxchg(&sk->sk_pacing_status, SK_PACING_NONE, SK_PACING_NEEDED);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229020747.2605965-1-haoruiqiang%40kaihong.com
