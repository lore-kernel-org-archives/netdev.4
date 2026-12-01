Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115330;
	b=e414AIuZsg9MAezhKQsONFk3vTWCaxDbnMwoGNxL8G6BU8RfnOW2ZGSqhXYe/OAHhdh8
	 4iqGWk96uvx9cx324w1oaNde9RPk4CojotCW0L3DIffdADkP90leRf2us6lCUPnT3sX8n
	 LZgaDEdLiE0P9b0w1Wj9Cyepjr0ClqhaZkR5zMB+AMPHuJfJUTb3hzY5vVrf0/DtErt9H
	 LIHHZWll3/5gN6RvE2vrC17lQtCwxBasIgBPTXgOqEcpAOaZAsjZhNOMoaJpGb+BdeYvS
	 SfS9Dd4TXXsvb84sJUsf6wkKmAa+17oWE8Gs5FZW2IxS9i3auq35A/dcF0XlTPbUF/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115330;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ntdDu58cNNjJ/FgBjzDa2PEF537n5XCu1Rv7NVNW3rQ=;
	b=l2xnuHyNB2NZVVUH/Wm3HMAY+esj6pCzBzqpPrBHmp7YF5mluUDHKoMgrmCpqiamcgha
	 TJ/aQfZlfrLv3wqi/PrKiVp43/jnUsrLrcULVVTyicn5jobTXj13pDJ4Tx6URDiZma2bT
	 rxx9c6MMSMsRcuiQ4H1WrRHtRu9n5RmPESc/KT7jlZEomTfRgCjoudvl572uHpHQRI1yU
	 4tYQE5F2XIjIRJA+fKmzsKpu1psDnDp7U7kBaDfHOZxlqn8ikmSUL+T2lDaop+7wUUqcp
	 Z424wqwc0oAQBh/DULSp5NFfRT66M97JXsAfDvPDL3jdPN2RjFNeIKOx3p80A5WHqdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCO3sggA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9E2606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCO3sggA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC85F1F000C1;
	Tue,  1 Dec 2026 08:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115329;
	bh=ntdDu58cNNjJ/FgBjzDa2PEF537n5XCu1Rv7NVNW3rQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dCO3sggAaVh8PJznJWfBjQHWLvKJEtEsX1DGR8O6z3P6zDSf/Qe7Ro2n9LXjsr6W3
	 pWNOyYjgj0fV3ZBRHHOSqReahmSKzr3FNUdpzJUi+SjXJY8FLeYk75JFcBoqWPRpxy
	 FQgnac2bu5/jC+Q1Q8QA2S3Co3P/SDt1wGedebcBfPjXfnZS06r60foDU4P5xKIgge
	 eBNz8sri/TdDtSLFgU+AmSa7XJFVuNaRTavB/1r8alF4XyC0jhoZSo1JI1w522hnCm
	 5UId8WTUtFWDkxTh276vUw/rsWluihwm//1DZkamM8hPuCqKH9KRcfMgyb7l+U2oIT
	 r+TPhwS17ONUw==
Subject: Re: [PATCH net-next v13 4/8] hsr: Drop received PTP packets
From: netdev-bot+sashiko@kernel.org
To: bigeasy@linutronix.de
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
 danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
 kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com,
 pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
 willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
 edumazet@kernel.org
Date: Tue, 01 Dec 2026 08:55:28 +0000
Message-ID: <179611532822.3146.5345968167708047240@kernel.org>
In-Reply-To: <20261130-hsr_ptp-v13-4-598326208fc5@linutronix.de>
References: <20261130-hsr_ptp-v13-4-598326208fc5@linutronix.de>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In net/hsr/hsr_slave.c, hsr_handle_frame() now drops every
  received PTP frame on purpose (HSR-tagged frames whose…

--

hsr: Drop received PTP packets

With this change hsr_handle_frame() drops every PTP frame it receives
instead of forwarding it through the HSR stack. For HSR/PRP tagged frames
it checks the encapsulated protocol, and for other frames it checks the
ether type. The existing kfree_skb() + return paths are also merged into a
common finish_free_consume label.

> diff --git a/net/hsr/hsr_slave.c b/net/hsr/hsr_slave.c
> index 84d8a40bba0a6..86a05f3fc1cc5 100644
> --- a/net/hsr/hsr_slave.c
> +++ b/net/hsr/hsr_slave.c

[ ... ]

> @@ -64,15 +64,28 @@ static rx_handler_result_t hsr_handle_frame(struct sk_buff **pskb)
>  	skb_reset_mac_header(skb);
>  	if ((!hsr->prot_version && protocol == htons(ETH_P_PRP)) ||
>  	    protocol == htons(ETH_P_HSR)) {
> -		if (!pskb_may_pull(skb, ETH_HLEN + HSR_HLEN)) {
> -			kfree_skb(skb);
> -			goto finish_consume;
> -		}
> +		if (!pskb_may_pull(skb, ETH_HLEN + HSR_HLEN))
> +			goto finish_free_consume;
>  
>  		skb_set_network_header(skb, ETH_HLEN + HSR_HLEN);
>  	}
>  	skb_reset_mac_len(skb);
>  
> +	/* PTP packets are not supposed to be forwarded via HSR as-is. The
> +	 * latency introduced by forwarding renders the time information
> +	 * useless. Userland needs to capture the packet on the original
> +	 * interface instead of hsr.
> +	 */
> +	if ((!hsr->prot_version && protocol == htons(ETH_P_PRP)) ||
> +	    protocol == htons(ETH_P_HSR)) {
> +		hsr_ethhdr = (struct hsr_ethhdr *)skb_mac_header(skb);
> +		if (hsr_ethhdr->hsr_tag.encap_proto == htons(ETH_P_1588))
> +			goto finish_free_consume;
> +	} else {
> +		if (protocol == htons(ETH_P_1588))
> +			goto finish_free_consume;
> +	}
> +

[ ... ]

> -finish_consume:
> +	return RX_HANDLER_CONSUMED;
> +
> +finish_free_consume:
> +	kfree_skb(skb);
>  	return RX_HANDLER_CONSUMED;

[Severity: Low]
Should these intentional PTP drops use a dedicated drop reason?

Both new PTP checks in hsr_handle_frame() jump to finish_free_consume.
That label calls kfree_skb(), which is
kfree_skb_reason(skb, SKB_DROP_REASON_NOT_SPECIFIED).

The same label also handles the real error drops, which are the
pskb_may_pull() failure and frames sent by ourselves. As a result, every
PTP frame received on an HSR/PRP slave or interlink port shows up in the
skb:kfree_skb tracepoint and in drop_monitor as an unexplained
NOT_SPECIFIED drop in hsr_handle_frame().

On a linuxptp-over-HSR setup this produces a steady stream of such drops
at the PTP message rate. They cannot be told apart from drops of
malformed frames.

The kernel-doc for consume_skb() in net/core/skbuff.c says kfree_skb()
assumes the frame is being dropped after a failure.

Would it be better to use kfree_skb_reason() with a specific reason here,
or consume_skb() if this discard is not meant to count as a drop?

>  
>  finish_pass:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130-hsr_ptp-v13-0-598326208fc5%40linutronix.de
