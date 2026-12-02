Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224338;
	b=mElhkpFUMyTDzl2LRYhsMTCIsOw5PFk/VI/2Kzb9MNm8tVwqovaWeSZ/B+Ujz6HE5Oe8
	 sZQjX/Z+ZDDXixIOhqmN8LbFnvxFADyeZVYDhJrCqKTqQsAUkE/WRBfoMONT38xD6pmqP
	 K1WtDKRL4rGcPkwVtjEafLQzbBYQUzJvDm2tWW1uW69CMc95vZtOUwIkyQ1RETTBUVRAw
	 QX3l4DJTTyQ+GtfsBPwfnXG1LkjgQAFeMXL8BiweNu0gCO5g01uJ4Ll3FFjeY89zcrLLh
	 DBrY7lKxcU1yxDzG965MicNhL6en4D9ujyMzfek8KutAOOH9OrUKyg8wXUelW9JQhyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224338;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=86UntKuCnPZ84FC9uQgjKdkmSzfvrtmo0xXtw2XfUlA=;
	b=P5hLwFZbx96ROyVIvEHtW1OsoLbCe2DYf0ogEyNe0kBE8ANkLgNCzO0Zf+8s57vDX25m
	 Qyks9ZtxU3+Cxs7myajKjKT50EX+PW0qE/p4DxyJv5GEkH33hK2mXXIiKc6B59pLZtJGc
	 FmvBhvOewWOGHGcG1Z58x56XdWKEdDaNQZxmxlmWFYnDI0USfPHdgLYipWjE5PKVtOXMS
	 xbgFnKJ5qkFNLCWZ8jKMvFRAvSNUu5jkcQ/myiZSskEHy0QGnYwshsxS3ibskjWE3HqHa
	 HZN7/RuPZDP+PKiuwpOzpRagUhcSlhBA/xPTqARDUcrdyQ+Lshfle6emG8JnRR27lWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XyssoNCg;
	arc=none smtp.remote-ip=91.218.175.10
Received: from mta0.migadu.com (out-10.mta0.migadu.com [91.218.175.10])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2D3606A323
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 15:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C2D3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XyssoNCg
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3gTu3QWd7WX9BowLAgfQkkM2oaR1Ctti9NsNG6rr1qY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796224335; v=1; x=1796829135;
 b=XyssoNCgvVoP5nH/0+JZgnAqZj1pvB2J+vfnR3ezll1jDPiuPlvrQolYICjNQOJvkL+VUSgO
 TgzSeui8QbY+jRjaJKALSFzhTLxwr6tI/jjaPie6gsXMQv3/iGyAhxB7BJNM90U/Vc6u1JIIzIo
 lPphHgD6tFe4ldJr5nnNZhmc=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 26ae7c5928ea3ff1;
	Wed, 02 Dec 2026 15:12:15 +0000
X-Mizu-Trace-ID: 26ae7c5928ea3ff1
X-Migadu-Flow: FLOW_OUT
Message-ID: <fb25c3d9-a352-4afa-ac21-415554a6bffe@linux.dev>
Date: Wed, 2 Dec 2026 15:12:10 +0000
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
Subject: Re: [PATCH net-next 3/3] net: usb: ax88179: Enable PTP
To: Birger Koblitz <mail@birger-koblitz.de>, Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
 <20261129-ptp-v1-3-8148c402beaf@birger-koblitz.de>
 <b0be6f63-f8c1-4d6f-99a1-bf709e70dfd1@lunn.ch>
 <74970c25-597f-4a33-871e-f46db5606acb@birger-koblitz.de>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <74970c25-597f-4a33-871e-f46db5606acb@birger-koblitz.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 29/11/2026 17:24, Birger Koblitz wrote:
> Thanks Andrew for reviewing this!
> 
> On 29/11/2026 4:48 pm, Andrew Lunn wrote:
>>> +static bool ptp_enable;
>>> +module_param(ptp_enable, bool, 0);
>>> +MODULE_PARM_DESC(ptp_enable, "Enable PTP hardware timestamping");
>>> +
>>
>> Module parameters are not liked. Is this needed? Why not always enable
>> it?
> I was not aware of that. I will enable PTP by default. That it disables 
> NETIF_F_SG and NETIF_F_TSO is probably a small price for users of the 
> AX88179A for the extra PTP functionality, and on the AX88279 no impact 
> on the rest of the features whatsoever. PTP also does not cost any 
> resources when not in use.

Is it possible to dynamically disable NETIF_F_SG and NETIF_F_TSO when HW
timestamps are requested?

> 
>>
>>> @@ -182,6 +190,7 @@ static int ax88179a_suspend(struct usb_interface 
>>> *intf, pm_message_t message)
>>>       }
>>>       ax88179_set_pm_mode(dev, false);
>>> +
>>>       return 0;
>>
>> Stray white space change.
> Oops, will fix.
> 
> Birger
> 

