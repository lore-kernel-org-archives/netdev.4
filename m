Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440109;
	b=tZ0/yPGd5ULsaLNUF2KFnMS0tNP/eTlGfxhUju98L7GjLOHYcSqR7oFxRMXBqrLIAGPJ
	 +HLY1Z/w8uZqVp91P6EpU1PEHTmBHxViy7HCfym7IXFrEE2ct3rNLqhX6MgxHEUE2fkqy
	 o6r5Fb1WcbzB+lQbBP5NH9Ljnts4SYOVxL9m7dUSidOSCCrClVqErd3ti+IYrIbQjs0t1
	 G4MvS3p/U7LkD2286oxivHI+KgvEo0DzEefLZhys5V/qUCpGFEnHgi6bk7lr70HZAy1QP
	 ZKANgII8SOA8PsnTmnQczYZAn7u0Qvs//NUr7qz7emZcMglul7JHkQAn+Rgc6N+vteg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440109;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=eMmgxy70UFbKXLQnw/xwnNezrOiJEgna2h6k1cR4DIM=;
	b=b05ow5jU1x43qdEpEpdJSncRK5mtOqRRVhI7bWG+E+P/VZ8XptrhqQ/1hboBvKdJXVAk
	 bFCJj3eOWnrrg3Mw3lWfuyGpfDR5j4cMkYLMb1XRfR8ZbVDwM6w+LEYTPCfeYPB/my2av
	 6wcf5RSzTRwdnhdhyIvI65OL09MnqyMSyzPEehNk5QvDao+faYWYz4CISF7tkREezMhy5
	 IVxmDkwstIRVyd6OqudTvir4ubJl2Q1bSMQVYQvj7PBExw4eKIsZ0SMoF+L2eKBFH/ZL7
	 uEzvKHgFuAE93GA0p8BDFcFRNHIpJTfaGMjJf/lCRevEHw1dEaoSscD2qrN9HR3W+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ItToS71z;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1C1606A320;
	Wed, 16 Dec 2026 16:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1C1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ItToS71z
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 44FD81A1AE3;
	Wed, 16 Dec 2026 16:55:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 12EA560887;
	Wed, 16 Dec 2026 16:55:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 83B3F103C0FF9;
	Wed, 16 Dec 2026 17:55:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797440104; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=eMmgxy70UFbKXLQnw/xwnNezrOiJEgna2h6k1cR4DIM=;
	b=ItToS71zXG2T8S1bk2D6vw9DOW9e97ukjx0OuLEVigxuSKyqX2wUDP5/BYMGpF79MVOXcQ
	l5FEUVmPJxat7tfCb5eLjRISZrL1XBy3e6geqrS5L8zFdbZ7dhVnUS0P43fMQyIhubm9QM
	tfJfUp/Z6Hu8LClnN44CCMZYn3kT/se6QtOuP4Nt62/G0cxdIzjgfdVGdRdb11i5xnHRXB
	EghvjtVRgKxE1E6a77ObfDMPcsAMmfSJkU6haWpv0l47G9uIK2AmP2lBw7Ku/ZrUjQuAW1
	GA79dddEZwhUA8sfgyAzIssKMssdc8txXqzytdsHu1k1uzcTAiDOaijAz4/dUA==
Message-ID: <26aa8763-86f9-480b-a764-2cfed94cf994@bootlin.com>
Date: Wed, 16 Dec 2026 17:55:01 +0100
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
Subject: Re: [PATCH net-next v14 14/15] net: phy: dp83867: Use
 genphy_loopback_no_speed()
To: Selvamani.Rajagopal@onsemi.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, Eric Dumazet <edumazet@kernel.org>,
 Piergiorgio Beruto <piergiorgio.beruto@gmail.com>,
 Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 Jerry Ray <jerry.ray@microchip.com>, Ciprian Regus <ciprian.regus@analog.com>
References: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
 <20261214-s2500-mac-phy-support-v14-14-75475944266b@onsemi.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214-s2500-mac-phy-support-v14-14-75475944266b@onsemi.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/15/26 00:38, Selvamani Rajagopal via B4 Relay wrote:
> From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
> 
> Replace dp83867_loopback() with genphy_loopback_no_speed(), which
> does the same. No functional change.
> 
> Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> 
> ---
> changes in v14
>   - No change
> changes in v13
>   - No change
> changes in v12
>   - No change
> changes in v11
>   - Moved the vendor changes into its own patch.
>   - New patch in v11.
> ---
>  drivers/net/phy/dp83867.c | 11 +----------
>  1 file changed, 1 insertion(+), 10 deletions(-)
> 
> diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
> index b4b4931c6f8c..dc00484c6c7a 100644
> --- a/drivers/net/phy/dp83867.c
> +++ b/drivers/net/phy/dp83867.c
> @@ -1057,15 +1057,6 @@ static void dp83867_link_change_notify(struct phy_device *phydev)
>  	}
>  }
>  
> -static int dp83867_loopback(struct phy_device *phydev, bool enable, int speed)
> -{
> -	if (enable && speed)
> -		return -EOPNOTSUPP;
> -
> -	return phy_modify(phydev, MII_BMCR, BMCR_LOOPBACK,
> -			  enable ? BMCR_LOOPBACK : 0);
> -}
> -
>  static int
>  dp83867_led_brightness_set(struct phy_device *phydev,
>  			   u8 index, enum led_brightness brightness)
> @@ -1291,7 +1282,7 @@ static struct phy_driver dp83867_driver[] = {
>  		.resume		= dp83867_resume,
>  
>  		.link_change_notify = dp83867_link_change_notify,
> -		.set_loopback	= dp83867_loopback,
> +		.set_loopback	= genphy_loopback_no_speed,
>  
>  		.led_brightness_set = dp83867_led_brightness_set,
>  		.led_hw_is_supported = dp83867_led_hw_is_supported,
> 

