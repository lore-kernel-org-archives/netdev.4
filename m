Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540254;
	b=CrhUR3+7VZs//dacjCIShsCAi+5c1giCc027Ij/zxX+nuPrVS60Fl8cDCXhpOozeZnuA
	 o0SnDO4gi96LfM7xYq8SuOPrOf0gnBBx+4h/3xcnQtqvxPioSROXsSZTpwOXRpJ8rDTQk
	 ywIs1XbX6Y19p9yfWInEErqiQs6+n8HaABWGnjiNPN3X+1lZrHZ7wKYSQAFFwnMPRZUxU
	 d5P9HQpEh+AcvqaBT/q+JrPzwEo3HGfqvHj6Cgs0Tqy1kG8+nbiYOlm8JY6zwH52pE+aF
	 n2fQdEq73e09fZdm0/XwardByTsEkjQgF97UxtpYCJe8CbSbh6rTmJPDEL63dEbCphg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540254;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=D3gSinwWUHjjYs3SNgdjkIKS/gp01ziMzysYfW92yb4=;
	b=2O43+tTLC1u/90ZcG7RWne24t++ZoeGeiLdNCKwaZPqX79RIbEkK2cNX6eAWQ3Qifi1n
	 WAW+bVfqUy/q/8u/MlQ2ZS+BzIrfHxjCwOL9JjFL1/XeO8yEywgUu8B6KtZt6Ny0agsh1
	 PpFZ4ApG2UYelASvwmeqkqAS4SBEI/MAFbKaPk1N4QeyAO437A//uyp2zF8Pcf3/FxSt1
	 LjPSfVv+KxY8gz9sCIIZ5/pHJHp9TFHWfKFCk2u4nNV4oLMkMY3vYSigj0jDxEzPT17Yq
	 TyWQrdPKasH3JLyziEASqg/UfHiuB3Te+WiYygVrss2xmF5zgHVvXnwkiu+yDb2+X6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xfexvc+l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CE9606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xfexvc+l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5D61F000D9;
	Thu, 17 Dec 2026 20:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540254;
	bh=D3gSinwWUHjjYs3SNgdjkIKS/gp01ziMzysYfW92yb4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Xfexvc+lUc5pz43OyNzzWXq+hpYXfGHBJBoktIMgc3L4xzdetZCTDIcp3azBdJuyi
	 KliigAIHBHIMGjn/FOZXpQWSA4CrPvhhz40u1BE57cBmkZpuuNw33YRjtxikn7zoP+
	 D8ngGE0N19BUE1JMRCuhF7dxUcyB/Luitys952M3qfz5YbIfsxkvSmQd+fAvngZAYN
	 U5mFpfkYc1/rDwyI2Qj0vVgTU0Nh1RzFdiLSSbRiYkuElNGbfHy0rFbLqpMq4UUQvy
	 Ss/DBGfkuNhQoO1kjhKUo7/+kAp5paJkKyhMbaSuBSn/o2gqC1FxoPzPGvPGNjlh0u
	 FrjrOHi3Adr0w==
Subject: Re: [PATCH] tcp: roccet: skip the control path until ->init() has run
From: netdev-bot+sashiko@kernel.org
To: haoruiqiang@kaihong.com
Cc: edumazet@kernel.org, ncardwell@google.com, netdev@vger.kernel.org,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, t.fuechsel@gmx.de,
 lukas.prause@ikt.uni-hannover.de
Date: Thu, 17 Dec 2026 20:44:13 +0000
Message-ID: <179754025334.3147.16691613796183207808@kernel.org>
In-Reply-To: <20261215054147.3563120-1-haoruiqiang@kaihong.com>
References: <20261215054147.3563120-1-haoruiqiang@kaihong.com>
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

- [Medium] In net/ipv4/tcp_roccet.c, roccet_control() now returns early
  when icsk_ca_initialized is 0.
- [Low] The commit message says the only other callback reached before
  ->init() is ->pkts_acked.

--

tcp: roccet: skip the control path until ->init() has run

This patch makes roccet_control() return early when icsk_ca_initialized
is not set. On an active open, the SYN-ACK goes through tcp_ack() before
tcp_finish_connect() has run ->init(), so this stops the control path
from running on a zeroed private area. It also stops the false
"Recorded curr_min_rtt is 0" message.

> The other callback reached before ->init(), ->pkts_acked, only
> records samples that roccet_reset() later overwrites, so it needs no
> guard.

[Severity: Low]
Is this accurate? Other roccet callbacks also seem to run on the zeroed
private area before ->init():

  - ->set_state(TCP_CA_Open) runs from tcp_ca_openreq_child() for every
    passive child, after icsk_ca_initialized is cleared. It also runs
    from tcp_disconnect() after the memset of icsk_ca_priv.

  - ->ssthresh and ->set_state(TCP_CA_Loss) run from
    tcp_retransmit_timer()->tcp_enter_loss() while the socket is still
    in SYN_SENT.

  - ->cwnd_event_tx_start runs from
    tcp_event_data_sent()->tcp_ca_event(CA_EVENT_TX_START), for example
    for a Fast Open SYN carrying data.

On a zeroed struct these all look harmless:

  - roccet_state() calls roccet_reset() for TCP_CA_Loss.
  - roccet_recalc_ssthresh() returns cwnd in LAUNCH.
  - The Open transition does nothing.
  - roccet_cwnd_event_tx_start() only adjusts epoch_start when it is
    non-zero.

So no code change seems needed. Could the commit message list these
callbacks too, so that the reason for guarding only ->cong_control is
complete?

> diff --git a/net/ipv4/tcp_roccet.c b/net/ipv4/tcp_roccet.c
> index 23230e315bbc9..9512c18749b33 100644
> --- a/net/ipv4/tcp_roccet.c
> +++ b/net/ipv4/tcp_roccet.c
> @@ -1307,11 +1307,19 @@ static void roccet_drain_update(struct sock *sk, u32 now)
>  static void roccet_control(struct sock *sk, u32 ack, int flag,
>  			   const struct rate_sample *rs)
>  {
> +	struct inet_connection_sock *icsk = inet_csk(sk);
>  	struct roccettcp *ca = inet_csk_ca(sk);
>  
>  	u32 now = jiffies_to_usecs(tcp_jiffies32);
>  	enum roccet_state prev_state = ca->state;
>  
> +	/* ACKs can arrive before ->init() has run (the SYN-ACK is processed
> +	 * as an ACK before tcp_finish_connect()), so stay out of the state
> +	 * machine until roccet_reset() has set the RTT state up.
> +	 */
> +	if (!icsk->icsk_ca_initialized)
> +		return;

[Severity: Medium]
Does this early return also skip roccet_update_pacing_rate() at the end
of roccet_control() for the SYN-ACK?

roccet_update_pacing_rate() is the only place ROCCET writes
sk->sk_pacing_rate. tcp_cong_control() returns right after calling
->cong_control(), so the generic tcp_update_pacing_rate() never runs for
this CC:

net/ipv4/tcp_input.c:tcp_cong_control() {
    ...
	if (icsk->icsk_ca_ops->cong_control) {
		icsk->icsk_ca_ops->cong_control(sk, ack, flag, rs);
		return;
	}
    ...
}

Before this patch, the SYN-ACK went through this path:

tcp_rcv_synsent_state_process()->tcp_ack()->tcp_cong_control()
  ->roccet_control()->roccet_update_pacing_rate()

That set sk_pacing_rate to roughly 2 * cwnd * mss / srtt, using the srtt
just measured from the SYN. The calculation reads tp fields and checks
ca->state == RTT_PROBE. A zeroed state is LAUNCH, so the calculation did
not depend on the uninitialised private area.

After the patch, roccet_init() only enables pacing and never sets a
rate, unlike bbr_init(), which calls bbr_init_pacing_rate_from_rtt():

net/ipv4/tcp_roccet.c:roccet_init() {
    ...
	cmpxchg(&sk->sk_pacing_status, SK_PACING_NONE, SK_PACING_NEEDED);
}

Wouldn't sk_pacing_rate then stay at the ~0UL default from
sock_init_data() for the whole first flight? It would only be updated by
the first ACK after the connection is established.

With rate == ~0UL, tcp_update_skb_after_send() skips internal pacing:

	if (rate != ~0UL && rate && tp->data_segs_out >= 10) {

sch_fq does not pace in that case either. With a route initcwnd above
10, segments after the 10th would go out as an unpaced burst.
tcp_tso_autosize() would also allow full sk_gso_max_size TSO bursts,
where long-RTT flows used to get small chunks.

This also seems to contradict the commit message:

    roccet_reset() initialises the RTT state from scratch afterwards, so
    nothing is lost by ignoring that ACK.

Could roccet_update_pacing_rate() be called before the
icsk_ca_initialized check, since it is safe on the zeroed struct? Or
could roccet_init() set an initial pacing rate the way bbr_init() does?

> +
>  	/* Update ack rate. Even on no new acks/sacks. */
>  	update_ack_rate(ca, rs->acked_sacked, now);
>  	/* Only update RTT metrics if we have new acks/sacks in order to keep

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215054147.3563120-1-haoruiqiang%40kaihong.com
