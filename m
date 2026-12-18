Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617563;
	b=4o7atqkx6eRchdjPrhZhZlTN9sxzqOsNU5EMOuH81hxDWBrkM7K5Xe7QyGVL61YOEz/i
	 WBquWRi2GzTeV90N0sunYwRplEhRQvJvmwDJ0d9Ss0uF390oHKo7Rb/qRmdsaKG78nSIG
	 Rf4owtF1jkLK6s723L7f93a1Oy0GoiSGqtHUTFUNyAlyvI77uydLBEbl9KKXi2o2i4oBR
	 J/WmmQo7h3icxq+ajQo9xkpwIYDJeZnS7X6Pc6hqIyoiswF5AngS0EjVJ9lLRwUlms75i
	 pkN/IEnrrdRyOC/mIQf8JEpamFegOHTDAtg+5E6t2BRnF0SXs9ePdcLo8i+kDIf0V/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617563;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9wtiiylzApMKCRQUyrEvruwigxVPcyquCg87HSqCaP4=;
	b=4YAEsMibScDr4jD2L5YPJg+H+IFnxcCbmA2IQiTjKfFmbsOBN0qlKCv4inVOOeebzUqO
	 Jy6NXas9P5jgF0e60q5+f8K61gjFj151aMdbX9P8rbgSJxoMan0TraM27J5I40jCA0UCn
	 yV7ZQnMSuOVyuNDMh320AOJcLwHDJqon3s1ViHDpzwLUa6Hdv/LZcevsrJubAxEZezk0F
	 40TVN0Eq4mALZblxSOtO898eLsJqGaBB0yxejaJWyMBFCMq4RMH4v9+TYU8Wy0cZrp765
	 v4MyDEA3PAVg7fKqZuH9JAz7sxxxq9EGcKBmVnBw/C8+G7hHJMizSmAekj3RBc27LWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tjKpHmBy;
	arc=none smtp.remote-ip=95.215.58.53
Received: from mta1.migadu.com (out-53.mta1.migadu.com [95.215.58.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984A1606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984A1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tjKpHmBy
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=y8xLVwnpYAAy84g8kwBvAQKk53QMWAX8OJa6dnsGMag=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797617560; v=1; x=1798222360;
 b=tjKpHmByPwKtcqoq7rekOtUAPnh1xdMgyGR5TxeAyUEKjSpHY8MoF7imuVKVWAJga/zvIENe
 fbfMmn62Ak1DFtzvqBdZu6hkalmeURfzZiVyeAxJo6GrE8HE1YNkjNpW6T+/YoT1LnKpswsFyyg
 Se1SlZdnfGP7fe6aEIC//IhM=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8eca597852b37a40;
	Fri, 18 Dec 2026 18:12:40 +0000
X-Mizu-Trace-ID: 8eca597852b37a40
X-Migadu-Flow: FLOW_OUT
Message-ID: <5e2310b5-c5e8-4a33-82ad-cd0ed7aad437@linux.dev>
Date: Fri, 18 Dec 2026 18:12:35 +0000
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
Subject: Re: [PATCH net-next 6/8] sfc: deliver PPS events regardless of packet
 timestamping state
To: Alex Austin <alex.austin@amd.com>, Andy Moreton <andy.moreton@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-net-drivers@amd.com
References: <20261217-sfc_extts_upstream-v1-0-ea14ecbedc61@amd.com>
 <20261217-sfc_extts_upstream-v1-6-ea14ecbedc61@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261217-sfc_extts_upstream-v1-6-ea14ecbedc61@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 21:52, Alex Austin wrote:
> efx_ptp_event() drops every event unless a packet timestamping mode has
> been configured via SIOCSHWTSTAMP. PPS events do not depend on packet
> timestamping. Remove the guard so that consumers of clock events do not
> need to enable packet timestamping in order to receive them.
> 
> Signed-off-by: Alex Austin <alex.austin@amd.com>
> Reviewed-by: Andy Moreton <andy.moreton@amd.com>
> ---
>   drivers/net/ethernet/sfc/ptp.c | 3 ---
>   1 file changed, 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
> index 361dc6d923ae..692a6b14ba9c 100644
> --- a/drivers/net/ethernet/sfc/ptp.c
> +++ b/drivers/net/ethernet/sfc/ptp.c
> @@ -1960,9 +1960,6 @@ void efx_ptp_event(struct efx_nic *efx, efx_qword_t *ev)
>   		return;
>   	}
>   
> -	if (!ptp->enabled)
> -		return;
> -
>   	if (ptp->evt_frag_idx == 0) {
>   		ptp->evt_code = code;
>   	} else if (ptp->evt_code != code) {
> 

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
