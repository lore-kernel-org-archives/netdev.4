Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795872398;
	b=r6JhdsOTMmYVGn0KkFfUkhoQQXM0oDlUK6HbAAmWGqQk2Z5QfOKvNm837HI7HfDM6YUq
	 rW8JpVjxGBqDVolfa8GQzezhUkVtf0CbmfkInXCCuVZNmRfBWrTdywaSeGWBdmq5OcN8Y
	 6E8dJNC6wCTy9iflTL/SEgTEZ/tVTozj4i+4fJ6FBfUvowKw5JKpbIDPYZfDMG5RfuM1+
	 XyldVMrTQfXnQXRSt+ut3QKoOBQAeC+dLEEWjArCRE+vPAK/MIPbytMecGfaiqqMzzpW1
	 K/Q3GtRuKxPA2BWTk5ttMKylaSzwKJzuDW+1nDEEaqZfLFrfQBVjG4HC1JkFf7eG33w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795872398;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Dh4Oh9I1GeCcuTAFQ3ynNlMPqbFNWdkkU/SHOgGCAqk=;
	b=GUy1joDG8lJo150Uj+mm+wwCpzqFhkC+O3h2ctBOA/8DLeSVhoUfkaErEYkI00y8BYVN
	 3J/PjvwX3vwvDM5dPIBq9r1d1GI0T8mYLCkACD70uFpVDvcekpwL1XQA18nxeQuGeChWa
	 zhClzSkoOrOJpQ3pVmqnh9LmqNAxAev7/X66DRBQ6zFuVFBMaXkne44pB8b3HomgHUFVO
	 6E49zkwpjaRVGI0oWeOE0RZ8t9E5dQfYcjT0HbtXM9WiYThyuk/ACS+IiJ8Hiqbos+a5D
	 k5Ag/dXxkv+vdY+G3yXlENcdT6H8be3QT/ed5K1bsb8ECXx2Q/fIQdkmLh/8sXDtHLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IpbRbOii;
	arc=none smtp.remote-ip=91.218.175.131
Received: from mta0.migadu.com (out-131.mta0.migadu.com [91.218.175.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24FE606A31C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 13:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24FE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IpbRbOii
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mc5C+pGlBFnh+zZ+ikb3wESdpy7oMs7TbURUAq1Tc7U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795872396; v=1; x=1796477196;
 b=IpbRbOiiRwWb+rBmhbZqT709ehnGe9IrHuz4Mww1n+2Kk+NgZr1lt0MyO0b6yvIo5IIGnexD
 bz1emOiWmzSa0yEk54MB4TvdjlL13EqfLtxJezTzXwSwVOlOWAhT0BfPUKoxY78offGl1b8FTlE
 sUAO18q+dq3ZZkbqQZNfD5IE=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id af03c646e90530e6;
	Sat, 28 Nov 2026 13:26:35 +0000
X-Mizu-Trace-ID: af03c646e90530e6
X-Migadu-Flow: FLOW_OUT
Message-ID: <6c1ae0e9-f03b-47d6-b8c7-0e4b2ba225f9@linux.dev>
Date: Sat, 28 Nov 2026 13:26:35 +0000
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
Subject: Re: [PATCH net-next v6 4/6] ionic: map the FEC type through a helper
 in ionic_get_fecparam()
To: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shannon Nelson <sln@onemain.com>
Cc: netdev@vger.kernel.org, Simon Horman <horms@kernel.org>,
 "Nikhil P. Rao" <nikhil.rao@amd.com>, Eric Joyner <eric.joyner@amd.com>,
 Breno Leitao <leitao@debian.org>,
 Arun Kumar Prakash <ArunKumar.Prakash@amd.com>
References: <20261125-ionic-get-fec-stats-v6-0-1ab49c729c00@amd.com>
 <20261125-ionic-get-fec-stats-v6-4-1ab49c729c00@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261125-ionic-get-fec-stats-v6-4-1ab49c729c00@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 25/11/2026 23:22, Brett Creeley wrote:
> From: "Nikhil P. Rao" <nikhil.rao@amd.com>
> 
> ionic_get_fecparam() maps config.fec_type onto the ethtool FEC values
> with a switch that assigns both fec->active_fec and fec->fec in each
> arm.  A later patch gives the two fields distinct sources, which would
> mean duplicating the switch.
> 
> Move the mapping into ionic_fec_type_to_ethtool() and call it once per
> field.  Read config.fec_type once, as the switch did, so the two fields
> cannot be filled from different values while firmware rewrites
> port_info.
> 
> No functional change.
> 
> Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
> Signed-off-by: Eric Joyner <eric.joyner@amd.com>
> Signed-off-by: Brett Creeley <brett.creeley@amd.com>
> ---
>   .../net/ethernet/pensando/ionic/ionic_ethtool.c    | 36 +++++++++++++---------
>   1 file changed, 22 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> index e7262a842eda..312cd3e5e404 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> @@ -424,25 +424,33 @@ static int ionic_set_pauseparam(struct net_device *netdev,
>   	return 0;
>   }
>   
> -static int ionic_get_fecparam(struct net_device *netdev,
> -			      struct ethtool_fecparam *fec)
> +static u32 ionic_fec_type_to_ethtool(u8 fec_type)
>   {
> -	struct ionic_lif *lif = netdev_priv(netdev);
> -
> -	switch (lif->ionic->idev.port_info->config.fec_type) {
> +	switch (fec_type) {
>   	case IONIC_PORT_FEC_TYPE_NONE:
> -		fec->active_fec = ETHTOOL_FEC_OFF;
> -		fec->fec = ETHTOOL_FEC_OFF;
> -		break;
> +		return ETHTOOL_FEC_OFF;
>   	case IONIC_PORT_FEC_TYPE_RS:
> -		fec->active_fec = ETHTOOL_FEC_RS;
> -		fec->fec = ETHTOOL_FEC_RS;
> -		break;
> +		return ETHTOOL_FEC_RS;
>   	case IONIC_PORT_FEC_TYPE_FC:
> -		fec->active_fec = ETHTOOL_FEC_BASER;
> -		fec->fec = ETHTOOL_FEC_BASER;
> -		break;
> +		return ETHTOOL_FEC_BASER;
> +	default:
> +		return 0;
>   	}
> +}

this added helper can also be used in ionic_get_link_ksettings().
no need to respin for this change, but just a possible follow-up

> +
> +static int ionic_get_fecparam(struct net_device *netdev,
> +			      struct ethtool_fecparam *fec)
> +{
> +	struct ionic_port_info *port_info;
> +	struct ionic_lif *lif;
> +	u8 config_fec_type;
> +
> +	lif = netdev_priv(netdev);
> +	port_info = lif->ionic->idev.port_info;
> +	config_fec_type = port_info->config.fec_type;
> +
> +	fec->active_fec = ionic_fec_type_to_ethtool(config_fec_type);
> +	fec->fec = ionic_fec_type_to_ethtool(config_fec_type);
>   
>   	return 0;
>   }
> 

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
