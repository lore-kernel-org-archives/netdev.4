Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465894;
	b=nykU4fQSelLYmSwiMvlVJ3NgRXlLlCZvpSJPRPIZwu9P9U1xF+psOqMrNurja/R2DWaA
	 lGRvqHZU2jWFe9l2M593k9bQvR0ZUEVr1BClzW7+BD7WPAXvj75x0dMJbQRsvSCcUXmC5
	 BrByz0FoHUgX/klUq5sDSiZr1WpW47HG7izgN3zIe1R7GcRt73plW9u/CRcbpnwCwsJun
	 2CiWmqkVLsb5LrMfLDnUCOVuA+g4LFrJcLsiYKnZ1ki2NXABIdlY9qTa/ylkGagH+7cSB
	 mKUGrajc0+sSo/Dsqi8dtozJ9rz2mfi1+SezZkGFi/4WcefjkkXtrLCZYnt6/kDATKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kPorqdI4WqdzGe6NcpPuZ/4Yd3uaCjohm4dVWyj9vG4=;
	b=dH3w9j7PgHPf3D3JdG0kow3qIwEDf9SIAUcxilwFU6BPQ5CbWJEheTA2G9Y/hcMdJ5kv
	 FoqNbc3qyqP6rR7SZVwY7V9Nfhy81c2KCp6rojTqbJI6wRj7Wikb6JizbLUVRWaTaTzFl
	 2jrcc+s1fyy80t3fo4QDXGJ0Na/utHMI1HzcMPdZiMbXJjXULtl/kJ2SWRJ6fkr9H4oPR
	 cLYynjFwdBRkH5fPMAh8xi/Dq3znCzws9zRl1PAF02yjTsXR9yWHNXEV+JG/AXoGMNmwN
	 Gy6+8HCLsaR0XLyQ/U9c6OUb+A/nSs6xKffEJDqyh6FR2LCcdARqxqU34AVAFuVwK4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=ZboGY564;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9603606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9603606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=ZboGY564
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86588998470so69244a34.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797465893; x=1798070693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kPorqdI4WqdzGe6NcpPuZ/4Yd3uaCjohm4dVWyj9vG4=;
        b=ZboGY564/wcrVRZWDX0xTiNaHiwSq8uKwljeo4oG3xvXw/S1GP8BH4Uz1cGnrEplEt
         R7cwx7/62DF4qczOl4ZjQ9BJaYAp9IshK7BdmGLprkhE2vSDZlafI992x25rhrPOWCYx
         Al+wlGKBhqcFa0G8XieFecN6q18coLDIqCTOfpQfDPPD7HSmc7ZAKV9TjafwYfqj56UW
         OY0L40oL5oHOHPbtMvhAzzvusfQUCMF2S9AvMmvoADzGcqMsc3sPeutIUh/w5COKFVna
         QHM7qqY2R3VoG577Nl4EWfcPy9OK54xhQ/ARQxQ4jUv7T8Vcs4N/EA+Cf1COJ1d8zukx
         U1gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465893; x=1798070693;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kPorqdI4WqdzGe6NcpPuZ/4Yd3uaCjohm4dVWyj9vG4=;
        b=0ZT/yBDD0MYvR2dff90ut1J1umInVUEVuc3fe0zNHXwLKkoqQicrzVr5ZM13x57bF7
         Ijsw2pUsOigUwID7m++oMo6Tyve3ReQXyaSpZgIRoSpnheBRIkHTkz8Iz2RJOxnadEgY
         HIDjBwSdVvLw4bX2IOZkRPVvc4XiLB0f9Oqel5UCQduzNhfwxJUhEiqdqPUqZ2Q6eP4R
         zUVBFy8jABtWG7hQIMDMN/f+KSdcKUEOMIK3zcipMzA5ZjkPvobZR6oC+VQjvru1uZeV
         3tUCaUi67j3cvHAgTCEnIgAOgCOSqOP48aicjpEPStFP3csDp6yj4PnPdc80OkO9Kmjy
         UoSw==
X-Forwarded-Encrypted: i=1; AL+hErGJfrqi8+cmYoNxjcNNbfO87v2iIm9ttvF+uGk8uiHeH4r4JywCydrpfbhOTJmZThM+7AIic40=@vger.kernel.org
X-Gm-Message-State: AB4q+uEttzb8jUNsOkYvGd8iTrNCcTK19H93kTnn05TNfBO6GKgbXMX5
	VrRc5NFHMszr1Av+vQMuJtioQsLme68HiHn5yhXzrdmX8vulJdA3EZhuFz8gFGoeAnY=
X-Gm-Gg: AZFdTZfJoCsvUjdGKPrCO600BRmCvEO6y2G1747Nd0yocE7ko7t924o96+5E/DCUMXK
	c91Zc7LFKmO1KBoUufI7ioIlRaH79A5/bLPIU/YdBUv2xlb/Y+cQ9u3AXSGajE5mw79J5E9XX9S
	Lx1C74Es2cn3YE5waNLX0LdVbQ3/Ci6SYfYQRyW3jCG87ZFzjQWhJmxE19vAfMP0Ya1e1ysj7m8
	Z4OcANMIXP/Q5DQ8Vu/thZ4RmqMOqhxl3t7LWjeoKCsktAfMFHSNdDlA/Oppa2UDcUMrxSTLUeW
	tIMisenpxmJMYZWytD5RhbXCghikLhu+MOVRnhIrzYlwtGiMP99i2DZ+mh1B7EZ2DKX3RQ0L3Gq
	Yc068BzdqagkjBJDueKBb4Wfr6X5u/0fHy5xP1u1maCEvAMNlip4nvHl6L7qqx7+rPcAtQiOq/M
	Kkz9TxU4Ez5N03el51wF3vSGzNoyBoEcjLJ0uXRXdj8koJM6ioRgWYfWvdI6wCcT12tHm1yq8gD
	vcXZ8CbTAwVshqKS7jkZh0yvtDFPDYZrgGBRsjvb2vifJJDhWWjE8E0rYINCcayGIpEN0atpuvQ
	EDgOAOiT4JbfsyrX0gZfQ1jXQRfNgGFh8aZ8IBLeaBtTGHp3JjvbGg==
X-Received: by 2002:a05:6830:719c:b0:829:2af1:a07d with SMTP id 46e09a7af769-86630491d5emr201088a34.5.1797465892739;
        Wed, 16 Dec 2026 16:04:52 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm7306289a34.18.2026.12.16.16.04.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:04:52 -0800 (PST)
Message-ID: <73e0a4e2-731d-4dff-970c-951ed8a9c790@riscstar.com>
Date: Wed, 16 Dec 2026 18:04:50 -0600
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
Subject: Re: [PATCH net-next v2 2/2] net: phy: qcom: qca808x: Add regulator
 management
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 hkallweit1@gmail.com, linux@armlinux.org.uk
Cc: Daniel Thompson <daniel@riscstar.com>, ansuelsmth@gmail.com,
 donggeunyoo.kernel@gmail.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, devicetree@vger.kernel.org,
 netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261015143849.483339-1-elder@riscstar.com>
 <20261015143849.483339-3-elder@riscstar.com>
 <e5be1492-d646-4233-8845-c0f1b4f2cbd5@bootlin.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <e5be1492-d646-4233-8845-c0f1b4f2cbd5@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/15/26 10:16 AM, Maxime Chevallier wrote:
> Hi,
> 
> On 10/15/26 16:38, Alex Elder wrote:
>> From: Daniel Thompson <daniel@riscstar.com>
>>
>> QCA8081 appears in embedded board designs paired with GPIO controlled
>> regulators for its power rails. Add logic to allow these regulators to
>> be turned on during a probe.
>>
>> In order to avoid the complexity of tracking state for suspend with and
>> without WoL we take a tremendously simple "always-on" approach to
>> regulator management, essentially relying on BMCR_PDOWN to conserve
>> power when the phy device exists.
>>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Co-developed-by: Alex Elder <elder@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>

It's been quite a while but I'll finally be sending v3 of
this series.  It's basically not going to change:
- Adding Krzysztof's Acked-by tag on the first patch
- Adding Maxime's Reviewed-by tag on the second patch

All of the discussion was about the delay that occurs
if any of the optional regulators was enabled:
     fsleep(phydev->mdio.reset_assert_delay);

Maxime thought that value "Kinda makes sense" even though
it might be too short.  I'm going to keep his Reviewed-by
tag, so will not change how the delay period is determined.

Ayaan provided a good summary of what the PHY's datasheet
says for its power-up sequence, and the worst case of
22.2 msec (we'll use 23) should be fine.

So while it won't show up in this series, the DTS file for
the MDIO's PHY node will include this:

     reset-assert-us = <23000>;

					-Alex
>> ---
>>   drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>>   1 file changed, 29 insertions(+)
>>
>> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
>> index bab26e4c61408..4aba513b9a512 100644
>> --- a/drivers/net/phy/qcom/qca808x.c
>> +++ b/drivers/net/phy/qcom/qca808x.c
>> @@ -1,6 +1,7 @@
>>   // SPDX-License-Identifier: GPL-2.0+
>>   
>>   #include <linux/phy.h>
>> +#include <linux/regulator/consumer.h>
>>   #include <linux/module.h>
>>   
>>   #include "qcom.h"
>> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
>>   		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>>   }
>>   
>> +static int qca808x_power_on(struct phy_device *phydev)
>> +{
>> +	static const char * const regulator_names[] = {
>> +		"avdd18", "vdd", "vdd18", "vdd125"
>> +	};
>> +	struct device *dev = &phydev->mdio.dev;
>> +	u32 count = 0;
>> +	int ret;
>> +
>> +	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
>> +		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
>> +		if (!ret)
>> +			count++;
>> +		else if (ret != -ENODEV)
>> +			return ret;
>> +	}
>> +
>> +	if (count)
>> +		fsleep(phydev->mdio.reset_assert_delay);
> 
> Kinda makes sense to use that delay as a basis, it may be too short in
> some odd cases but I guess it's good enough of an approximation here,
> 
>> +
>> +	return 0;
>> +}
>> +
>>   static int qca808x_probe(struct phy_device *phydev)
>>   {
>>   	struct device *dev = &phydev->mdio.dev;
>>   	struct qca808x_priv *priv;
>> +	int ret;
>>   
>>   	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
>>   	if (!priv)
>>   		return -ENOMEM;
>>   
>> +	ret = qca808x_power_on(phydev);
>> +	if (ret)
>> +		return ret;
>> +
>>   	priv->led_polarity_mode = QCA808X_PHY_LED_UNSET;
>>   
>>   	phydev->priv = priv;
> 
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> Maxime

