Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517754;
	b=W9FvchQ1ucrg2ZSKNp/F/bzbGGAzzDMwWE3Nw2ZZLm2H2ihyFRu6A/Q+UB7MUbnkZ52G
	 E7FsVCKjvUOTJ0Iy2ItOZdnemmFu5walMRpMOVF6JBAWqybRWv0F4zT+zmUatA3EVn9nT
	 Dz1Ndl0p84spc/NKuGkhHi3THN6dk8re0u2xOBCoiqgERKyYp56bfgHy4C5s1E7mTBFsU
	 M8XdyF8OFDbGe40YV2tjgNWjdMara3F5n0yyysaqvVdxLV40w4YlMUYgO5tyggb6YiW5d
	 mir5GP91weiFwQvIUlmwU2zxoT/IF59WXV9Vbhwz7XiO5+cWe24Hxg/ggKi8jcp/x7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517754;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=OjWlBGAV1AlL68+9UiSru3ZngTEyo+N0hiz/ol1wO9Q=;
	b=egnXShnTWAGjRpY7qnx/TyKm5TvnmGOymf5kx0isBo/Q68JSBReav0FEbh4Z2g6UFmeo
	 l3PHDGlTtZjrKWNC/AAOrSP1y4LGqNwDTidLmUR8RUjAe0nSDADTosRom3tVk7taewk7r
	 RPiMIyu8sAupy4+tob1xkyIYMHQPCY/clQTRubQ0RZJ1PYfZzDzWOwwh4DqxenqyOnq0B
	 btqtGOElu/+GcCUstvE9Axu4wF18kGZmCZEREA4Cbf71i+SwSaMq2+oNpkEENMN2J+voO
	 OvTrAm66Rm0IscKfmqW87RQZ959X6qYOu3W+q70Dds8m2WIoqWiK7KWXefrL2LdvWog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mftIZ0wU;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BADD606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BADD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mftIZ0wU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EB746C072A5;
	Thu, 17 Dec 2026 14:29:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 47B68604ED;
	Thu, 17 Dec 2026 14:29:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8C648103C1195;
	Thu, 17 Dec 2026 15:28:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517745; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=OjWlBGAV1AlL68+9UiSru3ZngTEyo+N0hiz/ol1wO9Q=;
	b=mftIZ0wUd9LPOKGgxzF/dlV0FAe7n0NmF66iBq7sNn/qYr503H0EjZQ6psIwCQ325KDOM6
	QSjJgrRHPYc8S5Oxa7AbZddhQKyEskMN8tLg3w1FMc1eQ+a2tTnD01L7nVd3g0t8LivgWf
	dpwTmoWAeyqIJqYZL7YxDB2aUYqko6BJapq8wPS7vxaYXwIyDVzZjVVxSaS6VHjvy/X8/f
	7jNcJ7HgnblBGi9EzjwbAusDT8+McESiU88SqU1iDmwkFsNQSyHZqwJDMB2Gme7O0ErFz1
	zTNR13tIjydNWqOfs4yRZjtXB7kELrjo1BtXsKYJvwyBNRvmhSk5O8IJnGzzXg==
Message-ID: <14182718-261a-47e7-8aa1-23460f833267@bootlin.com>
Date: Thu, 17 Dec 2026 15:28:56 +0100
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
Subject: Re: [PATCH net v2 2/2] net: stmmac: xgmac: fix disabling flexible PPS
 outputs 1-3 before core 3.20
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Furong Xu
 <0x1207@gmail.com>, Serge Semin <fancer.lancer@gmail.com>,
 Jacob Keller <jacob.e.keller@intel.com>, Jose Abreu
 <Jose.Abreu@synopsys.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <20261217120421.1533890-1-jjc@jclark.com>
 <20261217120421.1533890-3-jjc@jclark.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261217120421.1533890-3-jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/17/26 13:04, James Clark wrote:
> On XGMAC cores before 3.20, disabling PPS outputs 1-3 with
> PTP_PEROUT_REQUEST after a MAC reset returns success, but the output
> keeps generating 1 PPS. This was found in the netdev Sashiko review of
> the enable-path fix and reproduced on a Terasic DE25-Nano (Agilex 5,
> XGMAC core 3.10), where PPS output 1 is the periodic output on JP1
> pin 6.
> 
> In MAC_PPS_CONTROL on XGMAC cores before 3.20, PPSEN0 switches all PPS
> outputs between fixed and flexible mode, and PPSEN1-3 are read-only 0.
> While PPSEN0 is clear, every output carries the fixed mode signal set
> by PPSCTRL0 (1 PPS after reset). PPSEN0 remains clear after a MAC reset
> until an output is started. Since commit 95eaf3cd0a90 ("net: stmmac:
> dwxgmac: Add Flexible PPS support"), the disable path has written the
> stop command without setting PPSEN0 for outputs 1-3, so those outputs
> stay in fixed mode.
> 
> Run the PPSEN0 check before the disable branch. On XGMAC cores before
> 3.20, disabling outputs 1-3 while PPSEN0 is clear then clears output
> 0's field and sets PPSEN0, stopping the fixed 1 PPS on all outputs.
> 
> Tested on the DE25-Nano: disabling output 1 after a MAC reset now stops
> the 1 PPS instead of leaving it running.

Thanks for taking the care of actually reproducing sashiko issues,

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> 
> Fixes: 95eaf3cd0a90 ("net: stmmac: dwxgmac: Add Flexible PPS support")
> Signed-off-by: James Clark <jjc@jclark.com>
> ---
> Changes in v2:
> - New patch, fixing the disable path for outputs 1-3 (Sashiko)
> 
>  .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 21 +++++++++----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 49c9cd44aaab..828abe001680 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -1170,16 +1170,6 @@ static int __dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
>  
>  	val &= ~XGMAC_PPSx_MASK(index);
>  
> -	if (!enable) {
> -		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
> -		val |= XGMAC_PPSENx(index);
> -		writel(val, ioaddr + XGMAC_PPS_CONTROL);
> -		return 0;
> -	}
> -
> -	val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_START);
> -	val |= XGMAC_TRGTMODSELx(index, XGMAC_PPSCMD_START);
> -
>  	/* XGMAC Core has 4 PPS outputs at most.
>  	 *
>  	 * Prior XGMAC Core 3.20, only PPSEN0 is writable: PPSEN{1,2,3} are
> @@ -1199,6 +1189,15 @@ static int __dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
>  		val |= XGMAC_PPSENx(0);
>  	}
>  
> +	if (!enable) {
> +		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
> +		writel(val, ioaddr + XGMAC_PPS_CONTROL);
> +		return 0;
> +	}
> +
> +	val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_START);
> +	val |= XGMAC_TRGTMODSELx(index, XGMAC_PPSCMD_START);
> +
>  	writel(cfg->start.tv_sec, ioaddr + XGMAC_PPSx_TARGET_TIME_SEC(index));
>  
>  	if (!(systime_flags & PTP_TCR_TSCTRLSSR))
> @@ -1237,7 +1236,7 @@ static int dwxgmac2_flex_pps_config(struct stmmac_priv *priv,
>  }
>  
>  /* Whether PPSEN0 switches every PPS output on XLGMAC is not known, so leave
> - * it unchanged when starting outputs 1-3.
> + * it unchanged when starting or stopping outputs 1-3.
>   */
>  static int dwxlgmac2_flex_pps_config(struct stmmac_priv *priv,
>  				     void __iomem *ioaddr, int index,

