Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617686;
	b=h1yfEfU5fjYSGYJHMEeuEzjATEitLLofnoItBpQdotHAt8lNzbA4PqQ09h47DUk3dMfZ
	 Ssv5TlzxKTOFPMfn0JQMvCW8D7DRJFepkak1DcYvxTqwSCwzPw4f4Q76AkREL0P4MagML
	 Xg25cfAC2Z+xI2O2TVmcNhNbioJvOnOKdo9zQsqh94YC7txUh7weC6IruVCHgj/UXZV+K
	 znIkoFczmyFHUhg83IIs5UUrfQJiemPooKU77icxoyxQ7eB+wTt+rTu4MtD3x5TYGuSeR
	 yf76qCDUE/ImVnJzKLkbPbYO4w74JaUdl5IDsro30aDf9JuFy1G+FaOUsSQSEb5Jswg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617686;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=lihvp68dZs5Tm/826eW4skT3deeHXIXVoEfs9iDDVgs=;
	b=GU43KesyfR8RX3EzXXYAGz+eXI0dqidnUxLvJDx6PiekqMvfjBNXLEs4iTVkGg8IvopO
	 MQEnaENaVdDf7hTunOW7PsJYM2Bp7M04mvpk11Vttd0Lm6U2A4DoXl5bL+7uRGDpQPXxu
	 nwf4UWowHZ6FAzDWoJw1vV03uPPtLBBWe/bHZedofLVG1ZmcVWsqmRiLgLC9fQC259qmF
	 pjJGSXT9Rex3D5Z7NovGMp0wrI2GO/aEkY14uYwtW+UpqE9lMSSImul/9yZ8NKInxc995
	 kEGk/05fJW8N7+4va7Et7nlkC4sVUDrvdB0hmjm65LGeSXx6rgAU6u/EgfrsQB4wAmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PMnb5hXj;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F81606A336
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F81606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PMnb5hXj
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 822144E41A25;
	Fri, 18 Dec 2026 18:14:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 567A96044E;
	Fri, 18 Dec 2026 18:14:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 22E7B103C1455;
	Fri, 18 Dec 2026 19:14:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797617683; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=lihvp68dZs5Tm/826eW4skT3deeHXIXVoEfs9iDDVgs=;
	b=PMnb5hXjrSzbxE5BnpryVifX5/0Dn4g12n7ZAjt7+CW2H4IN8QNxv4QWarvEpyrGqOycNv
	mSk1sWMaWs0g/byllhMgGQATKfEq6pFzLxPKMGpuc61XWLECTRcLH9FfQsLVTSGs6gdny9
	/zNwBYOfRGEFzfLC2RxzgpyIDON08O15ZPqwuEPBo0/VcY4L0kMRM7tFnvYqAIxiciR2vD
	sDw2+Noi6baZvmX7y2hUHJfz1AkulTnuEYeMs22RGmnNIy5WZq/93p1lNjalz39HaS+kjr
	xrBXfcIkeD8WDpT3w61biDTfGP9CKqJhTqYBCDhTFeXLOKTCjs/W9MUXg2lSFw==
Message-ID: <b34cdc08-9ea6-49d5-b7ab-5ce779e0d7da@bootlin.com>
Date: Fri, 18 Dec 2026 19:14:38 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net-next] net: pse-pd: report searching for a PI that
 waits for a PD
To: Piotr Kubik <piotr@kubik.pl>, netdev@vger.kernel.org
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 daniel@makrotopia.org
References: <20261218161229.3766387-1-piotr@kubik.pl>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261218161229.3766387-1-piotr@kubik.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/18/26 17:12, Piotr Kubik wrote:
> Under software power control, the PSE core powers an admin enabled PI
> only once its PD is classified. Until then the PI has no power, and the
> driver reports it as disabled, the same as a PI that is admin disabled.
> IEEE 802.3-2022 30.9.1.1.5 reports "disabled" only for a PI that is
> administratively disabled; an enabled PI that waits for a PD is
> "searching".
> 
> The core keeps the admin state of such a PI, so the driver cannot tell
> the two cases apart. Report searching in the core when the PI is admin
> enabled and the driver reports disabled.
> 
> Signed-off-by: Piotr Kubik <piotr@kubik.pl>
> ---
> Tested on an SDG-9000 board (MediaTek MT7988A, two Si3474 with the
> interrupt support posted for net-next) with Linux 6.18: an enabled PI
> without a PD reports "searching", "disabled" after an admin disable and
> "searching" again after an admin enable;
> a PI with a PD reports "disabled" after an admin disable and
> "delivering power" after an admin enable.

What?

> Not tested on other than si3474 drivers.
> 
>   drivers/net/pse-pd/pse_core.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
> index ae31175921a0..d7cf4de5df8b 100644
> --- a/drivers/net/pse-pd/pse_core.c
> +++ b/drivers/net/pse-pd/pse_core.c
> @@ -1745,6 +1745,15 @@ int pse_ethtool_get_status(struct pse_control *psec,
>   	status->podl_pw_status = pw_status.podl_pw_status;
>   	status->c33_pw_status = pw_status.c33_pw_status;
>   
> +	/* Under software power control, an admin enabled PI keeps its power
> +	 * off until a PD is classified, so the driver cannot tell it from a
> +	 * PI that is admin disabled.
> +	 */

The comment is hard to read, or maybe it's because its Friday.
I think you can drop it, the code is enough to understand it.
With this you can add my R-by.

> +	if (pi->pw_d && pse_pw_d_is_sw_pw_control(pcdev, pi->pw_d) &&
> +	    pi->admin_state_enabled &&
> +	    status->c33_pw_status == ETHTOOL_C33_PSE_PW_D_STATUS_DISABLED)
> +		status->c33_pw_status = ETHTOOL_C33_PSE_PW_D_STATUS_SEARCHING;
> +
>   	if (ops->pi_get_ext_state) {
>   		struct pse_ext_state_info ext_state_info = {0};
>   

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

