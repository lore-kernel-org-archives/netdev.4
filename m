Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617333;
	b=QunP4+HTHMuG+Yrdue82HuexCvVFr39Dkk0MLP+ygxks9WRQm7Ai4KXU4uS/jcOFHy4X
	 93R3fbsOBM4JsEQM0hOBPv2Ivq+MFV32eMHmdJkYZ+lxvAWugjEHOPKahg3Jf1d5EW8R1
	 UJPt2L9/YpVThbhFuHzwnY7bm8p1dEvGsH2MJKIOE6KwJgI+homSJpPkGVC9rSgKgkqwr
	 rbHonXopa4VaR7/QUhdXycQypIsBKySWWvMJ3DL4crBqJekJtx2Ryctp/D9FJHWuakGuW
	 iU5Bdtu0gvO7pY561KnPZ78lVepb1ZioJ69iy15vNyCU7sPefHLmHMj3NZXUy5y0aug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617333;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=v6/cezVzKU9VjkDGKOay602n+2ePlrQPx65LNmkKGSw=;
	b=k3IgZHkNjyD2sRbGlkPXhrQf/D5jZvVwjf1pfT+s+9RGmDtIg/Xf8G514jrRtEAzdOJF
	 BA6e0yz8sQw8SrNHoEWsz7V6f4YU5oeyLYKpkcxjvDkG5oJp85VrDElJGboWOchn5c0Ro
	 yAvpBHqwXFbdmtsvhKWYdZTnDQBP+GPBanEGaPz2ZGgHgkJ1fszk269NvICtBAdz/LTEC
	 Ngyeo4KcTKDos3SFk1oL9hamflyol3XBn4GA69ep+EqGQSM+3N09S82MuCBf5qL7xOSHg
	 HI0vjSvIo3nRRSn/4HkfjLasc9tPJ4Bp0WWDPt7dmiJLVpHWYxOEwd5sBdg+tgI+TBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xbW3qz61;
	arc=none smtp.remote-ip=91.218.175.175
Received: from mta0.migadu.com (out-175.mta0.migadu.com [91.218.175.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B781606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B781606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xbW3qz61
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=o9eoAwMrVco4RU5ACOCuDoilm/fGPdDprvLia1t0cZ8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797617330; v=1; x=1798222130;
 b=xbW3qz61rR414F8im1Z7cDvMpkgtTatxRVhi9rzhwWJkzPIZ3tBwYKAPp/2reJuTvrruencQ
 bn00/W2L/UAElGSSsE+gDkF+QsnCBMlKwCN8b9yY4tI8pkL1vpRLEP/DAeWWuALsO5QKn78Fr+P
 YvZYbICCmVvMpIFJjTQKo0Fo=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d7643a3775a7157a;
	Fri, 18 Dec 2026 18:08:50 +0000
X-Mizu-Trace-ID: d7643a3775a7157a
X-Migadu-Flow: FLOW_OUT
Message-ID: <d19c1cf5-1c84-4b11-9080-d98ca5312542@linux.dev>
Date: Fri, 18 Dec 2026 18:08:45 +0000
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
Subject: Re: [PATCH net-next 5/8] sfc: remove handling for PTP_FAULT events
To: Alex Austin <alex.austin@amd.com>, Andy Moreton <andy.moreton@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-net-drivers@amd.com
References: <20261217-sfc_extts_upstream-v1-0-ea14ecbedc61@amd.com>
 <20261217-sfc_extts_upstream-v1-5-ea14ecbedc61@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261217-sfc_extts_upstream-v1-5-ea14ecbedc61@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 21:52, Alex Austin wrote:
> EF10 firmware does not send MCDI_EVENT_CODE_PTP_FAULT, so the handling
> for it is dead code and is safe to remove.
> 
> Signed-off-by: Alex Austin <alex.austin@amd.com>
> Reviewed-by: Andy Moreton <andy.moreton@amd.com>
> ---
>   drivers/net/ethernet/sfc/mcdi.c |  1 -
>   drivers/net/ethernet/sfc/ptp.c  | 36 ------------------------------------
>   2 files changed, 37 deletions(-)
> 
> diff --git a/drivers/net/ethernet/sfc/mcdi.c b/drivers/net/ethernet/sfc/mcdi.c
> index b806d3d90c42..a8ddacd6b8d4 100644
> --- a/drivers/net/ethernet/sfc/mcdi.c
> +++ b/drivers/net/ethernet/sfc/mcdi.c
> @@ -1336,7 +1336,6 @@ void efx_mcdi_process_event(struct efx_channel *channel,
>   	case MCDI_EVENT_CODE_MAC_STATS_DMA:
>   		/* MAC stats are gather lazily.  We can ignore this. */
>   		break;
> -	case MCDI_EVENT_CODE_PTP_FAULT:
>   	case MCDI_EVENT_CODE_PTP_PPS:
>   		efx_ptp_event(efx, event);
>   		break;
> diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
> index 14b8a6b34379..361dc6d923ae 100644
> --- a/drivers/net/ethernet/sfc/ptp.c
> +++ b/drivers/net/ethernet/sfc/ptp.c
> @@ -231,8 +231,6 @@ struct efx_ptp_rxfilter {
>    * @workwq: Work queue for processing pending PTP operations
>    * @work: Work task
>    * @cleanup_work: Work task for periodic cleanup
> - * @reset_required: A serious error has occurred and the PTP task needs to be
> - *                  reset (disable, enable).
>    * @rxfilters_mcast: Receive filters for multicast PTP packets
>    * @rxfilters_ucast: Receive filters for unicast PTP packets
>    * @config: Current timestamp configuration
> @@ -299,7 +297,6 @@ struct efx_ptp_data {
>   	struct workqueue_struct *workwq;
>   	struct work_struct work;
>   	struct delayed_work cleanup_work;
> -	bool reset_required;
>   	struct list_head rxfilters_mcast;
>   	struct list_head rxfilters_ucast;
>   	struct kernel_hwtstamp_config config;
> @@ -1451,8 +1448,6 @@ static int efx_ptp_start(struct efx_nic *efx)
>   	struct efx_ptp_data *ptp = efx->ptp_data;
>   	int rc;
>   
> -	ptp->reset_required = false;
> -
>   	rc = efx_ptp_insert_multicast_filters(efx);
>   	if (rc)
>   		return rc;
> @@ -1521,12 +1516,6 @@ static void efx_ptp_worker(struct work_struct *work)
>   	struct sk_buff *skb;
>   	struct sk_buff_head tempq;
>   
> -	if (ptp_data->reset_required) {
> -		efx_ptp_stop(efx);
> -		efx_ptp_start(efx);
> -		return;
> -	}
> -
>   	__skb_queue_head_init(&tempq);
>   	efx_ptp_process_events(efx, &tempq);
>   
> @@ -1951,28 +1940,6 @@ int efx_ptp_get_ts_config(struct efx_nic *efx,
>   	return 0;
>   }
>   
> -static void ptp_event_failure(struct efx_nic *efx, int expected_frag_len)
> -{
> -	struct efx_ptp_data *ptp = efx->ptp_data;
> -
> -	netif_err(efx, hw, efx->net_dev,
> -		"PTP unexpected event length: got %d expected %d\n",
> -		ptp->evt_frag_idx, expected_frag_len);
> -	ptp->reset_required = true;
> -	queue_work(ptp->workwq, &ptp->work);
> -}
> -
> -static void ptp_event_fault(struct efx_nic *efx, struct efx_ptp_data *ptp)
> -{
> -	int code = EFX_QWORD_FIELD(ptp->evt_frags[0], MCDI_EVENT_DATA);
> -	if (ptp->evt_frag_idx != 1) {
> -		ptp_event_failure(efx, 1);
> -		return;
> -	}
> -
> -	netif_err(efx, hw, efx->net_dev, "PTP error %d\n", code);
> -}
> -
>   static void ptp_event_pps(struct efx_nic *efx, struct efx_ptp_data *ptp)
>   {
>   	if (READ_ONCE(ptp->nic_ts_enabled))
> @@ -2008,9 +1975,6 @@ void efx_ptp_event(struct efx_nic *efx, efx_qword_t *ev)
>   	if (!MCDI_EVENT_FIELD(*ev, CONT)) {
>   		/* Process resulting event */
>   		switch (code) {
> -		case MCDI_EVENT_CODE_PTP_FAULT:
> -			ptp_event_fault(efx, ptp);
> -			break;
>   		case MCDI_EVENT_CODE_PTP_PPS:
>   			ptp_event_pps(efx, ptp);
>   			break;
> 

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
