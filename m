Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795872195;
	b=n9h44jnkyPAxnCvVVQBA873VArevByL7lOa0ustjwtC9QU+f21v+2ZOY0oJNM2+6UhE+
	 iGyYSx8nF2AO0RGjwxdcbWCvMlNlXPRXZULq10DpIM31/fzhF2vZ2wV5/HkvJQrC+oD5b
	 h4wz9YLOTA3EHMslEpn0MxFiMETL3PDJZ9/tuSaoFB9php5uTDwy0zyBfJpjI6flXMWe5
	 IJ0Dm4wxl2dFttZsh1V8EJyQV/kigeP0uab29YdqlQeEtN1YOgEXfJ18HzbjKgD0jJkgc
	 YpLSlWKJmlcsI4aGD/lwuGmP24f8sHs6GMX9iCdRKmSxp9sfOKtguk/ad3LU3vBn5qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795872195;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=lpGorgTRVk91CDnXLkJqoFJwgohLj4+And+XNASYoTA=;
	b=bKvmoR+cQTzGYC5OpIVrNukfK2/iL7i/L2876nPi3gE+0h7pYUi71XmDavz/ne3ybBt5
	 kLtjxK2TOzdJYqIxXtwppqSU03WZJyjQqs2Ih68Tw6Wu4ewPzwGHczjk6C4RccttD/ywA
	 lE6n0MQNzk9vrl5NmKs1vC6mqjOgxWV0ixfzHYwC/syckUdz4JRx0QHNxFpB4OoC/OFmm
	 cc9QKKW/gIzJ4D3k6+NXvv8yGYCEUFBQx4bFao2TdlHOk9Cqdg6JMmvDahfwcek44kELe
	 kzA/2CLo3LwQJtvgaBHb48UWTEYxj/vc6nfkfKdTCp7Gmd4+dUSuF+GgH6ibvOa102Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L5VAnRs3;
	arc=none smtp.remote-ip=95.215.58.188
Received: from mta1.migadu.com (out-188.mta1.migadu.com [95.215.58.188])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7FA606A31C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 13:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F7FA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L5VAnRs3
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PECkW6UwtcPNJSpQlEzph6YtBdAbWwz3abm87OWWyNY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795872192; v=1; x=1796476992;
 b=L5VAnRs3rzuxMnbI/exrAPktNfQNBTaiUawJwbVApkrWV/h6Y+zM3HVz3yiKt32VATIAP0f5
 WfKrmJI2EwElKDjD090umaW/fAm114H02wZxFFqsHPBI/CIQg+kJSPwJ60QFjgeNntLmRepVCSw
 rynYQZKFNNPdXQougWo+dti4=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0007a1db20a01af8;
	Sat, 28 Nov 2026 13:23:12 +0000
X-Mizu-Trace-ID: 0007a1db20a01af8
X-Migadu-Flow: FLOW_OUT
Message-ID: <df710e1d-8765-4efb-ae80-56cea8987ee6@linux.dev>
Date: Sat, 28 Nov 2026 13:23:11 +0000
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
Subject: Re: [PATCH net-next v6 3/6] ionic: report the configured FEC mode in
 ethtool_fecparam.fec
To: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Shannon Nelson <sln@onemain.com>
Cc: netdev@vger.kernel.org, Simon Horman <horms@kernel.org>,
 "Nikhil P. Rao" <nikhil.rao@amd.com>, Eric Joyner <eric.joyner@amd.com>,
 Breno Leitao <leitao@debian.org>,
 Arun Kumar Prakash <ArunKumar.Prakash@amd.com>
References: <20261125-ionic-get-fec-stats-v6-0-1ab49c729c00@amd.com>
 <20261125-ionic-get-fec-stats-v6-3-1ab49c729c00@amd.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261125-ionic-get-fec-stats-v6-3-1ab49c729c00@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 25/11/2026 23:22, Brett Creeley wrote:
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
> fec->active_fec still reads config.fec_type; reporting the operational
> mode is a separate change.
> 
> Fixes: e95f922f4c2f ("ionic: implement ethtool set-fec")
> Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
> Signed-off-by: Eric Joyner <eric.joyner@amd.com>
> Signed-off-by: Brett Creeley <brett.creeley@amd.com>
> ---
>   drivers/net/ethernet/pensando/ionic/ionic_ethtool.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> index 16c6e4c9852e..e7262a842eda 100644
> --- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> +++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
> @@ -432,17 +432,18 @@ static int ionic_get_fecparam(struct net_device *netdev,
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
> -
>   	return 0;
>   }
>   
> 
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
