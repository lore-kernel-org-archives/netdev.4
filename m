Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618043;
	b=b4ZCW/GykjkM+au5IRg3KnKeSHn8pI4wB0XF0p4xJq+XJUOMhEzErPuGHXHyV3+qm30z
	 qBVULm2NHxbPVVYAAMZcxArOZtszpzZVwkExkD9NZAOI8QBNWNuzJKKaBf98X/LTXIKvI
	 Wts6Sd4ZV40apcxr7UCJmnmsOUXKwtgdhFzechihDemXKgbK0sWrIbsoLmI5GQdZ1J+Vr
	 tHAC0FEW9AGeGnDlB1dntcANvzj45fXBVO32zLi7ga7OdYn3woAHkqiSFcOMvPCzrBzKC
	 tuYSUUfq/t2P1QQk/4Pl4P3ROYUg1ndZtvjYBy1SyF1fxUkC79uqvggRilQ0XSHeh7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618043;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vCnT41KexIRHg/UK127xazuGEHeehmLK6aGI3JoUbcQ=;
	b=Qor9t/cgp8QIM9IyZDzyWWkyq17bWLnTeEtvWNEX7scFrlfn/PGsKY9y1v7zfmh+dO8u
	 aAwgjHshqKGXwWTMQGQGJ+ckTuW+uEdfTIvPwFjxzC+Z8lp8N9YBl9YOnnS6vPV2+HgqV
	 uImv3OtDiW6ANx0AEZCXYFvi6fyqKuaWOuo9v/6qoBftCQ2HsdXDwl1NZW/OXyU235bBK
	 yL77NibkZEpS3YRIrbdfd2krF0NKBctcUQ2MIxy+7CZMiR1iphArYlebKSQpxmjMpJlaW
	 edMkruXvS71faTQ+cAISkMW/lXboZ+FFb64i4cbNJ2nSKWr4l8SkOO1oklXaDj4MvvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rxqQi3Km;
	arc=none smtp.remote-ip=95.215.58.118
Received: from mta1.migadu.com (out-118.mta1.migadu.com [95.215.58.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AAD606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57AAD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rxqQi3Km
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DqGKUsH7JlqwH8QdKl3nGRfXLusRq0iThV5/k4WI3Lo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797618040; v=1; x=1798222840;
 b=rxqQi3Km7kaJkka/zt1W5h9Z0wrmT9RgKru4AmqmTT8aHuK7lVsDOvDSTFem8/a9IE+fxNwN
 M+2kqmL4HwxcGLs87VHf0JtL/mhWizumeqjL5Gjn1zw6t++pLCRh9sNP1vazJ4YR1Vl6TVgOtj/
 gZ5w4xrekfSPy4kMmaie7B8Y=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 487b6b39c75b3ee2;
	Fri, 18 Dec 2026 18:20:35 +0000
X-Mizu-Trace-ID: 487b6b39c75b3ee2
X-Migadu-Flow: FLOW_OUT
Message-ID: <bdfe9cb7-cc38-4d52-a8a1-c185ba6dad3e@linux.dev>
Date: Fri, 18 Dec 2026 18:20:30 +0000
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
Subject: Re: [PATCH net-next 7/8] sfc: support external timestamping
To: Alex Austin <alex.austin@amd.com>, Andy Moreton <andy.moreton@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-net-drivers@amd.com
References: <20261217-sfc_extts_upstream-v1-0-ea14ecbedc61@amd.com>
 <20261217-sfc_extts_upstream-v1-7-ea14ecbedc61@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261217-sfc_extts_upstream-v1-7-ea14ecbedc61@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 21:52, Alex Austin wrote:
> Add support for the external timestamping pin. Support EXTTS enablement
> and pass HW_PPS MCDI events to the PTP core.
> 
> Signed-off-by: Alex Austin <alex.austin@amd.com>
> Reviewed-by: Andy Moreton <andy.moreton@amd.com>
> ---
>   drivers/net/ethernet/sfc/mcdi.c |   1 +
>   drivers/net/ethernet/sfc/ptp.c  | 147 +++++++++++++++++++++++++++++++++++-----
>   2 files changed, 131 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/net/ethernet/sfc/mcdi.c b/drivers/net/ethernet/sfc/mcdi.c
> index a8ddacd6b8d4..afb0b225ea62 100644
> --- a/drivers/net/ethernet/sfc/mcdi.c
> +++ b/drivers/net/ethernet/sfc/mcdi.c
> @@ -1337,6 +1337,7 @@ void efx_mcdi_process_event(struct efx_channel *channel,
>   		/* MAC stats are gather lazily.  We can ignore this. */
>   		break;
>   	case MCDI_EVENT_CODE_PTP_PPS:
> +	case MCDI_EVENT_CODE_HW_PPS:
>   		efx_ptp_event(efx, event);
>   		break;
>   	case MCDI_EVENT_CODE_PTP_TIME:
> diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
> index 692a6b14ba9c..9c33df719aff 100644
> --- a/drivers/net/ethernet/sfc/ptp.c
> +++ b/drivers/net/ethernet/sfc/ptp.c
> @@ -272,9 +272,11 @@ struct efx_ptp_rxfilter {
>    * @phc_lock: Serializes PHC commands and synchronization, and protects
>    *	      @current_adjfreq
>    * @phc_clock_info: Registration structure for phc device
> + * @pin_config: Description of the pin exposed through @phc_clock_info
>    * @pps_work: pps work task for handling pps events
>    * @pps_workwq: pps work queue
>    * @nic_ts_enabled: Flag indicating if NIC generated TS events are handled
> + * @hw_pps_requested: Set when EXTTS has been requested through the PHC.
>    * @txbuf: Buffer for use when transmitting (PTP) packets to MC (avoids
>    *         allocations in main data path).
>    * @good_syncs: Number of successful synchronisations.
> @@ -330,9 +332,11 @@ struct efx_ptp_data {
>   	struct ptp_clock *phc_clock;
>   	struct mutex phc_lock;
>   	struct ptp_clock_info phc_clock_info;
> +	struct ptp_pin_desc pin_config;
>   	struct work_struct pps_work;
>   	struct workqueue_struct *pps_workwq;
>   	bool nic_ts_enabled;
> +	bool hw_pps_requested;
>   	efx_dword_t txbuf[MCDI_TX_BUF_LEN(MC_CMD_PTP_IN_TRANSMIT_LENMAX)];
>   
>   	unsigned int good_syncs;
> @@ -356,6 +360,8 @@ static int efx_phc_settime(struct ptp_clock_info *ptp,
>   			   const struct timespec64 *e_ts);
>   static int efx_phc_enable(struct ptp_clock_info *ptp,
>   			  struct ptp_clock_request *request, int on);
> +static int efx_phc_verify(struct ptp_clock_info *ptp, unsigned int pin,
> +			  enum ptp_pin_function func, unsigned int chan);
>   static int efx_ptp_insert_unicast_filter(struct efx_nic *efx,
>   					 struct sk_buff *skb);
>   
> @@ -814,6 +820,34 @@ static int efx_ptp_disable(struct efx_nic *efx)
>   	return rc;
>   }
>   
> +static int efx_ptp_hw_pps_enable(struct efx_nic *efx, bool enable)
> +{
> +	MCDI_DECLARE_BUF(inbuf, MC_CMD_PTP_IN_PPS_ENABLE_LEN);
> +	struct efx_ptp_data *ptp_data = efx->ptp_data;
> +	MCDI_DECLARE_BUF_ERR(outbuf);
> +	int rc;
> +
> +	lockdep_assert_held(&ptp_data->phc_lock);
> +
> +	/* The function that registered the PTP clock owns PPS input */
> +	if (!ptp_data->phc_clock)
> +		return -EPERM;
> +
> +	MCDI_SET_DWORD(inbuf, PTP_IN_OP, MC_CMD_PTP_OP_PPS_ENABLE);
> +	MCDI_SET_DWORD(inbuf, PTP_IN_PPS_ENABLE_OP,
> +		       enable ? MC_CMD_PTP_ENABLE_PPS : MC_CMD_PTP_DISABLE_PPS);
> +
> +	rc = efx_mcdi_rpc_quiet(efx, MC_CMD_PTP, inbuf, sizeof(inbuf),
> +				outbuf, sizeof(outbuf), NULL);
> +	rc = (rc == -EALREADY) ? 0 : rc;
> +	if (rc)
> +		efx_mcdi_display_error(efx, MC_CMD_PTP,
> +				       MC_CMD_PTP_IN_PPS_ENABLE_LEN,
> +				       outbuf, sizeof(outbuf), rc);
> +
> +	return rc;
> +}
> +
>   static void efx_ptp_deliver_rx_queue(struct sk_buff_head *q)
>   {
>   	struct sk_buff *skb;
> @@ -1544,19 +1578,21 @@ static void efx_ptp_cleanup_worker(struct work_struct *work)
>   }
>   
>   static const struct ptp_clock_info efx_phc_clock_info = {
> -	.owner		= THIS_MODULE,
> -	.name		= "sfc",
> -	.max_adj	= MAX_PPB,
> -	.n_alarm	= 0,
> -	.n_ext_ts	= 0,
> -	.n_per_out	= 0,
> -	.n_pins		= 0,
> -	.pps		= 1,
> -	.adjfine	= efx_phc_adjfine,
> -	.adjtime	= efx_phc_adjtime,
> -	.gettime64	= efx_phc_gettime,
> -	.settime64	= efx_phc_settime,
> -	.enable		= efx_phc_enable,
> +	.owner			= THIS_MODULE,
> +	.name			= "sfc",
> +	.max_adj		= MAX_PPB,
> +	.n_alarm		= 0,
> +	.n_ext_ts		= 1,
> +	.n_per_out		= 0,
> +	.n_pins			= 1,
> +	.pps			= 1,
> +	.supported_extts_flags	= PTP_RISING_EDGE | PTP_STRICT_FLAGS,
> +	.adjfine		= efx_phc_adjfine,
> +	.adjtime		= efx_phc_adjtime,
> +	.gettime64		= efx_phc_gettime,
> +	.settime64		= efx_phc_settime,
> +	.enable			= efx_phc_enable,
> +	.verify			= efx_phc_verify,
>   };
>   
>   /* Register a PHC, if this is the function that owns the clock */
> @@ -1575,6 +1611,13 @@ static int efx_phc_init(struct efx_nic *efx)
>   		return -ENOMEM;
>   
>   	ptp->phc_clock_info = efx_phc_clock_info;
> +
> +	strscpy(ptp->pin_config.name, "pps_in");
> +	ptp->pin_config.index = 0;
> +	ptp->pin_config.func = PTP_PF_EXTTS;
> +	ptp->pin_config.chan = 0;
> +	ptp->phc_clock_info.pin_config = &ptp->pin_config;
> +
>   	phc_clock = ptp_clock_register(&ptp->phc_clock_info,
>   				       &efx->pci_dev->dev);
>   	if (IS_ERR_OR_NULL(phc_clock)) {
> @@ -1946,6 +1989,35 @@ static void ptp_event_pps(struct efx_nic *efx, struct efx_ptp_data *ptp)
>   		queue_work(ptp->pps_workwq, &ptp->pps_work);
>   }
>   
> +static void ptp_event_hw_pps(struct efx_nic *efx, struct efx_ptp_data *ptp)
> +{
> +	struct ptp_clock_event ptp_evt = {};
> +	u32 nic_major, nic_minor;
> +	ktime_t kt;
> +
> +	if (!READ_ONCE(ptp->hw_pps_requested))
> +		return;
> +
> +	/* HW PPS timestamp needs to be reconstructed from two fragments */
> +	if (ptp->evt_frag_idx != 2) {
> +		if (net_ratelimit())
> +			netif_err(efx, hw, efx->net_dev,
> +				  "PTP unexpected HW PPS event length: got %d expected 2\n",
> +				  ptp->evt_frag_idx);
> +		return;
> +	}
> +
> +	nic_major = EFX_QWORD_FIELD(ptp->evt_frags[0], MCDI_EVENT_DATA);
> +	nic_minor = EFX_QWORD_FIELD(ptp->evt_frags[1], MCDI_EVENT_DATA);
> +
> +	kt = ptp->nic_to_kernel_time(nic_major, nic_minor,
> +				     ptp->ts_corrections.pps_in);
> +	ptp_evt.type = PTP_CLOCK_EXTTS;
> +	ptp_evt.index = 0;
> +	ptp_evt.timestamp = ktime_to_ns(kt);
> +	ptp_clock_event(ptp->phc_clock, &ptp_evt);
> +}
> +
>   void efx_ptp_event(struct efx_nic *efx, efx_qword_t *ev)
>   {
>   	struct efx_ptp_data *ptp = efx->ptp_data;
> @@ -1975,6 +2047,9 @@ void efx_ptp_event(struct efx_nic *efx, efx_qword_t *ev)
>   		case MCDI_EVENT_CODE_PTP_PPS:
>   			ptp_event_pps(efx, ptp);
>   			break;
> +		case MCDI_EVENT_CODE_HW_PPS:
> +			ptp_event_hw_pps(efx, ptp);
> +			break;
>   		default:
>   			netif_err(efx, hw, efx->net_dev,
>   				  "PTP unknown event %d\n", code);
> @@ -2203,11 +2278,37 @@ static int efx_phc_enable(struct ptp_clock_info *ptp,
>   	struct efx_ptp_data *ptp_data = container_of(ptp,
>   						     struct efx_ptp_data,
>   						     phc_clock_info);
> -	if (request->type != PTP_CLK_REQ_PPS)
> -		return -EOPNOTSUPP;
> +	int rc = 0;
>   
> -	WRITE_ONCE(ptp_data->nic_ts_enabled, !!enable);
> -	return 0;
> +	switch (request->type) {
> +	case PTP_CLK_REQ_PPS:
> +		WRITE_ONCE(ptp_data->nic_ts_enabled, !!enable);
> +		break;
> +	case PTP_CLK_REQ_EXTTS:
> +		mutex_lock(&ptp_data->phc_lock);
> +		rc = efx_ptp_hw_pps_enable(ptp_data->efx, !!enable);
> +		if (!rc)
> +			WRITE_ONCE(ptp_data->hw_pps_requested, !!enable);
> +		mutex_unlock(&ptp_data->phc_lock);
> +		break;
> +	default:
> +		rc = -EOPNOTSUPP;
> +		break;
> +	}
> +
> +	return rc;
> +}
> +
> +static int efx_phc_verify(struct ptp_clock_info *ptp, unsigned int pin,
> +			  enum ptp_pin_function func, unsigned int chan)
> +{
> +	switch (func) {
> +	case PTP_PF_NONE:
> +	case PTP_PF_EXTTS:
> +		return 0;
> +	default:
> +		return -EOPNOTSUPP;
> +	}
>   }
>   
>   static const struct efx_channel_type efx_ptp_channel_type = {
> @@ -2233,11 +2334,23 @@ void efx_ptp_defer_probe_with_channel(struct efx_nic *efx)
>   
>   void efx_ptp_start_datapath(struct efx_nic *efx)
>   {
> +	struct efx_ptp_data *ptp = efx->ptp_data;
> +
>   	if (efx_ptp_restart(efx))
>   		netif_err(efx, drv, efx->net_dev, "Failed to restart PTP.\n");
>   	/* re-enable timestamping if it was previously enabled */
>   	if (efx->type->ptp_set_ts_sync_events)
>   		efx->type->ptp_set_ts_sync_events(efx, true, true);
> +
> +	if (!ptp)
> +		return;
> +
> +	/* MC PPS state is lost across a reset, so re-arm it here */
> +	mutex_lock(&ptp->phc_lock);
> +	if (ptp->hw_pps_requested && efx_ptp_hw_pps_enable(efx, true))
> +		netif_err(efx, drv, efx->net_dev,
> +			  "Failed to restore HW PPS events\n");
> +	mutex_unlock(&ptp->phc_lock);
>   }
>   
>   void efx_ptp_stop_datapath(struct efx_nic *efx)
> 

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
