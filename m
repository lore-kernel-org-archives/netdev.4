Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439224;
	b=zMVhEdjKCNE0gUXZfQL02Vb1sxO0PjEyUGV2iU+VbVMwvPQNko8pDKxOm2WGZgF4FxGQ
	 +ad/uZHcX285gayUEpQZ59PUkKwMG1lS9wLNIq4/FfjCet78BY525io/1n6/I8c7MQ/1O
	 zqNoS9d0ntm/WoD2Sgb86qqDNiNRPluaiRTzjYi+NLET7cFhK4oEz6WMhP5Ikgpva2dm0
	 ocaamqS7BN/BovEPQkyHBhBTSShYvkD0STE+I4rjyX1nPR8k39IKe/18xvcFaxckNKRE0
	 3VwM7h+I+UsscyOJWB9ii8dYbcN85dGIZ1+p0qQWkI2jBfUW4QZmYdtNzF6oCfdD6mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439224;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=OgqMU/wta9M+gPxAbsX214uJ9cf5yMOFFuEBPv3/LEI=;
	b=FrEPowBA+ioUwffXbp3CEJg7RqaNodBpAr6pyID7LytxhaBCJ5LYTYl0u/vOZAapw5yl
	 98oLp3YiWKBlC2qc+tt09LU5r7S1RRuRJtiDZTnP28aoOJH+sOF9IpNSm/T5M7W1DbgBG
	 P2hLOZt0IiyEt353+I7mpsLP/B7ExOJd1cwCkqSHssmRwzNUDuAEGCZGKk2Co1Ed6NJ0W
	 sg/FfqP1pdz0o+bpIFRCa28Y+mJzXmVsul5Y8Jf8mYyDRz/yJl4Nih8bku0smhFvBecdJ
	 ZACZQmP5J50AIntz04D+tvnFw9ZsJ7TVT2WrVVsppagYhyeGUPZcQygzkuanRgKGVDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WWrmvy5F;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9679D606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9679D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WWrmvy5F
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0E2B34E419E9;
	Wed, 16 Dec 2026 16:40:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CCA5960887;
	Wed, 16 Dec 2026 16:40:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 77925103C1F8D;
	Wed, 16 Dec 2026 17:40:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797439217; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=OgqMU/wta9M+gPxAbsX214uJ9cf5yMOFFuEBPv3/LEI=;
	b=WWrmvy5F3x6iv+KQxlGkX2w8o0fDp3rirQ/f6vOjgGSAJEw6nO7eclL4r+ieTsCsf8xgZu
	oimkQFsafss+Ss8qktaktc/a0CvdJooseI7jLEqkEH6cgaTnHvDSAyD7GbtmDOoUCSxfnf
	k7Rkax8yKf9hd0/F9EI99aiRDyc8KQDASwdsseOra3grOKaa4ZWbyMpjDP2Sjf4Eq1Tcwo
	fz/9ir/PIYb5vfmL4R+eAX1EmJ8XvDFPbHS2H+N2j/uBS86PrdWEBsOAHdCd3wvByTVKuB
	p6R20fSkf7yazDTBk2+krChnRsDGL+1ikCD1w7MaEMZ94wfSVA+qekJNcQENew==
Message-ID: <3e1cfe15-3262-4861-8a70-6b76fc95161f@bootlin.com>
Date: Wed, 16 Dec 2026 17:40:09 +0100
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
Subject: Re: [PATCH net-next 1/2] net: phy: mscc: don't disable polarity
 correction in forced mdi modes
To: Josua Mayer <josua@solid-run.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Pawel Dembicki <paweldembicki@gmail.com>
References: <20261214-phy-mscc-mdix-v1-0-244db579f20c@solid-run.com>
 <20261214-phy-mscc-mdix-v1-1-244db579f20c@solid-run.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214-phy-mscc-mdix-v1-1-244db579f20c@solid-run.com>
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
> vsc85xx_mdix_set currently disables polarity correction in both forced
> MDI and MDI-X modes, and only keeps it enabled in automatic mode.
> 
> This breaks the link in forced MDI or MDI-X mode when the link partner
> has inverted polarity within a pair.
> 
> Drop the polarity correction bit from vsc85xx_mdix_set so that it is
> unaffected by the MDI-X setting.
> 
> Signed-off-by: Josua Mayer <josua@solid-run.com>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
>  drivers/net/phy/mscc/mscc_main.c | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/drivers/net/phy/mscc/mscc_main.c b/drivers/net/phy/mscc/mscc_main.c
> index e8b0f64377955..95ff53b531526 100644
> --- a/drivers/net/phy/mscc/mscc_main.c
> +++ b/drivers/net/phy/mscc/mscc_main.c
> @@ -231,11 +231,9 @@ static int vsc85xx_mdix_set(struct phy_device *phydev, u8 mdix)
>  	reg_val = phy_read(phydev, MSCC_PHY_BYPASS_CONTROL);
>  	if (mdix == ETH_TP_MDI || mdix == ETH_TP_MDI_X) {
>  		reg_val |= (DISABLE_PAIR_SWAP_CORR_MASK |
> -			    DISABLE_POLARITY_CORR_MASK  |
>  			    DISABLE_HP_AUTO_MDIX_MASK);
>  	} else {
>  		reg_val &= ~(DISABLE_PAIR_SWAP_CORR_MASK |
> -			     DISABLE_POLARITY_CORR_MASK  |
>  			     DISABLE_HP_AUTO_MDIX_MASK);
>  	}
>  	rc = phy_write(phydev, MSCC_PHY_BYPASS_CONTROL, reg_val);
> 

