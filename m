Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849309;
	b=iaaz69RWvM+SYq0Sz7jjd7kOcoikHlUYPw8c68hqUMpXxZP30EbCkBgzUzVilOU8c9OW
	 xTn45aJpVyCyFKNBw50nasqjPmdu/LYP/EZXmT5aV6kS/wGNyBje3UzcVJvJIFjigTQR+
	 qGz9Go8OspfkTZCaoRDH2rSiGCEOiAwIue5aetEE9DX1orsUr3b+1Pa/2qH6B95lFK+F3
	 8WNLBeo4wbaOPnlwVBLdK7JJqeK6xNImDO53ge5r2ZAXKaTSyVjFt4sz8uA4Bo7Hx0/at
	 nfPC+PN9uFSlo18WXyIIB1TFhQuQ6q63qtMuLt7kHsj3pR8ofLhrsg1PzIQAZydzEzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EHSOlXvbFY3IM3mQIaylsCwEOOysI8tSPpEg9DKtNBk=;
	b=ZPykk2gnlcNwgzeEnR2vgAVP4xWqzV2sGZYBVq+Cjfbn8RRBuIBwsKC3za40RiVTmOyC
	 /QJGHblm6/IRA31lQwMTbxrCGNKqf+Xo7/7BdPFpP9BLzwFFG8WOvERB7MD7Gu3CoC5nm
	 25yba/7pfFkZA1Oms8DvSwkI2e6pqPGrWKeSY+ayDToystjEc8xeFZQA4hv83KVNCWOQ1
	 5bsnMQfqJxY68U8BWrqjoYMhF799R1qaJcAnOvdtIfHP4Lt7w4hUOM9ekrmrcAyQuGsbc
	 Wo5GY1i1fekhLIxYI4EzjNAhcVyMWv471CtSsttnNFMEAX6sReKlx5QHrh3lGyXK74Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFLVwxRo;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF64606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFLVwxRo
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-716c0217635so341261eaf.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849307; x=1797454107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EHSOlXvbFY3IM3mQIaylsCwEOOysI8tSPpEg9DKtNBk=;
        b=lFLVwxRom+UV7o96FjFEo1SmZwBoCvZO1Die1chraERct134L0hj+CfFMLXWu4F9jd
         dkxn3x7Bs937DRY/St2skHdHAwudwhJvXVjvkAp34seZEGz3wzBWzZbDoaE6aOsNjGc0
         ArQShjszJVJJ8ypswqSftm/gVIbh5Sm5pVsJ+OHsY/f+FLUc4vh0yyquPUxdC0QBBoaU
         0iBMKSOtjrmmJZZOmok2NCZXCgWZQlGsTIpmv3k8JUgdwzGhXWdagaZE7GFbngMrsuXe
         x4nI+hxdzfusKRZWdY7tYujxlk2pCo7MXOGOGqiTCGn7t+Tvif7ma0o06xeTpABF/3wL
         9oWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849307; x=1797454107;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EHSOlXvbFY3IM3mQIaylsCwEOOysI8tSPpEg9DKtNBk=;
        b=I/i3h6gmOxkGJzj8oAkJBc7p/RW/gDHTV1SoSXsdj65MvAK2GMtM/zgbtsdRb+pLmH
         nP4NRGR97jytXULLch3ac77at2kjphmm45x88zv4LURDSPGwpkM+y07noicuk7mzWcTx
         s8yJ80SQZj1ukftfXbLw/fbape2VaI9NGjASoZZEtGAUmmGOAN0f0WfZ7elWJwHjalac
         z8WC6LSI1gtocv6Vt6FVgJRZ1RMJkt9pGk33Rc5KmVuYXbw87JAtD2CZIObnBIGn1GW8
         V6i2rZFzedcdnDNQXcy5TMj8LOBxJYAVV6thAaA8C9NGn1JES1ujh0oir5KTBT5dwL5Y
         D1Bg==
X-Forwarded-Encrypted: i=1; AL+hErFWN6rWtbPG5B7UxuwsiT+aBYCWpEnnMRwlOYzfF6FRsbVcRh+ar5eNsXVaRsnhB8JArkWcjg0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ou/uoDOAe4GlDSSdRZoJFxROwSfUVJGhqYeWkh77S+Qe/GFoi
	GXlBfM5uaB3ad0v4PGjtjmR5R6pxYP2Tb57vUIt9YCLvdI5xO+B50Iy0
X-Gm-Gg: AZFdTZe2qexMVT2prCNigKdsMG84nZ4xcZp0UDbV53bkIFMu9jQcMoTG+pZUM2shMCe
	FAHxPNtuwa0sEEUCQ210JJZ8hbPtgsg4VIQ3yuJBUNM0wEHfa4LbrIUqwULhfktBg7stwqVgHng
	div7NYuUVTN0CEakvqaex3JBaV546cSIX8iSITW2MTmUgrTMrVwBnPdYD3pOyKPsn+uIw3Tvof7
	U2I8dZdNVHPC2UBcCRqgzd02b4lH0WyYlqcQOXi9HT3fXwmxdBxDfgz3SGogYErlg15VRk64Het
	OkcBVrtq/eOj0CMZEDNsHOZ6QefifISauKoVKSjG6RpF/3BWqyL6G/9aUB5HYd7sn7SBAXPsQyz
	xfEQJu+054FplWrzqHuxKMVCMnsbeIisIPkBzKWl7zwD06WMSQQbO9tgeBGoFxSvj3cahTzpWii
	rd2DJfDhg1U+uGqxocXiMIdl/i/piP4Lma6VIN8kjvvTQSyLgfQXaG6L7pm0Ei113ijp+Ckclx5
	vNEKXSOCsYYAdWB7C2zf2+M+fivhSg5V30PYNUAqPG4unAf+tffYJcDloFcdyUu2K9gN78VKsPM
	B7sH4JgjIlS/ekm0NooZV1J8dqIWPw+vT6sPyqnXSLchAFi7sw17F0elHQYuw/hLC/BKLkL9run
	dozmGkD+YWI8/wDVB
X-Received: by 2002:a05:6820:188d:b0:71a:f6be:4089 with SMTP id 006d021491bc7-71c37da0631mr565077eaf.38.1796849307630;
        Wed, 09 Dec 2026 12:48:27 -0800 (PST)
Received: from [10.192.50.184] (mobile-130-126-255-142.near.illinois.edu. [130.126.255.142])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1e1214esm2701308fac.15.2026.12.09.12.48.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:48:27 -0800 (PST)
Message-ID: <810f5399-0a5b-4a65-99d5-e2ee3c140589@gmail.com>
Date: Wed, 9 Dec 2026 14:48:24 -0600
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
Subject: Re: [PATCH net] net: usb: smsc95xx: check for a full RX header in
 each loop iteration
To: Nicolai Buchwitz <nb@tipi-net.de>
Cc: Steve Glendinning <steve.glendinning@shawell.net>,
 UNGLinuxDriver@microchip.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261207-kbug-l1971-v1-1-3881e192f2a2@gmail.com>
 <e1e7601ed2daed9b3bc943b3beba38e3@tipi-net.de>
Content-Language: en-US
From: Zijie Zhao <zzjas98@gmail.com>
In-Reply-To: <e1e7601ed2daed9b3bc943b3beba38e3@tipi-net.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 5:22 PM, Nicolai Buchwitz wrote:

> On 7.12.2026 23:12, Zijie Zhao via B4 Relay wrote:
>> From: Zijie Zhao <zzjas98@gmail.com>
>>
>> A short trailing fragment in the URB buffer makes smsc95xx_rx_fixup()
>> read the next status word past the received data. If the length
>> decoded from it is zero, no bytes are consumed and the loop spins
>> forever in usbnet's softirq receive path.
>>
>> Check the remaining length before each header read.
>>
>> Found by a static analysis tool.
>>
>> Fixes: 2f7ca802bdae ("net: Add SMSC LAN9500 USB2.0 10/100 ethernet 
>> adapter driver")
>> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
>> ---
>
>> [...]
>
> Fix looks right. But IMHO real hardware can't produce such a short tail,
> so this would need a malicious or emulated device?

Yes. Each frame comes with a 4-byte status header and is padded to a
4-byte boundary, so a working LAN95xx should not leave 1-3 bytes after
the last frame. Hitting this needs a malicious or emulated USB device
(e.g. raw-gadget). If such a device does it, rx_fixup() can loop forever

in the usbnet softirq receive path and hang that CPU.


>
> Makes it probably material for net-next - but that's for the netdev 
> maintainers to decide.

Fine with me either way. If the maintainers prefer net-next, I can
resend it there.

Thanks for the review!

>
> Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
>
> Thanks,
> Nicolai
