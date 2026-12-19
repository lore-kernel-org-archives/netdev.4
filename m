Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650919;
	b=FttSzA1QjPo1lqjScOiSHvoVFcq8IWPWd1aoVGJhp6attYtxTPwBH99is4IUPafasudD
	 irgytMw36ppVmpv/nItXzK028fcnV0BYaR9gKNJWghEcguOoo3HLBZkhjgRWPbCbkHnHM
	 4+HWke6jwmkcPFvNBB+91xdPH+xgNX4L/02c9OpOdoUdYx+3nVrurmVhGMQWY/G8+yxmM
	 hlywC/nYaUHSVMJNZG0Lk6tUcjkrfcp5cpuXGtN9zYnwUm48z7tBenVcOX7kF+oH4yD8n
	 PE+ZlhJ/oAHJg4WxTAwLpjXwTjenPMTDo49s8OrhI+UbkAjYeMbQEnYS7g2b4wpclfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dlXykIPQUIP42dh8x1yXhRkOhM1zyXuH6QBnmm2QZZ8=;
	b=BVWDK9uSHcju8cdWhqZth8gqYpa8qjTEcSEowc6D3TTQ3K1CRjiIhoHCo8ZU0iucvfjf
	 eg4r6+v8TWqsQ8LC+wS/IUfViq9d1xF8yv4t2krhfLhFq1DGkIynypCfv4azouIxoWdnf
	 yrP4l/uepN45OO0B+q0nL0WpuIxekzn9+GtfeZ9dK1ZSX8NguuwwaSTzf1nvA2tq19ULP
	 iXwBBGNKlbaU2qIJgcS4WVekD7+4BkrDbBaQY4bZauaWT/uBmU69Vivt2T3EneycRaF+O
	 /pxAgjox2SFJnKMwfHZiECxGCOOy8s6hoffpT/CDNUX7sUJbOoxPhQx4oWJkMaVSm/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=RoZeSPpE;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D944606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 03:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D944606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=RoZeSPpE
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4f5baa543baso1822797fac.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797650918; x=1798255718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlXykIPQUIP42dh8x1yXhRkOhM1zyXuH6QBnmm2QZZ8=;
        b=RoZeSPpE2y/AgZmnAGBM5FCj6vh8yKFGgR2qx+IoDy+gsN0uTL/FANK5kv4ywWeMrg
         uYwqSbQyC7OMi78/1n1/9KqdU7Y4LCwlGgXsGE1ycPV6qeZwr9LbE/D02ke9AEdD/C0N
         4JdDQbfc9W5K4E0HHlFI6b+CC0LaM8hXxeti/De9advlKjNmnPpL09BPp8scQuWw5CYs
         yKnBtMOwthHzCILqoxaPdwAWGVYlUQGEsUOH2SHvinmyHtCcmIdjnM+V5mNx5JwDdWp9
         /myU+n0BByP5Y6bCKP+EXJxxzMBerQgyoH4h3djuTF9UproJ/WJW0qSIwzNIQ07tmW0m
         p5MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797650918; x=1798255718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlXykIPQUIP42dh8x1yXhRkOhM1zyXuH6QBnmm2QZZ8=;
        b=eKCK6rz6QiPTgN0puu2YtMuWxNBHXVS8bmQ1LcLQ8FOW68KaWW46usWvrhR5yW4dqv
         LG9OQ4d7qSI9mY1eQnpiBsQs/fOoEkZHYB2RTz7q2ysMTBSmxj7xX5ozilJm8j8/b+ya
         q3vydDZuHniJ8GVoblT+gHha87cgAODTFXBqniZEVZHTAGfB78lzk/alCuOpXJx4hwX3
         sKIdtR+LLMKFK+WnEKT7073zo1MAa/8LMMgVB+RED97KivYBT2cko8WEiFwlN2Bjf6Aj
         b2PkDYa87fexjyeLJghBJXsTcPvKMNkWVrMCJ1wdJUUR0DvQzIPVfYX4dQQ5bR+lxWu4
         vu3Q==
X-Forwarded-Encrypted: i=1; AL+hErEdy7ExB/yQwZ+nsGFmw/74XFeVn3eq1IPDdKool/Pu3usL0gsXf+uWU2xKKG/3yYqhjm+f5vs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFte3rRGleZxOqRwPzS/gV40BKjAFfBdR5rdUC4YMQry50phzr
	eUnoyc+VbXb1Cl6OHt7SJu6UyPDr0I17iAg2v5i2tBS6zY/J/k9nqMrJC6r0UGaAyrY=
X-Gm-Gg: AZFdTZc5Pa7LMgpc/onPxiLAiUNcac53ZpNl2oZveyHm0R2/uOlmkwSTktAxVFFKMgY
	TA+P6tb13ei9BCYUjw1h8qg7Snmng4urT7vorU1ml8vK831gFxjrhJjW+tHg8fwcANqenBxFt1V
	ijDoV5zFn3ovaqFDPCc2QTCTYAwnLOZSv4QoJw243kuRRARvEMMsFdYjKDwjyAmVgaKZtxdMrpJ
	v8M+QFBTUtcSvXFwvdOH3r5Y1PoPHhCH1G22FNT/yUq+4GytM8dLnFqRyLhInEENtwXRE7e4Jov
	CWZZckbAFLtRLglqN7hhrI1pWwMEyIrmgXyoqqzGLdf7BRGC21wc+y33CkVuC4xixgCe76yoEvV
	uOyQIhMUvoAjqDo0FV9wwLgsntuZrX7BHftHF4l/mdTiXV2weELtfBV/NSLnTeJ6d7S5WMiybY0
	LgGBu2QRMv+FWNQtUdwPxZHAx00E/VpRuZRI73ZeNchy3/biWj0/prnM+eJqcBRfXWX9rOpm2Kw
	8aYNehFamNiDHlrYojCXs4R5XKdGDfFUbFZ/Hm2A5angeWtvb+Y1i/hdYgktu+X5clFl4kkACEt
	Q7d2WR4AKi3HPeQdr+W9r+KgoGVNTZZwtf+e1eH4aJKXEJAgNbTkp+Dz4PN3WagPddcBRo1cH2k
	=
X-Received: by 2002:a05:6870:82a5:b0:4a7:424b:934 with SMTP id 586e51a60fabf-5121ad9952fmr398949fac.12.1797650918142;
        Fri, 18 Dec 2026 19:28:38 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b8210d1sm648172fac.17.2026.12.18.19.28.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 19:28:37 -0800 (PST)
Message-ID: <51e91d97-d6aa-48bf-bc1b-8c35c38e845e@riscstar.com>
Date: Fri, 18 Dec 2026 21:28:36 -0600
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
Subject: Re: [PATCH net-next 1/5] dt-bindings: net: add support for Toshiba
 TC9564
To: Andrew Lunn <andrew@lunn.ch>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, richardcochran@gmail.com,
 p.zabel@pengutronix.de, peppe.cavallaro@st.com, joabreu@synopsys.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 daniel@riscstar.com, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-2-elder@riscstar.com>
 <7ea35e21-aa5d-4ded-ae4d-fb88d072cdad@lunn.ch>
 <5738c671-c72c-4bbd-99b1-47369dfd2b73@riscstar.com>
 <7e2b7331-8b50-4e69-b3a8-5c01127d26d8@lunn.ch>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <7e2b7331-8b50-4e69-b3a8-5c01127d26d8@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 4:58 AM, Andrew Lunn wrote:
>> Anyway, should I simply omit specifying what's supported in *our*
>> binding and just inherit phy-mode from "snps,dwmac.yaml"?
> 
> Seems reasonable. Make the C code fail the probe if an unsupported
> value is found.

I'll do that: inherit whatever values are valid for phy-mode,
from "snps,dwmac.yaml", and have the code return early with
an error if an unsupported one is found.

>   
>> Otherwise, I think something more like this:
>>
>>      phy-mode:
>>        enum:
>>          - 10gbase-r
>>          - usxgmii
>>          - 2500base-x
>>          - sgmii
>>          - rgmii
>>
>> (Should the rgmii option be constrained somehow?)
> 
> Can your support all four rgmii modes? Or does this MAC have hard
> coded delays you cannot turn off?
> 
> https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

I was aware that there are different varieties but thank
you for pointing me at that great resource.

Our board does not use RGMII.  The 10 Gbps PHY is a Marvell
AQR113C and and its connections are labeled on the schematic
with "USXGMII".  The 2.5 Gbps PHY is a Qualcomm QEP8121 and
its connections say "SXGMII".

The binding would allow RGMII but the C code (initially) will not.

Thanks.

					-Alex

>        Andrew

