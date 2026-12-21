Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894639;
	b=iY8z05TUoNBPwotDi5OZuPEdNIm20VNAErEsvNZdPRq7C/cIcLgEn50cNuXMypg8q37q
	 eJ9AGGrG+rEcood/2IT/6rsBAS10HQ4gZCY8oDjflLFj/bHnkmbLc4y+51TX2Cetd0/HK
	 AiVio2tWHf7qVv7o103mGUDQFhGQwmOygZfggDhfv49pWjJkETrVABW5YEE61LlcOPoCe
	 oeVnI0gFXxGXEECqcK1fsfD0COYlGsZ26IJWOWKbIak0e8uQijN72G1HuRTvk2TdbTf9H
	 a0ZvS+wH97ENE1hVivVoPWiX/jhO3F8Kl9T/reLfFMvJlnnevLQFCBrZ5+TzRy3HGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0n5OOAMnZQWdQTp4gzkaxcLUgz1FCdIS0BQ8PXDIH2c=;
	b=jK8y0wVh1zf/CzjUgDisb1GZ6X+y7Ku848uAouQwT+H5mhOrpfETRyb2LL3/ocwtjWFO
	 yqWlq29x7xkFWC0BJFermgVskXlE24ULwptJhhtABSwh+0LvdykxCSRQMFSxQNx/cUO9H
	 uRhAYc97s+c7PiRxcOviTfB118Nz82usXtD5CLiU71HjxDQ2fmyF4u4zigHjowh+w4gjN
	 cgzuwIy98x3Zow7BimFKla8/g9tDY8Nn7n2P7cBowSEnfWlFykKJ03lOJiHdLFPNZwxjW
	 f9QxpER0YD+2PP1op1U67n6Ovhuemi+W/aOj5zrnFl4+6hlp/8bp+EJn4W2UVIiWtEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=I0Y5ZnsC;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C17E606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C17E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=I0Y5ZnsC
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso479864eec.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:10:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797894638; x=1798499438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0n5OOAMnZQWdQTp4gzkaxcLUgz1FCdIS0BQ8PXDIH2c=;
        b=I0Y5ZnsCc7c4YguKQ/k+/gL2i9zB5LwdlbmNTfYLki3yhM1wnMXhW3kEtkzOQnhYfn
         HaQQeLEMze+TgQVfMkRrhZWDJ+5ldEFeKGyy82en2vXueoQ27WjQBMRbVKqWo6vByXWv
         7b8p1BfeXtQUyZq2ryFqqRwSuwhQWmaH7N4VGXQFbx4ORKPQPAMibX8TzCJ/bON0p+Ci
         dGmh02gRxrwJiGz42PzK20KUDxIVYVApsa6qgxbeu/BRx5t1/ehRu3PYLqOzHui6tqf7
         1rGaLAnCy6VG1PsataTgkyghuYtyBlYjKSNaKmGLYBPmxrPoZCeUfAl9RLMGb7ArFFDL
         VUsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894638; x=1798499438;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0n5OOAMnZQWdQTp4gzkaxcLUgz1FCdIS0BQ8PXDIH2c=;
        b=BjIfendv+NnHI+UXlXAAxEgmvt7fdj7YEUNgmI2dSUnD4SQ1AmZosJXbeEsQtBmo4S
         3c/COYwCakvYoRu/JOondWHbKNXTAW4uD6+/iVAtvC1BaHaxJjCwzvXzbHl8n8kC02YZ
         gmB08HLxi+IU6I5jwWr9g8cqSDc3BJg/8JOjDSiJcR5sCfiCB35OLmT1RTVQe/Mj7kP/
         KVHFpfq7f/Q9pDwUJugxAOblFtT3dcjkfU3xABCkEXPFLiss+8sZgnRn3nwgf23aHPm9
         j5Ap9jhYtPbRF2KP/Z0x3DYpOvzuO76gd/k6mT+39Z1y7rOnh59IcY0S5K9wx1nIqIRe
         uLWQ==
X-Forwarded-Encrypted: i=1; AL+hErEEQ0BzFQQj+mGkveHNS6r9PxTpoprZhTyFSpRBN6GiP7NhRonH5n3IpWS7DIZcJ6kxpruOu8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjxyoZtH1CtCSzTtIZXsz8vhLTWPgnR3k1nmSoXBfFkrYBgrrh
	RcSH58yr893Zurrt8YVVbNns+NPNAY7dCbUTivJN8wYT/OZJNgwW90qHFG9Z3migVuo=
X-Gm-Gg: AZFdTZd42rHYN4JwP0r/lbNRh5x1+JQZ/2oBMbFRO/Y5VuRAx5Q8u4JW5NdtGyIoMvs
	YT8zPKLVmn24dhYEmYcAr1Na8L9IswZwSCxIOIlspqywIEYg6a9y/IYoow31F0uJmEKtsk6IlAu
	MqHfywOYZ1I1q8BOog1zfBXktvrCczQAXkT4qDGsw4YEnNcKwH875J5EGWhRPzK9/91g+px5lK+
	gwn0rUTyhLf3Bw8aYcmSv6XfpWVWXvZcsSn89E3brg2gEnVA0kW7LanaUHPnvPc6le3I/3UeoZo
	IjM2Kdm6smqzBgcIcAQ/S35Xk7RVIjXeQLMa5EGi/9tbPpz0WJpPGOWJNFvBySK6oiWIAJmUtvV
	ya7M1BJoAZVK5SyAmaXsw7E6/R9+Gegrau9toEUkXGdm3TLdBIMXQB6uQLdkKubPlIrGzoxibyR
	qrH3dNwrgZXkrqEe49T8lf1iqlS+eTREsny6aETVgLnA04HA8tPbrBe/17nH1wNpUwJbP/cF0oF
	9TKcsznu+qBB7oDqFGK6y47H/3rbY1NRlZIj0kSFX53KLOPDPa0F+UEAW9ngn4nFXeEmlx4Xazg
	Wr2tTeN1w3mLLKKXUVTs/E+818QDrO9J68vOBjahiar5h7nm8NSWXy6ZTuocYtxIUXUoIvienzd
	ZVlKc4cH3DY8YIntWKqqSZUWTpMxa//NHwNCNHgQsLXBqExxgBI6v5Donk5dBS+piMpjsi8lsVN
	RSxrvLiq8oLy/q5nHmNWMMvEzeSQ==
X-Received: by 2002:a05:7300:2d15:b0:389:a95f:28ed with SMTP id 5a478bee46e88-38b18345f18mr116681eec.11.1797894638237;
        Mon, 21 Dec 2026 15:10:38 -0800 (PST)
Received: from ?IPV6:2a00:79e1:2e00:d201:edc7:af68:274e:349f? ([2a00:79e1:2e00:d201:edc7:af68:274e:349f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm26854572eec.0.2026.12.21.15.10.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 15:10:37 -0800 (PST)
Message-ID: <4d70450a-03ad-4818-8844-2f9b89330891@wkennington.com>
Date: Mon, 21 Dec 2026 15:10:36 -0800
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
To: Tan Siewert <tan.siewert@9elements.com>, Andrew Lunn <andrew@lunn.ch>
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
 <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>
Content-Language: en-US
From: William A Kennington III <william@wkennington.com>
In-Reply-To: <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/21/26 3:01 PM, Tan Siewert wrote:
> On 12/21/26 11:50 PM, William A Kennington III wrote:
>>
>> On 12/21/26 4:07 AM, Andrew Lunn wrote:
>>>> One step ahead of you :) I posted an RFC conversion to phylink (along
>>>> with locking, page_pool, and 64-bit stats) for net-next here:
>>>> https://lore.kernel.org/netdev/20261220083900.1-1- 
>>>> william@wkennington.com/
>>> Cool. I will try to find time to look at this over the next couple of
>>> weeks. There are some interesting corner cases in the driver with the
>>> aspeed hardware. What variants have you been able to test it on?
>> Right now it is tested in the 2600 and 2750. I don't have easy access 
>> to 2400 and 2500 unfortunately, though I might be able to find 2500 
>> in a lab somewhere...
>
> I should have an 2400 board somewhere laying around in my lab (A 2500 
> system is right on my desk).
>
> If you need hardware test assistance let me know!

If you can build and test this fix series and the modernization series 
linked (I'm about to update it again) that would be awesome. Ideally you 
would be able to compile HEAD with these changes for your board.

I think you also need some ncsi fixes I listed that other contributors 
have been working on. They become more exposed / problematic after the 
rewrites.

>
> Tan
