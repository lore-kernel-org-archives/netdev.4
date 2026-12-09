Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813884;
	b=fbWIcID0VBJJX7+0/jzBWVLwYE7yG43X2Lgyn1kl2lMta/zQbvV7EoqLQaEGz/gyivsi
	 PkmRCUDEti6EYSOpnaf7dglQikf4IF81/rVQEekwZ/uzSovIj68eeBa4naSIxTqZ6Ksoh
	 R5jYhEoM3tvojLNTLXHBf5FGT7zP79JBHABKe7bSnWw0vEucIlhtYB/bbyIMdt0DmbbGp
	 aXXEfC+k3hojsu7mr27ZHI1uZMBjEG04L4TsIIsz74v/jLhJezIJCS4rzgJP1RPX5UMdj
	 kZdvg8sCYh2MGnR8TKCIuOMNtlVM1czMRnGWlAJH7MvxcPdwUGYyrnlid7nIileGwGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813884;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=a40xyEa/VCBmDHyX1mufmVkaCcvHrn1x1nei2u8UNAM=;
	b=Ya8mycKMDTTZx8oK9Ez8o6b1BMh2jETA+5OJod0P6R6Z8n6rZKWldCA3ljQipXAXb600
	 /XwK/IXFr/EHPdH9suYSlDvj0gLrvGY2+Z8WwW7FYJGe6b8at2jAjHUgfiN22ZTtkTVTg
	 WNRLNXkouJcuf6e42bUtdnFOniCO/fr+LEAGxvxVYmYjTJuGilDYWlVoN9Ss5igcgbmsS
	 1Ibwm0JHn4JLa+ZWJMLWByCsQ7ATOm/5iFinm+KMpTr7ZfaO2XsI+L+gvPtZHHEEJbzMH
	 aZHyi1LAnNEqlIPVdisj2uGx36uZwSelofRrAdvloW1YecV5T2X44uGbcU3s411Vy5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNGoITYU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0A7606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNGoITYU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 363A81F0092B;
	Wed,  9 Dec 2026 10:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813883;
	bh=a40xyEa/VCBmDHyX1mufmVkaCcvHrn1x1nei2u8UNAM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eNGoITYUfdVYz/YoDVKhnyVC7XQV2aytq4Z2L9Z5RGcvb3vaRdjSCno0NG9s7leqK
	 XH6BFj5RdArfoA1rh7DE5fjPoawQzzxPjma+cURRoV2qDJm5f/bng3cZIy7a4uQZsE
	 9a1J14YTrQYM6UQUhnz5R+y0/aObZjOhXkr2CSf62KawJ+oNmsuZejGaNvuWzJusQL
	 mujqQ2XViYfjOgsVjfBjFaOGIpJIMmH6qpG6arAWpxDZAuIvF4I3+QXRIYjwLv9vWU
	 G7DZgEx6huYMAL5zUaScwoQDWWlWeJWMGkH4D6/Nm8ZY34JheUMXmuYelOnJEiXQFp
	 qomwkShPaRj5Q==
Subject: Re: [PATCH net-next] tcp: make tcp_timewait_state_process() drop
 monitor friendly
From: netdev-bot+sashiko@kernel.org
To: jiayuan.chen@linux.dev
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Date: Wed, 09 Dec 2026 10:58:02 +0000
Message-ID: <179681388265.3148.8748584531483119769@kernel.org>
In-Reply-To: <20261208105508.315881-1-jiayuan.chen@linux.dev>
References: <20261208105508.315881-1-jiayuan.chen@linux.dev>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix is incomplete for RSTs that kill a timewait socket.

--

tcp: make tcp_timewait_state_process() drop monitor friendly

This patch sets *drop_reason to SKB_CONSUMED in
tcp_timewait_state_process() in two cases: when a FIN moves a FIN_WAIT2
timewait socket into TIME_WAIT, and when an RST kills a FIN_WAIT2 timewait
socket. As a result, sk_skb_reason_drop() calls trace_consume_skb() for
these packets instead of reporting them as NOT_SPECIFIED drops.

> diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
> index 934012cdac276..9def69562231d 100644
> --- a/net/ipv4/tcp_minisocks.c
> +++ b/net/ipv4/tcp_minisocks.c
> @@ -143,8 +143,10 @@ tcp_timewait_state_process(struct inet_timewait_sock *tw, struct sk_buff *skb,
>  			return tcp_timewait_check_oow_rate_limit(
>  				tw, skb, LINUX_MIB_TCPACKSKIPPEDFINWAIT2);
>  
> -		if (th->rst)
> +		if (th->rst) {
> +			*drop_reason = SKB_CONSUMED;
>  			goto kill;
> +		}

[Severity: Medium]
Does this cover every RST that kills a timewait socket? The assignment is
made only on the FIN_WAIT2 jump to kill:. The kill: label itself is inside
the real TIME_WAIT branch of tcp_timewait_state_process():

	if (!paws_reject &&
	    (TCP_SKB_CB(skb)->seq == rcv_nxt &&
	     (TCP_SKB_CB(skb)->seq == TCP_SKB_CB(skb)->end_seq || th->rst))) {
		...
		if (th->rst) {
			...
			if (!READ_ONCE(twsk_net(tw)->ipv4.sysctl_tcp_rfc1337)) {
kill:
				inet_twsk_deschedule_put(tw);
				return TCP_TW_SUCCESS;
			}

Consider an in-window RST that reaches a socket already in the TIME_WAIT
substate, with no PAWS reject, no PSP drop and the default
sysctl_tcp_rfc1337 == 0. Control falls straight into kill: and
*drop_reason is never set.

tcp_v4_rcv() then gets to discard_it and does:

	SKB_DR_OR(drop_reason, NOT_SPECIFIED);
	sk_skb_reason_drop(sk, skb, drop_reason);

so this RST is still reported through kfree_skb with reason
NOT_SPECIFIED. tcp_v6_rcv() does the same.

The header comment of the function treats this as a normal close:

 * * When TIME-WAIT socket receives RST, it means that another end
 *   finally closed and we are allowed to kill TIME-WAIT too.

Could the assignment go right after the kill: label instead, so that one
line covers both the FIN_WAIT2 and the TIME_WAIT RST paths?

>  
>  		if (th->syn && !before(TCP_SKB_CB(skb)->seq, rcv_nxt))
>  			return TCP_TW_RST;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208105508.315881-1-jiayuan.chen%40linux.dev
