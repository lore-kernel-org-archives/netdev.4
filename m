Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439244;
	b=iMI2FoEXcMgdjg9vBrbkHIsYl1QAXJDsmZq3Op52r2luH0KDKSD73aro0sRixiJuOm32
	 24DNiLU5hREyDEdxbAgEDX2nW84+GPmvrpK4GaeOoq/36EGmZI+aO8iBWdArS8Nj4c1ot
	 /96I1Q3+SRhEUeKfUoSKA+R6Xsr2/h7Ezc43W++nw6gpkUbptTAAap8NdsfIdPGot7QYX
	 BDMYUTRJKyrUU9zqkxTQnmeULioCsn6wFKyaOjUefXzS1jAkrxPQozDTGeBGKc2LtTnC4
	 0BZ6eIQxtI2HGqA0ylru6l36n7BKzOcKB/bK7JNN6PtOqLn/trQOydpCFNhoOzHm0Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439244;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=47/2iCM8fhwJ0E0jAnT0zgp4TqsWdiN87INzZPsmsAc=;
	b=0xS+dsANAqzkJ5aHHexd64fIjFcoesdC7N/nhQsPpEWwa6BU4pu9m7xUSmUx1oFTc5Vu
	 2XNI8x70Tp9ZPWu23iVCpjFXyIcCyPnDggENeNR9cwfz3M+9brlJ8+rlUIoUGEb0+5nK/
	 naqchLKK77wchPgSvz8Qw9X2Oxhe8MonHT9kiIkJHYosnwWca2S7o8AcYl5ZWv/53INON
	 xNH7SBYVc475fkwQsuOJEW/NwrsFWXqRjql56ftQDzRklhhdTyPKDXv8+be2z971T0Wg1
	 b1SB7ibYQvZzKrnXps+oRUARHPxZeHsFBTRCPBlP9hHH27N9IrOvK5pHbzbfsDXMAoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VPLas6RP;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FCA606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29FCA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VPLas6RP
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C4E534E419E9;
	Wed, 16 Dec 2026 16:40:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 90D2E60887;
	Wed, 16 Dec 2026 16:40:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8CB89103C1F84;
	Wed, 16 Dec 2026 17:40:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797439241; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=47/2iCM8fhwJ0E0jAnT0zgp4TqsWdiN87INzZPsmsAc=;
	b=VPLas6RPpDr2VDuUmCim2iYV6yVabXa4iqi8rpHm7eTqHCZWwDOqOOiB2KSomfktUpkgaR
	TVViVCVbcfHfl0i9b0X0F4BYsCEhi/Baoab+zX3+UBdqbBFQXpAOOElqkZZiw2GpdSH+mA
	V43K8GixLJ4uCFa9Ns/LHwMEDOFN6Zqp3Wr+e3YtnquP03bEmGdC96Z7roxeebzQLdExmJ
	FdMnXa8IEsCq9fvrglbo66n0vgJYwZx7CRFgtpogQ7q8AyWCbFIUiz+NJKAXVh4L97ifqY
	uTOzAi9LaErFfj9+XY74W3GZxSCHOxVBKrfnn3FhosETfNS32Q36MPxiPh15sg==
Message-ID: <58b310a3-c32c-428a-b89f-310c941b873d@bootlin.com>
Date: Wed, 16 Dec 2026 17:40:39 +0100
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
Subject: Re: [PATCH net-next 2/2] net: phy: vitesse: don't disable polarity
 correction in forced mdi mode
To: Josua Mayer <josua@solid-run.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Pawel Dembicki <paweldembicki@gmail.com>
References: <20261214-phy-mscc-mdix-v1-0-244db579f20c@solid-run.com>
 <20261214-phy-mscc-mdix-v1-2-244db579f20c@solid-run.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214-phy-mscc-mdix-v1-2-244db579f20c@solid-run.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/14/26 12:36, Josua Mayer wrote:
> Polarity correction and MDI-X are distinct features. MDI-X swaps pairs
> to correct for straight or crossover ethernet cables. Polarity
> correction swaps the polarity within a pair, which is permitted for
> 1000BASE-T.
> 
> Drop the polarity correction bit from vsc73xx_mdix_set so that it is
> unaffected by the MDI-X setting.
> 
> This change was only compile-tested.
> 
> Assisted-by: LLM
> Signed-off-by: Josua Mayer <josua@solid-run.com>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
>  drivers/net/phy/vitesse.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/phy/vitesse.c b/drivers/net/phy/vitesse.c
> index 1a430e832f66e..5b6d08b704dd7 100644
> --- a/drivers/net/phy/vitesse.c
> +++ b/drivers/net/phy/vitesse.c
> @@ -384,8 +384,7 @@ static int vsc73xx_mdix_set(struct phy_device *phydev, u8 mdix)
>  	switch (mdix) {
>  	case ETH_TP_MDI:
>  		val |= MII_VSC73XX_PBC_FOR_SPD_AUTO_MDIX_DIS |
> -		       MII_VSC73XX_PBC_PAIR_SWAP_DIS |
> -		       MII_VSC73XX_PBC_POL_INV_DIS;
> +		       MII_VSC73XX_PBC_PAIR_SWAP_DIS;
>  		break;
>  	case ETH_TP_MDI_X:
>  		/* When MDI-X auto configuration is disabled, is possible
> @@ -394,8 +393,7 @@ static int vsc73xx_mdix_set(struct phy_device *phydev, u8 mdix)
>  		 */
>  	case ETH_TP_MDI_AUTO:
>  		val &= ~(MII_VSC73XX_PBC_FOR_SPD_AUTO_MDIX_DIS |
> -			 MII_VSC73XX_PBC_PAIR_SWAP_DIS |
> -			 MII_VSC73XX_PBC_POL_INV_DIS);
> +			 MII_VSC73XX_PBC_PAIR_SWAP_DIS);
>  		break;
>  	default:
>  		return -EINVAL;
> 

