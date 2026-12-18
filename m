Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618326;
	b=tB2DrTk6c/K+w8tCiLIAdvBGvBxL3W1XhPNWoXeY0luPaaTP9Rw4L9IWXFXAKkp9AY7h
	 MNgshrQIh9kphTuiBG2hwLr18Ea8+OlVybktFNFOtm74zScBbQGXMFUx8JEW1eLCvBSjT
	 MBAWJikvXkErVIK6/AXqTJFSlX58PXm46h67CjFegHbEnvP0tC0L+yl1DEloMoHSenR8D
	 Hm1A69kmLx70BSvgPSgrYxiFSQ+OQs4u5npqBANZn6+Amy++cjooaakA7YvwWO1xinjxA
	 IZGqfozYMTk31zgTgCObsp1YELpPmplCHAjJspPpPH0W6Mhu/Sa4/S9QdgyJqNiOwog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618326;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/LDdHDk2ihPmu1FWMeQ8iRKQENXPm1cme9CydMXdhDI=;
	b=H9cgw60Yaxc3I3jvlr5Q0v6QRe6l9sPfGFlS8ITowsL2ppjRepgrUMex2geFi/klG2Zm
	 V3UcC2jts0QkHHBHKHyeNSU3tWN3aLumf8Q6R6L2vhmD/GUfIUCxcUnrNv7WgB3jldRv+
	 hiFE2Kzv9TsN3mrZj3Y7ykiSHrmKNr9iBQX6EvbYYOiqIm/labj9u0hEn8vOP6JhzlkHP
	 ol7PsL8c/OQArspwfpGcRy9fOE510oQ787HQy8CVhIidl9N+lVduG9oBB1XV+gG6scyHC
	 xMd/MkkeZlescIjsdpfjxEU+ZrI4mOt7jovtChNhDruqAHYy4YQWOPVUOMVXIBTAt6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="ChRph/Zh";
	arc=none smtp.remote-ip=95.215.58.179
Received: from mta1.migadu.com (out-179.mta1.migadu.com [95.215.58.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E828606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E828606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ChRph/Zh
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RLXh9LKpkghB0TJ3vnMmZ5GYps5OpTLtujn5zsRq3PE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797618323; v=1; x=1798223123;
 b=ChRph/Zhe8ogi/JyVwsJX6oiBKPZcrsLndsyrWG5bbRgpU659lWg4xAP4FDbmkOk3PqkLsPM
 KM3+nrniULaZwAc47W8fgvMR368QSiOkzLClp9bzhLNjaqSsj6HvCGjIvc0IApWEfIgBr+jdmI7
 MQxvF1SjlRY926VsMU3iBtz8=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ca498e4584d0c33c;
	Fri, 18 Dec 2026 18:25:20 +0000
X-Mizu-Trace-ID: ca498e4584d0c33c
X-Migadu-Flow: FLOW_OUT
Message-ID: <a33c4ee1-97e0-4b63-8d5b-3d67677af43b@linux.dev>
Date: Fri, 18 Dec 2026 18:25:15 +0000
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
Subject: Re: [PATCH net-next 8/8] sfc: implement gettimex64
To: Alex Austin <alex.austin@amd.com>, Andy Moreton <andy.moreton@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-net-drivers@amd.com
References: <20261217-sfc_extts_upstream-v1-0-ea14ecbedc61@amd.com>
 <20261217-sfc_extts_upstream-v1-8-ea14ecbedc61@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261217-sfc_extts_upstream-v1-8-ea14ecbedc61@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 21:52, Alex Austin wrote:
> Convert efx_phc_gettime() to the gettimex64 callback, taking the pre-
> and post-timestamps around the MCDI call that reads the NIC time. This
> gives PTP_SYS_OFFSET_EXTENDED support.
> 
> Signed-off-by: Alex Austin <alex.austin@amd.com>
> Reviewed-by: Andy Moreton <andy.moreton@amd.com>
> ---
>   drivers/net/ethernet/sfc/ptp.c | 16 +++++++++++-----
>   1 file changed, 11 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
> index 9c33df719aff..f636aa9a001b 100644
> --- a/drivers/net/ethernet/sfc/ptp.c
> +++ b/drivers/net/ethernet/sfc/ptp.c
> @@ -355,7 +355,9 @@ struct efx_ptp_data {
>   
>   static int efx_phc_adjfine(struct ptp_clock_info *ptp, long scaled_ppm);
>   static int efx_phc_adjtime(struct ptp_clock_info *ptp, s64 delta);
> -static int efx_phc_gettime(struct ptp_clock_info *ptp, struct timespec64 *ts);
> +static int efx_phc_gettime(struct ptp_clock_info *ptp,
> +			   struct timespec64 *ts,
> +			   struct ptp_system_timestamp *sts);
>   static int efx_phc_settime(struct ptp_clock_info *ptp,
>   			   const struct timespec64 *e_ts);
>   static int efx_phc_enable(struct ptp_clock_info *ptp,
> @@ -1589,7 +1591,7 @@ static const struct ptp_clock_info efx_phc_clock_info = {
>   	.supported_extts_flags	= PTP_RISING_EDGE | PTP_STRICT_FLAGS,
>   	.adjfine		= efx_phc_adjfine,
>   	.adjtime		= efx_phc_adjtime,
> -	.gettime64		= efx_phc_gettime,
> +	.gettimex64		= efx_phc_gettime,
>   	.settime64		= efx_phc_settime,
>   	.enable			= efx_phc_enable,
>   	.verify			= efx_phc_verify,
> @@ -2223,7 +2225,9 @@ static int efx_phc_adjtime(struct ptp_clock_info *ptp, s64 delta)
>   	return rc;
>   }
>   
> -static int efx_phc_gettime(struct ptp_clock_info *ptp, struct timespec64 *ts)
> +static int efx_phc_gettime(struct ptp_clock_info *ptp,
> +			   struct timespec64 *ts,
> +			   struct ptp_system_timestamp *sts)
>   {
>   	struct efx_ptp_data *ptp_data = container_of(ptp,
>   						     struct efx_ptp_data,
> @@ -2237,9 +2241,11 @@ static int efx_phc_gettime(struct ptp_clock_info *ptp, struct timespec64 *ts)
>   	MCDI_SET_DWORD(inbuf, PTP_IN_OP, MC_CMD_PTP_OP_READ_NIC_TIME);
>   	MCDI_SET_DWORD(inbuf, PTP_IN_PERIPH_ID, 0);
>   
> +	ptp_read_system_prets(sts);
>   	rc = efx_mcdi_rpc(efx, MC_CMD_PTP, inbuf, sizeof(inbuf),
>   			  outbuf, sizeof(outbuf), NULL);
> -	if (rc != 0)
> +	ptp_read_system_postts(sts);
> +	if (rc)
>   		return rc;
>   
>   	kt = ptp_data->nic_to_kernel_time(
> @@ -2262,7 +2268,7 @@ static int efx_phc_settime(struct ptp_clock_info *ptp,
>   	int rc;
>   

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
>   	mutex_lock(&ptp_data->phc_lock);
> -	rc = efx_phc_gettime(ptp, &time_now);
> +	rc = efx_phc_gettime(ptp, &time_now, NULL);
>   	if (!rc) {
>   		delta = timespec64_sub(*e_ts, time_now);
>   		rc = _efx_phc_adjtime(ptp_data, timespec64_to_ns(&delta));
> 
