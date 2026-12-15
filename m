Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341777;
	b=EQRK3/5G7dEt1OLsdVgvKgzYv70UQSY5EUXDxuWfR94sN7lnsS4C8wyPS5pjzwAUImTr
	 VaA2nxKlJmtZgYqV2ZO6ytkWWg1mOI+bpVLCbgsG0ES/xC7WdjQkWGyCdsnsm8mfyY6k1
	 ORQNqe/DmVvMpsnB/Heh6qUvMwMmhqfEUNg7FMUrBx7L5K8EwIWNYl06OahzMjLiGlc/W
	 fIlrC9sb3Ni+8IzkXChctdhcQhQ1zyMK6FXWF22/Vly+ZA0JHfsOnpSoyH130yvMkb+K3
	 ScKjAK61eXXTNSrJnHvfK4RzHX5IgqYvo/+7leALNGUaw8rY+4nbZKy/63Pg4bqs+uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341777;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+vCMd60cYRgn1qkg3pE1AgKdpCoHLXGhnnKbl12KqtA=;
	b=wndqYhRszENAWiNVQwtnPUfwB3L0Y/c/X2rQs1z241cDkdYNM4i0cJ6P9e8QHGxiQ0uP
	 y90Aw6FMoDrrQRnBUUgd41ykSrvkAYj1/4eo/tprm0TvqlrrDLUQmUPtgXdYvHSfLjCLh
	 Dhu1HBSGF4toX/nffEAyqET9HtLoPrOrRhSU+C3GJ84sMz4YwQOQEix/jJoMYAYcMvEHO
	 JgtVubL1dHhz2OxCbL2PX9qV43lRxZZNZHga28Nu9rw+9jGvHGMH0GvdEzgp/5Dsq5KBJ
	 3cM3R90Tsfey+8pwkYi3FbuywxnmvsWHnTwr3NaOsNfgg2jv9TNMCvYXRuVn6P3bnRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyuYrIWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB80606A31D;
	Tue, 15 Dec 2026 13:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyuYrIWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6686E1F01565;
	Tue, 15 Dec 2026 13:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341777;
	bh=+vCMd60cYRgn1qkg3pE1AgKdpCoHLXGhnnKbl12KqtA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DyuYrIWyEXnR2QBtPwIEkU8d05C6RjNf1b2DBBJLaE8UQaIZL58eurpcNtCfXKsBD
	 2ftjTzmOc9e/ADqbTmuLao+F2Cgl6zGlf5MNwGVotag3Lauv8X4h13+U9s8VKBS9Hm
	 leQ3MUn5Fn4ZNNFt8KI2FoZZftIj/uFWTOwOZRiRgBKL+hL0CS3WEzofHV9+d4op3l
	 +G4REx05kiJnimMNrfNM/gCGkhod5+NNItTDG9vDv/hikQclGD8kODu6BSBHnTHNE+
	 i7FWua0BXvNVsYu1/7RGcH3EO1Zogo60h94aVL9dVdcKTbAyUxPxWz6jMol4qXosCM
	 fNU2N/nDCsRUQ==
Subject: Re: [PATCH ipsec v2] xfrm: iptfs: don't take the sequence number's
 upper half from skb->cb
From: netdev-bot+sashiko@kernel.org
To: da@citrus-it.co.uk
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, chopps@labn.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 ipsec@lists.linux.dev
Date: Tue, 15 Dec 2026 13:36:15 +0000
Message-ID: <179734177597.3136.17346273332485295191@kernel.org>
In-Reply-To: <20261211131747.730553-1-da@citrus-it.co.uk>
References: <20261211131747.730553-1-da@citrus-it.co.uk>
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

- [High] For ESN SAs the fix is incomplete, and it adds a new way to
  wrongly 'jump' the sequence number.

--

xfrm: iptfs: don't take the sequence number's upper half from skb->cb

__esp_seq() used to read the upper half of the 64-bit ESP sequence
number from XFRM_SKB_CB(skb)->seq.input.hi. Those cb bytes overlap
XFRM_MODE_SKB_CB() fields that are written before IP-TFS input runs. The
patch now recomputes the upper half on each call with xfrm_replay_seqhi(),
and every caller now passes the xfrm_state.

> diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
> index b5957d013ebdf..b6d821a0ccc4e 100644
> --- a/net/xfrm/xfrm_iptfs.c
> +++ b/net/xfrm/xfrm_iptfs.c
> @@ -219,11 +219,17 @@ static u32 __trace_ip_proto_seq(struct iphdr *iph)
>  }
>  #endif /*TRACEPOINTS_ENABLED*/
>  
> -static u64 __esp_seq(struct sk_buff *skb)
> +/* The 64-bit ESP sequence number of an input skb. The upper half is not
> + * taken from XFRM_SKB_CB(skb)->seq.input.hi: those cb bytes are shared with
> + * XFRM_MODE_SKB_CB()'s ihl/tos/ttl/protocol, and xfrm_input() has stored the
> + * ESP next header in ->protocol before calling the mode's input. Recompute
> + * it from the replay state instead (0 without ESN).
> + */
> +static u64 __esp_seq(struct xfrm_state *x, struct sk_buff *skb)
>  {
> -	u64 seq = ntohl(XFRM_SKB_CB(skb)->seq.input.low);
> +	__be32 low = XFRM_SKB_CB(skb)->seq.input.low;
>  
> -	return seq | (u64)ntohl(XFRM_SKB_CB(skb)->seq.input.hi) << 32;
> +	return (u64)xfrm_replay_seqhi(x, low) << 32 | ntohl(low);
>  }

[Severity: High]

On ESN SAs, can this return an upper half that is 2^32 too high for skbs
that IP-TFS handles late?

xfrm_replay_seqhi() reads the live replay_esn->seq, ->seq_hi and
->replay_window without x->lock. Its result is only correct while the
packet is still inside the current replay window.

xfrm_input() computes the value once, before the replay state advances.
It checks it under x->lock with xfrm_replay_check() and
xfrm_replay_recheck(), and drops the lock before the mode input runs:

net/xfrm/xfrm_input.c:xfrm_input() {
    ...
	seq_hi = htonl(xfrm_replay_seqhi(x, seq));
    ...
	xfrm_replay_advance(x, seq);
    ...
	spin_unlock(&x->lock);

	XFRM_MODE_SKB_CB(skb)->protocol = nexthdr;

	err = xfrm_inner_mode_input(x, skb);
    ...
}

IP-TFS calls __esp_seq() again, much later, for skbs held in the reorder
window. Take an ESN SA with the default reorder window (nslots = 4) and
an ESN replay window W:

  1. packet w_wantseq is lost
  2. packet P > w_wantseq is saved by __reorder_future_fits()
  3. packets w_wantseq + nslots through P + W - 1 are lost
  4. packet Q arrives with Q - P >= W, and xfrm_input() advances
     replay_esn->seq to Q

Then:

iptfs_input()
  iptfs_input_reorder(Q)
    __reorder_future_shifts()     <- P is put on list
  iptfs_input_ordered(x, P)
    __esp_seq(x, P)
      xfrm_replay_seqhi()

With the top at Q, bottom = Q - W + 1 > P, so this branch in
xfrm_replay_seqhi() is taken:

	if (likely(replay_esn->seq >= replay_esn->replay_window - 1)) {
		/* A. same subspace */
		if (unlikely(seq < bottom))
			seq_hi++;

P's 64-bit sequence then comes out 2^32 too high.

If reorder_win_size >= W, a single lost packet looks like enough. In that
case __reorder_drop() or a shift can release saved packets after more
than W later packets have advanced the replay state.

If P ends with a partial inner packet or a runt, __input_process_payload()
or iptfs_input_save_runt() sets ra_wantseq = seq + 1 from the inflated
value. Every later, correctly numbered packet then takes this early return
in iptfs_reassem_cont(), and its whole payload is dropped:

	if (seq < xtfs->ra_wantseq)
		return data + remaining;

iptfs_drop_timer() only clears ra_newskb, never ra_runtlen or ra_wantseq.
In the runt case, would the SA then drop all traffic until it is
replaced? That is the failure the commit message sets out to fix.

There also seems to be a racy variant. Another CPU (multi-queue RX or
async crypto completion) could advance the SA by >= W between this skb's
spin_unlock(&x->lock) and iptfs_input_reorder(). inseq is then inflated
and goes to __reorder_future_shifts().

There the u32 beyond wraps, and this moves w_wantseq about 2^32 ahead:

	xtfs->w_wantseq += beyond;

After that, every later packet goes to __reorder_past() and is freed.

The unlocked read can also see seq and seq_hi half updated by
xfrm_replay_advance_esn(), which stores replay_esn->seq and then
increments seq_hi.

Before this patch the ESN upper half came from the cb bytes, not from the
live replay state. So this delayed-release path did not produce an
inflated sequence number.

The commit message says:

    With ESN, the low byte of the upper half is replaced
    in the same way.

    Recompute the upper half with xfrm_replay_seqhi(), as xfrm_input()
    does before it stores it (it returns 0 without ESN).

xfrm_input(), though, computes the value before the advance and checks it
under x->lock.

Could the value xfrm_input() computed be kept once per skb instead, in a
place XFRM_MODE_SKB_CB() does not overwrite, rather than recomputing it
from mutable replay state on each use?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211131747.730553-1-da%40citrus-it.co.uk
