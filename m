Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219137;
	b=0roQRdZz89g7cH40tkinxt3gDQNZIjwM1rzKIaOh2OMrnBohw6T7QfhioWDeFCLsXcSm
	 jiDCiC1s9BCs+Z5Q06PHNKMtmuTVF36WZXrb3b39GRoMcmTzt4OUA+2ZJ9iemF9aQvRgf
	 y0e+Kt0QC4DNVCIMN3q7r1389d2uByeVnYHdq4y5ZHACPc1Us2yXau24kJBXqE3FX3h+v
	 vgwC5IXnkVQ9Ro+v3MFXtJmPzToSg6qX+ZOXqiNQzewfa9o2I8GTyl9YTsSlm0mUjD4Ox
	 z0vXOOsYi6ChhTEY+QihKpEqUk1mRY1WlIIQBIj31ZsLOmV9iqktcK8/AT5C2B8TVrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219137;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/lBiikXMcX92vkIZ9Kjgw1EPAylkvbqG8eUsPRSFZBw=;
	b=DVmuwRI6XeycVr7nFl/V4ZMZnyRWY7zgzzIKgYdm3tZiBEQc8bMMcEDFfb1BGSvsT940
	 uAbsz5xoj0xL8wjaQNAeYcP2SMcevjHbPIpAAb6DdlIBET1kuRu3QFIuLnuT7ogdRnpSY
	 F8TRoIPmNB48wIXANpOX7z4jAD2BuMU+9xp7sLNC9TklebZRDCz5DCPPQekoxSyh834p2
	 isugtjUX3L5DxGESX5G1H0hRO54UQpHAUT/XrDPnc7SBs2DqJLU2IEmc2qcb+wS8cHWbd
	 RF8LguKUCTRXJNAxkmiu81+ZiC22wUbJ1IzgHcxaaIVXMm0rXpaZN4O6bNe6MmuQCVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OZazVFCq;
	arc=none smtp.remote-ip=95.215.58.56
Received: from mta1.migadu.com (out-56.mta1.migadu.com [95.215.58.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25DA606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 13:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E25DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OZazVFCq
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PzSTBKu9cXaSLJaWMDdkl0O4COlWmO1o0z+KvspcZV4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796219134; v=1; x=1796823934;
 b=OZazVFCq0Iin2hkO1ThE1GiSl+Rkp5KNNHjxAQQx0GWRgbcKu9ivkua7VYx4xKmmF1GyV48K
 l0/bM8EdRVky+N2SgK5nAQEjs8gZMiu0C3S33LwHQWYzHu1HCSAdisZoVUaU01zVFaNNbQagTEe
 tNwUfN6V2fMc6USHBd8e0aII=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ab03a5407479f6e8;
	Wed, 02 Dec 2026 13:45:34 +0000
X-Mizu-Trace-ID: ab03a5407479f6e8
X-Migadu-Flow: FLOW_OUT
Message-ID: <977b64ad-c338-4c3c-8a2c-90ec65c52b47@linux.dev>
Date: Wed, 2 Dec 2026 13:45:32 +0000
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
Subject: Re: [PATCH net-next v7 3/6] ionic: report the configured FEC mode in
 ethtool_fecparam.fec
To: Eric Joyner <eric.joyner@amd.com>, netdev@vger.kernel.org
Cc: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, "Nikhil P. Rao" <nikhil.rao@amd.com>,
 Eric Dumazet <edumazet@kernel.org>
References: <20261130-ionic-get-fec-stats-v7-0-730c1672f561@amd.com>
 <20261130-ionic-get-fec-stats-v7-3-730c1672f561@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261130-ionic-get-fec-stats-v7-3-730c1672f561@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 06:48, Eric Joyner wrote:
> From: "Nikhil P. Rao" <nikhil.rao@amd.com>
> 
> ionic_get_fecparam() fills fec->fec with the constant
> ETHTOOL_FEC_OFF | ETHTOOL_FEC_RS | ETHTOOL_FEC_BASER.  The uAPI defines
> fec as the configured FEC modes, so a port configured for RS reports
> all three:
> 
>    Supported/Configured FEC encodings: Off RS BaseR
> 
> where it should report RS alone.  Take fec->fec from config.fec_type.
> Supported modes belong in ETHTOOL_GLINKSETTINGS, which
> ionic_get_link_ksettings() already fills.
> 
> With autoneg enabled, the FEC mode is selected by the link and
> ionic_set_fecparam() refuses changes, so report ETHTOOL_FEC_AUTO there.
> 
> fec->active_fec still reads config.fec_type; reporting the operational
> mode is a separate change.
> 
> Fixes: e95f922f4c2f ("ionic: implement ethtool set-fec")
> Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
> Signed-off-by: Eric Joyner <eric.joyner@amd.com>
> Signed-off-by: Brett Creeley <brett.creeley@amd.com>
> ---
>   drivers/net/ethernet/pensando/ionic/ionic_ethtool.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> index af16b0081e8c..0627e4e171a8 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> @@ -432,16 +432,20 @@ static int ionic_get_fecparam(struct net_device *netdev,
>   	switch (lif->ionic->idev.port_info->config.fec_type) {
>   	case IONIC_PORT_FEC_TYPE_NONE:
>   		fec->active_fec = ETHTOOL_FEC_OFF;
> +		fec->fec = ETHTOOL_FEC_OFF;
>   		break;
>   	case IONIC_PORT_FEC_TYPE_RS:
>   		fec->active_fec = ETHTOOL_FEC_RS;
> +		fec->fec = ETHTOOL_FEC_RS;
>   		break;
>   	case IONIC_PORT_FEC_TYPE_FC:
>   		fec->active_fec = ETHTOOL_FEC_BASER;
> +		fec->fec = ETHTOOL_FEC_BASER;
>   		break;
>   	}
>   
> -	fec->fec = ETHTOOL_FEC_OFF | ETHTOOL_FEC_RS | ETHTOOL_FEC_BASER;
> +	if (lif->ionic->idev.port_info->config.an_enable)
> +		fec->fec = ETHTOOL_FEC_AUTO;
>   
>   	return 0;
>   }
> 

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
