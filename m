Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626084;
	b=kuQmeh8UTfF5Oouav9IRAtHM58mV6d/TUG+rmHf122GQSZtRM41eye303coNdjcv+ZPp
	 H/i/bxCCdimSKHt7sev8cNOaJ98CsvoN063aJBflSaybytAwCXow6FvuWPohSr8bnxV/f
	 1NDHspQp/aTSkGV67VBT7PBQubrwLHoeK97dHdiPYH/nhZHn89GJfnjVgZ3r8QQR2cT77
	 24gdxm6fQYf+IW8eSrsD6AxMhOTks4IT95ubb5sXhu+1XujOcYB26mZjpU0oTWk1dK0tk
	 uFYgEcd3xwM7a0xXLDlN+/cpc6980GE4tyWFJZ2gQ5xTN05AwSqHujzu1XnG2kBs8NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626084;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mFSyErj35PztGcq5qWpSArQWJvE7vwrYPBKSVnyI5bw=;
	b=u4qTckVkqUajegEi9D/0/p6jvZ/exKefXGbXCtnOhzJ0m7mpWy9zHVPux22oysuHSsZZ
	 BFGGyQLUry/UeTHa9ideiLsa7yfRcd+vvMkUF46+zE3/iPnu+AqOcxGyV4qUu8NzVSXNX
	 C0tlllxYh+0MjJUExbjsBZBVbPIXNKVO0MOrEeiZ7IAripaS7sZ4DvrJ6Lb16xyJERc53
	 WkkS3xOiV0g/wrVsFBK9PkZ3Pmf+7gOlODcQ6V2gMggErEInvD5rkhIbrfpE2pGacneSK
	 xWMKCJJTj47+XFe+JFyYbZz2TjjE8snH7Rt9+gkvtwupoMVhlkSr04Op6P54uAyG2lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DwqbSQtt;
	arc=none smtp.remote-ip=95.215.58.249
Received: from mta1.migadu.com (out-249.mta1.migadu.com [95.215.58.249])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0933B606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0933B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DwqbSQtt
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=M+komsd7LJB86wX+yijAZ3OppvvDI+zhHkqpUCSrrqs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797626081; v=1; x=1798230881;
 b=DwqbSQttLEBrW41RCF12SMrePfVtlqs7+n5H9I1cFbcrq6svR8Kbx+t2EhwGktPqp6O9NS5L
 l7s8yYI+R8VM0xgaFFeyFp+R+lppQvsd6RUHMv5Svt8TaHFgMAxbXSia4jFYTlRKQbB3Z1Hpe1C
 SkB1DUcE02+f428zL6Q/7ojw=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f21d159a43b12123;
	Fri, 18 Dec 2026 20:34:40 +0000
X-Mizu-Trace-ID: f21d159a43b12123
X-Migadu-Flow: FLOW_OUT
Message-ID: <ab18ea09-cb30-4dcd-9bdc-a457711523eb@linux.dev>
Date: Fri, 18 Dec 2026 20:34:38 +0000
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
Subject: Re: [PATCH net 1/3] dpaa2-eth: release the one-step timestamp lock on
 Tx error paths
To: Sasha Levin <sashal@kernel.org>, Ioana Ciornei <ioana.ciornei@nxp.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Richard Cochran <richardcochran@gmail.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev
References: <20261218164739.3543969-1-sashal@kernel.org>
 <20261218164739.3543969-2-sashal@kernel.org>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261218164739.3543969-2-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 16:47, Sasha Levin wrote:
> dpaa2_eth_tx_onestep_tstamp() takes onestep_tstamp_lock before it sends
> a one-step PTP Sync frame, and only dpaa2_eth_free_tx_fd() releases it.
> When skb_unclone_full() or building the frame descriptor fails,
> __dpaa2_eth_tx() drops the frame without releasing the lock, and the
> next Sync frame blocks the dpaa2_ptp_wq worker forever.
> 
> Release the lock on those two exits for one-step Sync frames.
> 
> Found with slockdep, a static lock-order checker. The hang was
> reproduced in an x86_64 VM with a test module that runs the driver's Tx
> and Tx confirmation code without DPAA2 hardware, using failslab. The
> fix was tested only with that module, not on DPAA2 hardware or with
> selftests.
> 
> Fixes: c55211892f46 ("dpaa2-eth: support PTP Sync packet one-step timestamping")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> index bb3c55d84d89e..bada62a994a83 100644
> --- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> +++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
> @@ -1394,6 +1394,7 @@ static int dpaa2_eth_build_gso_fd(struct dpaa2_eth_priv *priv,
>   static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
>   				  struct net_device *net_dev)
>   {
> +	bool onestep = skb->cb[0] == TX_TSTAMP_ONESTEP_SYNC;
>   	struct dpaa2_eth_priv *priv = netdev_priv(net_dev);
>   	int total_enqueued = 0, retries = 0, enqueued;
>   	struct dpaa2_eth_drv_stats *percpu_extras;
> @@ -1422,7 +1423,7 @@ static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
>   	if (unlikely(!skb)) {
>   		/* skb_unclone_full() has already freed the skb */
>   		percpu_stats->tx_dropped++;
> -		return NETDEV_TX_OK;
> +		goto err_unclone;
>   	}
>   
>   	/* Setup the FD fields */
> @@ -1515,6 +1516,9 @@ static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
>   
>   err_build_fd:
>   	dev_kfree_skb(skb);
> +err_unclone:
> +	if (onestep)
> +		mutex_unlock(&priv->onestep_tstamp_lock);
>   
>   	return NETDEV_TX_OK;
>   }

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
