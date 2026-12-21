Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894066;
	b=z6M4iJj44qo4vFWg1tLBzhb7+DgjmDmkKFXafj0ctY7pcmqqjYnbJ3GbePOwWSp6qEuA
	 8WvkR9cf98ZJwddgEvbdowT74ixlZUIHk+IrmmtkpUejZUSCbcx3adJdcJV9SFSYk90G9
	 oItaWDC3iG2CmvDp9s0YRX2+Jk1+AqAkO5m8zsBdVYYVce1TYGpJ+z4s8vOxznFcqh8ja
	 epKlJ6CrSmEoNawM8Z/8PgtaS3shOLQ43U5iE8zuaYT6JMKC2LBt8PLthOXNb/hBM767Y
	 jUm/FPwQ3P/btzVg8botKbV93IzF+nNczGw2XEpAvC4eL5265kNEEz9+/cri17X5KrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6355OZu9EYmhieTs5TX7s7Yurk9BDA+1R+16aTA+kz8=;
	b=jLKRX4wWYbw5WXmvDD0LBp+UAhLj64p42vLR5NlBc1WvhafT+4e4kPEFDdIwms1kRG8X
	 KroMBrgmPQLc8lyAn4OMKVii/XwWWqIes7fjZ2pA5cfx0CxZcWrsyCPDBG+wSAYs1cb5x
	 CVejL3itdaJc31oah+1WabwR2wUBHAoTrCztdIvkgZIJCAh6SqX1x9tlw50PUY0jaaaZY
	 kr2GU+sMOTgBJXtCXpZF6LsDAyFyHy/jWMd9cGMRGzqK7RKPhhdiRyoERrcEVj1pyRDTN
	 FJJWUxJOfS21Bvl3rYIWLZ2qfkJxrSpLsXYy0AS/Q88EXRfauI/YqnW4x2g4mGEQBWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=dbhrPvy6;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BDD606A330
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BDD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=dbhrPvy6
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so2023015e9.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797894064; x=1798498864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6355OZu9EYmhieTs5TX7s7Yurk9BDA+1R+16aTA+kz8=;
        b=dbhrPvy67LFeCy2Dhr/bEkR1go/coZA8A5O0L6qoVSwKJ8DPPPjFGzhag4it0F1ing
         wudncHpMWWzZM15SRTFBvfVtOBoqn/kknx1LlZ1H+PM7H+wxUT3eB3OGbcGQM7yW3xeW
         UFQPodNj0Kj9woYTEMUzQEOJTRSvSbOMCxEjWjyeLNhdvPvHMXz9IjdgXb/vGeFbkPIg
         I2XwtbKCl4gzjxjaT8qmvfRHOpuhk8WtUGpjLpyGV1mOLHBmUFDeVJF0NyJhnCdd96fl
         LKTYbRu3RyotXB+marbRvqK4GqvpCwXM5KeEXcUoQDUTt8Y8VK6ET5ysjHJYWI/ycMAl
         lLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894064; x=1798498864;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6355OZu9EYmhieTs5TX7s7Yurk9BDA+1R+16aTA+kz8=;
        b=VKOct/M14hEPqUW7XFRnvdW8xy3sQiKPgQoawUhy/iUjo1Jbz+0fhG4Kti+X+koLg5
         ilnWEywy2mGS8zoRdeumZ86BzV8tQke6aNRwRRR0N9yMRJfOlyUqD3dsZiPLDtHHTdSF
         znS3/azL3LzqBE3iDmHIv3CjICJfBV/QxRUlE3+hVwJHtYcBm7H3p1jHKF0vOZxoddSa
         xv7QZW4AV04BCIMwJAeGalRmMr4zfEXZkwWNO+VGnM/bUPZ2v7bER9bB0r94vl3q0915
         LuAACswShG/Xd+zXwu1JnDO2sPW4H53SgAXGOvpUxkqUI0N5A+nPm1oISMSuWPCzqHI0
         M14g==
X-Forwarded-Encrypted: i=1; AL+hErFOW6MAVSwWuNojGbwj6RMilob7R9SmskW5/2B/giHK0cnFip4YUSLjkAbAPdXPnVqqAHExBn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdrfNRdQNe4FKXoOBuXpTmtGmNR5ATtAXAh08ifxxogyy2Yfuc
	AlQugn3Mp0LEMQ8pOYaRcmOlPPJ9A3WfJJP1FeOeAPmMlZ8okF8ZX7cRlbr2so9nltI=
X-Gm-Gg: AZFdTZfwYzsRSJK7q7wR+fO2EOM2u6Nb8IJ40nlhSwBAZma6X8yvgbC6Io6rcajMHXP
	n/qNYbOacGOuyx7G5XHP/PsuamFeNhMsjq14BtmUrTbn/cpgKYE+04i2I+szQRfjoXtK4Le99w0
	yKgh1SZHKxVHK7A5rc1CPg4PnmCSLJ5PRjG9YqnzVmLDeldx/3Csl64hBXOmgCbRFuMyWdVnL5y
	v9sCd4ukcKPEAT8v7eFDHYM+Nq4B15S6cKOCYup7lESP3jl2P7vumrOifhFreGJm+6Jx3bJgUwx
	IYApKU3ZgzDkS6XpkL8EWNDlMjg8rDBEB3/xvwyoWRu/kdJmwgl+k5DDWMv6ubhEZhBWcl8lRsd
	mi/UZeX6x8ndTaJXghOJGCPtwR1HnLiamsGmRBlR0TANyT0nvYrIBDLCeEbHOc7N5HT420CkuHD
	SBar2TLnNndbjZkspPGX4Udj1/fId9BRJvO6UMg2i3Rvru41hQYrtFAyHuvOEq5Gc8RKvwE+xCx
	D7ofIksxRPzTL6tFPhMfR9NAK0qe52kbxeAkgW6aW4lpivP7Ue08kPw0sUvjhaxHDdCDGZC/nk/
	E8OCbjE0xPLp+91z1i6jOa2lqjFOLfOcFVvm6JpELZ13yyZNzhy/H/TIUXs757thoxyx9NDZ6Hl
	oPi1vfDBCyGWtEOgP/2ssYgW+M/ku
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bdcf8976abmr3056175e9.13.1797894063562;
        Mon, 21 Dec 2026 15:01:03 -0800 (PST)
Received: from ?IPV6:2a01:599:840:8f3d:afac:ae99:bc64:4585? ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm291981835e9.2.2026.12.21.15.01.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 15:01:03 -0800 (PST)
Message-ID: <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>
Date: Tue, 22 Dec 2026 00:01:01 +0100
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
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
To: William A Kennington III <william@wkennington.com>,
 Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
 <billy_tsai@aspeedtech.com>, Jacky Chou <jacky_chou@aspeedtech.com>,
 Benjamin Herrenschmidt <benh@kernel.crashing.org>,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261220104733.891104-1-william@wkennington.com>
 <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
 <20261220211440.2427036-1-william@wkennington.com>
 <ce5c4497-1fbf-48db-895a-484b9f5995f7@lunn.ch>
 <77b9edb7-86f9-4947-a6f1-0bf2918c1e04@wkennington.com>
Content-Language: en-US
From: Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <77b9edb7-86f9-4947-a6f1-0bf2918c1e04@wkennington.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 11:50 PM, William A Kennington III wrote:
> 
> On 12/21/26 4:07 AM, Andrew Lunn wrote:
>>> One step ahead of you :) I posted an RFC conversion to phylink (along
>>> with locking, page_pool, and 64-bit stats) for net-next here:
>>> https://lore.kernel.org/netdev/20261220083900.1-1- 
>>> william@wkennington.com/
>> Cool. I will try to find time to look at this over the next couple of
>> weeks. There are some interesting corner cases in the driver with the
>> aspeed hardware. What variants have you been able to test it on?
> Right now it is tested in the 2600 and 2750. I don't have easy access to 
> 2400 and 2500 unfortunately, though I might be able to find 2500 in a 
> lab somewhere...

I should have an 2400 board somewhere laying around in my lab (A 2500 
system is right on my desk).

If you need hardware test assistance let me know!

Tan
