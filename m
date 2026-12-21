Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891113;
	b=Ysfd0qPQKNC9EyXgQstDF9lTHwmtbLt8UXe0OOsYg/PHw3TKSFzx0vypajN1zcn5NnSz
	 pH5AENF1RbEjRuuqNFsNI+hO/mZbxGfRV8YWc9iF/m5IeJ/+xMmUHP+HmAJrsQksItNvY
	 cnY9AOEskE/cmhgXORaMStqo4zX+kE33q2Aos4GOULNJWj6iZqYjMCegJg68WF5IKgOhn
	 c/WZhOY66JhCjme4g+p3XNhoCGEkMi0uiwj3i7TTTR4cTW+CmQh1oewnQtpMo7YgnDhTz
	 7O8S9apWpEQk2o15o+NMSrPRKJ4bYgonY2mqK2ITYReq022jGlQm5o5iEr/3cdiv/IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bVh7MuzHJKcdRdRNiSl6PUK/aU7mrqkXDAQpEJl66vc=;
	b=rnD6xqPRWJmgSXyTVOxIhJaoOJ+3IHcV+e3f3QcTC/BBLSVyFMsgXOSi4j47g0+tNgEz
	 oXv8zKenE9sIK69MQT5GCXSl7AkYT3wRWa7sGqO6LE9vkI2Y+XN/9tao8obbrg+bAR/4c
	 4Kcb9KHeh+KUBBcj1OA7VOHT6eMwX8mRNblNloeb1KHOnIQ0ikOHi/lhxTAAt66vAnvoG
	 XU2DeiyxQjbzs36wiGIKY2JYLUXXzrlE+VJy6Fkg7G/fEHjq3byve0UaU/N3BYbnayViI
	 dJ/yvi8nnrNwGesfoHR5xkluSokVZHc+X3scVfbUZ9fVHEknpMR2cfMhFbgFpf6Kg9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYrThVGz;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18E6606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYrThVGz
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab8092b33so302152eec.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891112; x=1798495912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bVh7MuzHJKcdRdRNiSl6PUK/aU7mrqkXDAQpEJl66vc=;
        b=jYrThVGzhJXkXgW5qouI63/kwI8VFhNbe8bq7KHd805lhDjZgABq8sqz0ScJoQtcxD
         6OHNPt5T/lq+efOcLS+ySuo1L9AEO0j+K6EJv48nYckW5Qtcf9x2VsG60s6jy3oMn/it
         CvKU9zZZ37ULfl0UEDmg0jbpKn99rtTg8Fkqci6uHqUGV1KxYy6Y40k9QxBgCMfxjiLj
         gKZJsed1Sswip37azRgbfmqkScF/ooNLbPQpuTWUvAsY46YIUh0Mwq7a/NHBrEEGMedd
         Y16g/DtG/FOeXkOzwiWfKbmCdD0lZy1gEdGgJauqhDSjdkYb43ReRNNWn0WUcWjTG+gr
         YEqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891112; x=1798495912;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVh7MuzHJKcdRdRNiSl6PUK/aU7mrqkXDAQpEJl66vc=;
        b=c4ZnuKyUPBooUux8aO4W4Akx30Vcu50yKgdBv00OUG8nqHQmuVbJa73Ot9kb412bEB
         dp1zzGmYn/63RuQmugvzm6N3WPCz6OhkIF3YbqCzrHF7LTuFERsWpW6+dZqImy05rz12
         nUSaTK8NsrxPc9TizSydyk1tjFwCcs5wBkTWS59ijvAXfrC6lyPX4ttAm34HjVwPISRc
         /XzrSmM5e9kDDgnfnIntHk8J0GIzewyq10tw9o+vahpjKBd+47yem8BWS4omvqUFeh1S
         sHRsckiVJukA7STh7CWzsUn4FjB5ZWrr2xgQYvxGeOYCuXyd6K7jj8yxGhToPnaftX2v
         LfTw==
X-Gm-Message-State: AB4q+uEwkS1p7zfXD4LWwYWjfghwuruL6yEPxpY/gx4SOgTkPR8a6wx6
	tdE7lCPSmAFY/a6CmyiHzj5u4a86c7mGw6eU3YTMcnSNQbMNQraxv91x
X-Gm-Gg: AZFdTZeNJ5pLtezC4pX2szyXYwq3dC/WrVlmJhPkC3CzX8rUTLpKN7epIPOeH4N8Pec
	ZbCMrs4YQY1trUQuntmfcpl28yuh47OuFtvDnDDPigaiONNcgghSK7wZ8Bnw20qKB/nJw/BT1c2
	2FmvGexaXGdnricWsod/wE59y7o+HdWlQjrzg6NFjfPS4VQOK1pfEigk6sfye26+JR7N2OtA8g5
	QzE/MfYPoTHkGTzX0dfQkzeioKQa8QPljRJiYybOQ7NrgJvU6cP1oevomiIwjxUJsn9JQ7pEQMH
	+FgMzOeBaE6N7q/7I3FQ+ud/dr616pHdFSDa7g7knyWBvcnRA1GuzBgnbl5WHZrYWXPitXmwM7C
	RLs0qsyxnTKNgg0VTcVJJieqgg47SQrUVRdjBOgM5PAwbOp97FZeMqLhp2F4MRYuZnWDCReKUdj
	IkyG/cvro5A+J+i0SPq0HVR56ycpFeRlkVfWvlfeDNkq2uUeBiy8SjSY8GhwrnEQ0k0QxlU471D
	unsfuqvNlx7X8Zf/I3bLHGeD50PfbAKR+qNSgFpBtt8vjmdA+HpflepxHnqJn1VS6MYEqm4UvPk
	GUcgfTarjCQ6d4lY93p9U2mhisgJ2oabpVF2epfPLZ2sSX9qHdZKGpVnYilbCtzydJWku0gLsXm
	5Y14euIIAfcsS8FUFmIEJDmA=
X-Received: by 2002:a05:7300:550:b0:386:b070:6f1c with SMTP id 5a478bee46e88-38a9cfc1ed2mr12191722eec.21.1797891111765;
        Mon, 21 Dec 2026 14:11:51 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm27826716eec.29.2026.12.21.14.11.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:11:51 -0800 (PST)
Message-ID: <7a07a3f1-729c-40d9-a84d-2d530ba3ad31@gmail.com>
Date: Mon, 21 Dec 2026 14:11:49 -0800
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
Subject: Re: [PATCH net v7 07/10] net: au1000: restore RX buffer addresses
 when restarting the MAC
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, hkallweit1@gmail.com, linux@armlinux.org.uk,
 shaojijie@huawei.com, runyu.xiao@seu.edu.cn, mmyangfl@gmail.com,
 hvr@gnu.org, danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261215040455.33732-8-f.fainelli@gmail.com>
 <179753432662.3147.14304058932245766213@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <179753432662.3147.14304058932245766213@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 11:05, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In au1000_init() (drivers/net/ethernet/amd/au1000_eth.c), the new
>    RX reload writes rx_dma_ring[i]->buff_stat with writel().
> 
> --
> 
> net: au1000: restore RX buffer addresses when restarting the MAC
> 
> The MAC DMA engine advances each RX descriptor's buffer address as it
> transfers data, and the reset path only clears the control bits. This
> patch makes au1000_init() reload every RX descriptor with the starting
> address from rx_db_inuse before setting RX_DMA_ENABLE.
> 
>> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
>> index ea2766343d518..ec28ed33bf698 100644
>> --- a/drivers/net/ethernet/amd/au1000_eth.c
>> +++ b/drivers/net/ethernet/amd/au1000_eth.c
>> @@ -724,7 +724,8 @@ static int au1000_init(struct net_device *dev)
>>   
>>   
>>   	for (i = 0; i < NUM_RX_DMA; i++)
>> -		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
>> +		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
>> +		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);
> 
> [Severity: Low]
> This isn't a bug, but should this use the same accessor as the
> completion path? The commit message says the descriptor is reloaded "as
> the receive completion path already does". However, au1000_rx() writes
> the same word with a plain store:

This is a good suggestion as a follow-up to this patch series.
-- 
Florian
