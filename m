Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739287;
	b=RkU8hsWgusPnS1HZ/IEYZdI+dRwygbmXkhPBdoiWi4zvPup6zA5kcVQHm1UnGUfvxx2X
	 umiO6F9/J0jeu/UD/t2soljka6EoQiOzx/xtBw7l91EX3hH2Mk0zMYeEzkTBVLKUjp41w
	 q1bRAK+D14VSfTJjAs4+xYMGnNCfZc6UP6LtXDDUacBRzx6R3Cvsy++h7XxqnYIapqstw
	 cPZ/d8jMpy9PHuk44IkGoB4TX+4mBQqcsQRn+l421qQLIqMS6ehWqMEcqDPFCuJeOUO0c
	 0dNVWHBG72KL1LkCLMuezdQzAzRPT1re0eIlQjU4pHWJvZBKxAqk6nDwSHj7ub//5MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739287;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=0yHZXmXfZyS3T/LitJ3KTT6fOmqyVaO4pUEbUT++eF8=;
	b=rKLnTZ++njl6T3xG8KzT6tTJKNyDX3S60yGqvzj4M3XVS41uCDWqiO1ZwKTkKAyjs6cS
	 kZzZtBeH7Nbg2USnuT5wxNjpxXYWdvnb5qip1okQHGnEaOdSwTSb7S+ghUq1NNxeKE5ki
	 M9zFUzGN3dxAx4p0pFGBj93t2E0ErGOQm7ZQvGCn0Ng0Gfgu7w3oHpRx4MALA0bH5ZJmx
	 QFJ8dO+XbXLy2NeNK1ji09AO0kYxBwIPuncwtPkonhQyIBuEC1E1Du+9xOwwBtcAaj5J5
	 nvfke1jJMHaMPJRRByOrVmX9AMoxeT6uReZVTSUlPt31SAtYQUOXq1XWepn4XmhXRLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=PrvlZdpQ;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120DB606A338
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 120DB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=PrvlZdpQ
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 23AFDA164A;
	Tue, 08 Dec 2026 15:14:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796739283; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0yHZXmXfZyS3T/LitJ3KTT6fOmqyVaO4pUEbUT++eF8=;
	b=PrvlZdpQpe5U13lmnPy/lZUhh9ewf/yM8kuDkqaK+wYBechQbGRvTX6rJcFbr+owBXkez8
	FdCpV997p3pbGpmaQBEGmKaZ/UFMBG1whXUwqqXZW0fFHgbQcUfaKjBI8SEwLSiV+avQTe
	adJQuUXe06AH/IrUS5QzpJlku+6xYVl1Yr4CBjAqpsKOslmUoM5DsptrnMQ2QDdr05GY1W
	H3zyxOfALUoGp7saAxMjoHKWWW6qr4RNG9MV7wZSFHbvm+OMHzaR6i0Qs5oYjB2lV6qqEF
	ya1lJlrzUrMfjm1DkMb8JoOr7I7cjWXoEmeU5PgycxNquTZRqC5n/esD3q2K+g==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:14:40 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>, Michael
 Walle <michael@walle.cc>
Subject: Re: [PATCH net-next v3 4/5] net: phy: broadcom: Restore PTP
 timestamping config on PHY init
In-Reply-To: <20261207194640.1454021-5-florian.fainelli@broadcom.com>
References: <20261207194640.1454021-1-florian.fainelli@broadcom.com>
 <20261207194640.1454021-5-florian.fainelli@broadcom.com>
Message-ID: <5da4773f83148c8cf279796ff3172b2a@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 7.12.2026 20:46, Florian Fainelli wrote:
> The hardware timestamping configuration is programmed into the PHY by
> bcm_ptp_hwtstamp_set() and cached in struct bcm_ptp_private, but
> bcm_ptp_config_init() does not re-apply it. If the PHY is reset and
> initialized again, the cached state claims that timestamping is enabled
> while the TX/RX event modes and SLICE_CTRL are back to their defaults,
> so no timestamps are inserted or captured.
> 
> Split the register programming out of bcm_ptp_hwtstamp_set() and 
> re-apply
> it from bcm54xx_ptp_config_init() when a configuration is active. This 
> is
> needed by the upcoming BCM54210E cable test recovery, which resets the 
> PHY.
> 
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>

> [...]

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

Thanks,
Nicolai
