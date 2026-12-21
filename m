Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863547;
	b=wkNlMvYAA6EQStNXBA+SOkpY3AiSdSSW1Sv2xisaMXP6QgeeMleX7t5OfBhp6I1Zg4xW
	 k2Y0Is6p8BAFnEygY+g8jJzidU7bQTi++ILPkGJUyxu7alHCVwpjypCvKb86Z7UYe+Uuu
	 B7yZLW/hOq9ZBdkwkOkY9wUkJiC3I8avL5ApCuiFkP6+Y+RmuXYo7EnfPaCCat8hCCgWn
	 o39PFvKlFcv5mf53g6LFMpftcXXKQJr3UZQeUcI7MbLCkiU4G6tvKdsMc/fJM+uiQIFWG
	 amQ3y8yIhKiYH5qQtpiMa59kwilsbUlzcDObXcgVyjGFpKTj3uNgajFAESvUztfr3Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863547;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=tL/boAtoeCO5SX5mP3EhSsb8o4kRmtkwi8PtZ18LWT4=;
	b=vpJtdlVgv7AFwttIO7EObfvWmplVkGuH00fY7icnCdUwZ9JS0UlMgQ9/2w6S/wVPbXRz
	 uTJdSjWVEVzBsZ5ejfNtrez+CzPC3SC+owgWkplw8WrIx87qkEv2cWqauTX3Htqk20yjL
	 bFhTsSdFEfa2nhcRoFhLPOQ/STukF6NlR086mIs4eZic8VKMzTvkbuH3zxvYTuDls4deb
	 A1bu5+bL+MUHZAwNFW1+hcuVbsBkyLdxEQBf5Ur7NW2qoU30kflv+BWlz2WBYGQ+dWuiL
	 wpzCw5igdrKA4DIT+ROxZw6ullNKrWYbb/p/Nfa2Wx8Ot6bDx+cLa9vGhSrfCOYLPgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uNpZBAbt;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19622606A33A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19622606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uNpZBAbt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 92471C10B72;
	Mon, 21 Dec 2026 14:32:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45B1160360;
	Mon, 21 Dec 2026 14:32:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3D54E103C100D;
	Mon, 21 Dec 2026 15:32:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797863540; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=tL/boAtoeCO5SX5mP3EhSsb8o4kRmtkwi8PtZ18LWT4=;
	b=uNpZBAbtOMdwTMc48mTH7uXvPa9VEgMlf8qSnZpVOwEfoGj5kc7UYCDlL2R6xq6XVAFxs4
	AaoX8TtMfgz8FYMA4ZcnrJGeG0teTtj0VdjGvcl7XEK5e7ULkE1njqLDh8vbLwFo0I+TvL
	Eks0+4bCJzvbXH1yP1XR98J5szpUTzx+g1Hd+EjKY6WUt/WAWzdjKSuDwslRGXE/YpBcY8
	DNqUbwP5SWSDZmV+e5D/MyVs4dsNECPmpQ6aQorpdy/KJCwYqzYAyC/pKerdbpIY9p1q7D
	Kut++cwarjyiHTTzCOcEjVDnzHrSvh1CaQ4EQ4+2yLg5+fEZJj5fNAn7d2Ogng==
Message-ID: <dd366a4d-1ed1-4afa-808e-e46da7da0a77@bootlin.com>
Date: Mon, 21 Dec 2026 15:32:14 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net-next v4 9/9] net: pse-pd: tps23881: Add support for
 Vdd and Vpwr power supply
To: netdev-bot+sashiko@kernel.org
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
References: <20261218-feat_tps23861-v4-9-932bd38b723d@bootlin.com>
 <179772819554.3147.14542256444955895857@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179772819554.3147.14542256444955895857@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/20/26 01:56, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In tps23881_i2c_probe() (drivers/net/pse-pd/tps23881.c), VDD
>    and VPWR are enabled unconditionally through…
> - [Medium] net: pse-pd: tps23881: regulators enabled before reset GPIO
>    acquisition
> 
> --
> 
> net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply
> 
> This commit adds support for the Vdd and Vpwr supplies of the TPS23881.
> Probe now enables both with devm_regulator_bulk_get_enable(). The 50ms
> post-reset sleep also moves out of the reset GPIO block so it always runs,
> now that probe can power up the chip itself.
> 
>> diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
>> index 1b868e9aa3be3..de78cca508772 100644
>> --- a/drivers/net/pse-pd/tps23881.c
>> +++ b/drivers/net/pse-pd/tps23881.c
> 
> [ ... ]
> 
>> @@ -1469,6 +1471,12 @@ static int tps23881_i2c_probe(struct i2c_client *client)
>>   	if (!priv)
>>   		return -ENOMEM;
>>   
>> +	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulators),
>> +					     regulators);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret,
>> +				     "Failed to enable regulators\n");
>> +
>>   	reset = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
>>   	if (IS_ERR(reset))
>>   		return dev_err_probe(&client->dev, PTR_ERR(reset), "Failed to get reset GPIO\n");
> 
> [Severity: Medium]
> The supplies are enabled before the reset GPIO is requested. Is that
> ordering intended?

Ok I will respin and change the order.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

