Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512617;
	b=A/V/7MRhwJim1jlZtESoIAXwMZncmSwP1rl0oJLTS2arsQ+TNfJAVYC1PUHrb8zZyNEh
	 YkCYH9Q7Pkh7jI1sHwK5550gje0jueUSDQH+ldW23wsmg/tP74YkN3C0PLFgRQdyowCC6
	 BbpPr1isJVtXxFgWzob5LRHdLZaBZjdyXAILarIMaLONeIFDOzMtoxKx0HcS0jStH1R+t
	 E3ID8O0DQWDLGF8pkNs5NuVBZh9GQhuqVUkhZF64Ju8gTGOxA+wdeJXSLZIvb1fLstvrM
	 iSxvCAX1mMvH42OP5PTe6rLOtJs2w54CsA1NxN+YqMOtzkQSbMTKBT/RTw5kEJkM/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=czsgLwVtgJcgiwNSdUwwcb/6J9x1TIEZ4CCmk0r1WuQ=;
	b=XR6DCrR6JHAXKldMkqh9Dj8aOTZQtD6/zeecs/ISMtqTX9vuiLa963n44dk4mC+ltIzj
	 z+7f8JQIy+vjNmQpkUsLUqBkDXZyMpIB+NJqGgGy6kEPE5m7aXVoKYAQfPbNWGWsgG7Xm
	 AAaq5m1wd7pqsOn47oK2SUmBQSYxgUtfTNjpg1x2xft2QSJyg2XAmM/bMJyF3Hph2ZOjv
	 PIij26YIh6v0ms2vrLKf7zbTRex1Pnc8PndGiIGtnY3B8AOH59G+OecUoezmEIo55FhPZ
	 /Yq5osvc5w3N8+g/SKMLntjIjNqcfHqAx9b06W+ti6I0HZOB1SbX62ScR4Ej1a4VVhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=p7MZ7EzW;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BDE606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=p7MZ7EzW
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-865799869e1so444783a34.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797512615; x=1798117415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czsgLwVtgJcgiwNSdUwwcb/6J9x1TIEZ4CCmk0r1WuQ=;
        b=p7MZ7EzW49j2fBrXCg/q1W1//gY/kw+l/Cc8EiRQshrUM3CCWIMpqvLuWCbzvz07gE
         jN6BQQSarXSoHs0WHgNgHjYo6yQfRsgfNmzTwMJBI9jqI9y5XT/YsOO5KUjs3shwDD8E
         lnfFdKkWOsIDi8+JGoVXpBQD4p/9F2HtXd7iYGdobb/DmpIS1SdH2wJiDifxqg7ql22I
         EhWt01u1nmdae779k/OIIErkfI8gcanCaJ3EHfKm1uue12NYLjKSw+rSK+qWpET4S6Rp
         BihpFJxb3+8YEnPRB+F+XmupKzGWZajX4jTVTbpuu5NemElUlG3PHU1l6wx/4VYrd3Ew
         S9og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512615; x=1798117415;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=czsgLwVtgJcgiwNSdUwwcb/6J9x1TIEZ4CCmk0r1WuQ=;
        b=Ac7QxjDir6oblpfKgkLE4CH/ssji+t3y0AY4RuVvqiOWk8/kM4D3DmTavSn4sjaUzj
         7J2e+VSVeqXhjw4GqQLrfmgHrpbTOqv913e457fo5QJU5FE8VIEaS56MnPiqqDaNZHY7
         J7y+3H+PkfLtXqFkYaeS0atUe5Er3XdQfuITEknt5fx9ZB3YlNRljSNGudy036BYtSiD
         uISoJEr6/0LkLsP0iaJC52lFwRZOxTcxCOk9hcW43/aXt8+U9LT1bSmFPX68F71k1NvP
         lIJiX/TP84XeLXcdbtyxJogWUPF24l4bz4rEFo1sYKnpQ+fxwZGtD+jZ2VIiFjHrE08g
         RTmA==
X-Forwarded-Encrypted: i=1; AL+hErHN0RU7HEwKfsyNOCxHdcpDj/y3QdyK7NM0HhY+s2iBg4snjxfIpPenzEEZQzdKNy+kPDFHoAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ4evI774qdJ575iCQatJFPdd+0SnzMdjw5OCNxuPNGjuB4Pud
	n3nAlPzBjrV4zGkaYKpIVPicXRuQwmw1utdF+FhweEAeI3BXd6EGEI1g6nmR0RS2XoM=
X-Gm-Gg: AZFdTZduS03IJfpvXSP1bCmAPaZQ0/KqmDrdNBO/L0wbNRQu68GEPIp4GEzrInQfDPI
	+RtqKcNExxNTRO3BF47Zj9/ykHdHhGn3X5gvDXr6DZKAQYmmROyt0b/1DSu64m7otcdMu3w4N7k
	siw33TE0+TsG6xdHRa8KfE11nxH1WA0EewZphTz8w/cNvcACseUPiAZocBggRDgPVseqRB3FhO2
	XjR9azRWmKrkHT/+uT0DBQBKjDbhvnogJC0TXwMeEUvAufEi9WewMWhRv8404Z7NOl3P+tsmcGm
	kJ0yMJG8cV2IcbUCLZQkLst5vF63RUMXAKMZRUVwoA86ezlGQ/BdsfUR6SlH3Heb1kCQjck+kgf
	WD/WBkNI9oIopRMCtPdLR0RDkjLNHHYfiqIA/jee3u7nJsgG81myC5IXy48PeSA4FReHQhIJMJU
	m6r9FCTwPNNv+WtsN3PAKwdiWe1gpGUIg/ad92SUkv3PLmoMuUA7rkAVMCz/EdD4zL5O08WHRhP
	kXExqlW4cSdKxNl5LTPExStLm5iKYsqcAUcSM2Irfko78txEuMvA7ITpxjOJH6NiahM4BcNEzf4
	vVbS6UaqrJVtY6wCQjesaaRsNpY1Q8KdzbNqhiPQZU1MmfawJdvvQGM=
X-Received: by 2002:a05:6830:2708:b0:864:4c58:7c97 with SMTP id 46e09a7af769-866302e232fmr1291011a34.0.1797512615353;
        Thu, 17 Dec 2026 05:03:35 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c87esm8539880a34.11.2026.12.17.05.03.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:03:34 -0800 (PST)
Message-ID: <56330ef2-be6c-4aa9-aa54-81378dde10db@riscstar.com>
Date: Thu, 17 Dec 2026 07:03:33 -0600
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
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hkallweit1@gmail.com, linux@armlinux.org.uk,
 Daniel Thompson <daniel@riscstar.com>, ansuelsmth@gmail.com,
 donggeunyoo.kernel@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
 devicetree@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Maxime Chevallier <maxime.chevallier@bootlin.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
 <ayOGQ7+UwDTlsN6g@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <ayOGQ7+UwDTlsN6g@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 12:50 AM, Mohd Ayaan Anwar wrote:
> On Wed, Dec 16, 2026 at 06:12:47PM -0600, Alex Elder wrote:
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
>> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Co-developed-by: Alex Elder <elder@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v6: - Added Maxime's Reviewed-by tag
>>
>>   drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>>   1 file changed, 29 insertions(+)
>>
>> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
>> index 59084c03e7a95..ec05b77b99542 100644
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
> Nit: should we just do fsleep(23000) here? Since "reset-assert-us" is
> not a required property in the binding.
I do like that better, because the number was derived
from information in the PHY's datasheet (so shouldn't
need to be variable).  The delay also is not what that
devicetree property represents.

I thought about making that change, but thought it might
mean I should drop Maxime's Reviewed-by tag and left it
the way it was, instead.

> I am fine with both approaches, so:

Thank you.  I'm going to give others some time to comment,
but unless someone else objects, I will implement your
suggestion.  Something like:

#define QCA808X_PHY_POST_RESET_DELAY	23000	/* usec */

	if (count)
		fsleep(QCA808X_PHY_POST_RESET_DELAY);

					-Alex

> Reviewed-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> 
> 	Ayaan

