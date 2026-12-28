Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467959;
	b=218NuOp09ycnn+iQ+YoOsjngKEpJFZF+Rw6vrHZrdeYjryqKHyym6Kc/n3J4KpO8ab79
	 +tZc8MiK63OhgzW0inIjD3Xr8zz4QLe54n5D+suBqtjsV6sna+Jt2VISXVY5yqUWaHe9H
	 oGXD6Qo8UUOKwUsKsrVvviGKaK3+xXEpTu/hjTZetWqU532+Nli7XEfDDkKxurCTGaNSU
	 KN2dGBFBGh4IWccURjcp6UIDFTmyaVyligSzPsyH5TS6XZfO1Krz+iZFHa+zN5w9niTeX
	 NtqFSJZg5FZQl2xiY58622lVIiTxDuLDTcgzDsOGq5QFIWjx7bKGQX1gbtyzQ0Qux/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RE/85VV7dViDFDGfYaOgMeZA0It/alVfCxlfmfmI4Wk=;
	b=aI2L3yS6zbaiTfxVSoQUVsUY0GM43Y9OMUjdKl33EAzsxLFz8npPtXFw4/2KIpykF1gL
	 O6gsKyFDwn7TifVpXROtsj2BcOyDfkIP6NQeOMLWnnmpFKO0+faADM/BTt9c6rBPH7d7S
	 l98Cn/XClbKfMf7VSNGPQHXS/SRFTK8Eqf8yw+y9iWBvLHlrLIx+DjQzMw1bbf3sSJG+u
	 LH6EFJRWvBx6A7CKImZVUibYubmXm/folgEc2JRU2sqORWqwkBZtXAYEnuy/CN7MSlvP0
	 Ae4PZoDBHW22Ysz9VQi4RWF2Z5c13ZnSQlPAljQ6HD5aK1czLXxmCUsIvy70nkaUaZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="j5T+Gcd/";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427C5606A697
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 427C5606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=j5T+Gcd/
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so43779965e9.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798467951; x=1799072751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RE/85VV7dViDFDGfYaOgMeZA0It/alVfCxlfmfmI4Wk=;
        b=j5T+Gcd/KChT8F9JOaeRd/JmEvqTeyyQD0etlikMbuGPXHa65RSoso3wJGsrJJ0M3e
         BeTWF0C1n8ld+iQIvmXg1QHhasscO0KHnzlEqK+IXIQqT74UJ/1yj1G7L8j2uAH9c6ew
         DR+MTSsFfKBjn63Xv+iGNYY8n1xB63t2ujHWe42mTf2KOYi3A5SWHg0S3J7tMif8QrDe
         xTL/DNEYqdNJWwRg7uKRXLWQj3ZAr+Y6bnIiM8a1zU+q1cggh8xjSRAQ+8bmgUQRXsJ+
         vDjklbATsC9mwmeRNHsOwtXDI9QNrff/S0KN359qij/463yHTOU6hPqr01VhtVoTbaDK
         OoSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467951; x=1799072751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RE/85VV7dViDFDGfYaOgMeZA0It/alVfCxlfmfmI4Wk=;
        b=Z6z0JrDN3puU2GS9KB62sU4DG7mrt0fnavlYGUuLdBoPS/Mc73evzs7eEdjAt315dh
         757MbTxvnXEmkyM88ipoFYxND+lwla4GdaarZDaAQxEe4kWBXQi4Kd951P7WJ4qoUHKp
         lxavPs9mXRcqmgULqxf4T3/t/a9MxAx5sDqa4zB+YH2fSzjBSUeFDOuxSMZLKCzt6R7e
         53O0w4B67525p5VzouxGy+poG86kJFZATaxyRjn4ncGRB+sz4dOgqk8rvYuTDef1Mn2U
         s0Lxc+m4yMIta94Ed1t5XgWqUOpqzySQAh8kqL78pXZpSqWS/juqT4n2BIJ9KiEnH0FQ
         RUEw==
X-Forwarded-Encrypted: i=1; AL+hErFz1cTJBq+DBeFJ6QOj5JCnBEZsOPbgo3WlhiqcWJAUxbBXdRFShysdnF7tB+0T15svGM5Q3bs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLouFdBoJ57KmXou1jatEyfegPFotmapRzHI9Cin4QwXceNQ9d
	wFa3wPm0FWaG+iDgBw8aWMny4U4g74xbcu/MUnj3sMYJnrnc7JOQ1hkTTSFrcPS+cJ0=
X-Gm-Gg: AZFdTZeX3NZMkhxUjTKoiJ0n+trlwaE12GgfNnDLpQJovaZQE8RntgXUW1EMGRedsub
	6qq3go3aKZ223wxCn6Wn5VgrFbZC9/i0RmMFW9e2k8t3NM/NpY9ALvaiPyQe1iE3bGBstfFcjmt
	ELja2NsBE9M9Kty83dG3hL+criYbtrv2pVVSA4gYV56y0vR3TrFmkUaVxC+g+I+TKyuNN8KPDq/
	Q+zVgWGDdI0X7sgV9o64KHzWvCfr/PjaOsURA/uEAkjMIQlXnfMP346KhdRY/C95Igu7SoXuXp2
	lz3B96asLsL4qeyBMBznANUsYRTvusEQMoyxrW3Jx3isvxCVXjF5Wtmx7mPuDSoOvVXB02HQ3fu
	UXdz2h4Ei7aRH6p4egrqrGwWy58d3zgZ3275guV59j0JnT81VqOKG55exY/PcfB2pbqJuY3movk
	EY53Y4+ZEO/vaAd1qZRvSO4iurK1lfthvF4bH+BSTsUMIWpMsfg6dvBiVcUYSjIqMCM68kH2BN4
	K0WPDeHXT/LBoI+UAf977lnLeOCZfvJ3h4DoiJtVrsz2IS9KkeR7ueZFsmfACyp4FpdZq9ty6cG
	89wwSoNe/AD7wmalur5XweBSkZtbgqMsGSrADmPtoo5hTphCGsFnPuC8mrc95z2U/jJU72aaUNB
	8Vw==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr311279355e9.23.1798467951103;
        Mon, 28 Dec 2026 06:25:51 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm254313705e9.0.2026.12.28.06.25.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:25:50 -0800 (PST)
Message-ID: <cca066df-e365-4dae-adfa-33bc3d06cb82@blackwall.org>
Date: Mon, 28 Dec 2026 16:25:42 +0200
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: bridge: drop packets without an Ethernet header
To: Minjun Choi <sbfmt06@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shmulik Ladkani
 <shmulik.ladkani@gmail.com>, bridge@lists.linux.dev, netdev@vger.kernel.org,
 bpf@vger.kernel.org, stable@vger.kernel.org
References: <20261228115219.875-1-sbfmt06@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261228115219.875-1-sbfmt06@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/28/26 13:52, Minjun Choi wrote:
> act_mirred can redirect packets from a device without link layer header,
> for example an ip6gre tunnel, to the ingress of an Ethernet device. The
> MAC header offset is then the start of the payload. If the Ethernet device
> is a bridge port, the bridge takes the payload for the Ethernet header,
> and doesn't check that it is long enough.
> 
> The ebtables targets snat, dnat and redirect write to that header. With a
> payload of 8 bytes that ends at skb->end, ebt_snat_tg() writes the last
> four bytes of the new address to struct skb_shared_info. One of them is
> nr_frags, and skb_release_data() then releases whatever is in frags[],
> which is not initialized:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>   RIP: 0010:skb_release_data+0xc8/0x200
>    consume_skb
>    dummy_xmit
>    dev_hard_start_xmit
>    __dev_queue_xmit
>    br_dev_queue_push_xmit
>    br_forward_finish
>    __br_forward
>    br_flood
>    br_handle_frame_finish
>    br_handle_frame
>    __netif_receive_skb_core
>    netif_receive_skb
>    tcf_mirred_to_dev
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> An unprivileged user can do this in a user and network namespace.
> 
> Drop packets with less than ETH_HLEN bytes between the MAC header and
> skb->data. There can be more, a VLAN device with reorder_hdr off leaves
> the tag there. bpf_redirect() and generic XDP also check for the header.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64: the
> reproducer does not crash the kernel anymore, and ping still works between
> bridge ports, with snat and dnat rules, and with a VLAN device as port
> that has reorder_hdr off.
> 
> Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> The reproducer is not posted here, I send it to the maintainers separately.
> 
> act_mirred itself can't refuse these packets: redirecting packets without a
> link layer header to an Ethernet device is a normal setup, for example from
> ppp to ifb.
> 
>  net/bridge/br_input.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
> index 74f8436dd90..4ec5b150ad0 100644
> --- a/net/bridge/br_input.c
> +++ b/net/bridge/br_input.c
> @@ -361,6 +361,12 @@ static rx_handler_result_t br_handle_frame(struct sk_buff **pskb)
>  	if (unlikely(skb->pkt_type == PACKET_LOOPBACK))
>  		return RX_HANDLER_PASS;
>  
> +	/* act_mirred can redirect packets here from devices without an
> +	 * Ethernet header.
> +	 */
> +	if (unlikely(skb->data - skb_mac_header(skb) < ETH_HLEN))
> +		goto drop;
> +
>  	if (!is_valid_ether_addr(eth_hdr(skb)->h_source)) {
>  		reason = SKB_DROP_REASON_MAC_INVALID_SOURCE;
>  		goto drop;

Ugh.. so we have to sprinkle this check in multiple places because of broken ways of redirecting.
Very ugly, at least drop the unnecessary comment.

I'd fix this in a more central place for everyone instead of sprinkling these checks all over.

Cheers,
 Nik
