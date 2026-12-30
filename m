Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589165;
	b=COVSksuptbYIHfXpCZo7k5LFno/pXzbri8sn1zF+bkakkC+px8JIAfQ1Ksz/vhj4Gw/y
	 o44VzE6/kJVX4kuFGfLpV1xcNoQA74BI6PLXOGx6Vsr3oUcwk76as/EYld8t2wId++CyC
	 n8JwSBoyqTR8KvZ5YTHo0tIsAIMfKWhvU41xtv5v33xXKdDN8+5TCo3solnuvTWFsGVGG
	 rtav4RrWT4TY3WMKQfVnXT4JWVsl1pOcnQjLs2pD24r9CK8Q1xW9F0+xO7L0GmURnirYb
	 RM55m+lTexrhZeiLtFYHjiP6RKpXfk7UWqI34XNLYaIPSz3sUKDFDPQmpkqVTFUBVcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589165;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LjMs8i8xcSVmWBO71fhnrwoJDXP1HpMVbcCDsdJTEi8=;
	b=xyvcwKDSgv5umYQjcAWXI/zB+/ORYIV02g6fpf9jXYrpGhxoSnFrEA6yCzMTKYNkvC2N
	 FLWuMUksDbwFnC1uEJl25HvFEmalrM4WJaiQAqK615zSOzhuoAckAa9H3uusB5fjj4gUy
	 vahUtrmmZz+725rorTc1/WPnacefyc1rqRbMD0rpvtkeyrAgLSTFFSqEVHSmGEcewyLzV
	 /QtArSbDW/N2WgYLk3C6x+U1V6MnILUXyPmz8k5lWtiIn7R1tJRoVN9/UVLzFtM1g9MSF
	 I1lzZNTd+xhYP2yAN8iPbt7Vr1VcP3DLJnHBYYfwt3F3zRmeEm69Lj4/X8qBxolgHOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZB37Kwc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB600606A68A
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZB37Kwc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBFB01F000DA;
	Wed, 30 Dec 2026 00:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589165;
	bh=LjMs8i8xcSVmWBO71fhnrwoJDXP1HpMVbcCDsdJTEi8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YZB37Kwchg6TNRGnCFJUwat93Uv2Q59syCv5/yj0tNKHhLzLWIKpPLSAR3iCiv95Y
	 seoMhkPrWyx2hxRah5pW7O0HmG/wC0sQAC8AWaISXbchpVaglJypKG6PuN+odgO2N8
	 6/WsgjYb2xqY23ost+n/ZR4hDaUg4jWBxPaEtRHISWldlsNoDeHYzyxR+tVKVXxWUz
	 f9wZ4cKj42Z8UUe6BOzHccg/HvFGuMVGSZDr4bsTA2+AfV25GLMSg4rmCHstIRHXiy
	 xUMVICHvu7/T6JW8p0rz/AJzeI1QJ2bYbpcSW9Q+oyalSc/KTinNoMtjP0BJnuHYro
	 n+iCzUxSG+AYQ==
Subject:
 Re: [PATCH net 2/2] tcp: fastopen: do not queue SYN data that has a frag_list
From: netdev-bot+sashiko@kernel.org
To: juanagusnicco@gmail.com
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, hkchu@google.com
Date: Wed, 30 Dec 2026 00:06:04 +0000
Message-ID: <179858916450.2435140.10863365452987757335@kernel.org>
In-Reply-To: <20261227210458.69889-3-juanagusnicco@gmail.com>
References: <20261227210458.69889-3-juanagusnicco@gmail.com>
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

- [High] tcp: incomplete memory limit fix in tcp_fastopen_add_skb()

--

> diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
> --- a/net/ipv4/tcp_fastopen.c
> +++ b/net/ipv4/tcp_fastopen.c
> @@ -261,6 +261,10 @@ void tcp_fastopen_add_skb(struct sock *sk, struct sk_buff *skb)
>  	if (TCP_SKB_CB(skb)->end_seq == tp->rcv_nxt)
>  		return;
>  
> +	/* A frag_list can hold much more memory than data */
> +	if (skb_has_frag_list(skb))
> +		return;
> +
>  	skb = skb_clone(skb, GFP_ATOMIC);
>  	if (!skb)
>  		return;

[Severity: High]
Does this fully close the problem described in the changelog? The
changelog says that tcp_fastopen_add_skb() queues data without checking
tcp_mem, but the new test only filters out one skb layout. Everything
else still reaches the unconditional
sk_forced_mem_schedule(sk, skb->truesize) further down.

Tiny IP fragments do not always end up on a frag_list. For local
delivery without conntrack defrag, ip_frag_reasm() passes
ip_frag_coalesce_ok(), which is true for IP_DEFRAG_LOCAL_DELIVER, and
ip6_frag_reasm() always passes true, so inet_frag_reasm_finish() calls
skb_try_coalesce(). When the head skb has no tailroom, which is always
the case once it is nonlinear, that function can append the fragments to
skb_shinfo(head)->frags[], up to MAX_SKB_FRAGS, and add each buffer's
overhead to head->truesize. If all the fragments fit there, frag_list
stays NULL and skb_has_frag_list() returns false, yet the skb can carry
tens to hundreds of kilobytes of truesize for little more than a hundred
bytes of payload. The amplification per SYN is lower than in the
frag_list case, but a remote peer can still repeat it on every
connection.

Unfragmented SYN or SYN-ACK data is not limited either.
sk_forced_mem_schedule() adds to tcp_memory_allocated even above
tcp_mem[2], and for sockets with a memcg it charges with __GFP_NOFAIL.
Once the handshake completes, the fastopenq.qlen slot is released, so a
peer can keep opening connections while the application is slow to drain
them. Could this be why your test still reached 448 MB with tcp_mem[2]
at 383 MB?

Would it be better to enforce the limit itself, for example by returning
without queueing when sk_rmem_schedule(sk, skb, skb->truesize) fails?
The function already returns early if skb_clone() fails, and as your
changelog notes, the peer retransmits data that was not acknowledged. If
there is a reason to keep the forced charge here, could you explain it
in the changelog?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227210458.69889-1-juanagusnicco%40gmail.com
