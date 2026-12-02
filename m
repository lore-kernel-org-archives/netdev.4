Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219376;
	b=D/Q7IsSrx+93okUfUcdKG3vFclCCEHaaWHnXfMam3+uE88uETntCFiqoLXW0Gn8XTKT3
	 NLbx+F2+HbYnZoCci2RfqCFnJm6JYjJ5W0rWYsInKdFqKDcVuqihlss6y6RNxZxbtscwj
	 Y2RY4HumCruKxhNXs2qkKaAWH7zK83QV8Ly9jPQhGg92pNOoMFfkeHiRORHI0gZoe6ond
	 AEofgHMGVLCXeWdSAZsJFMpuWXyoKTTBxSNlQe6NUw5wY3/6x4ZtosxSu3BRqzyp68q0c
	 S2PfiDs4PA+QP/ETtLmQdMQzRTvKi8VrikiRO8lGoKha6n+m+FBeD5VSRQvTK5UgsHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219376;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=x6BNKWz3Ai2zn96P0sOT8dDnI2i3XiNvYDMsKWKt/rM=;
	b=zVyMPa+ckmsxEGWc0lTEoP3x8B9Zy18ry7C6fxlFhX5cAUc2SWDFhl9Mj7o6Ul9n5nkd
	 XPEPWEOUMJYNIKEHxKPRtt6zy0zd6l4MIUO95vn0u+zfg5j3PqT1eTVuNTPNxwB+WvQVu
	 xetn5/GnWX4CT/iso0eDLGdmxPX4R0KkJ1CVtTZlqKmwcECmq0dpzrLmO2uf2/BsWbefr
	 A31Su61CKEEoWYl5fStCZB5zWa91RUdnhDo8L6DzTWLbXA5H/kMzADQRfBJerw9JJY0PC
	 tFUIVCx1DlU4ZlXSWn1Qt8riaTCpucGFdUqW+ew0Bed27gRv4sDnF4Sbh0XXwNSrGXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CM1LVYjX;
	arc=none smtp.remote-ip=91.218.175.74
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC2E60A2607
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 13:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC2E60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CM1LVYjX
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pfQnytwNAXg3j3T09iJuI6XVt2etyPn462fhJ4/Y3x8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796219374; v=1; x=1796824174;
 b=CM1LVYjXkx1C2G2e8dAFPtcyWbnH+qG1eYGXBuOQwDWIbPD1OI9+ORii8PylOssze73eQXln
 tyhyXxTUUVKoFhFFt1rK9RJAAiv99BNJt3LnamFxSMjehkxXdRsRpeL+q5mgZOFAyyXkZCDcgQx
 0wH+pefi5/1nEe7Orw2Wjdmg=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3f0dc8a8609e9286;
	Wed, 02 Dec 2026 13:49:34 +0000
X-Mizu-Trace-ID: 3f0dc8a8609e9286
X-Migadu-Flow: FLOW_OUT
Message-ID: <507a89c7-7976-4bd2-90ce-80970ad7fca6@linux.dev>
Date: Wed, 2 Dec 2026 13:49:33 +0000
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
Subject: Re: [PATCH net-next v7 4/6] ionic: map the FEC type through a helper
 in ionic_get_fecparam()
To: Eric Joyner <eric.joyner@amd.com>, netdev@vger.kernel.org
Cc: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, "Nikhil P. Rao" <nikhil.rao@amd.com>,
 Eric Dumazet <edumazet@kernel.org>
References: <20261130-ionic-get-fec-stats-v7-0-730c1672f561@amd.com>
 <20261130-ionic-get-fec-stats-v7-4-730c1672f561@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261130-ionic-get-fec-stats-v7-4-730c1672f561@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 06:48, Eric Joyner wrote:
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
>   .../net/ethernet/pensando/ionic/ionic_ethtool.c    | 38 +++++++++++++---------
>   1 file changed, 23 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> index 0627e4e171a8..9f0af298c8db 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> @@ -424,28 +424,36 @@ static int ionic_set_pauseparam(struct net_device *netdev,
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
> +
> +static int ionic_get_fecparam(struct net_device *netdev,
> +			      struct ethtool_fecparam *fec)
> +{
> +	struct ionic_port_info *port_info;
> +	struct ionic_lif *lif;
> +	u8 config_fec_type;
>   
> -	if (lif->ionic->idev.port_info->config.an_enable)
> +	lif = netdev_priv(netdev);
> +	port_info = lif->ionic->idev.port_info;
> +	config_fec_type = port_info->config.fec_type;
> +
> +	fec->active_fec = ionic_fec_type_to_ethtool(config_fec_type);
> +	if (port_info->config.an_enable)
>   		fec->fec = ETHTOOL_FEC_AUTO;
> +	else
> +		fec->fec = ionic_fec_type_to_ethtool(config_fec_type);
>   
>   	return 0;
>   }
> 

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
