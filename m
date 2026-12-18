Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617107;
	b=3c8DNqWn1G0VXFWKgmBb0t9gjpmxTzleim1b+VErz7GMRXN4rOztOyEoPwf0UG1BjY5Z
	 cLkzSv/rpLQqzzB13FaYJHrJqtHD/MO2pwzhMK6iRgju9wx9Q6PFsMWEs6aOvLw8rJ+zL
	 2knriRvSowQNL1aLqHOOXiZzqtrPweQIubjKeW4SV5oQc4WbcrCH84vFBkUgfGkaUkSsO
	 6UZfOqxD2wL4t6W0rJElR04OoGF9qTcBJWi1scPpoumYTgLwimwEK1WV7G459QS9vyTW7
	 dH4IMZPLcad7+rbH/88lCV023vn8PNossw/09ectY0vjN7vvbNSreJ6fQnGridKdV7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617107;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tgr9n48ue+oj9QrW6dg4iUb90kh3W9GiFzbSSbzEeaI=;
	b=N+fb4ccTVhNuH15QotMLSPmjW3jPubCPlUeZyXkbXak2iUYVmh9r0If3k71gv2V6uIy/
	 AFGaQ1HF9B4kKHVm8J5fUx6G6/pZ/i77L9DZY9mwAYi0MD3dD7BR5GfgDwiTb7tO18u1x
	 2qCAyNxImyL3yA0zAnAHxvinJr8+69Qw2CdYBv+j4hJLIY9TiuHjwk6gOsDNWBKprPMJz
	 B7EOjGqO7BQ4fjRv5fQQV81utul9iiQeWUJZSa3aO/YgwtgUqjJI2TbzOjmyHvFT7y1FB
	 mIvH4K+NEKagx5TCAKTYnAb/PcKKN3gqedYchqawAIGbhMdFwIJFN4ZDnEQ4HWOQ7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qjVr8sOH;
	arc=none smtp.remote-ip=91.218.175.141
Received: from mta0.migadu.com (out-141.mta0.migadu.com [91.218.175.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C65E606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C65E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qjVr8sOH
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rt9thOdHwvJxgVPOQjU8AzwXcpoy0LQdPAtxY6XFrBk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797617104; v=1; x=1798221904;
 b=qjVr8sOHNoIG88uPHyLy35tC14PSi8NrXcEuY1OM8ZsUU/D32iux1al9gySOd3/ay9jXa2dF
 nvdILsaG71qnweNNYessWqpVga5hkU8SF1D3PHC1iiWwpzirrrgstOj43j31n+MSzhBWeNar4OO
 B//gNL7nPyZPKcLU/T6jet84=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1e23e767bd5a33f3;
	Fri, 18 Dec 2026 18:05:04 +0000
X-Mizu-Trace-ID: 1e23e767bd5a33f3
X-Migadu-Flow: FLOW_OUT
Message-ID: <912c44e3-2b48-4f99-a864-7302a4bb22f7@linux.dev>
Date: Fri, 18 Dec 2026 18:04:59 +0000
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
Subject: Re: [PATCH net-next 2/8] sfc: stop passing a queue ID in
 MC_CMD_PTP_OP_ENABLE
To: Alex Austin <alex.austin@amd.com>, Andy Moreton <andy.moreton@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-net-drivers@amd.com
References: <20261217-sfc_extts_upstream-v1-0-ea14ecbedc61@amd.com>
 <20261217-sfc_extts_upstream-v1-2-ea14ecbedc61@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261217-sfc_extts_upstream-v1-2-ea14ecbedc61@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 21:52, Alex Austin wrote:
> The QUEUE field was used by 5000/6000 series (siena) firmware, but it
> is ignored by 7000 series, 8000 series and X2 firmware. PTP_PPS,
> PTP_FAULT and HW_PPS events are sent to function relative queue 0 of the
> primary function. Stop passing redundant queue ID to ENABLE. No
> functional change.
> 
> Signed-off-by: Alex Austin <alex.austin@amd.com>
> Reviewed-by: Andy Moreton <andy.moreton@amd.com>
> ---
>   drivers/net/ethernet/sfc/ptp.c | 3 ---
>   1 file changed, 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
> index f31e67cfef27..9325d5ff4164 100644
> --- a/drivers/net/ethernet/sfc/ptp.c
> +++ b/drivers/net/ethernet/sfc/ptp.c
> @@ -777,9 +777,6 @@ static int efx_ptp_enable(struct efx_nic *efx)
>   
>   	MCDI_SET_DWORD(inbuf, PTP_IN_OP, MC_CMD_PTP_OP_ENABLE);
>   	MCDI_SET_DWORD(inbuf, PTP_IN_PERIPH_ID, 0);
> -	MCDI_SET_DWORD(inbuf, PTP_IN_ENABLE_QUEUE,
> -		       efx->ptp_data->channel ?
> -		       efx->ptp_data->channel->channel : 0);
>   	MCDI_SET_DWORD(inbuf, PTP_IN_ENABLE_MODE, efx->ptp_data->mode);
>   
>   	rc = efx_mcdi_rpc_quiet(efx, MC_CMD_PTP, inbuf, sizeof(inbuf),
> 
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
