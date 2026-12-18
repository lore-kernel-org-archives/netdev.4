Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559068;
	b=dcUb++/d83q24Uqt3ghOnc6PBYNObPQT4Rodw60t/JvPYW2DC7QWqLEyfAhbNkumtscd
	 6Z04eHLTLBqRLhGrICXbq/V0nI4iTl5CBh9/n0sH6CGk+djUZ2/V6tp5d7JwdlIL8PBdn
	 4kmdsVAlgmbsqVvZf/9G7R+ifpBEnYCLWjSccwfjUqV6Op+nD40FhUnidm11r+Nd/V72W
	 DFWCP9HhO8sX+Wvmofe/wEKQBfl+PfKXwc5/rSWBYgCi2u+voJRLHG1B4ZvmXWDhDhKfU
	 5PqEQEd5ol6Y8xVtyVQJb28limtLyrPlRnK1p2W+sLm7bN8shCiaB9ZGKnG3iIMDM5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559068;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iFJ2mofVVrmB7octurvacAUjJYmK2xrbE/5rcaSlFwg=;
	b=avAzxExS4f7k2fnBzOB2ihCUkVd52tEMnsdCr2mEgzwiiFXn/hbVMhVw2zqwBdGdpYB6
	 LosmIXgb9IzQ1h6ihAjucOZFT1RX4+3O2BVdu/42rjdmrGGQDJo7bG3TBfMfFpsIPhWSR
	 kO4vEeoVhIGj2CB2u2DvvK96CKo1lZ03nyTHBsAqmwsSBDrlOwBF8+RRw2cW99USlv0cr
	 8YDY195Uju6X8+e7o2huPmbDPvuuNaYxxfOnjDEYvjmGbNxXLcGnfyHMD3YetSj+Gr2Me
	 di3lZNxmWixzu2przrLgVyPoRoot3EQdXl6VkYLA4S1i+7pW1bo20bD43LiNdTjuL2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXJQyX97;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2317F606A681
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXJQyX97
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650BA1F000D9;
	Fri, 18 Dec 2026 01:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797559067;
	bh=iFJ2mofVVrmB7octurvacAUjJYmK2xrbE/5rcaSlFwg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mXJQyX97zIktbeEzEQHnWuaNJlrMDwPzP8QHscg3q+lL/6FucodEfIRtgiEPg0PEU
	 4lc8lC2Wf8BeSZ2Aw6ff11IYIBqhJjZc1e8F8R3rG3I2JyRa+S2ddxi6SL77+k0xPA
	 zOhVY0YJl/1uJiMXrFgutjhyjuTLtifHitbykvKPF8s2dTDqJb8z97kmVdk+OCgGyj
	 8DxAi2xq+7pk+rk7+PdSQZ/febK0MPiLFNXTNzo5se1e58+WYlZtXdNVvl04zrAgyz
	 dgn1KS8P/cYj82mCnsie5VpEFa9U42VzMAF5RmbBCjkYPhwID6ofFi98HkCx4G9Y/b
	 q2mPLhDwj5R8g==
Subject:
 Re: [PATCH net] tcp: do not WARN on MSG_PEEK with a huge SO_PEEK_OFF value
From: netdev-bot+sashiko@kernel.org
To: edumazet@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, kuniyu@google.com, ncardwell@google.com, horms@kernel.org,
 netdev@vger.kernel.org, manas@hacktron.ai
Date: Fri, 18 Dec 2026 01:57:46 +0000
Message-ID: <179755906699.3147.887600713031160111@kernel.org>
In-Reply-To: <20261216135517.262000-1-edumazet@kernel.org>
References: <20261216135517.262000-1-edumazet@kernel.org>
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

- [High] In tcp_recvmsg_locked() (net/ipv4/tcp.c), a blocking MSG_PEEK
  recv() with a huge SO_PEEK_OFF can spin forever in the kernel without…

--

tcp: do not WARN on MSG_PEEK with a huge SO_PEEK_OFF value

This commit stops tcp_recvmsg_locked() from triggering the "TCP recvmsg
seq # bug" WARN when MSG_PEEK is used with a huge sk_peek_off. In that
case peek_seq ends up 2^31 or more ahead of the head skb's seq. The WARN
now only fires for !MSG_PEEK, and the code still breaks out of the queue
walk.

> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 80de376a9d2ef..d1a564884c728 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -2738,13 +2738,16 @@ static int tcp_recvmsg_locked(struct sock *sk, struct msghdr *msg, size_t len,
>  		skb_queue_walk(&sk->sk_receive_queue, skb) {
>  			last = skb;
>  			/* Now that we have two receive queues this
> -			 * shouldn't happen.
> +			 * shouldn't happen, unless MSG_PEEK is used
> +			 * with a huge sk_peek_off.
>  			 */
> -			if (WARN(before(*seq, TCP_SKB_CB(skb)->seq),
> -				 "TCP recvmsg seq # bug: copied %X, seq %X, rcvnxt %X, fl %X\n",
> -				 *seq, TCP_SKB_CB(skb)->seq, tp->rcv_nxt,
> -				 flags))
> +			if (before(*seq, TCP_SKB_CB(skb)->seq)) {
> +				WARN(!(flags & MSG_PEEK),
> +				     "TCP recvmsg seq # bug: copied %X, seq %X, rcvnxt %X, fl %X\n",
> +				     *seq, TCP_SKB_CB(skb)->seq, tp->rcv_nxt,
> +				     flags);
>  				break;
> +			}

[Severity: High]
Can a blocking MSG_PEEK recv() with a huge SO_PEEK_OFF spin in the kernel
here without ever sleeping?

The commit message says the peek "behaves like any other peek past the
available data" and that "There is no other consequence". That holds for
the MSG_DONTWAIT reproducer. It is less clear for a blocking socket.

With a partly read head skb and sk_peek_off at INT_MAX, this branch is
taken on the first skb of the walk. The loop breaks with last pointing at
the head skb.

A normal peek past the data takes a different exit. It falls through to
the "seq # bug 2" WARN and keeps walking, so last ends up as the queue
tail.

With copied == 0, timeo > 0, no error, no shutdown and no pending signal,
the code then reaches:

tcp_recvmsg_locked() {
    ...
			tcp_cleanup_rbuf(sk, copied);
			err = sk_wait_data(sk, &timeo, last);
    ...
}

and sk_wait_data() waits on:

	rc = sk_wait_event(sk, timeo, skb_peek_tail(&sk->sk_receive_queue) != skb, &wait);

If the receive queue holds two or more skbs, tail != head is already
true. sk_wait_event() evaluates the condition before calling
wait_woken(). The task does not sleep, timeo is not reduced, and the
call returns 1.

The MSG_PEEK race check that follows is false, because nothing changed:

		if ((flags & MSG_PEEK) &&
		    (peek_seq - peek_offset - copied - urg_hole != tp->copied_seq)) {

So the code hits continue and repeats the same pass with the same state.

The loop seems to end only on a signal, a socket error, a shutdown, or
another reader consuming the head skb. SO_RCVTIMEO never expires because
timeo is not reduced.

On preempt=none kernels, nothing in this loop appears to call
cond_resched(). Could this lead to soft lockup or RCU stall reports? An
unprivileged local user could reach it like this:

    queue at least two skbs on a loopback TCP pair
    recv(s, buf, 1, 0);
    setsockopt(s, SOL_SOCKET, SO_PEEK_OFF, &off /* INT_MAX */, ...);
    recv(s, buf, 1, MSG_PEEK);   /* blocking */

The spin already existed before this patch, but it printed a WARN on
every pass. With the WARN removed for MSG_PEEK, the spin becomes silent.

Would it be better to keep walking the queue in the MSG_PEEK case, so
that last ends at the tail as on the normal past-data path? Another
option is to clamp the peek offset, instead of breaking at the head skb.

>  
>  			offset = *seq - TCP_SKB_CB(skb)->seq;
>  			if (unlikely(TCP_SKB_CB(skb)->tcp_flags & TCPHDR_SYN)) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216135517.262000-1-edumazet%40kernel.org
