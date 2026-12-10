Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944177;
	b=LVwo1+uqDVOJASd5FlYvrGhAKLgILxKlSpLpyZPSGLJVnwrRHe2S+mNXamdud/pP6KNp
	 ClF0gADeDx7k67HOvIx9xb4VFgVXcZHFEoS1pir6jVb1MEiNe6FAf5JPGmB1F2Cx6ydML
	 L7A5eeT/ddoNJxvXbuBJvZMbohYBr2oxhTLtXwqwFnMkppoExswr24aHitobEe7IPxslH
	 KD10kJ7oRIl+7s7lqeo9VOhzdUlg2iiM1P4xEnpRRifKIixeO3bdwi+p9Fy+kq3GzDEM4
	 yPtSxMp8tQlHwo5cynvXWHlMeSNjqPkeE9fhuk0ituNtQNuFIUEAgCXLVTRmAtQsmcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XUWiEoVJzJz90RlS3QKHacKrWmVABUqNjqiezU0Ub+8=;
	b=W/eq/0+wToLjQy/biVP4dyFbrvrYl4/RpbMdt45wy271d1y0HSjWMPM7CGmUH0yngNvL
	 Tft5K8cQ0ogqNJL0jio+nmEJJlX1gFwXuSEGUAidsG/oEHUyPcAkIkszZCb79GNIqBC+Y
	 Vwh2tqtpJY22RWu5Mr3vAv1C3FJ/6M9JftQafGyQWlA0rcM3WHRoZK3nLdFOqpJfeD7yZ
	 MEP02sOnB6WXKTpF/rWX9jOggm7kMwTepv6EQsJ9YLMEJumdAXSk0hTbEAZ0GPHp7r9bM
	 aMPspodOuNajrPYib7t1vAKNCKLse1Zk/WS1RGeYyirL9PNeyCO6UlSd/jnt7O7Km/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpfwRFMo;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39538606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39538606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpfwRFMo
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso170595e9.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796944176; x=1797548976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XUWiEoVJzJz90RlS3QKHacKrWmVABUqNjqiezU0Ub+8=;
        b=XpfwRFMo9SpruUPTz3Dw3XmUUdZN+XvofSaxeqCIaQQK05Vbb0Lfvz/JjSI/yju6Hy
         OYX+Gyq15SMCkoDCfkDpki4ZFFTzHo39q+g2oE/MZS4FeJ60xSDTLesKW7OSf8Zf3WYX
         yjtf5e6hwlZeMTPCRlYqmUMFteFs+pRIZY2jYLiHfKHeuzpBnZZPreXgtA00x1jXkGmX
         U4xzWyBqWJ51brkiN/qzbt1t+sgEiXH34sQVu9RjRfscveYNmG7IHc/g3vPGRkiL4nmj
         wClmLqJZ+Y+/HM1TJySZjZHxa/ycu/1sXxpLkxaH6fCqnf0t3Yp+Lai0AHsoKAYaKVo5
         ew0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944176; x=1797548976;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XUWiEoVJzJz90RlS3QKHacKrWmVABUqNjqiezU0Ub+8=;
        b=euCnBRGXjWNGGI3vmJc3o8K4xjsooEwuaPbfwvcQWGmRZf8S711xCldRKP/DsAMfSC
         srMWi55REb/A7LBpcezspuIcx+ASY5H791BhwGTybxAu4cQcEsIcducSDAzIpVESnBA7
         z5gtIVKu5iWj2qocI7/PAtHJdjbVtDoY9cIQehCOVLgY5ym7TI+owcAjZSmStSK7YH+a
         pCieO6qqR2/30vfkCD3oTd5bw0ETr7uLNdob0L8YZSXFkvQ9bEPisIHRCgGAYqAYE5/P
         HrroK8M4ZQ/LIhG6vA2ecntaAusRHdlv0F55IlggowXy1H9QSCcF+g30syU+6N5CyOTo
         839g==
X-Gm-Message-State: APuU4Z8e3/1FWmk/UtWsXBu9SRE+KfN/uEZrJNufX8APbS5d9B4vEiWC
	20et74st4QdaaTsx/cGd+3tJmfnqT7EeG6W+7HNYRnXCXMcZ1KsMs3VQ
X-Gm-Gg: AZFdTZc9mRDGTAI4CirmDkQwxmGF1/tyzRWoMf7LgAvWuNYvNjwWUCSGkZYR4UnJZ8z
	qT6P1DHffZUB8mj7VeS5Upe0+AY2xhkrI+4Oe2C6UiZIhn9HheAvAn4PjIKxcDNYB2Bija6fCeZ
	t1Kt2F1WXTbSvMEa2/e7Lhg621YAA71ytTf7UokGhmcCQS5QSHCm2CYTfbFHNgA3WFOoXmJzo8m
	UKbrmSqCnsEfusN+pTRYy7ewRO7pXjzsSTUqKRsRVwp5gJX18TnmPTBTlSJiEq2vtx+gBVbq/KD
	NZ6uPyf9umVglqH1X3QyT+VMy37225YpGKk64YiBM8SMXuyZhWFWQV2CaxTIy1HsVPCoiD/9Bh7
	hbbWhPqTWqxaI4U6GjfF8MEVYDpVQ2DgwUWAiXn8pVzrytXyCMKutoCkZByojz92oIsi8q8qNZB
	TG6cn+hRvJPYz0Hmx2BFTpPsG2xdToXEQOre5cdNSFgy7P/JjoDrADVvOgHhfjLKm84NRMGpxuO
	52qTQpo7o3Zfa1z+3rehBwrapOLA++Y6uM05xMu05B8w23QJe9TqXNFwdB6kJGADmASiQSH2pdM
	00DLDTXBuZmKewlpvoTbwnf2IiLE7nKcdhyZAXLiGX3FL2FrO/xBRre1sl9p3DhHhs5cOMfGdgf
	riBnhtxXFdJ4AyZkfvKUETANaDLyj7n/eBPytr44/bTvPKcTa0K6Z2ddoHjNGYPP8GaxfirIAjK
	rTdmtKh+mmVvvHilYJvztAcPS0HYiJrXkzWFXmx5Yvy5eXLbDVUfsN2C3hqF7U0SPLiX8o
X-Received: by 2002:a05:600c:c10f:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bc279e907dmr9409975e9.2.1796944175503;
        Thu, 10 Dec 2026 15:09:35 -0800 (PST)
Received: from ?IPV6:2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc? (dynamic-2a02-3100-67b0-d2fc-6cff-2223-0f7a-b1bc.310.pool.telefonica.de. [2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm6982615e9.4.2026.12.10.15.09.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:09:35 -0800 (PST)
Message-ID: <8463d730-464c-4b64-9dbf-3d9d58322031@gmail.com>
Date: Fri, 11 Dec 2026 00:09:33 +0100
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
Subject: Re: [PATCH net v11 0/3] net: hsr: fix super-packet forwarding
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, shuah@kernel.org, kees@kernel.org,
 petr.wozniak@gmail.com, qingfang.deng@linux.dev, fmaurer@redhat.com,
 luka.gejak@linux.dev, bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com,
 skhawaja@google.com, liuhangbin@gmail.com, stable@vger.kernel.org,
 sdf.kernel@gmail.com, lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
References: <20261207213652.1989-1-xiexinet@gmail.com>
 <179667978591.3307.1766115082988706789@kernel.org>
Content-Language: en-GB
From: Xin Xie <xiexinet@gmail.com>
Autocrypt: addr=xiexinet@gmail.com; keydata=
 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
 sNySbH3veZ/55EtlXA==
In-Reply-To: <179667978591.3307.1766115082988706789@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07/12/2026 22:43, netdev-bot+sinfo@kernel.org wrote:
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
Patch 1: I found this in testing. TCP through a PRP RedBox on a
100 Mbit/s path only reached about 30 Mbit/s with many retransmits,
while UDP at the same rate had no loss. This was on x86 with igb ports
on 7.2-rc2. Turning GRO off on the interlink port brought TCP back to
about 94 Mbit/s, and from there I found that hsr forwards a GSO skb as
one frame.

Patch 2: the lockdep report is from syzbot, see the Reported-by in the
patch. The deadlock with a tc redirect from a port back to the master
was raised by the netdev AI review of v10.

-- 
Xin
