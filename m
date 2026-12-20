Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727346;
	b=NgHVDOFCg/P8rRublikC1735loFAiV+6bR10evy+jyCUBC2E80mfdtFU+TJ9PNvCupck
	 rEDuqDzwVrRyIrDyFRZGhxA5FImX9MX3cVKEWN8q/hyoHE0Y+fFZxfGhmzQ2LOJ/1+zCa
	 d0jHjcrH7ZUcF8CnTVW3Vy8sU3oyXZpVYOGWNDxeXZ4bS42LsTSBxs9Uy5WJJn3dMRmM7
	 ARGxQICkTOZ9mhrkkVpvqdrpfePotu8b7sUuA0ZQIbfad9auun59zARsBKFAR9tj4Z9tV
	 cVTG5QtK6NtHhkeiLgCDLoGOId+7B8B2pmru9W25wJpXQgSX7BmUK/rdHuqJsYmmlww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727346;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=g9BYOxNsfaQHAGbaCXsCZYp72CckkIyUqWQpWT9QGVw=;
	b=MqWUBq0Gi4rOx7o5vUytB2YlGAdQAXvQUOLa3GxsCGUsHpFt8TTWuDdvNa5S2ue4fNO5
	 k3rSv3Acou8QsDfPlW37IyaGarB8mvFbUu/JCCLXHpr5rkXLB62NRoI+aSL1BAVQYeaQf
	 E7Y4aZfGCE8aEZlhN9SfAg7fvCk8QkX6KnZ14KJTtZYVOWdnT7agjdv2ircEF/t3393PN
	 QEHN/b+mESetqi8uSRRnFB0lxaeUeUihSkK/wVUuqwgrZX/Go0T3iX6eZDJWUj5BpbVht
	 CDQSRMD4QanK/EX3NCPM7WCKtaJ1JcgCbvcvx24V9LQvySVL4dOyl908erVuwd/rsew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IA7zVYqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006A8606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IA7zVYqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EFA21F000D9;
	Sun, 20 Dec 2026 00:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727345;
	bh=g9BYOxNsfaQHAGbaCXsCZYp72CckkIyUqWQpWT9QGVw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IA7zVYqrR9zT3h/PDXrE6acFl/FlMIbQS7/pZ0uZQafMQBWFu/JqIVTt7V9KAjPgR
	 5tI7uOYR3aN96iFoQNfv6XpoSkEc0sdeYkp4DctohIDmoE4egW7lC+VD/oiffCMafg
	 pZeUubTVgsS2vIrdplkfCiJfJFuaZ8tSDPGJQdKUiejfv8NCU/1a8iIurLqbrMOaHD
	 rBWYtTDfBjo8g+ASV08HCqxSJfWt1jcWNQbczSx1kxQz0rJPlTa+rq55RSX870hfZV
	 JoRLZjzLVatdqtgfHDdfMDDjb6rVaigZ27VChIMCyR20fNSJ1tTDkveYsht+8/PgjX
	 038M6CajA/4Dg==
Subject:
 Re: [PATCH net-next v16 2/8] hsr: Use skb_clone() while adding the HSR header
From: netdev-bot+sashiko@kernel.org
To: bigeasy@linutronix.de
Cc: netdev@vger.kernel.org, j-rameshbabu@ti.com, andrew+netdev@lunn.ch,
 danishanwar@ti.com, d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com,
 kuba@kernel.org, neelima@ti.com, pabeni@redhat.com, praneeth@ti.com,
 pratheesh@ti.com, richardcochran@gmail.com, horms@kernel.org, vigneshr@ti.com,
 willemdebruijn.kernel@gmail.com, daniel.machon@microchip.com,
 edumazet@kernel.org
Date: Sun, 20 Dec 2026 00:42:24 +0000
Message-ID: <179772734413.3147.1228977540949677039@kernel.org>
In-Reply-To: <20261216-hsr_ptp-v16-2-4e49015e0e14@linutronix.de>
References: <20261216-hsr_ptp-v16-2-4e49015e0e14@linutronix.de>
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

- [Medium] hsr: wrong network_header offset in hsr_create_tagged_frame()

--

> diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
> --- a/net/hsr/hsr_forward.c
> +++ b/net/hsr/hsr_forward.c
> @@ -342,33 +341,40 @@ struct sk_buff *hsr_create_tagged_frame(struct hsr_frame_info *frame,
>  		/* set the lane id properly */
>  		hsr_set_path_id(frame, hsr_ethhdr, port);
>  		return skb_clone(frame->skb_hsr, GFP_ATOMIC);
> -	} else if (port->dev->features & NETIF_F_HW_HSR_TAG_INS) {
> -		return skb_clone(frame->skb_std, GFP_ATOMIC);
>  	}
>  
> -	/* Create the new skb with enough headroom to fit the HSR tag */
> -	skb = __pskb_copy(frame->skb_std,
> -			  skb_headroom(frame->skb_std) + HSR_HLEN, GFP_ATOMIC);
> +	skb = skb_clone(frame->skb_std, GFP_ATOMIC);
>  	if (!skb)
>  		return NULL;
> -	skb_reset_mac_header(skb);
>  
> -	if (skb->ip_summed == CHECKSUM_PARTIAL)
> -		skb->csum_start += HSR_HLEN;
> +	if (port->dev->features & NETIF_F_HW_HSR_TAG_INS)
> +		return skb;
> +
> +	/* Ensure the cloned skb has enough headroom to fit the HSR tag */
> +	if (skb_cow_head(skb, skb_metadata_len(skb) + HSR_HLEN))
> +		goto err;
>  
>  	movelen = ETH_HLEN;
>  	if (frame->is_vlan)
>  		movelen += VLAN_HLEN;
>  
> -	src = skb_mac_header(skb);
> -	dst = skb_push(skb, HSR_HLEN);
> -	memmove(dst, src, movelen);
> +	/* The entire header area needs to be linear */
> +	if (!pskb_may_pull(skb, movelen))
> +		goto err;
> +
> +	skb_push(skb, HSR_HLEN);
> +	skb_postpush_data_move(skb, HSR_HLEN, movelen);
> +	skb_set_network_header(skb, HSR_HLEN + movelen);
>  	skb_reset_mac_header(skb);
> +	skb_reset_mac_len(skb);
>  
>  	/* skb_put_padto free skb on error and hsr_fill_tag returns NULL in
>  	 * that case
>  	 */
>  	return hsr_fill_tag(skb, frame, port, port->hsr->prot_version);
> +err:
> +	kfree_skb(skb);
> +	return NULL;
>  }
>  
>  struct sk_buff *prp_create_tagged_frame(struct hsr_frame_info *frame,
>

[Severity: Medium]
skb_set_network_header(skb, HSR_HLEN + movelen) leaves the network
header pointing past the HSR tag. hsr_fill_tag() then sets
skb->protocol to ETH_P_HSR or ETH_P_PRP. Elsewhere in the stack,
skb->protocol describes the header at skb_network_header(), and the
flow dissector relies on that on egress.

__skb_flow_dissect() is called without data by skb_tx_hash() for
unhashed skbs, by cls_flower and cls_flow, and by fq_codel, sfq and
cake on the slave device. In that case it takes proto from
skb->protocol and nhoff from skb_network_offset().

Its ETH_P_HSR/ETH_P_PRP case reads struct hsr_tag at nhoff. Here
nhoff is already the start of the encapsulated L3 header, so it takes
encap_proto from the wrong bytes. It then advances nhoff by another
HSR_HLEN into the middle of the L3 header.

As a result, flow hashing and classification of software tagged
frames on the slave ports work on garbage. Nothing crashes and the
bytes on the wire are fine, but TX queue selection and flow based
qdiscs and classifiers see wrong keys.

Setting the offset unconditionally causes a second problem.
fill_frame_info() only sets frame->is_vlan for a single outer
ETH_P_8021Q tag. For 802.1ad or stacked 802.1Q frames, movelen does
not cover all VLAN headers. This overwrites the network header that
the clone carried over with a value that no longer points at the L3
header. skb_reset_mac_len() then computes a mac_len that does not
match the real L2 header length.

What layout is intended here? Should the network header point at the
HSR tag, i.e. skb_set_network_header(skb, movelen), to match
skb->protocol? Or is there a reason to point it at the payload, or
to override the offset the clone already preserves?

Either way, the changelog does not mention this network header
change. It only talks about skb_reset_mac_len().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-hsr_ptp-v16-0-4e49015e0e14%40linutronix.de
