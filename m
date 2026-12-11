Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000548;
	b=Rx3YRk5eO+5Ukl7nmaNMZfwfF+vJD4GdTIIp0rIzB9WZz/senSlxJ3hEIXoPNnGc0ZuP
	 Ns9vuTRiCJbHtFxpU1oIROQhFWkHiUDpiI3YWwtnCjLfL8zTAn7C44rfqkw1L9dQOzUaS
	 x7EMxB2rw1SSXMQZoJ75mk1XtgvMk960KFhSgTdRzJZPaVTRl1kzK7wQfMuMEDPb9Inyt
	 TMFesGqW+uLAjH50I5DYaLU06TboGBsh9PY2bWJjV/Q/0aZqrAcLFf3PblvFojkHaMfuB
	 fKAxTMX5xmepfj75Ha0sJQb6Fm2ebH1y9kOFIy/NfbxV4lFsqg50tK6CCClyfv5ohZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000548;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=PM3YOyT35okv8fRNqdVxMMqa+LvBGHRgu3cSe2uqOtw=;
	b=D0yO5jQgjY+6gfDNfLK/IYd6o+TOUiS/Mvu6YlDjZiSEOsPC1ZC068ckAzFWpzUfxY/0
	 CsllD6XwFVTTWiAxmIt1GRkY5D0SDAhv+/seV2/I0UmknRH4ICLjY4m5XszKCAeeasn3v
	 Xsuz1I2PzoMjZEnzkVyVABArMw+/oqqhyK3qILBzpnKLsgnKQXTg1xeMtL03Q1sq9R1e8
	 XqEqf47XBS1uTstJaAH0ikMBFTDFGyzij4XIV3h6DKlHz8FCGlCVvy271kXVJXeMJ9Fxa
	 FWWo57pE3hVKHAwUC0o8y3922XmPv0Rx7TBXSQZwH4oFWwpcdhZFEF0XgtKphKRG3UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LCFtBNja;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A814F606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A814F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LCFtBNja
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E34FD1A19A1;
	Fri, 11 Dec 2026 14:49:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A28DE60223;
	Fri, 11 Dec 2026 14:49:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1288811ED085E;
	Fri, 11 Dec 2026 15:48:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797000543; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=PM3YOyT35okv8fRNqdVxMMqa+LvBGHRgu3cSe2uqOtw=;
	b=LCFtBNjaLQx4BkN45acNplvITE3hSFuqLmCMLDcO5lM0IK/PEKEp79/9tiSJ06a7SWQIGX
	oa8Jvz0uZy2u5/JaLvbk54tBnqYstrApFo8lk4wfUo9zt12y4Atwz6UQjpyyBREYAFz1oA
	EGRA0HSP/wkgLLO6ZVXrrSrcH4XZi0uD1NTmQJyFu67D6ed7fD7eX9EsNscJEa1D9aXOJp
	JMhWx5Z8tBRjRajVZt9w4dJbZkwaYB0lJ2CFbFohw15LJelF4j6W3cPvnOPWJEl4abDVYY
	33SPizXnEw9gHLDIYngPbbjg1qZjhYNbdO58WljM9KDFwtfTn2MUAIvFxG0/4A==
Message-ID: <71acd8ae-5048-4fc0-ae22-6c27ca74691d@bootlin.com>
Date: Fri, 11 Dec 2026 15:48:51 +0100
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
Subject: Re: [PATCH net-next 12/12] ARM: dts: turris-omnia: Describe the WAN
 port multiplexer
To: =?UTF-8?Q?Marek_Beh=C3=BAn?= <kabel@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, davem@davemloft.net,
 Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 Eric Dumazet <edumazet@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Russell King <linux@armlinux.org.uk>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Christophe Leroy <christophe.leroy@csgroup.eu>,
 Herve Codina <herve.codina@bootlin.com>,
 Florian Fainelli <f.fainelli@gmail.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 =?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>,
 Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com,
 Daniel Golle <daniel@makrotopia.org>,
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
 Frank Wunderlich <frank.wunderlich@linux.dev>,
 Pietro Ameruoso <p.ameruoso@live.it>, Aleksei Sviridkin <f@lex.la>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-13-maxime.chevallier@bootlin.com>
 <axk2gdWw1w_WudUN@solitude> <699e75e2-447c-4b5c-9922-5a2632b9ff04@lunn.ch>
 <cf1da36c-832b-4c9c-82d9-213e7d939e89@bootlin.com>
 <axqVb6gEUMpzE13C@solitude>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <axqVb6gEUMpzE13C@solitude>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Marek,

On 12/10/26 13:39, Marek Behún wrote:

> Maxime, I am confident that your board is revision 32+,
> I remember I specifically sent you such board in order for
> you to be able to play with this.
> 
> Turris Omnia (rev 32+):
> 
>     +----------+
>     |          |
>     v          |
>    MCU--+      |
>         |      |
> 	v /---SFP
>   MAC - MUX
>           \---PHY - RJ45

Yo this is nice !

This makes me wonder if I shouldn't be sending the GPIO mux first
then, between this and Nicolò's remarks, it would help a lot with
the reviewability, albeit making the series larger.

Let me give this a shot and submit a V2 then, this is cool !

Maxime

