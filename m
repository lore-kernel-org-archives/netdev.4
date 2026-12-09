Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824508;
	b=Vze/x34PgAZBTsVBHmolQD5uZI1pRIeDzsm44NbzKTdNesvdnH4QcUwu11M55+fRM70s
	 mOhNPinTnWsJwAQiXVHyhPS81VsTjXz7AtmFP27KvAcxz+9+uQUAIGZIgHB60vYclEs+f
	 a4YSm5ypl1Pq2SsrM54qhAIzWzQZ5W7+BdAwxKkaJ/pohf6TaJmVtEUwOssLF4bWYMJ6W
	 Hnj8oAXU8OW+7dzL68vUMqeO1sj9f22UFWwV67zcTnX4+kOW98vvxBaqxpV4XJW4zMSX0
	 BTeswmOs/fu3SOlZLP/1Gyt0DbMJgWV1iF0L+8B75YGV9Fpnv6jR1Y9XW+eg+DBB5iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824508;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=is7KDxrkW4NQJGDxFVrUFt6G7UJnMZcXnW5ALoQnqws=;
	b=vPymxnRW0dcdjtgd420QuxKjHAT+5t0iQHP0JuMNwZAub3naGRNIvAnkDLEXyaL3OI1x
	 MZODtBPmf7R+MpA53MXKU3EuK7fpppoeGt2VAi8zsyC4o97VWor4RfHpiUli9/Wrg8Fbi
	 WX3UlnqPaCEqifRQah8y34jTIlDeVcg5PkmL+xp6Tojjtk+h+MXZWZx9gZciIHoIduVkq
	 ZOztZjJp70xhCe6+TnrT0vfcGJsS6IiAYQbgMtpY4D51t8lzX69OqMAPALQmw6U0WBjHq
	 VoWoYKfpCcHhIJwH/+AckqyFxe58pUC8hUknYq+1KsvvVmgrG5oyibL4X3vZs0LDPJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pFntvWOp;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A0A606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 13:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pFntvWOp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 91EF24E4192C;
	Wed,  9 Dec 2026 13:55:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 64DC3601DE;
	Wed,  9 Dec 2026 13:55:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7D1CF11ED1832;
	Wed, 09 Dec 2026 14:55:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824505; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=is7KDxrkW4NQJGDxFVrUFt6G7UJnMZcXnW5ALoQnqws=;
	b=pFntvWOpDkDemX/ckPx2GweCzfScMr6SRR/9bqRkfgyzTrzhaSA32vK3LF48LzWKqMRa8a
	+igqRRGROrLhh8ilbzYJYLKee1m5xjAUPO734j3XyYZpq9hJ8uMmwNVCWxOi+hep3NI/pA
	RA9BjZsfhfzGh05b/eN3TQVq6/azQwaH1G52vwrRJKCulotlHhkRcnmFbrWZsm70Sf9ZCZ
	6UUtcmjHXbYGPeBQrRb3p/z9GNDhgcNXtFEcwVaG8Tzh2Rfo5eV48BisfiVQixbpLQ/ahX
	lRV5aXdn0Pgvyj7LYNAGC4BDccohIZZlD4MaIpaRo3RLsFbXeWbLLBybas/oJw==
Message-ID: <f029afb9-8c10-41c0-b194-2046e157b4e1@bootlin.com>
Date: Wed, 9 Dec 2026 14:55:00 +0100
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
Subject: Re: [PATCH net] net: stmmac: do not toggle RX VLAN offload while
 running
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Lai Peter Jun Ann <jun.ann.lai@intel.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261205-stmmac-do-not-flip-vlan-offload-v1-1-5b3fa52c306b@oss.qualcomm.com>
 <5d6b1d95-d942-4cb8-b452-29f980223c27@bootlin.com>
 <227d3a1f-cd7c-44e9-ba5f-3951b39acde4@kernel.org>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <227d3a1f-cd7c-44e9-ba5f-3951b39acde4@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Matt,

On 12/9/26 14:38, Matthieu Baerts wrote:
> Hi Maxime,
> 
> On 06/12/2026 06:56, Maxime Chevallier wrote:
>> Hi Lorenzo,
>>
>> On 12/5/26 18:26, Lorenzo Bianconi wrote:
>>> The RX VLAN offload mode is consumed by the receive path: stmmac_rx()
>>> and stmmac_dispatch_skb_zc() use hw_vlan_en to decide whether to take
>>> the VLAN tag from the RX descriptor, and the software stripping path
>>> uses the advertised RX VLAN feature bits.
>>>
>>> stmmac_set_features() changes that state at runtime, while RX NAPI can
>>> run concurrently. A frame received with one setting can therefore be
>>> processed after the setting has changed, which may lose a tag that was
>>> stripped or duplicate a tag that is still in the frame. The MAC register
>>> update also cannot be made atomic with respect to frames already in
>>> flight without stopping RX DMA and flushing the descriptor rings.
>>>
>>> Since this is an RX offload mode change and there is no cheap way to
>>> synchronize it with the receive path, only allow it while the interface
>>> is down. Mask the RX VLAN feature bits back to their currently advertised
>>> state in stmmac_fix_features() when the device is running, so
>>> ndo_set_features() never changes the mode under a live RX path. A request
>>> made while the interface is running is ignored and is not deferred to the
>>> next open; userspace must bring the interface down to change the RX VLAN
>>> offload.
>>>
>>> Fixes: 750011e239a5 ("net: stmmac: Add support for HW-accelerated VLAN stripping")
>>> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>>
>> This triggered some new failures on the Netdev CI for 6 stmmac runners:
>>
>>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-rk3568/test-outputs/24-vlan-py/
>>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-imx8mp/test-outputs/24-vlan-py/
>>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-jh7110/test-outputs/24-vlan-py/
>>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-socfpga-agilex5/test-outputs/24-vlan-py/
>>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-stm32mp1/test-outputs/24-vlan-py/
>>   - https://netdevci.bootlin.com/stmmac/outputs/941929-bootlin-stmmac-stm32mp2/test-outputs/24-vlan-py/
>>
>> The test fails precisely because we can't switch offload mode while interface is on.
>>
>> Besides the selftest, is it worth fixing ? We may have an error on one frame
>> while it's being actively reconfigured, I guess a lot of other drivers are
>> subject to the same class of problem... Is it a bit too defensive ?
>>
>> I may be wrong here, I don't know exactly what's the netdev policy regarding
>> wether it's OK to have potentially one frame corrupt while the user is
>> reconfiguring offloads...
> 
> What do you want to do with this patch? From what I understand, it might
> be better to drop it, right? I suggest marking it as Changes Requested
> on PW, mainly to drop it from the tests, but feel free to change it to
> New or Rejected.
> 
> pw-bot: cr

Yeah let's drop it, I was waiting so see if anyone would object to this,
but no :)

Maxime

> 
> Cheers,
> Matt

