Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642557;
	b=3uEFT0Uj8r0lsfYEU/Aeq7LtATkSSlnzDAUvD66IkD8wSJpCViRv2sqBKQ6WYuVlEIT6
	 OSRxLdM/GRXvmEtlKnMlmwu+QuqWJDoJs2ye45y5hiTHC+m6jG3YfDOpryzMicxt4JSGV
	 Cn/dlAzhBEple6c8ZG7yfjoxxFbOCT5QP8zN8UG9JP/yWWJOA3V3F/2XXXe5cSNiExPGk
	 2smzVfXNxPGZKky1g0SYb5Zw67oXqe85mS/dm/IPoYQ7AW6y0t6771hLQH0K1ZDAUlZZk
	 jCbCMcX6SXFV7AyxpbaiyT/22u8yE/SQdf68uuG3iHrUFcewJoALA8nMeYyXufynffw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642557;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:CC:Subject:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=FHxm/I3fuleTiRYsZv/iYkitXotBr8uzjDiTgJZyoko=;
	b=LW5r9+drQfhwYhRAhJkB9pYddptkPznyIgGYY2bnHdUzwOIsvMyR5NRhTx3t0ED4W9Re
	 lRcbqlv4EfScOSOZSJ9E0GNCOisVwNMAOXQvzpdjfzqi9yy6mA4QaG9q0hDUb1xqeNz8z
	 kRvRDUn64t0rgtDOj8O5eIzwdnB+aqF+318nfn9cW7F5Okujvt5X7AjD45KH4I9rtScRf
	 IO012t6Il/dQdLC6TzhHEJItbsK95DnPTLdBwFH5T3T0ubr4N5mUe2r85vai1xplFrfyq
	 vZKZPTVePgvNKBpZCytF/exZdbKK8uzyfaWth9FPincXao873EE0ddGhbAOupOf7GRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=RzCzbLCj;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF31A606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF31A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=RzCzbLCj
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=FHxm/I3fuleTiRYsZv/iYkitXotBr8uzjDiTgJZyoko=;
	b=RzCzbLCjCG+8ns0q6xRyk3zO587whxb1njvXinxWzsyZZsDHTX3zFQQ8bNqEpBqoqreGBo+8o
	kfyTSZjL2Cc57k5Va60bAnDqAc0yfUYn+2qGBCJb/7hPUYiAItE3aTXQZCUYrk3Wm9raYejWvXf
	OTdFfAgC7hnu52a4JRjpsMY=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jjfmb73Mqzcb3G;
	Mon,  7 Dec 2026 19:21:03 +0800 (CST)
Received: from kwepemo500018.china.huawei.com (unknown [7.202.195.199])
	by mail.maildlp.com (Postfix) with ESMTPS id B489D4057D;
	Mon,  7 Dec 2026 19:22:31 +0800 (CST)
Received: from [10.67.121.233] (10.67.121.233) by
 kwepemo500018.china.huawei.com (7.202.195.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:22:30 +0800
Message-ID: <6990f117-3462-4da3-9a60-00219868d14d@huawei.com>
Date: Mon, 7 Dec 2026 19:22:30 +0800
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
CC: <shaojijie@huawei.com>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next] net: ksz884x: skip buffer cleanup for
 unallocated descriptor rings
To: Wanhui Fu <fuwh1120@163.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <arend.vanspriel@broadcom.com>,
	<aleksandr.loktionov@intel.com>, <jacob.e.keller@intel.com>,
	<rdunlap@infradead.org>, <yiconghui@gmail.com>,
	<u.kleine-koenig@baylibre.com>, <Tristram.Ha@micrel.com>
References: <20261204103411.1695198-1-fuwh1120@163.com>
From: Jijie Shao <shaojijie@huawei.com>
In-Reply-To: <20261204103411.1695198-1-fuwh1120@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemo500018.china.huawei.com (7.202.195.199)


on 2026/12/4 18:34, Wanhui Fu wrote:
> ksz_alloc_mem() sets the RX and TX descriptor counts before
> allocating the descriptor rings. If allocation fails, pcidev_init()
> calls ksz_free_mem() to clean up both rings. ksz_free_buffers()
> uses the descriptor count to walk the ring, which can cause a NULL
> pointer dereference when the software ring was never allocated.
>
> Skip buffer cleanup when desc_info->ring is NULL.

I'm unsure whether this belongs in net rather than net-next,
the rest of the patch LGTM.

Reviewed-by: Jijie Shao <shaojijie@huawei.com>

>
> Found it by self-developed static analysis tool and compile-
> test passed.
>
> Fixes: 8ca86fd83eae ("net: Micrel KSZ8841/2 PCI Ethernet driver")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>   drivers/net/ethernet/micrel/ksz884x.c | 3 +++
>   1 file changed, 3 insertions(+)
>
> diff --git a/drivers/net/ethernet/micrel/ksz884x.c b/drivers/net/ethernet/micrel/ksz884x.c
> index 773fdd215a15..7d55c4a1ce2e 100644
> --- a/drivers/net/ethernet/micrel/ksz884x.c
> +++ b/drivers/net/ethernet/micrel/ksz884x.c
> @@ -4204,6 +4204,9 @@ static void ksz_free_buffers(struct dev_info *adapter,
>   	struct ksz_dma_buf *dma_buf;
>   	struct ksz_desc *desc = desc_info->ring;
>   
> +	if (!desc)
> +		return;
> +
>   	for (i = 0; i < desc_info->alloc; i++) {
>   		dma_buf = DMA_BUFFER(desc);
>   		if (dma_buf->skb)
