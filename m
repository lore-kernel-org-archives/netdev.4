Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968892;
	b=2A8z+MsASYzpnTknkb+hh2ouscvXIw49O1JGGpyeIaM4Oei/pf3VIVCG9NlH68bxoqHO
	 trdiKgXDL1mid3jLuB9Iw4/2GVoZ8WDbLtvtP207FvuQntbRHkKvGMJb3ldSGR684V1zo
	 um+OcrnBHrWXTN9gXcm/UMukGL7hLrpJEh//ehjJ216LH2k8NaXQMjP8eQpBxz44l20/L
	 e2tmVWRCk8iEKylPiudGXEvINxNRg3rUeXF0pxBSo9aJnmOJCO5LMpLNpALOla69U+Up8
	 yeZ1+TEbbBkBDj2bHTnFLhNxrdy4w/iZauEAnSJzDgfUmKsw11Anp3LIjGL2/26Y/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968892;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z7xDJ4pPcPlZFdXD6q5KSXF48I6d3nDZ7YHClU4uQ+0=;
	b=p/tOJXHLxzfx7xX8rK5ndrcVMMDdjpzLNZ8Glujg6QO+/BozQ6jK1X4lVmWNfVrjKawI
	 QUE4W7u2fCLIeERrrvvsnS0iietwPpKLh8HvOVSBziX9t/dyOLXUjW0WnFEZkYVcYepUI
	 r/+lP+rrtAxjFBDGZHRyKIoCpX10DBjMiI2TELAtobQn/3CHkFk6ynChP6LFnnaFGeXUX
	 6ptgOdMfPGf4RGghxlBTMgq9LFq483zXQLqaiReTEy3MR1SvIApOXpX9yeHEGYgIGk7pu
	 6+4CNMC4FVyYRh0xTnxx+PjtDDcRZMvW812ISggNuVP33xF7ACGANUshirm9LFGqDkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="r/KonKEX";
	arc=none smtp.remote-ip=91.218.175.81
Received: from mta0.migadu.com (out-81.mta0.migadu.com [91.218.175.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DA0606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09DA0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r/KonKEX
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NEmawtvFQM+01v580MU2DI2A4m3IKbqCXrms8B5EsN4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795968889; v=1; x=1796573689;
 b=r/KonKEXYWp1/jznbYrXCuAuagVXuwp1GtQyshB7raPPtc7bL7tUQH1v4fiGtOEmA1y0xiF6
 lTvPDpHd4DGYxbqupRQD3Df9lLMUXIXWVKTG5fulSr4gmyvdo4x4fnFCGAkPA2fvXEhRGiUA+is
 NFYrSfjKhRD0A/BwWkqQWihs=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1f4ffb168135f312;
	Sun, 29 Nov 2026 16:14:48 +0000
X-Mizu-Trace-ID: 1f4ffb168135f312
X-Migadu-Flow: FLOW_OUT
Message-ID: <4c64f737-3809-46e3-b86f-99298ed8b778@linux.dev>
Date: Sun, 29 Nov 2026 16:14:43 +0000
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
Subject: Re: [PATCH net v3 1/3] net: ti: icssg-prueth: Fix TX timestamp
 cleanup crash
To: Meghana Malladi <m-malladi@ti.com>, diogo.ivo@siemens.com,
 philippe.schenker@impulsing.ch, haokexin@gmail.com, devnexen@gmail.com,
 horms@kernel.org, jacob.e.keller@intel.com, pabeni@redhat.com,
 kuba@kernel.org, edumazet@kernel.org, davem@davemloft.net,
 andrew+netdev@lunn.ch
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, srk@ti.com,
 Vignesh Raghavendra <vigneshr@ti.com>, danishanwar@ti.com
References: <20261110122700.1849634-1-m-malladi@ti.com>
 <20261110122700.1849634-2-m-malladi@ti.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261110122700.1849634-2-m-malladi@ti.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/11/2026 12:26, Meghana Malladi wrote:
> prueth_cleanup_tx_ts() incorrectly frees ERR_PTR(-EBUSY) slots. The TX
> path reserves slots with ERR_PTR(-EBUSY) before storing the real skb
> pointer. Use IS_ERR_OR_NULL() to skip these reserved slots during
> cleanup, preventing NULL pointer dereference and freeing errors.
> 
> Fixes: e2dc7bfd677fc ("net: ti: icssg-prueth: Move common functions into a separate file")
> Signed-off-by: Meghana Malladi <m-malladi@ti.com>
> ---
> 
> Changes from v2(v3-v2):
> - Added this commit in the series which fixes the pre-existing issues
>    flagged by sashiko
> 
>   drivers/net/ethernet/ti/icssg/icssg_common.c | 9 ++++++---
>   1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
> index 4a7d1a6f470b..8cb2ad2ebece 100644
> --- a/drivers/net/ethernet/ti/icssg/icssg_common.c
> +++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
> @@ -1426,10 +1426,13 @@ void prueth_cleanup_tx_ts(struct prueth_emac *emac)
>   	int i;
>   
>   	for (i = 0; i < PRUETH_MAX_TX_TS_REQUESTS; i++) {
> -		if (emac->tx_ts_skb[i]) {
> +		/* Slot may hold ERR_PTR(-EBUSY) if the TX path reserved it
> +		 * but has not yet stored the real skb pointer.  Skip the free
> +		 * but still clear the slot so it can be reused.
> +		 */
> +		if (!IS_ERR_OR_NULL(emac->tx_ts_skb[i]))
>   			dev_kfree_skb_any(emac->tx_ts_skb[i]);
> -			emac->tx_ts_skb[i] = NULL;
> -		}
> +		emac->tx_ts_skb[i] = NULL;
>   	}
>   }
>   EXPORT_SYMBOL_GPL(prueth_cleanup_tx_ts);

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
