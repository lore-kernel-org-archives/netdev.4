Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663767;
	b=Ls/OiIU4YiE6zsZilLmdkckFtHsN8IpYTm7SccB/1HQ98+XhtK/1tkbznejCPVW5cSG7
	 ouCBXXOEu3dRdbx/i/WO+uK2Fp251ctmW9mgDNMx1N8AoOLiLwcA8Wm/0DWiqZ68P0p6B
	 SilW1ChTgw9T6dMAkhXc6LCd49HqBKkAuXFjIrbP3O5HiXjWBGNkvyK93rerfRuaeQ6Og
	 G5ZmLlivehiBg2hwR2IsUzjCWgCHdk7c3Quf7sRBxT0ht9CNFrgawlhHb1ukvSnTOml3B
	 esb9PFDXtRCSjn9E9hZ0RuCleGWigSiSvdp+sC/Wqr9um3HNG431l2RQKMUH+SVBPnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663767;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=y2jOlSUMj5w8DOKdmYdMr4va+8Y9qiQhQvDZBiTZqgI=;
	b=Pw3Whu9/IbjEKvLXslpFpBh4576x2HWvs3RQvZ9+iNVlqp2lW0SFguRgD70AascTpk95
	 Sy6eyk2gfoqma3NFUQXU7I6MYLJpTUQbfSTBsH4TPMxSaJtRgfQnPlKhZgzsVVSxO1sIG
	 /JdQYI8iZrITz0QQXUvMoFH/cnhOQQ6o5rnXb6H0he1lelhLqXZrSs2XVDHiSlEIIcdxQ
	 TY9ltAfbENj2SQZ4HtQi1FzhO4bYckgSnVplmVSn1gWWDChoNMkGlXRNajdUQA4u1xqjy
	 7pKgNL5cY/cUoWgwMa9wu4hCJeSc12JdDz276XagwjEftFbiZfGhuPVERDHVGaIg6Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UjkLd8Ph;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=S7pR2UQc;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76EB606A332
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76EB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UjkLd8Ph;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=S7pR2UQc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796663765;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=y2jOlSUMj5w8DOKdmYdMr4va+8Y9qiQhQvDZBiTZqgI=;
	b=UjkLd8PhRjBb5LNZy65z+3RXovDEEUNjvlg+KwyqPpCOg+uInZZnE9xPmENgMG5CQogkPM
	wQJSTXkFBebT7xB009D//KNmH86moqtfQxo58dUOZoJ9Io20chIvaRHdX2sq2wcuwRgNPv
	gpH33X/96Xnshs+kXb4zbKQp7vKKTsA=
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-187-J4YA7OoON3imqxIc2gvVeQ-1; Mon, 7 Dec 2026 17:16:03 +0000
X-MC-Unique: J4YA7OoON3imqxIc2gvVeQ-1
X-Mimecast-MFC-AGG-ID: J4YA7OoON3imqxIc2gvVeQ_1796663762
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f02370d352so776742e0c.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796663762; x=1797268562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2jOlSUMj5w8DOKdmYdMr4va+8Y9qiQhQvDZBiTZqgI=;
        b=S7pR2UQc55J5wqoUMLioxUjBPD2CN/VU9xp5Kgq9sNinDjR85dW/zsn610jQpPDLr/
         ZTmZcr7a2D62PqwyrR4CNSmW+CYvIu0ZhzJE94m7nasjaI/ldG3TE6aQRIdVaWQoLCkG
         v2W8ZVHhK9fpqrK65ewRgUf72jq3sJfl1gfeWvuphd4rqFGfRvPzkYJaSym6CXDU6B7x
         ryKhmFwbxGGRDTuE4JqFwXIn2XPiPqWhI/MZE/PArOXRv4/jHleFwyQNIAJmJ+dX5bIm
         B2pj/HYJSL7sVxTtyPzNGBRq1NSPU6C14WYkZJMX04tiBaLuzGgMBhjN9jXTHA3xTiP9
         JRgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663762; x=1797268562;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y2jOlSUMj5w8DOKdmYdMr4va+8Y9qiQhQvDZBiTZqgI=;
        b=LwNef90DlAzXR+VhMf4WsWFbIrEWYQD/AMsMI2d0/4m2U7LH63jbHcO5GZ6Xf6E0y6
         RtshnxydnC2NEL4M3F7/RDqP3jhNaGHwyoIMhi/z60/Mw7TYvzBxqOcKzSuoGacaKFUm
         Y3/F+pga1lA90L1rkxIR4ixjAr8D2wJRFLg3XwZ/0t1aG2+yy3AAEY278cuEdcWJnu1a
         wmIDtLPSWK1rsICSSabASVqAV8I8Uk1u33TRoe0sManqvQZVy+csgM1PeIKZO9eD+DTl
         WZ9+IbiFDrcDYqs/9wSufJ8NB+EJkuwQOsU3C+Szfxlsa0MeDq+CvxEWKEo1oOAzHCq8
         TBnA==
X-Forwarded-Encrypted: i=1; AL+hErEi0jRa94gknhzbfSc4itsmqaJLmYqY078nmqiMWV0B+52BBm6VwxQ/uukn/TwcWlc8/VH3vpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlSHHnbFjXvp2WBUwZ8Q+osJs18wPO/FqYMcZ9NWDCUrkIBnhd
	sYmb5zFUmfMvomE8lnxfIRrluU4k9L8yMfq5+Y77LWjYhzefui6fk9ZfWC+LVMx1mNyCnZnykBU
	ODH6rhHroFVxtZjm2TtgM91ZS7Ft9ItkPfGfYOhp1Clv587rUH1Up4WWB5LeX3MkB1Q==
X-Gm-Gg: AZFdTZfLhrLOY63Z1VZYzkAljQ1J5BgUsSrAZ/TLT/fpLH2nz4l9zDopklXQcDXxfYV
	ucA6C0DSvN/tkSRIbTw3LYNxrGAdTKkC+cc1vLLLK0FxZKFC6Bvr5jCb8H8rvjdftOTcJap2erK
	k2lZFExMetkhOVvYzYYfTsHZNEjaerMyfs0cTa6+Q95d+7CSDb8PFXoCdbPuBOYBljH7dq7IT/V
	xHwoD46NnRvVqc2kebKRYgFZmfPe9q8dKtyh1/YXuWP2oQRMK4d87tu4mKWOGbWjahAeaR3LQqc
	83fY57oYBm/fiF/uSHNLMvzTd4f0Fj0CuWazny5lvGqebGkjCXMc7gfi6cNdO2oqBubo1g9xTkE
	fFr6AdKJb0u1vwzE7/i7dnCq0p2Scd51z2A/nSwxVJx9zUWCVgN2kcSoXf8iJwZ0l4gYZwiobog
	CLyGP6ZL2PR33rZYZWe+oABXWZOCWa8KnvQSS3lbyVQc0=
X-Received: by 2002:a05:6122:4d8b:b0:5f0:46f8:57db with SMTP id 71dfb90a1353d-5f046f8818cmr436772e0c.0.1796663762319;
        Mon, 07 Dec 2026 09:16:02 -0800 (PST)
X-Received: by 2002:a05:6122:4d8b:b0:5f0:46f8:57db with SMTP id 71dfb90a1353d-5f046f8818cmr436743e0c.0.1796663761781;
        Mon, 07 Dec 2026 09:16:01 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d39fcccsm6779789e0c.6.2026.12.07.09.15.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:16:01 -0800 (PST)
Message-ID: <67c3dc6d-d3a1-4668-bdcd-a99e09fd06dd@redhat.com>
Date: Mon, 7 Dec 2026 18:15:58 +0100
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
Subject: Re: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic
 power management
To: Jonas Jelonek <jonas@jonasjelonek.de>
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 russell@personaltelco.net
References: <20261129234635.3357243-1-jonas@jonasjelonek.de>
 <20261207121314.51890-1-pabeni@redhat.com>
 <5d88d2d9-e642-4178-ac0c-43827160c1d4@jonasjelonek.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <5d88d2d9-e642-4178-ac0c-43827160c1d4@jonasjelonek.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 13:21, Jonas Jelonek wrote:
> Hi Paolo,
> 
> On 07.12.26 13:13, Paolo Abeni wrote:
>> This is an AI-generated review of your patch. The human sending this
>> email has considered the AI review valid, or at least plausible.
>> Full review at: https://netdev-ai.bots.linux.dev/sashiko/
>> ---
>> --- Patch [1]: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic power management ---
>> commit 7275aa2ad476a8b502987cb485c3135f0a78be13
>> Author: Russell Senior <russell@personaltelco.net>
>>
>> net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic power management
>>
>> This commit adds a SET_POWER_MGMT_MODE command to both dialects: 0x17
>> for Gen1 and 0x10 for Gen2. rtpse_mcu_register() issues it to put the
>> MCU into dynamic power management with port priority (mode 0x02). Probe
>> fails if the command fails, and the mode is selected before the
>> disable-ports GPIO is deasserted.
>>
>>> diff --git a/drivers/net/pse-pd/realtek-pse-mcu-core.c b/drivers/net/pse-pd/realtek-pse-mcu-core.c
>>> index c70b09ca20122..e382045932e9e 100644
>>> --- a/drivers/net/pse-pd/realtek-pse-mcu-core.c
>>> +++ b/drivers/net/pse-pd/realtek-pse-mcu-core.c
>> [ ... ]
>>
>>> @@ -369,6 +373,26 @@ static int rtpse_mcu_set_global_state(struct rtpse_mcu_ctrl *pse, bool enable)
>>>   	return (resp.payload[0] == 0x0) ? 0 : -EIO;
>>>   }
>>>   
>>> +static int rtpse_mcu_set_power_mgmt_mode(struct rtpse_mcu_ctrl *pse)
>>> +{
>>> +	struct rtpse_mcu_msg req, resp;
>>> +	const struct rtpse_mcu_opcode *opc;
>>> +	int ret;
>>> +
>>> +	opc = &pse->dialect->opcode[RTPSE_MCU_CMD_SET_POWER_MGMT_MODE];
>>> +	if (!opc->valid)
>>> +		return -EOPNOTSUPP;
>>> +
>>> +	rtpse_mcu_msg_init(&req, opc->op);
>>> +	req.payload[0] = RTPSE_MCU_POWER_MGMT_DYNAMIC_PRIO;
>> [Severity: Medium]
>> [Finding: main-7-1]
>> [Sources: opus-5-5]
>> Is the global power budget that this mode checks against ever set?
>>
>> This function writes only the mode byte. enum rtpse_mcu_cmd has no
>> budget command, and neither the Gen1 nor the Gen2 opcode table maps
>> one. In the Gen1 command family, 0x18 (next to 0x17) is the set global
>> power budget command.
>>
>> The only budget reference in the driver is in rtpse_mcu_register():
>>
>>      pse->pcdev.supp_budget_eval_strategies = PSE_BUDGET_EVAL_STRAT_DYNAMIC;
>>
>> pse.h says PSE_BUDGET_EVAL_STRAT_DYNAMIC compares "the current
>> consumption per ports compared to the total power budget". It also
>> says this mode "is managed by the PSE controller". pse_core does not do
>> its own budget accounting for this strategy.
>>
>> If a board's firmware defaults to a non-managed mode, the MCU used to
>> ignore its stored budget. With this patch, every probe makes the MCU
>> enforce whatever budget the firmware holds.
>>
>> If that budget is below the real supply, or zero, could PDs be refused
>> or shed? If it is above what the PSU can deliver, could the PSU be
>> over-committed?
>>
>> The commit message says the driver should "ensure that the MCU performs
>> dynamic power management with priorities as advertised". Should the
>> budget also be programmed here, or at least read back and logged, so
>> that the policy is actually established?
>>
>>> +
>>> +	ret = rtpse_mcu_do_xfer(pse, &req, &resp);
>>> +	if (ret)
>>> +		return ret;
>>> +
>>> +	return (resp.payload[0] == 0x0) ? 0 : -EIO;
>>> +}
>> [ ... ]
> 
> See my response to that in [1]. If you'd like this to be handled in
> a specific way, please suggest so.
> 
> [1] https://lore.kernel.org/all/502140fa-a266-432d-ab32-56c8ce898f49@jonasjelonek.de/
I think that the separate net-next series is ok.

Note that at this point of the cycle even this of fixes - H/W init issue
present from day 1 - should go via net-next, too.

No need to resubmit, I'll re-state the patch in PW.

/P
