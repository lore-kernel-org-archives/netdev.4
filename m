Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034935;
	b=aSLFcuE7fe2bhg+L0zJA3YWf/J9WtxBeseaWJ1vAzlkyMNdvRe2HfJNO3xq61VW5sRfs
	 oWIQ4FgATYav85U3QiMgOS6+FBx2pnrIqmx/m2Rbjg7VdvtEWHQzWDoLWeWAc2JY6x2K7
	 StfUwJSJkT82sLhzT167hBbmzhJ441d/MksoRfFF8QMlrAYJQDo1LxYm9vhUqPmZyI8Na
	 AdGK6APNFWVtY+ES1R8r2BRGNLPyCXLjpvFn2TLSuKr4oxbMlBWoeKJV3jgoGxkwd6X/S
	 gWEDQSSNqep0XGY+K631RtYFK4aJ/FSXId4Ev1PXXbZ+EmqIUfllfR9TmXFUpWo3KjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034935;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=7XpqeMRrKSGw29EN4pVZ/7xTEaxRc/nRuRJeNhUJYRY=;
	b=QIKAtIFCPVzfBPBaCNh6X4/QztuCxZEqyUt3uDlovA4kR8Y8Gu0f53fPBSdjrLtA4p/5
	 IrUFDDGezYAe+7gxpvFeHptWV1eYFhCN4WBpIEGFLt1YYGH/RQaBeSXah3TZFcwLzhIPV
	 mj2D0SIklzbIIYKSxI0RdTILQeJ8IsE0HVOkH3ow98rHE6DIOQIUnGCbiYX0rOtZxM4ei
	 UYyGCNXFBGx29wysXk4ObyQqAEpu+GbXCs1EmnSmlCbyXMOhHZHzxuCiRzVYCnQEmXw0r
	 6F/ErZavV3ab/uGks1kT00K+jrkyWkIoxzL8K4eI8X1utME05z5NoOkZ9nySpWMURwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GgNBNxcM;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADD7606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADD7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GgNBNxcM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796034933;
	bh=wipHR6SsWjQq5TbFHngI4TWtafTsBL14z75y9Hn1Cls=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GgNBNxcM1R+wmzmxfSATsx8jq9TY2PGHVnFccjE+DdtAz6rI50X8Jsl2HdycV4SWs
	 rGrQ78qFtsGsNi4YVeFuJa5obh2/YPkaElMKJSh1y8lhGoto4bjdsMNn95vxs9rn0S
	 wROgFzIa6Hyf51h7wpv7H2gAP2wHtIOO9kYKTT7RnBXGm7qPfh2Yh3xPxpAS6kk2Wd
	 gywq2l+UqeRyjSHpEWIsEtVYs7T6vT5nZzQWdlZqYhgQ68r69f4fISfJvrF3OSWmN7
	 xm7PEw27SJS92cMmIi5D6dztF0b/oYucYVt7UGA1/AskogHX5ZhpW1TWNLtZAk/iu1
	 Ys0SAwbNntpjQ==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id ADCAE17E0390;
	Mon, 30 Nov 2026 11:35:32 +0100 (CET)
Message-ID: <3a4be17a-3738-4c75-9c30-92f6bebc32c3@collabora.com>
Date: Mon, 30 Nov 2026 12:35:32 +0200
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
Subject: Re: [PATCH net 03/14] net: phy: as21xxx: Fix LED index bounds check
To: Andrew Lunn <andrew@lunn.ch>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, kernel@collabora.com, netdev@vger.kernel.org
References: <20261130-as21xxx-fixes-v1-0-1bd2eae6ccbc@collabora.com>
 <20261130-as21xxx-fixes-v1-3-1bd2eae6ccbc@collabora.com>
 <e9d19a03-0a81-4063-b3a2-e5f739bb024f@lunn.ch>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <e9d19a03-0a81-4063-b3a2-e5f739bb024f@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Andrew,

On 11/30/26 4:37 AM, Andrew Lunn wrote:
> On Mon, Nov 30, 2026 at 02:55:10AM +0200, Cristian Ciocaltea wrote:
>> The LED indexes are zero-based, so valid indexes are strictly less than
>> the number of LEDs, AEON_MAX_LEDS.  However, the LED ops only reject
>> indexes greater than AEON_MAX_LEDS, which wrongly accepts an index equal
>> to AEON_MAX_LEDS, one past the last valid LED.
>>
>> Such an index makes VEND1_LED_REG() compute an address outside the LED
>> register block.  A bogus LED node in the device tree can then cause
>> reads and writes of an unrelated vendor register.
>>
>> Reject indexes greater than or equal to AEON_MAX_LEDS so that only valid
>> LED indexes are accepted.
>>
>> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
>> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> 
> I'm not sure a Fixes tag is justified. Does this actually bother
> anybody? It requires a broken DT blob. Does mainline have one?
> 
> I suggest this goes via net-next.

Ack, I'll make this part of the follow-up series adding Gen2 support.

> Reviewed-by: Andrew Lunn <andrew@lunn.ch>

Thanks for your quick review.

Regards,
Cristian
