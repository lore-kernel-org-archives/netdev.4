Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227565;
	b=mzrNSvZ6K8+XK4warBU5vbqbpZ8a/tqqpUx46AazkDeL/n4BuC3/5oTTHwGuc2OudOfD
	 X2xTPR81iFBfzTOqQanB8Q+uIc1CnNBDuEaaSBviRCBjb/mGNicdVn0RkT69pEA4B3XMq
	 gZH7NbUw1k06C0PIxwwXrk8OGy/WBaIOv3b56RaWfT4vy+Gqzw3djD08rE1VIZ4U4TtVd
	 7QOUr8EOFICEYkOJg9KX+X2KMNi404gQDchlxWpx9veJ0ikeeXdW+iMozqA0vD5ZBkVZ7
	 hXLCaZrqLmy1rFVArYCPgViwZm7ftwYieRYyGHzOT5vyyN0U+hlh7e21NQy+cfRdK/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227565;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4P9qmuVTGjfiPe3Ms3piIEPvEgI6BE/IeIQ19idUhqw=;
	b=qGS8uZ9dCHZ/T1gM58X/lsOOHrcvaUsuRBJ3ikWxjALA0nrgKvzQptIMPoUvL5X5fbX3
	 3rVZtShZD8JpbFbKwCDqshIvA7TjNEbbplN/b/ivwZ241gXuISbCutW1CVWuKhfnsbNJ1
	 iR5zwf5HOvOPRabfATErolQrmV6RIU9eu6vgxFIDtT0UFiTJit0iegrQdaFooJA0jvbVO
	 eMaOcTbsgpxbSDNJhqyD435vWOALseYckWlyQUfyLr/Z69QQbTHeO6GlgLKyp8SiJrM0M
	 rDfLdeqmeWPJYmIsjh3CPiEmnL9L0hxlqH7WaP1OWfTYKc0LB1cKRnzF0jVzIc0N+AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QQ52Pnvx;
	arc=none smtp.remote-ip=91.218.175.176
Received: from mta0.migadu.com (out-176.mta0.migadu.com [91.218.175.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26932606A325
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26932606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QQ52Pnvx
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Wx4JrHXjqcjv8TvrPsyKDIbQn87U8Pibcd6vsqAgtgY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796227563; v=1; x=1796832363;
 b=QQ52Pnvxb7jtwEPKCJqBFTfmXC3KyTSFeArS6NV/Xq3TxaKnRZlHAhygjgvuaPKVKkmWpjFa
 H1sDatpCpnEQ8K+WyprP7Ryvzr+56XQV5cYtjw7YK4y8/LI1prTszU83/W2+KrCI0cmR5oqonpI
 27TVI659bEles0whWkkC1BIM=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c45a13d5595f6f48;
	Wed, 02 Dec 2026 16:06:02 +0000
X-Mizu-Trace-ID: c45a13d5595f6f48
X-Migadu-Flow: FLOW_OUT
Message-ID: <ced4c2ac-3deb-451c-82a4-0b2f96d734f2@linux.dev>
Date: Wed, 2 Dec 2026 16:05:57 +0000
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
Subject: Re: [PATCH net v2] net: lan966x: Free skb when PTP TX timestamp
 request fails in xmit
To: Ian Rogers <irogers@google.com>,
 Horatiu Vultur <horatiu.vultur@microchip.com>,
 Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
References: <20261201174325.1434854-1-irogers@google.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261201174325.1434854-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 17:43, Ian Rogers wrote:
> When all LAN966X_MAX_PTP_ID timestamp slots are in flight,
> lan966x_ptp_txtstamp_request() returns -EBUSY without queuing or freeing
> skb, and lan966x_port_xmit() returns that negative errno directly from
> .ndo_start_xmit. Because dev_xmit_complete() treats negative return
> values (< NET_XMIT_MASK) as packets already consumed by the driver, skb
> is never freed or requeued, leaking the sk_buff and its socket
> sk_wmem_alloc accounting (which can eventually stall the sending PTP
> socket once its send buffer fills).
> 
> Free skb with dev_kfree_skb_any(), account the drop with
> dev_core_stats_tx_dropped_inc(dev), and return NETDEV_TX_OK on failure.
> Using dev_core_stats_tx_dropped_inc() ensures the software drop is
> included by dev_get_stats() alongside lan966x_stats_get(), which reads
> hardware counters only and ignores dev->stats.
> 
> Discovered by compiling an x86_64 allyesconfig kernel with Clang's
> -Wimplicit-int-enum-cast and verified by code inspection of
> lan966x_ptp_txtstamp_request(), lan966x_port_xmit(), and
> dev_xmit_complete(); Gemini assisted with auditing the warning and
> drafting the patch and commit message. The issue was not triggered at
> runtime and the fix is compile-tested only (LLVM=1 W=1 -Werror) because
> Microchip LAN966x hardware is not available.
> 
> Fixes: 77eecf25bd9d ("net: lan966x: Update extraction/injection for timestamping")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> 
> Notes:
>      v2:
>        - Use dev_core_stats_tx_dropped_inc(dev) instead of
>          dev->stats.tx_dropped++ so software drops are visible alongside
>          lan966x_stats_get() (Sashiko AI review, Daniel Machon).
>        - Drop the netdev_tx_t ret cleanup for fdma_xmit/lan966x_port_ifh_xmit
>          so Daniel can carry it in his upcoming PTP TX series (Daniel Machon).
>      
>      v1: https://lore.kernel.org/r/20261119170729.1524516-1-irogers@google.com
> 
>   drivers/net/ethernet/microchip/lan966x/lan966x_main.c | 7 +++++--
>   1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_main.c b/drivers/net/ethernet/microchip/lan966x/lan966x_main.c
> index b8696fc7e9b9..d0cc10cc0507 100644
> --- a/drivers/net/ethernet/microchip/lan966x/lan966x_main.c
> +++ b/drivers/net/ethernet/microchip/lan966x/lan966x_main.c
> @@ -404,8 +404,11 @@ static netdev_tx_t lan966x_port_xmit(struct sk_buff *skb,
>   
>   	if (port->lan966x->ptp && skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP) {
>   		err = lan966x_ptp_txtstamp_request(port, skb);
> -		if (err)
> -			return err;
> +		if (err) {
> +			dev_kfree_skb_any(skb);
> +			dev_core_stats_tx_dropped_inc(dev);
> +			return NETDEV_TX_OK;
> +		}
>   
>   		lan966x_ifh_set_rew_op(ifh, LAN966X_SKB_CB(skb)->rew_op);
>   		lan966x_ifh_set_oam_type(ifh, LAN966X_SKB_CB(skb)->pdu_type);

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
