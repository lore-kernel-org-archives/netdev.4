Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029690;
	b=zdbT6sDb0Y6uQXxQ28nKyEmVdT2EM9oyDHerdq0lC+q3FVI2OtSNVJh1f6f5mDEQqiwE
	 SsRjzjbiigzZn3KQ20j8xJQVDNHqz2HpHsCaUX4DPwhYmKQg1C3UkNx3qv03M67XYwj5w
	 5Qnx2wXETO0hWmPZZeDqtwtBCah4GLHxv0bkaEo8bp1iFs2olENkRxuDB8m9Ypl4uHayM
	 xO9Rz+YvOFUj7Wh7BVE2o5pqlbuzgQJUp2opLzi36fnM++uTBR5rpE0JtarVtQgl25grx
	 peLQPeIoEDeIZrwGWRqRKHoIpHApA6hZW0MagCr/bl9R0vRvUpOxbeFH9YxAW7oWr1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029690;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=GqarOOOsGLfxoDe9zO9lUHp4RsN1XxF7zj1T6keA3sU=;
	b=5YryPXPWUirB9wcPS/75z7fp9crsZHpRMSW4PoCBOWh7InVP3BCJYBsoVEMI/bdsRox0
	 rJtApjL5DpXTSbzgQrNmP2MLia/2vDxN2K05Gl44sUCqNggJ/v732pyNfAx5MnyV1f5EP
	 a6feLdHYwKjCVxMbM2lWVcZOY5uZS2vKJD367gGyqKDEvXkp4DaitSBv08S9i6Icpknju
	 Ot6NTQeHXGtKuW7On2XciYn4kwbqgIDsnNJt0ph5X51F4QYiqT7ghEhx/qMP7uAz7lxjM
	 xKOIloFFZ4P81KMZiIm8ijRscYVB5nw55xdWEFpomWwcbNzml/A9m43oo4IdJE/rU6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TVK3VLuK;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C6A606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C6A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TVK3VLuK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D82B84E41A87;
	Wed, 23 Dec 2026 12:41:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A20156088F;
	Wed, 23 Dec 2026 12:41:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 80CDF103C1278;
	Wed, 23 Dec 2026 13:41:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798029685; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=GqarOOOsGLfxoDe9zO9lUHp4RsN1XxF7zj1T6keA3sU=;
	b=TVK3VLuK5SECuxVAjxJijii+5EACNDs1cinRkJRZJjwNiPmJSF8uwVE1Tm8BOANW0dtzdl
	uv9lt3DXOHKmYqRC9ZiPp0xP92Fp5HlkGLsVjT52gfBOo8yfXlnUO11gYMX2aUdLdkjYng
	cpql0M7HaznwZCCc72fg0WcQOyqrWmpNoTCkRyOLUfRCy7xyu/ed3FuWsV8le8ctSmp9qq
	7T0VqAsU+NKPqsMtyas46gt1HJxFX6tD8/VMKMn1TzxiU8eeBgR8mhOIFSoSvSqFKQPP0J
	dRd9192eECDoIX7wg9cMP/U1cToc/dTz9VjdFzEE/eyVBE3hGRR4RyADK7Dg/g==
Message-ID: <35a16751-1b98-4924-a0fc-f8c1d13abc20@bootlin.com>
Date: Wed, 23 Dec 2026 13:41:17 +0100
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
Subject: Re: [PATCH net] net: stmmac: reset the flow action before parsing it
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
 "davem@davemloft.net" <davem@davemloft.net>,
 "edumazet@kernel.org" <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
 Rohan G Thomas <rohan.g.thomas@altera.com>,
 Jakub Raczynski <j.raczynski@samsung.com>,
 "mcoquelin.stm32@gmail.com" <mcoquelin.stm32@gmail.com>,
 "alexandre.torgue@foss.st.com" <alexandre.torgue@foss.st.com>
References: <MA0PR01MB9217AA53B80DEE7EFAA09B3DFD27A@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <MA0PR01MB9217AA53B80DEE7EFAA09B3DFD27A@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/23/26 11:52, Anandu Padinhare wrote:
> tc_parse_flow_actions() only sets STMMAC_FLOW_ACTION_DROP in
> entry->action and never clears it. Since commit 5536d7c84363 ("net:
> stmmac: fix l3l4 filter rejecting unsupported offload requests"),
> tc_add_flow() returns early when tc_add_basic_flow() rejects a drop
> rule, e.g. ICMP or IPv6, leaving the parsed DROP on the free entry. The
> next L3/L4 rule in that entry then gets the inverse match bits, even
> with "action pass". Without skip_sw the rejection is not reported.
> 
> Reset entry->action before parsing the actions.
> 
> Found by an AI code review agent. Reproduced without instrumentation
> on an ADSP-SC598 EZ-KIT (snps,dwmac-5.20), with eth0 up, hw-tc-offload
> on and an ingress qdisc:
> 
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>           ip_proto icmp action drop              # rejected
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>           ip_proto udp dst_port 5001 action pass
> 
> devmem then shows GMAC_L3L4_CTRL(0) = 0x00310000 (L4DPIM0 set, as for a
> drop rule), and 0x00110000 with this patch. "ethtool -t" passes as before.
> Kernel selftests were not run.
> 
> Fixes: 5536d7c84363 ("net: stmmac: fix l3l4 filter rejecting unsupported offload requests")
> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
> ---

Good find, this is a real regression. I was able to reproduce it on
dwmac5 (stm32mp1) and xgmac, and your patch fixes it.

Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> Also checked with an IPv6 rule, without skip_sw, with an L3 rule and on
> the second filter entry. Traffic through a pass rule and XGMAC were not
> tested.
> 
>  drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
> index 5df6ef1dd438..b1124fad3939 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
> @@ -424,6 +424,8 @@ static int tc_parse_flow_actions(struct stmmac_priv *priv,
>  	struct flow_action_entry *act;
>  	int i;
>  
> +	entry->action = 0;
> +
>  	if (!flow_action_has_entries(action))
>  		return -EINVAL;
>  
> 
> base-commit: c7e9456f54e0ca943a63b627386add955565b9fb

