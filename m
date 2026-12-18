Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617130;
	b=dP69Da3jJkmCDQvrTRwbHEsOC2/ovKcojbJXsd9ENR+XjmDhmS6X1bVB4M503nsiirjP
	 1gAHNKSw+3GgYeC4SpyqMp5CUzIITyVKAQiD6HwjMOWv1w+zXzqyTpXmynRFfZI2UyhRL
	 u2ztm9jA/+phc8E9wpDMaGIA+ek0tkvhn4ncM+VfYcwaI6zCuOiz9Fat6LfPLGJNEKng3
	 EdknwNAoEujRIzMGapW0e+BgdvqTRR0BfIWw/n5uxOJkMKS5YVSUB8bWPdJZwr4X8jhaR
	 hvJPsdqAlW8VI/3MCEnjbkibIPhb+9nBVRIlfwxqj1D7bargVVn9MU3m6FWTvfX+kDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617130;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GXjHOcQjOYAuPhoFK3wRYOmXUMmXDCg6ZcJyv7qqwFo=;
	b=kW81Xl9RsE8unrRGdNFeem/ZivMsAIhbl4YL27KEcsFq3LeMZvPE6AmwkM4BC2/pyjog
	 J8mt72KA3lpMvkl4gLIwf7iuCMzSxqWj6UMgHz+VLGzPsGZtEKq7TaxzOKFIux4+W5hq6
	 MSAugzFyEvQDUivNo7xLaynyDZTc6pqfkup80AdtBbssTvVFtG3gT0Otj1nAbr4mJzZsS
	 6bk2BwXFhNHTjwu1ECC+rXamy15Nlt4Twg3nYNc8wsZoZUsI/rHwLgc3Mn2v1doP958Eu
	 NjfhOOshozL0xk4FZI8x6zinGIvZGOOPWasJcHCGKemdA9o/uhJAswCyty5N3WtZxWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Q1jgN0KE;
	arc=none smtp.remote-ip=95.215.58.244
Received: from mta1.migadu.com (out-244.mta1.migadu.com [95.215.58.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41AE606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41AE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Q1jgN0KE
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TJz5oi4LnybAruzAa5Rn39O3JpRqMZ0WXG/rAS63cW4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797617127; v=1; x=1798221927;
 b=Q1jgN0KEh2mvF1XPcci2Y+gpUh5QIm+eujOfiLRx9Fupgic0l7LqQR1Ro9r2xOSGdQPnAa3j
 cJDd0OEJ0x3wB3mc7uvZNgZhepH+Ie0Aa0vsJ5OSRwVo5AlkCKqLVNSuxtA1ZroCyIgJGdxQbvC
 gBiWrUKubDDP5TpEgVJtSm4I=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f830a218595308d5;
	Fri, 18 Dec 2026 18:05:25 +0000
X-Mizu-Trace-ID: f830a218595308d5
X-Migadu-Flow: FLOW_OUT
Message-ID: <d4e9fd27-4184-484f-84e9-e3126b9c6b44@linux.dev>
Date: Fri, 18 Dec 2026 18:05:23 +0000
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
Subject: Re: [PATCH net-next 3/8] sfc: drop redundant nic_ts_enabled
 initialisation
To: Alex Austin <alex.austin@amd.com>, Andy Moreton <andy.moreton@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-net-drivers@amd.com
References: <20261217-sfc_extts_upstream-v1-0-ea14ecbedc61@amd.com>
 <20261217-sfc_extts_upstream-v1-3-ea14ecbedc61@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261217-sfc_extts_upstream-v1-3-ea14ecbedc61@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 21:52, Alex Austin wrote:
> efx_ptp_probe() allocates struct efx_ptp_data with kzalloc_obj(), so
> nic_ts_enabled is already false. Secondly, since the ptp clock is
> already registered, userspace can issue PTP_CLK_REQ_PPS to set
> nic_ts_enabled. Disabling nic_ts_enabled afterwards silently discards
> events for a consumer that had successfully enabled them. Drop the
> assignment.
> 
> Signed-off-by: Alex Austin <alex.austin@amd.com>
> Reviewed-by: Andy Moreton <andy.moreton@amd.com>
> ---
>   drivers/net/ethernet/sfc/ptp.c | 2 --
>   1 file changed, 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
> index 9325d5ff4164..3e4d112ce284 100644
> --- a/drivers/net/ethernet/sfc/ptp.c
> +++ b/drivers/net/ethernet/sfc/ptp.c
> @@ -1674,8 +1674,6 @@ int efx_ptp_probe(struct efx_nic *efx, struct efx_channel *channel)
>   	if (rc)
>   		goto fail3;
>   
> -	ptp->nic_ts_enabled = false;
> -
>   	return 0;
>   
>   fail3:
> 

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
