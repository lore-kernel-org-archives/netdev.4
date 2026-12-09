Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790973;
	b=QjVuV+2BlqChY8f9vuIbyN91Ed0tsiNxAEKQlmkBZcCMabmERHAySDkrV9hW5nSNsPJI
	 mjxPoQokQruQZWJFIBNonHcuX8dv8UA5Ff6J6hIUQLNHwF2epAMp7G3n2tisC7QJu25gR
	 zC6aEce/SeDD+fLZZymEhNcMY7784YRYtTUoJHCROVyyYmS90dJ12EfG7ztcmyeWWZfho
	 G6bCByNDGpzcmf4R0rvAiXOUVCq/Uu4o90GQZngQRvnj9yint0YdUZwA1XztliSe8H8gP
	 b1RVLwz1MqTZUWMzKPoOQ2yqZ7Z9iQ2AwV31ltqkOBTRcMz6qlxwHX3EHmlFj+dfdew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Omj9TBfbun4k7fQOS/SxfItCMJmKYcAKY+ObO5jMNrk=;
	b=saNxFIfP0pbmmPReAPRcOykhLnLPFRQfRZFxFpON54BmLfwORBw33pFw1xoZfMFwNGAW
	 20pmuJrbvoOMfPAuwumzojSdAH3/Ytm2o3FBgbp6YxkngTGJRJmvcB6PLxkqStCaRCVpM
	 NAcJU1Gb13RhMXH532PLPeL8RmlR18PiD8eFmIPBcd3M3Fuga1LmhDIfj/Xjl5kApvO7b
	 WhbO/o/uyUiOIpRggHUjWmt2M6TqXHsjphUBiEJcxeK64+Q4UMfaR2OTZyhCFQV7UmXN9
	 TLi2O1JH2nvjmlgsyOsAr6tGS4GtaADJax/nAwwWRpqG51avCjffgGD2jXDBOh5MMyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMW76Bfx;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317CF606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 317CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMW76Bfx
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso316465eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 20:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796790972; x=1797395772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Omj9TBfbun4k7fQOS/SxfItCMJmKYcAKY+ObO5jMNrk=;
        b=AMW76BfxBR2S+JPfDrE4ohoqtbKucV/sTmyDMM4hsrnu3quIkWSigfZGGgQMB7Gqxk
         MycW3dCA9LMO78H1NF0RsHjcNDKef4d/J2kn1O5skxKdqURnEBWgP1noFYegmqw+Pw2k
         bCod05wRnbIM512mtIFIdhR+PJHPSndoSDhm1vpBzQghDQzrAnnr4gJ9XsEpAr0u9HJi
         OtKCaU3fd36I+k7OuZPWyduHuUHSjzf8yKtEXdk+ADUQk8ciGYpHOkktYWuKinPMm0Om
         nOwagfs44ClV9fzV5f40c4biO/OYhZJAago5kM1y2Uggra6KEFFB9cG5zpnQzvRcnqm/
         ZMTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796790972; x=1797395772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Omj9TBfbun4k7fQOS/SxfItCMJmKYcAKY+ObO5jMNrk=;
        b=G6mGBkgk/hOUsxDYm+/OcbxTepBJwiA/p5rU4e7NcLi4z2U3vMPMx4OyiwWsCyDyVz
         9EbHUHoJDqy7nn8+55Q2hKcwFTQoCGCy7MRGB6iEzJwE9Jx/GFZUOu9Xn9ZtCkS8vUfh
         hMgfmHCbXgRX3Rv8RaGjJfqgj/H4mlty9NiUnaoVZihzpo9bd0BpOy3TnFMD7OCwal3r
         o3c0/VvhSKN4TT0L/HO1he+gS+Mk5cwfN2BMacVDW+4cURlGG3X9DlchXChCbb6USHNF
         YIiwcUOeUjHoiixnPyq9+axAZSHbrGd+gmvOMYeOAmKfw4DAn7P/vYL4w1kZT2rLvc6r
         +5Mg==
X-Forwarded-Encrypted: i=1; AL+hErHfV0nZtwA+vN9qOGtFRBCYpXcrX6mJuG/21wKL5qtdMFdiRv4fZy56PoSFkR4Fr9R9mMU03pQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbfwKEggf+fklTsqZOhRNm4dbkOUAs8XabrPySx8gE1Lcg9ALF
	Ab6xshHn2vflk75Z1bscgWP7C68xBmaeD8fiOV73M+qrdNXrBqaMh9+h
X-Gm-Gg: AZFdTZf8FJXpEt+iwulzXYe/QTbpRnzGXPmLzACD3E5Vtf2zB8ZvhzgfQ/zsoi9TOWx
	R2gKwi0GTaMOwQ6a+VCluSwFAtYCBrlPs8vFM9EZVECigehfXtmS6Yi68nqj5xve9miU++j8XxL
	PTvYzZfMArtlfIt5JjaPcKjKNWsHUVADRExe2Ghat7qNzsvQdydaflIYYQT3Hluian21NyI6KPH
	zACxsW3gJ4v4Vep+ZwGKfbsUBCN07/MNyEVFnk8Lr26VVRH4kla9p36Kn570bYYPTVH7XhSQuMC
	P+kiI+ywClefrGgGsBTF884IaRMcDDDEG4qST7+EmyAOiGZUjvh5TjYiVBtv8zI+aXLOaZwq26o
	+BxNOcayk3PinTmaTLt2xIGV1Ir5NQ43vNakjo0Pb0pE96JYRIHOQUFlGicta9FJ61vmBX1egM4
	YVtEu9sd817Bb2dYSoFoJEnZG3hJbaioTLfocQuVTlmmUUKoW/MU78wCQLwkkvxCB/A6fM0C8/h
	VzMXtNYqOY1wu4Nd/bFvAMs5/dLSo05fTHrXZSoNs6spoEscDG7AmJbRe0Udkq+k2yjzuf9kz5c
	8oLEuS9BknFdNxaWBVWqZ969RqUZl312Kc7F9cla09/UhVWBLzGvi3reXGoQgbTNJ12mtlMAQu5
	WfFCGe6fEEkB1G5S8jYIX29P2f7/HIP52lT2sDoMfX20o+7SjLRmW9Q2EUpmlu8xRBJWa2oqKrx
	LAhqIgejMmIw==
X-Received: by 2002:a05:7301:6185:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-389bc208719mr1597767eec.5.1796790972157;
        Tue, 08 Dec 2026 20:36:12 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm4201080eec.27.2026.12.08.20.36.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:36:11 -0800 (PST)
Message-ID: <62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
Date: Tue, 8 Dec 2026 20:36:11 -0800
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
Subject: Missing from stable Re: [PATCH net-next v3] net: starfire: fix ioaddr
 sign-extension causing ioremap() failure
To: Simon Horman <horms@kernel.org>, Ivy Lopez <skunkolee@gmail.com>
Cc: ionut@badula.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernek.org
References: <20260908124119.GW40544@horms.kernel.org>
 <20260909002829.224639-1-skunkolee@gmail.com>
 <20260910094328.GR40544@horms.kernel.org>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <20260910094328.GR40544@horms.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 9/10/26 02:43, Simon Horman wrote:
> On Tue, Sep 08, 2026 at 06:28:29PM -0600, Ivy Lopez wrote:
>> ioaddr is declared as a signed long, but is assigned the result of
>> pci_resource_start(), which returns an unsigned resource_size_t.
>> On configurations where the BAR address has its high bit set, the
>> value sign-extends when passed to ioremap(), producing a bogus
>> 64-bit address and causing device probe to fail:
>>
>>    ioremap: invalid physical address fffffffffe480000
>>    starfire 0000:08:04.0: cannot Remap 0x80000 @ 0xfe480000, aborting
>>
>> Change ioaddr to resource_size_t, matching both the return type of
>> pci_resource_start() and the type ioremap() expects for its physical
>> address argument, rather than unsigned long, which is not guaranteed
>> to be wide enough on all configurations. Switch the associated error
>> print to %pa accordingly.
> 
> Sorry for not noticing this earlier, but probably this should
> have a Fixes tag. No need to repost just for this but I think
> it should be:
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

Hi, Simon (and Ivy),

This patch didn't make it into stable because the version committed 
didn't have a Fixes tag.

It fixes the driver failing to work at all, and was tested on real 
hardware, so it should absolutely go to stable.

It's commit f5f0fcfcb30c ("net: starfire: fix ioaddr sign-extension 
causing ioremap() failure") in mainline.

Is there a process for forwarding someone else's commit to stable 
without destroying the attribution?

Ethan
