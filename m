Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986122;
	b=eVQZbhLvZ2uzvkrYg9cE++p6yZzaDFpcXfepLKwkgdlUvP/zGQbQGkR+DhKLJxtEzjD4
	 ZAvxvjnVAwZhy6y6XR4aowHQkRTH4bI9bJ2/0MTsWLNJeHQHVhvwi6+ytjkiGV+18SW/+
	 dbLFTWwfW+rKUKSccPBauSTvH+2k/jh72C75VO/ceeQSNPkv2ofhJVkTPVKRio8P67Pnn
	 2FW72ipvy0cSm9OT5ZzP8WefPy87yhWhcDf0ZnE195dukiPUFIDvGuTTcdRrqa1MMW7j3
	 Xr/fRqEqIrh4POKzmUbeH/LyGHG5rNlspmX5NVaYniWvoj/EX6xi6WdchoRlaku5ZvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986122;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=gEG2N3scfATp1GqAY3tXPVS4B50QoYkujJqZLtRlq20=;
	b=D8bynZL86cDR8q4YWx8QOSKHxi5O7HIiFs3Wf05/A2GSsNe5jJ+aS+r9a0a9vhugLwr9
	 VuFiVhZwkuOfB9BISbnW2ctIj4rzssHXqJqcLYk+zazWFetXJ5eMVd5PEZww24C+DhEMV
	 NAUAvv4WU7kuZruAevpHwOL2ep6/8oP4nykD5SGsUE9+aL1/l5ToCUCuP0zm2+6Zgy5dJ
	 i5dQ2//7moEp7WWyOZp3/TfajhypXgUV5M2sCrtb454P3YNbER2FMMIlFU6Mfwp1dgOKu
	 wg29DVw4WP/Dnmd65NUy4k/ryG3msi0sC7cu7TopPxz4DA7iCVfjoPoaNczvwqeCo2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MtCxF43M;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A357606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A357606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MtCxF43M
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6E2744E41968;
	Fri, 11 Dec 2026 10:48:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 38AAC60223;
	Fri, 11 Dec 2026 10:48:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 501FF11ED01B5;
	Fri, 11 Dec 2026 11:48:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796986119; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=gEG2N3scfATp1GqAY3tXPVS4B50QoYkujJqZLtRlq20=;
	b=MtCxF43MlWPGpqmsrnyKz5KmJAwFRNzzg6FxOdMmjFkwGowfl2uNIPHTRTPTUI35f1P0qB
	rdEX/oRMKo3hy7It/RroWzlqYU25gM06v0dz2R9M/jR3diXEQczRWbMMF0Vms6oseztOEU
	CI/Ip9Xd8JKhbvlGGZQKCtZVkCDbvgZXfxuIFTEsRkS9zODxEW3QPWIwdevw4v5b4MHD/N
	Icl03ukstu3eJSLrQbBzLErsvFLn1qLQ/eAYDVdX7EOcqNYnwbRlG/Z6RpPSUuiilOj1EB
	DA2Gyd9XpIythtP1Q3rwT8HbHaeqPvI28AKUnfwWg2Nd9M/kaAcbVu8FtJBYoQ==
Message-ID: <d91c7446-885e-412a-89af-556e934ed91c@bootlin.com>
Date: Fri, 11 Dec 2026 11:48:32 +0100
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
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: complete
 cross-timestamp on ATSNS
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Zxyan Zhu <zxyan0222@gmail.com>,
 Rohan G Thomas <rohan.g.thomas@altera.com>,
 Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <20261209121054.695949-1-jjc@jclark.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261209121054.695949-1-jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi James,

On 12/9/26 13:10, James Clark wrote:
> From: Zxyan Zhu <zxyan0222@gmail.com>
> 
> On Agilex 5, PTP_SYS_OFFSET_PRECISE can time out if an external
> timestamp channel is enabled or disabled while it runs, or while the MAC
> is sending many packets with hardware timestamps. It can also report
> success with a device time that is not from its own snapshot, if a
> channel is enabled or disabled while it runs. This has been the case
> since commit fd8c4f645496 ("net: stmmac: socfpga: Add hardware
> supported cross-timestamp").

[...]

>  .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 52 +++++++++++++++----
>  1 file changed, 41 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> index 76922cbc4526..ccdaa117ff8d 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
> @@ -304,13 +304,15 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  	int i, ret;
>  	u32 v;
>  
> +	mutex_lock(&priv->aux_ts_lock);
>  	/* Both internal crosstimestamping and external triggered event
> -	 * timestamping cannot be run concurrently.
> +	 * timestamping cannot be run concurrently: the PTP_ACR mask
> +	 * programming below would disarm an external channel.
>  	 */
> -	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN)
> +	if (priv->plat->flags & STMMAC_FLAG_EXT_SNAPSHOT_EN) {
> +		mutex_unlock(&priv->aux_ts_lock);
>  		return -EBUSY;
> -
> -	mutex_lock(&priv->aux_ts_lock);
> +	}
>  	/* Enable Internal snapshot trigger */
>  	acr_value = readl(ptpaddr + PTP_ACR);
>  	acr_value &= ~PTP_ACR_MASK;
> @@ -337,8 +339,21 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  	acr_value = readl(ptpaddr + PTP_ACR);
>  	acr_value |= PTP_ACR_ATSFC;
>  	writel(acr_value, ptpaddr + PTP_ACR);
> -	/* Release the mutex */
> -	mutex_unlock(&priv->aux_ts_lock);
> +
> +	/* Wait for the FIFO clear, so the poll only sees snapshots from
> +	 * this trigger.
> +	 */
> +	ret = readl_poll_timeout(ptpaddr + PTP_ACR, acr_value,
> +				 !(acr_value & PTP_ACR_ATSFC), 10, 10000);
> +	if (ret) {
> +		acr_value = readl(ptpaddr + PTP_ACR);
> +		acr_value &= ~PTP_ACR_MASK;
> +		writel(acr_value, ptpaddr + PTP_ACR);
> +		mutex_unlock(&priv->aux_ts_lock);

This is done multiple times on the error path, maybe goto an error label ?

> +		netdev_err(priv->dev, "%s: Failed to clear snapshot FIFO\n",
> +			   __func__);
> +		return ret;
> +	}
>  
>  	/* Trigger Internal snapshot signal. Create a rising edge by just toggle
>  	 * the GPO0 to low and back to high.
> @@ -349,10 +364,17 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  	gpio_value |= XGMAC_GPIO_GPO0;
>  	writel(gpio_value, ioaddr + XGMAC_GPIO_STATUS);
>  
> -	/* Poll for time sync operation done */
> -	ret = readl_poll_timeout(priv->ioaddr + XGMAC_INT_STATUS, v,
> -				 (v & XGMAC_INT_TSIS), 100, 10000);
> +	/* Poll ATSNS instead of the transient TSIS: the ATSNS count is
> +	 * the FIFO level and is not cleared by reading the register.
> +	 */
> +	ret = readl_poll_timeout(ioaddr + XGMAC_TIMESTAMP_STATUS, v,
> +				 FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v),
> +				 100, 10000);
>  	if (ret) {
> +		acr_value = readl(ptpaddr + PTP_ACR);
> +		acr_value &= ~PTP_ACR_MASK;
> +		writel(acr_value, ptpaddr + PTP_ACR);
> +		mutex_unlock(&priv->aux_ts_lock);
>  		netdev_err(priv->dev, "%s: Wait for time sync operation timeout\n",
>  			   __func__);
>  		return ret;
> @@ -364,8 +386,7 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  		.use_nsecs = false,
>  	};
>  
> -	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK,
> -				 readl(ioaddr + XGMAC_TIMESTAMP_STATUS));
> +	num_snapshot = FIELD_GET(XGMAC_TIMESTAMP_ATSNS_MASK, v);
>  
>  	/* Repeat until the timestamps are from the FIFO last segment */
>  	for (i = 0; i < num_snapshot; i++) {
> @@ -375,9 +396,18 @@ static int smtg_crosststamp(ktime_t *device, struct system_counterval_t *system,
>  		read_unlock_irqrestore(&priv->ptp_lock, flags);
>  	}
>  
> +	/* Disarm the internal snapshot trigger, so the PTP_ACR mask does
> +	 * not stay armed behind the software state.
> +	 */
> +	acr_value = readl(ptpaddr + PTP_ACR);
> +	acr_value &= ~PTP_ACR_MASK;
> +	writel(acr_value, ptpaddr + PTP_ACR);
> +
>  	get_smtgtime(priv->mii, SMTG_MDIO_ADDR, &smtg_time);
>  	system->cycles = smtg_time;
>  
> +	mutex_unlock(&priv->aux_ts_lock);
> +
>  	return 0;
>  }

As for the intel similarities, I'd say you can leave these out indeed, it's
not even the same IP core.

Thanks,

Maxime

