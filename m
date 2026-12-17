Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491610;
	b=RjT7lSvsg1LWRV8eQQWNXrGa2qegdVh3nIO2k595g0J6ilNJPjx8fRKmq84/ewS6U1f/
	 gIGJ286kR3JAQVt/zbWYwGBWfLzk7/rNdQyQzrjfkTRb8SeEiZmz2QwSC/8bSddtcJrd1
	 S8bfRTpU07iAe7UpgwwkqUvDzHdEwuNWy1qF1NOrzGmbiA2vKMBMyXJLp+ac0hws+4tn7
	 CP+VfKH0yGLpJ9KfzZyisV1aGi7BvsWpMwTFweYpx9DXdi0g4tbuxSqkYp2FNxhDhzWLd
	 OR0aIYASnfVM1Rt1cVuDFYIMACROdTbMnILuFQVpmbrR+lDcWG58ymwr6YNdez2gC8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491610;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=EsqoLNoXieqZ2muid7wMpR3llLg6thA+NNuT9B4jZ0E=;
	b=fnCtlzxukbEiFIrpTcXc3f35iUASe2uT1kjwiVDhU8QzJJpRyjA2oX7CPr9H+peG4xNL
	 /1tA/oDX/+oDfKpZRNliRowAOK9T3pSnZprJBLMcs01CzLoG9XlQIiQbtnQIuBdrYbnTm
	 qA1xJvnHmLhyZkb7E3Ewsne2Sz0dhW9ZySHNYk9YOUECFBS9sj5+XhKhf9M9O5M3Aeh/u
	 PT4BHEXU4VnSuQ5uCP6VOqii6yRd15p0zXHjOtaSlySRyf/Bp4HsFW/KqzEH2Cm7iOH1J
	 yJt+j5c8nnJSK49zrdAu/Fi15k6KgAP4DIBnaf4Vcsf1nGNelZdxqpvMJGu0nBE6J+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=T5JtH6yJ;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08B8606A32D;
	Thu, 17 Dec 2026 07:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=T5JtH6yJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A9A814E419F8;
	Thu, 17 Dec 2026 07:13:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 75A68604ED;
	Thu, 17 Dec 2026 07:13:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 46FFC103C125C;
	Thu, 17 Dec 2026 08:13:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797491604; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=EsqoLNoXieqZ2muid7wMpR3llLg6thA+NNuT9B4jZ0E=;
	b=T5JtH6yJBFs4rj63slxxud17f6ocexgXMcibklxlYVQm/LpGGsEEE3qvaApUA14CPhDObs
	u+jE5RcTlw4S/z83p0LYxo2yb59FAwpdiErUx9AaTHkL2bOTFi4a6JNJK9my9q1ZSr8t1f
	i6I6Ht+afl0fTucyOWDO2dNyHu/wlUPlHwkBpRyme3JcirnozedBJZ3J5wbqd0a/0grHQq
	9Q9IVM55G3pQsjbtAKyKaF5zCMgSR8nkojv1XqscdPpyHIZfA8l8gx9uaNSHlCe2tczPrZ
	8/E9qL6eU4J8JQTsePsE0kkTXEB4h3bNZY5Qix1uQPrIB69LPu8DHd3gngXsnQ==
Message-ID: <5ceb7e9f-6423-4ce7-ae22-2154cd241db9@bootlin.com>
Date: Thu, 17 Dec 2026 08:13:16 +0100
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
Subject: Re: [PATCH net-next 2/2] selftests: drv-net: Introduce a selftest for
 ethtool EEE
To: Andrew Lunn <andrew@lunn.ch>
Cc: Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
 Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Russell King <linux@armlinux.org.uk>, Heiner Kallweit
 <hkallweit1@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Florian Fainelli <f.fainelli@gmail.com>, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
 <20261210155631.149671-3-maxime.chevallier@bootlin.com>
 <37e6bb37-9cd5-42e7-ae37-541fc4c451e8@lunn.ch>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <37e6bb37-9cd5-42e7-ae37-541fc4c451e8@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/15/26 14:26, Andrew Lunn wrote:
>> +def eee_test_active(cfg):
>> +    """ Validate that the EEE status matches what both ends advertise.
>> +
>> +    EEE is reported as active only when it's enabled, and when both the local
>> +    device and the peer advertise it for the speed the link runs at.
>> +
>> +    Failing this test can happen if the MAC driver reports EEE as active
>> +    without looking at the negotiation result.
>> +    """
>> +
>> +    eee = eee_setup(cfg)
>> +    link = ethtool(f"{cfg.ifname}", json=True)[0]
>> +
>> +    ret, lp_adv = get_local_eee_lp_advertising(cfg)
>> +    if ret != 0:
>> +        raise KsftSkipEx(f"{cfg.ifname} doesn't report the LP's advertising")
> 
> If we have got this far, we know the device under test has basic EEE
> support. Rather than skip if LP is missing, maybe it should return a
> failure, in order to encourage LP being provided?

Yes good point

> 
>> +@ksft_disruptive
>> +def eee_test_advertise_disabled(cfg):
>> +    """ Validate that we don't advertise EEE when it's disabled.
>> +
>> +    This runs with 'eee off', or as-is on devices that don't support EEE at
>> +    all. In both cases the LP must not see any EEE mode from us.
>> +
>> +    Some PHYs advertise EEE out of reset. phylib clears the advertisement when
>> +    EEE is disabled, which is also the case when the MAC driver never called
>> +    phy_support_eee().
>> +
>> +    Failing this test likely means that the PHY keeps advertising EEE on its
>> +    own, either because nothing clears its advertisement, or because the PHY
>> +    driver uses the wrong register for it.
> 
> I can think of one more reason. The PHY device is doing EEE on its
> own, without the help of the MAC, and without any controls. For
> phylib, the PHY driver is missing the .disable_autonomous_eee callback
> to turn this off.

Ah true yes, I'll update that

> 
> EEE only works in full duplex modes. So you could check that:
> 
> 1: Local supported/advertised/LP never lists Half link modes.
> 
> 2: If both ends support a common Half link mode, start in a common
> Full link mode with EEE enabled, and then cause the link to
> renegotiate to the Half mode. Check that EEE is disabled. Then return
> back to the Full mode and ensure EEE is enabled again and no settings
> have changed.

Ok for that too yes :)

I was also wondering if we should throw-in some tests that would actually
run traffic through the interfaces with LPI on/off on each end, as a poorly
configured EEE can also create instabilities, but that would also substantially
increase the tests's runtime...

Maxime


