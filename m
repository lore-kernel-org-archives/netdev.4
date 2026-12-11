Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986827;
	b=mBxtnaOzaJLtUb1YHxXZrk79l7oyeC7gdg6KKgH23hUKIIBBqJGdVRa4KOkDoXASCQGu
	 5Ca12nVpIC9FsbAGTKTD+8Tq5RTEv3/MI5fKW6kflMCYau60o7X48F8YyOYOSWj0Nl+ic
	 +4z0FMVc4umNR8CXfvpUbf/xDIu8Sk6AkFwFPsiSJsr2LATBd961RJfs/98jkpsrlf3xV
	 XL4rw7g53GWXXThUNmltjs8hWomL4f+h+y2lkQ0J3IdPj4ylD097bb8s8Q2oSBU5J1L0r
	 B7FGkaPEvjoSwvpD9esiDlctqc9UG1/kUVNShYR8sodi6hn3t8sT4kAhKlavyKpqlgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986827;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=cITLfYRp1EapPRO7ZME5u8L8VeHVHwA7hS4L/I1dRrE=;
	b=WAfBRnZ0IratKJU/JP+w9GcQO2ouC4T1TqE5T6LDYBwscUpwu30xp1iBYcWTk7XB9Zr1
	 0L6RqPSfmgIbmoMfDSS+eZDW0Jm62J22TRUs+x5KIKTBHR56kLHW/5R8ShFADxszsXfAI
	 2jtZDeTc3ximRavc9ZaZuKrd01bal6YEvfVf8DuIRYGxZwUecFsEtgOLflMqp6gdtKvHP
	 q8GrPOu8qmPd2t6bbc2Xdvm2C0fukQeygBoesSwzZq/jqD8Z4DTTlYQ3YAj8SyWx+kY6A
	 RlViHmSHoMfxOILntZ2ZoTwogL8bBV7kwFJtyX/E2Y38TdDeePCGUwuN4vgCERw87og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0yJih0mr;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C549C606A338
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C549C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0yJih0mr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3DC2AC2AC79;
	Fri, 11 Dec 2026 11:00:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3383760223;
	Fri, 11 Dec 2026 11:00:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 972D811ED0028;
	Fri, 11 Dec 2026 12:00:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796986822; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=cITLfYRp1EapPRO7ZME5u8L8VeHVHwA7hS4L/I1dRrE=;
	b=0yJih0mrgyKmIzuoSvcmjp5EFmvdBuSAZFWAZaw7peCz11Oqf+Odj0bItpvmo4yvgWUhRG
	kthDHVuJBF2HHQv/hhBqOF+YJpTUqFJNjuHSrhiYI7yy41lCFDTBC/+e9TSA4yNpoqA4VS
	dU1b+UITBkdBl/AZCDHEs0gLP5ptX9GWHOCKLGguxrOiJZegmGQ9oqTv3DOoPEFnCo6UfD
	dat9fk1dQStY0vFkiUvMf/qmEHDi/qse/c8f3TssUQJ4foCc0GPT3FuGe2eEy7o955mZWe
	kJmicDSuCyMmsy7dwKuVRVFRKiehVisoBSECgSR7Wzkp1KAbZS28zyxaDtUKMQ==
Message-ID: <63c0c041-305d-4063-87d7-07afb423f842@bootlin.com>
Date: Fri, 11 Dec 2026 12:00:15 +0100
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
Subject: Re: [PATCH net] net: stmmac: xgmac: fix flexible PPS outputs 1-3
 before core 3.20
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Furong Xu
 <0x1207@gmail.com>, Serge Semin <fancer.lancer@gmail.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <20261210111619.874604-1-jjc@jclark.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261210111619.874604-1-jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/10/26 12:16, James Clark wrote:
> On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), enabling PPS
> output 1 with PTP_PEROUT_REQUEST leaves it outputting 1 PPS instead of
> the requested pulse train. This was observed by looping PPS output 1
> back to an external timestamp input.
> 
> In MAC_PPS_CONTROL on XGMAC cores before 3.20, PPSEN0 switches all PPS
> outputs between fixed and flexible mode, and PPSEN1-3 are read-only 0.
> While PPSEN0 is clear, every output carries the fixed mode signal set
> by PPSCTRL0 (1 PPS after reset). Since commit db456d90a4c1 ("net:
> stmmac: xgmac: Enable support for multiple Flexible PPS outputs"),
> dwxgmac2_flex_pps_config() sets only the requested output's PPSEN bit,
> so outputs 1-3 stay in fixed mode.
> 
> On XGMAC cores before 3.20, if PPSEN0 is clear when enabling outputs
> 1-3, clear output 0's field in MAC_PPS_CONTROL, so PPSCTRL0 is not
> taken as a command, and set PPSEN0.
> 
> Tested on the DE25-Nano: a 0.5 s request on output 1 gives pulses
> 0.5 s apart instead of 1 PPS.
> 
> Fixes: db456d90a4c1 ("net: stmmac: xgmac: Enable support for multiple Flexible PPS outputs")
> Signed-off-by: James Clark <jjc@jclark.com>
> ---
> I used an LLM coding assistant to help prepare this patch.
> 
> This can be tested on the DE25-Nano with the FPGA design at
> https://github.com/jclark/de25-nano-debian, which connects PPS output 1
> (periodic output channel 1) to pin 6 of JP1. My notes on commit
> 5b9348168b13 ("net: stmmac: xgmac: fix disabling flexible PPS output")
> mistakenly said channel 0 was connected to pin 6: disabling output 0
> left about 15 pulses a second on pin 6 because clearing PPSEN0 puts all
> outputs in fixed mode.
> 
>  drivers/net/ethernet/stmicro/stmmac/common.h  |  1 +
>  .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 21 ++++++++++++++-----
>  2 files changed, 17 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index a972bee66504..53f70dc76490 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -40,6 +40,7 @@
>  #define DWMAC_CORE_5_20		0x52
>  #define DWXGMAC_CORE_2_10	0x21
>  #define DWXGMAC_CORE_2_20	0x22
> +#define DWXGMAC_CORE_3_20	0x32
>  #define DWXLGMAC_CORE_2_00	0x20
>  
>  /* Device ID */
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index c43e8c597a09..aff2db4139ba 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -1181,16 +1181,27 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
>  
>  	/* XGMAC Core has 4 PPS outputs at most.
>  	 *
> -	 * Prior XGMAC Core 3.20, Fixed mode or Flexible mode are selectable for
> -	 * PPS0 only via PPSEN0. PPS{1,2,3} are in Flexible mode by default,
> -	 * and can not be switched to Fixed mode, since PPSEN{1,2,3} are
> -	 * read-only reserved to 0.
> -	 * But we always set PPSEN{1,2,3} do not make things worse ;-)
> +	 * Prior XGMAC Core 3.20, only PPSEN0 is writable: PPSEN{1,2,3} are
> +	 * read-only reserved to 0. PPSEN0 selects Fixed mode or Flexible mode
> +	 * for every output: while it is clear, PPS{1,2,3} carry the Fixed mode
> +	 * signal of PPS0 rather than their own pulse train. So set PPSEN0 for
> +	 * any output, clearing the rest of the PPS0 field first so that
> +	 * PPSCTRL0 is not taken as a command: PPS0 is then stopped.
> +	 * Setting PPSEN{1,2,3} does not make things worse ;-)
>  	 *
>  	 * From XGMAC Core 3.20 and later, PPSEN{0,1,2,3} are writable and must
>  	 * be set, or the PPS outputs stay in Fixed PPS mode by default.
>  	 */
>  	val |= XGMAC_PPSENx(index);
> +	if (index && !(val & XGMAC_PPSENx(0))) {
> +		u32 version = readl(ioaddr + GMAC4_VERSION);
> +
> +		if (FIELD_GET(DWMAC_USERVER, version) == DWXGMAC_ID &&
> +		    FIELD_GET(DWMAC_SNPSVER, version) < DWXGMAC_CORE_3_20) {

Let's not re-read the version info here, it's stored in the priv info.

I'd rather have the stmamc_ops updated to pass the missing params to
the flex_pps_config :/

> +			val &= ~XGMAC_PPSx_MASK(0);
> +			val |= XGMAC_PPSENx(0);
> +		}
> +	}

Maxime

