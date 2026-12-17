Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518380;
	b=vBs62ViXOojtwNQPLF9naMJr2gzrvWrNFmTI5GLUloFjKqyI51vqiwG5SXplSN1qLrYp
	 d4ZPDdXUO+U4WbkXx5I09sx2B3JmGRB7Tq2KV5CW7wDXoWIzThUzV1OrhlqlFp+LgrR9l
	 t9FUmPjU46ZuV8cNIWjb45VDem4HdvRC7og6U74UYAIiQnX4ttxHqs1mwPvvs43R/pc+2
	 lHY3oaq0FPqmj73Pl8OHgcXBdDH20C9bBNaKm+QsTgxEuCiYgCEY3RaZL5C6iBfz4ohJ5
	 TE8JVbjW634tfsh5pgaHvuoLG5pinqwIaZ1+P4X8C1PtiX6xTq+Db1ikZNIpAsw+eww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518380;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=fBNt7Tl2Fg/TVabmaS7w5eidWxs+3B+eUWb27WZwRS4=;
	b=fdJQqHj0QPBXaobHvSVEJy5w1bbaumQts0b/0yXmckVmrtizvmw5X7FgKo4QteTJXzzc
	 ccHl3CClgWK5mK1n7AlHmwDIm7GN1LrrjNrqMA+OJllE2ftidTko6PFEQomULBj3208cg
	 Cp5O2gHfudY+rassUTsju8c/GhNrNITuEvWtjZ30DzBZQY84+th4LaL1hQEOVOHaVxiOg
	 U656sxa7qdJwnU/aTJs2se/lnIlNYlupbZN9H9PYoQfaJIgOAQkxlfyDAv3bpJuS1w236
	 2HHG33gqKprHufC6B/kWyrYYgHUBvONKJ7ZJUHZGAv8RJAjv7JA7LxwACLAimCQ/o8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ms3cFBFR;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEE6606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ms3cFBFR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C6E8E1A1AF7;
	Thu, 17 Dec 2026 14:39:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 92080604ED;
	Thu, 17 Dec 2026 14:39:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 41E35103C1195;
	Thu, 17 Dec 2026 15:39:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797518376; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=fBNt7Tl2Fg/TVabmaS7w5eidWxs+3B+eUWb27WZwRS4=;
	b=Ms3cFBFRKbrt/RYKagRgqGNtqgvbzugY4rRzJkoC9YzD2UDPxkYieX5/Raa0CoaVJQ4p33
	uMGZ4tTF65l4IvLBiYBu78X6r0iMWl4vhfNvh2j8Evd8dey8OIOcK0MBuU0yuCGYz8Lrmo
	e7/uwlYN831EBTzTG12zoyLgDMw7KTPkWzs691UiGsMRl+ELPgUodryNe7G+yf2PVWSw3k
	UMs7eoQeU/mlQNcZ8HVo53ENKfqJy98HGfbeFWpV2vLsFeA2zVE+DYI0g0nGTtM0+mqX1Y
	Ff/gwaaFTgHUsGla4V29xobArE7RFnhmssY00weRwMRyniNnD8RadIb0FsRiqw==
Message-ID: <04d2e8f2-abc5-49c2-a4ce-47c4fb9b4970@bootlin.com>
Date: Thu, 17 Dec 2026 15:39:24 +0100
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
Subject: Re: [PATCH] net: pcs: xpcs: wait for USXGMII rate adapter reset
To: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>, netdev@vger.kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, Jose.Abreu@synopsys.com, shengchao.guo@oss.qualcomm.com,
 bartosz.golaszewski@oss.qualcomm.com, linux-arm-msm@vger.kernel.org
References: <20261214044029.39567-1-zhangfei.gao@oss.qualcomm.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261214044029.39567-1-zhangfei.gao@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/14/26 05:40, Zhangfei Gao wrote:
> xpcs_link_up_usxgmii() sets USRA_RST and returns immediately.  The DWC
> XPCS databook 3.41a, section 7.6, step 18, requires software to wait for
> this bit to self-clear before continuing the USXGMII link-up sequence.
> 
> Without the wait, the PHY and PCS can report a valid link while the rate
> adapter data path is not ready.  This was observed with an AQR113C on
> Qualcomm Nord: the link came up at 100Mbps/full duplex, but the receive
> counter remained at zero and traffic failed.
> 
> Poll USRA_RST after setting it and use the existing error path for read
> errors and timeouts.  Waiting for reset completion restores receive
> traffic on the affected system.
> 
> Fixes: fcb26bd2b6cab ("net: phy: Add Synopsys DesignWare XPCS MDIO module")
> Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>

This looks legit, however you're missing the target tree (net vs net-next)

Can you resend accordingly ?

Maxime

> ---
>  drivers/net/pcs/pcs-xpcs.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
> index 73c24c589dbc..88bee825e0f9 100644
> --- a/drivers/net/pcs/pcs-xpcs.c
> +++ b/drivers/net/pcs/pcs-xpcs.c
> @@ -416,7 +416,7 @@ static int xpcs_config_aneg_c37_usxgmii(struct dw_xpcs *xpcs)
>  
>  static void xpcs_link_up_usxgmii(struct dw_xpcs *xpcs, int speed)
>  {
> -	int ret, speed_sel;
> +	int ret, speed_sel, val;
>  
>  	switch (speed) {
>  	case SPEED_10:
> @@ -456,6 +456,16 @@ static void xpcs_link_up_usxgmii(struct dw_xpcs *xpcs, int speed)
>  	if (ret < 0)
>  		goto out;
>  
> +	ret = read_poll_timeout(xpcs_read_vpcs, val,
> +				val < 0 || !(val & DW_USXGMII_RST),
> +				1000, 100000, true, xpcs, MDIO_CTRL1);
> +	if (val < 0) {
> +		ret = val;
> +		goto out;
> +	}
> +	if (ret < 0)
> +		goto out;
> +
>  	return;
>  
>  out:

