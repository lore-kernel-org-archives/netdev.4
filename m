Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545428;
	b=c2chg8wkEHRhPmM69hAZXA0cXMvNOb6iaJ18MFW8c8iTViLEzOrLIT/Mj/qe54/ACs88
	 nyju+TBz3hPiv87ggJMeuMNcyseJMBbTgqI1YeRVgFLN7Qjs758uRPB1ZIDrxCpJRMtZ6
	 B0MJyxekT6ucmMeeXvVLkFO5e9JUjkKx4LyS5RPSfNy5v9UbmVE/wgWILZfD0WeBX7jSO
	 1eXSXdiR7bsnKA1kBWMEXvyK/M5LoEIkST3BvwxfrHxYGcBJEB3U74ayRQMzRZ1zExj6O
	 mAfAI1P4t8DL/vnlnt0CMLJxU5AE7ldDu095KDDGdXK+2aWxn2ezNP9XTq67EpW2kSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z4Ra3o9EJVfXhaKmg3XXlKvX3dxL4CvVFZwEMWy20tI=;
	b=PLVmPOjUAUaDIqvm6QrsfJ9R9r/FZ5/LkQ3tDDE4dAQtMk9LSp/oNw2lzrUxFVIXb031
	 CdtCZHmu2/tIONwydlxSxWj7yPfKMADCQlKUHwYWoWCWNNTSqmdGL1RgM3Tcuo/jUWgXC
	 /mqLtJIJdXWFCu7veDVRF+zxa4+FZRp3v6cY0C1bgN/lc/MRyxkKxjVLpOZHwWw5D94Pc
	 4XCinEnYs5kPu3CgIs8pV0t3T0j2/xC8tS/xOPq9+ieItb2f0okKycAiReh66xN7tjt1D
	 B7PaEh7F80phMCAWMn+/wCV+q7+NXg2hZa5Z35j2JoiYKc9HkX2pTrY/9XfdKF5wVMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=XvV57NGa;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC42606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC42606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=XvV57NGa
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57e468d51b1so589539b6e.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797545427; x=1798150227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z4Ra3o9EJVfXhaKmg3XXlKvX3dxL4CvVFZwEMWy20tI=;
        b=XvV57NGaqrtdCJ3eOInQ1pgm8ua1/UQTvmLQUMh9SqlyTKuTM72Eg964jWl8Lw9/XD
         ErpW2trXo9Dajj3mO2jFQN9I92z4E5R1Swl1Sim1R7sD+EZ+SHUpDzFkOkTdSakZ+57P
         bYupNh41zrlZOzeb2tSNlaT0Ikgn9VaZIZrC+5/Ajhe/DCBMc38dUSi6Zcthp9FM/UaT
         vRCakDDw15Cz4KaHu6dcB0iH1trXcSG15asaFb9mxoNUQJXW6ntNl0EYMCtPUSfc7xB+
         2aBwCUx6psvjHd0Qka0lfzD+5t7JOt/JoWXMraM3NEgwHGPxG4pfvnwJ7hVwNVDfPwRI
         k50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545427; x=1798150227;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4Ra3o9EJVfXhaKmg3XXlKvX3dxL4CvVFZwEMWy20tI=;
        b=jv6k0GxIShbgAUa2Jyn7jNQVxCKeiTS+wgCITY3xEvqunOQl+oD3SvW0DpAWA5CacE
         5Da+nPU/Y1t1csvbCo/88a/OlCi3ko1I2S8gt7vIXz7hqP0LXb37uzz6fDPvjgbfLAnK
         VKsCBV8LI5SVUG7UYd9umt05hiM10O5MtRnQDXamOom/Adix0VFvPWjGusuFSdHAUyTR
         g3YSI4SiZdwlXEnclP/SIOg/KQdExZY9lrer4QILIrV5IbNPAe3zDtLENgxWJvdDZur6
         plW1c/jvRwi3UtvXdG4eRKN9COjUaY065Ziqdw0xaL/roucpPu5W6NKI3XmsdECv7/kH
         W3mw==
X-Forwarded-Encrypted: i=1; AL+hErEv/UKfXw1VggCxHz8dlyTICyny3s602wXKeC70aM21RXxvY/r1XauLtFh4LsvE41KrsRcNF88=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP0Xt6nnU+XSiwFBGxw1n+KdhWksoIGT2dT4DwI7gn+1gE/6FL
	iq1VfmSaUtYSoSxPm5va9Nz/ASoMh0I7rDsoNcoOlMEl61rbXKslCpmBz1qW2lReVfU=
X-Gm-Gg: AZFdTZerRNyi/nGtZlw9QdMp4o6TGbMPt0VSXVljKIxrvC6FoE9oOIbTNStodFxaPL0
	+Z4TKtZLZf+8S7l7q/N3XHj0NhtEwbzW5RhRpp+W+pcm/PmepPgfyQrwynRhWeZ67Jo9Vy5IQbR
	DAxsiEyE5zJ54opM1hmjWEPI64LPuoF3lokgAEXVMp7EW+vZmUMumhOuhJajMgrDa3Gng0MiiGJ
	UKdj3RGKd5vGeDVFmgb95E/s0n4HkxNBi8hnCC0TRzEkKGUCaWaHtts8CgfW4jRQv1ZKS567YKq
	1KwFyan6cmpi9Ixj8NVFdUtudPjwVvS4zxms2wgbtI1T5mUjJfkMPaHElvThipgnKJRWg8Il5Ga
	wIb+WnO2qv3y3vllywaeZbrHcTL1HyejcWyX+I3UflLzzLF+/QoB80y0pD+/mm2Ipf3UDvT8oIK
	qZg8e4IHeiRCF1hnUwlHFInd2WDfJqbjXhQNoiB5zZ/jCWDPCQ4u3yzxijr92jIGRp3lINf4Tyd
	tujxH543mAsf/+6SfnYhyeqTBW3PknQm6Epz1BNPRupomnzEq3THFELFB2h5CNmrivxIdfUxeZ+
	HY0ra+VS/KD/7HU6zLyurwosA9hEgIJLY3CKISdx1vzrqcL+FQa+ew==
X-Received: by 2002:a05:6808:152b:b0:4d6:90f3:74b4 with SMTP id 5614622812f47-5827265e743mr2205382b6e.52.1797545427354;
        Thu, 17 Dec 2026 14:10:27 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043ecd41dsm7637410b6e.17.2026.12.17.14.10.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:10:26 -0800 (PST)
Message-ID: <5738c671-c72c-4bbd-99b1-47369dfd2b73@riscstar.com>
Date: Thu, 17 Dec 2026 16:10:25 -0600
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
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <7ea35e21-aa5d-4ded-ae4d-fb88d072cdad@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/19/26 7:41 AM, Andrew Lunn wrote:
>> +  snps,tso:
>> +    $ref: /schemas/types.yaml#/definitions/flag
>> +    description:
>> +      Enable TCP segmentation offload.
> 
> snps,dwmac.yaml
> 
>    snps,tso:
>      $ref: /schemas/types.yaml#/definitions/flag
>      description:
>        Enables the TSO feature otherwise it will be managed by MAC HW capability
>        register.

Yes, I needed to add "toshiba,tc9564-xgmac" to a list of
compatible strings to be able to use this.  I will do so and
will no longer define this within "toshiba,tc9564-xgmac.yaml"
in version 2 of this series.

>> +
>> +  snps,pbl:
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    description:
>> +      Set the programmable burst length.
> 
>    snps,pbl:
>      description:
>        Programmable Burst Length (tx and rx)
>      $ref: /schemas/types.yaml#/definitions/uint32
>      enum: [1, 2, 4, 8, 16, 32]
> 
>> +  snps,force_sf_dma_mode:
>> +    $ref: /schemas/types.yaml#/definitions/flag
>> +    description:
>> +      Force store-and-forward mode for both TX and RX DMA.
> 
>    snps,force_sf_dma_mode:
>      $ref: /schemas/types.yaml#/definitions/flag
>      description:
>        Force DMA to use the Store and Forward mode for both tx and
>        rx. This flag is ignored if force_thresh_dma_mode is set.
> 
> 
> You should be using snps,dwmac.yaml to provide all of these.

Yes, agreed.  I knew I should inherit all these by reference,
but at the time I was working on resolving many, many warnings.

I no longer recall why these definitions remain, but they will
no longer be present unless strictly necessary in version 2.

> 
>> +  phy-mode:
>> +    const: sgmii
> 
> This device support 10GBase-R? So why in the binding only allow SGMII?

There are two Ethernet MACs, both 10 Gbps capable, but their
PHY interface options differ.  Port 0 supports XFI, USXGMII,
2500BASE-X, and SGMII.  Port 1 supports XFI, USXGMII, 2500BASE-X,
SGMII, and RGMII.

Each port attaches to its own PCI function.  We don't use RGMII,
but it is supported by one of the ports.

Anyway, should I simply omit specifying what's supported in *our*
binding and just inherit phy-mode from "snps,dwmac.yaml"?

Otherwise, I think something more like this:

     phy-mode:
       enum:
         - 10gbase-r
         - usxgmii
         - 2500base-x
         - sgmii
         - rgmii

(Should the rgmii option be constrained somehow?)


Thanks.

					-Alex

> 	Andrew

