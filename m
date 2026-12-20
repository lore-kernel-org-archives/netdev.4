Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727349;
	b=lVJs9Ltbaw0uUlh4wA+HDAYJ/B+ctm0nZEZPAi/PGWJEpO+ckLHca+dLoW5fyj/mZCSW
	 p11a4yJYl+QFGX3by33BZOtENpRTLpq2s5kC8U9REiCthykNI2ZGDWnvDmxQisMjXN8As
	 UMVcm/aOBt48kSGVj16ACplRHs3qDfWanRrsY6OzZh9dVpdEz3Zt0tk3m4+zIlHW7aVFA
	 kTQvj//LlBx68hdZld3USJeamy0LYK9xomZq/tmoK5kTXkJhQ3vbFUrEN7Tnj6vOOy4IO
	 Hri3kjc3CawL7k+SXUJXLEyKNSLPiumqbhYo+W7nD4/y3TbCJwQq6pshz6YSWkuqh6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727349;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sE/nO9nqOfskVHMBnc2PcZADYGaPTpauvuyoSlfh9Nc=;
	b=DdRQnUVXdWrBZn9bY9N74UfP5ekQPu7SeyTm6+NRuP/3sOs324JN7kxfKksaMajTKUMZ
	 dMWNR7j0GI1WVx+ohCHMKD2Djrc9Jwhpxv4a5r8EPQgEViWAM/u6bPYMwy12OEFrm8Y8w
	 Ew9ozwIvGlEdMSa0TPPkEUsG7wPDgTpxJLF1JSbuSzZFDh2Un8hNxG1Iht4CUFjEq3QxP
	 6DpZ+ljx7CxyfcNMcNUACLp1Jfz3C2RFJQ+JFLQAdGfXLyN8QVpyed9f/luSINAxZDczM
	 bPcunM44aWB7DsYdH7XEqo13XioAvZ0KUD33QVuF9yQzizhEtdENPxHV9Sn/MjvBdRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5XYCvkA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBA1606A33B
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5XYCvkA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B07E31F000D9;
	Sun, 20 Dec 2026 00:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727348;
	bh=sE/nO9nqOfskVHMBnc2PcZADYGaPTpauvuyoSlfh9Nc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=b5XYCvkA/AMiJCj0bza2BddH06lAVYjqEN7kFUmGIY06RtYelMP0KBveyWcU5Bfqk
	 GXIwpAxZHbT32jdRaZ3Vp9e0gzVgCJDnknuLlYeqPcQAacvH610vm+IHUdATjlOqv4
	 49VuReHIpyyceY04d1vj88LcpTpg1YYkbANcEffZ0w3pS0mPNhDKJTrpw+KkObe38g
	 rmAyggus++T/hZWBxr6dSpSjsI0HCzSuf55PGrafMvqZJ9SMNlpCQsDyHzGKRCd2wA
	 rJ8OqfWfp4KpmRW0txjUfQYXqfRH9fQFRQ6y3pB8azT01cwLbGn8ON0bMH+6xJmf8w
	 pZga4kllKMtoQ==
Subject: Re: [PATCH net-next v16 4/8] hsr: Drop received PTP packets
From: netdev-bot+sashiko@kernel.org
To: bigeasy@linutronix.de
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
 danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
 kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com,
 pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
 willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
 edumazet@kernel.org
Date: Sun, 20 Dec 2026 00:42:27 +0000
Message-ID: <179772734729.3147.2354396995125407462@kernel.org>
In-Reply-To: <20261216-hsr_ptp-v16-4-4e49015e0e14@linutronix.de>
References: <20261216-hsr_ptp-v16-4-4e49015e0e14@linutronix.de>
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

- [Low] hsr_handle_frame() in net/hsr/hsr_slave.c now filters out every
  received PTP frame on purpose.
- [Low] The new in-code comment in hsr_handle_frame() says "Userland
  needs to capture the packet on the original interface instead of hsr."…

--

hsr: Drop received PTP packets

This commit makes hsr_handle_frame() drop all received PTP frames. For
HSR it checks the encapsulated protocol in the HSR tag, and for PRP or
untagged frames it checks the outer ethertype. The goal is to stop the
HSR stack from forwarding them. PTP stacks are expected to capture the
frames on the slave interfaces via ETH_P_ALL sockets.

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

[Severity: Low]
Could this comment say which kind of capture actually works on the
original interface?

In __netif_receive_skb_core(), ptype_all taps (ETH_P_ALL sockets) are
delivered before rx_handler runs. Protocol-specific delivery
(ptype_specific / ptype_base) only happens if rx_handler returns
RX_HANDLER_PASS.

Since the code below frees the frame and returns RX_HANDLER_CONSUMED, an
AF_PACKET socket bound to ETH_P_1588 on the slave interface would receive
nothing. Only ETH_P_ALL listeners would see these frames.

The commit message mentions this limitation, but the in-tree comment does
not. The uAPI header include/uapi/linux/hsr_ptp.h does not mention it
either, since it only documents the TX side (struct hsr_inline_header).

Would it help to note the ETH_P_ALL requirement here, or in the uAPI
header?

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

> @@ -84,7 +97,10 @@ static rx_handler_result_t hsr_handle_frame(struct sk_buff **pskb)
>  		hsr_forward_skb(skb, port, HSR_PT_NONE, false);
>  	}
>
> -finish_consume:
> +	return RX_HANDLER_CONSUMED;
> +
> +finish_free_consume:
> +	kfree_skb(skb);
>  	return RX_HANDLER_CONSUMED;

[Severity: Low]
This isn't a bug, but should the PTP policy drop use its own drop reason?

kfree_skb() is kfree_skb_reason(skb, SKB_DROP_REASON_NOT_SPECIFIED). That
means every PTP sync, follow-up and delay frame received on a slave or
interlink port will show up in the skb:kfree_skb tracepoint and in
drop_monitor as an unexplained drop. In a PTP-enabled HSR ring this
happens continuously at the sync rate.

The finish_free_consume label is also used for pskb_may_pull() failures
on truncated HSR frames and for frames sent by this node. The intended
PTP filter, a malformed frame and a self-originated frame would all look
the same in drop-reason output.

Would kfree_skb_reason() with a dedicated reason for the two ETH_P_1588
checks keep drop accounting meaningful?

>
>  finish_pass:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-hsr_ptp-v16-0-4e49015e0e14%40linutronix.de
