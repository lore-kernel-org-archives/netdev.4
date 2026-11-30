Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038189;
	b=sq/FrolUj4L3XQWtdiJFoT6DhTHU4t6KXae+4QhtZ7m556roB42ryiBCeEE9ih68lMm/
	 6aqsCLLXUR02xC8HsuvAUiVZyELBflY214w/qQ9FbtZBnOkDjpuEwz+7U9C6k3hmuU+6d
	 VSnLLe/t8EkIm7bCLWq66+KNwJBJldrl85KPFiAOWAWky0qaSsprd1jI22UcTTByAHjcb
	 tn5EuYtcRjYH9ikCQb8By/1AKCIfd/XrLYaxf5n5UHyx6rJCTrrO5mCO7T0K2Khl8hlTm
	 ZzjXXN1cRZ8CxoLyhw17ljy81sJZlBNU6tp6WDdlY80Dl0jt5eJd1HJnfuTA6+mStLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038189;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=P/cT8eUxWT7bHj7ffmM4p3DNDzhf3fjbC6lTny1xjgo=;
	b=esqPnC4dFNrur8/xCrGhM0brZT0a6KUXeXcPITCleSvSmbamLEiXSZ4DykzRYdGB2giN
	 8MMKhZB2Gt8qjCDq2Uh9A1G6YulCS/oLhY380EG5R90UjOFcdRT8O95L6EX5oMHXv+MS8
	 Wtc5tvzQRRa7VaQwGO4g+wgKStCT1M6pU6FKiuRmo8DSQ4nNulCHTcO1rgcyhBt5Bwrun
	 5KamDmZhxa0/YaOLQ4gcD2wD9kCrdCDl0rz0B4aSvg3zkEM8fPKgwwOpLn1HBIR7QM8Q9
	 vtp1CYDANIOVc2TAR6H+rcypynRZw8iASlKrYYhCbG14k5iiWLkcyVkkTuClY1lLJaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=diuJ7UMw;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F89606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F89606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=diuJ7UMw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796038186;
	bh=Evx9tZ1kVwLsFdzh5I5ZvEwDR0D1yfu/FvEjzIs9i8Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=diuJ7UMwj7qz122MElpl3cyv0ehqHFiQbwvc37VFT5Wq41D15YZiQ+zZ6AlpvLor2
	 WsOuUPtjiHbXHiIDjO2Ozr8L7lFInYjHFvU/OqddcEHTefTF9Xj97OVsnuNpa3fu+0
	 70OV0JFkRzErXMUQ44uaZ3DdYRnAPkUJO9vHuk8oq7Tjc1PCetk4HyFlPnqMnnM120
	 2SgewmfrQ4nS5IpD9aN5sq4AkmOWYiNFddY8AF3br5viWEfhotkDYpfVfbPg3f/3FZ
	 7sd/QMTlKjXAi0A1Qkx+x+gAhh/RGHVgOlPc31GFd14mmoFvZ8zgj7VaOt3j7iPxkn
	 dxhn8hAmFAhzg==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5034617E0528;
	Mon, 30 Nov 2026 12:29:46 +0100 (CET)
Message-ID: <f827d08a-ea37-4af7-bf77-e389d0b236c7@collabora.com>
Date: Mon, 30 Nov 2026 13:29:45 +0200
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
Subject: Re: [PATCH net 10/14] net: phy: as21xxx: Fix LED hw control set for
 unsupported rules
To: Andrew Lunn <andrew@lunn.ch>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, kernel@collabora.com, netdev@vger.kernel.org
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-10-1bd2eae6ccbc@collabora.com>
 <400a6e13-31fc-47ec-af3e-afccdf64655a@lunn.ch>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <400a6e13-31fc-47ec-af3e-afccdf64655a@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 5:01 AM, Andrew Lunn wrote:
>> +	if (i == ARRAY_SIZE(as21xxx_led_supported_pattern))
>> +		return -EOPNOTSUPP;
>> +
>>  	return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
>>  			      VEND1_LED_REG(index),
>>  			      VEND1_LED_REG_A_EVENT,
> 
> This works, but maybe:
> 
> 	for (i = 0; i < ARRAY_SIZE(as21xxx_led_supported_pattern); i++)
> 		if (rules == as21xxx_led_supported_pattern[i].pattern) {
> 			val = as21xxx_led_supported_pattern[i].val;
> 			return phy_modify_mmd(phydev, MDIO_MMD_VEND1,
> 			       		      VEND1_LED_REG(index),
> 					      VEND1_LED_REG_A_EVENT,
> 					      FIELD_PREP(VEND1_LED_REG_A_EVENT,
> 					                 val));
> 
> 		}
> 
> 	return -EOPNOTSUPP
> }

On upcoming Gen2 PHY the LEDs are meant to be driven by the firmware via IPC
rather than by writing the vendor LED registers directly. The refactored block
will look like this:

	info = aeon_led_find_pattern(phydev, rules);
	if (!info)
		return -EOPNOTSUPP;

	return data->led_ops->set_event(phydev, index, info->val);

I'm happy to incorporate your suggestion if you prefer, though it will add some
churn to the diffs.

Cristian
