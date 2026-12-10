Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898488;
	b=uVwQ7Vp0/HoNZKIOsSFI9A53FgIu9nfHGcvfzd7e8qjFv7brQ0x3/DcyzdZ0aquZvsr9
	 UUGL6lAVvjotsdH7rO7jqRPlX3UOtdzsT3lDn35jl2mJA1cATPjEV/MK50FpxfLLoSg7f
	 u21vU3z28rLc6u1o86dbETtUFQyHiLtnszwUPl0UN2bwppFMQWsrDqEL+ySjVU+0s+2+K
	 hJdKgRKKJRznKI0FGTXnMxVP+0VpC8uJzw+xvK59+xWsBR4sh0LGcl3ylt7a+SMyz6fny
	 hW3Chs2EP/6NYk7egm6tMlx3q5Z6WItN1lHLDyx/ae5uP8wGvSfqNk19XeS4u0mV93w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898488;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=468dfXl3xmcshL/rj+e9hrbfurpyDPG3q/tvlcX3XXk=;
	b=0xLWfQ1QTaooGfcMDp5GSga9nOTP0u8dOdIj1MdB9xQ9ObQqr5ZChpMzFH38DTywQove
	 GzSmaQmRvk/B7diwG4vvsgaucGFzdVgt7+p3gMP0m3Wl3/3pKSs01MmjjpMhZ7LTTc0dh
	 8JOauqPmw/qE2VqMDsxCq8egr/iwPjTpRCZD2NIX/+t4+rgDaLeJ7VFPEF3msVOSYOwhq
	 Pfa/TOQsVgdLnp94kwsyqDLlUdUUUvSvjni4bnco11W8BHhHOBxZaUHZrN9WRQOyVQhFr
	 mqbQBGHqmh56lUUXzC0I7tFstYJTac3exdPf7AW7zahvoHoLexLRZ3Jlj0nnZBzSKJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MVApjoqt;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1461D606A325;
	Thu, 10 Dec 2026 10:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1461D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MVApjoqt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796898486;
	bh=Ak1f5hmoeU+ly+p084FQJ0enQyIDSbS7BebMCg7GYGw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=MVApjoqt4vId4E3A4tazMYlbTJ9CoFz2rW5Cb1+wmO2HyF4CF2bdQgzMD+jrRlsWl
	 AZW8s0ckt1sPXEFKBCT9b06lQoZBJLfYyB3uAxpcPL+D+fayT1VHiSkD9Rov78K6fH
	 MjjvUV9IC8J4loEujFBHfu7YX0eZfzdhZK9Ogd7cDW35We7+V2RsgGWkVZ8l1rp9TI
	 +2EGmHtpk+zr5epSIwD5zcO50RQixkPFYW4gSy+lpaEqz1qzdpn7mgp9GTAEuobHyW
	 eZRaqVQfnjzXITz2v54LvzUrI/UNiKaWf7Q2qgVfipshINI5EK3oB4i0fxdH7PE8ZB
	 1PRL0WU9zJhkw==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C0B7717E05BD;
	Thu, 10 Dec 2026 11:28:05 +0100 (CET)
Message-ID: <150146c8-28a1-4111-b1ba-14c2478f6fe7@collabora.com>
Date: Thu, 10 Dec 2026 12:28:05 +0200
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
Subject: Re: [PATCH net-next 01/23] net: phy: Add .validate_aneg driver
 callback
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, kernel@collabora.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-1-f38c790f65bb@collabora.com>
 <31618470-0721-491a-a407-81678f3935f2@lunn.ch>
 <77673913-cf17-484b-ad36-90538e69725b@collabora.com>
 <e9032af3-b422-4851-acee-2e126fa14193@lunn.ch>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <e9032af3-b422-4851-acee-2e126fa14193@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 3:38 AM, Andrew Lunn wrote:
>>> -EOPNOTSUPP. User space is passing a perfectly valid request, so
>>> -EINVAL would be wrong. It is that this PHY cannot support it which is
>>> the problem.
>>
>> Thanks for pointing this out.
>>
>> I actually implemented it as you suggested initially:
>>
>>     $ ethtool -s eth1 advertise 0x800000000000
>>     netlink error: link settings update failed
>>     netlink error: Not supported
>>
>> Then I wondered whether users might interpret this message as 'advertise' not
>> being supported at all, so I switched to:
>>
>>     $ ethtool -s eth1 advertise 0x800000000000
>>     netlink error: link settings update failed
>>     netlink error: Invalid argument
>>
>> which seemed to better indicate that only the argument was being rejected.
>>
>> Your explanation makes it clear now that -EOPNOTSUPP is the right choice here,
>> so I'll fix this in the next revision.
> 
> This is where having extack would be useful.
> 
> There are however a lot of instances of set_link_ksettings(), so
> adding another parameter is going to be quite invasive.
> 
> I wounder if it could be added to struct ethtool_link_ksettings. The k
> is there to differentiate from ethtool_link_settings, which is passed
> over the IOCTL interface. With the k it means it is kernel internal,
> so it should be possible to extend it without issue.

That sounds like a very promising approach, let me try it out.

Thanks,
Cristian
