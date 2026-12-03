Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309763;
	b=bdTEw3QkE2ki1yWuAxctKEh4gGBcxffnmiWITtGQRXxUNtpWrEG2HqP7RMqVykpplE1A
	 adVDdIWbuy+LWFSMZJ66C6xBe8YiqcXbjKQ0YZo6K0JlxFCRynvf9/8uAvygJUnf8666Z
	 hhytrjoML+qvKFCTME3Zq4Mzgvh1t9gneWjhfj7k7D7GFgNtzZfVK1hQ1oKwBh2uMCO6v
	 2Jx1zzFHOdMkSFFe/jD0CyNoy2+Ns5RbixW1vaK/AdHmZctRe3edqOB1R3CoE64QGS94g
	 2tEsvGx1NYw1DYcFgFcUsx9gfaddAUr0E+QoGw5brFSXtUB9L7FLbpYNZE1zg94AtyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309763;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=osKUO8zG8vucPR4B3MhDwWuZQ/s88+1nt6zU7Karq88=;
	b=tb8kg8owXYESuUJIiTbTel4RabIKx4qOcROC9pzvAiJ4J2/E1kgOmTjNa3OW+vdZx0Dj
	 8Uy9HPSoavlxJZGhAZOmUS8O1DAfKptSXDDhzrEHhK9flBds6DcktZZ7Od8fXYtUh1UW8
	 jwk7PTw7+lmtovjuB6WPKgy7I/7LJjbvG3+BBvUu2/vTuXQz/qC/J3b9mlX7UpZhElM59
	 d3/Jy/YqynctGqhpjxmUsVRU92vhqk1A1kr5fSJqLC7Ev2Ds0OZcji0M7NFXp4gT4s9GX
	 WRLb6ndLqEEMWjBX7OWf60Sa20Tn8QYerrquSBiWyVxTW4MELDxHxc7nZJzfwqFD1+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z2bW73ru;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8232606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 14:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8232606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z2bW73ru
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2F811C0133F;
	Thu,  3 Dec 2026 14:56:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B56CF604ED;
	Thu,  3 Dec 2026 14:56:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BB70E11EA174D;
	Thu, 03 Dec 2026 15:55:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796309755; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=osKUO8zG8vucPR4B3MhDwWuZQ/s88+1nt6zU7Karq88=;
	b=Z2bW73rusZX3R2Mz8bnhkqzYHbxkEsk3AauylUHiYJbfMmAn3vFBoKH7telmTtgX1obyDO
	6Q6tGEIbIFbL0qkInwlqN7+PVqJs0VLArqQ3dIWCyIJoocCe3xxzre/fVVAWBk9nDcqUT7
	5l1ys/nJ4yX7tKKGfusYasL1nDgcnCoHXcrPvrZ83SdMk56tHQmoothrGTqSUt7H6GwOwS
	4h4xsf6SMurLLVIHI61JZXKlLWm3FdBLT56VB9lqaxaU1NwEufQf3b/+jOt4unUf3lun9z
	uAGTBUdLYZ3prk6SSkAR+XIuzv5Ivggb//DeH4xKzjELLSbMKYKgIAo02VvW9Q==
Message-ID: <65035acd-20a4-46af-bc6d-6cef5b10b5af@bootlin.com>
Date: Thu, 3 Dec 2026 15:55:50 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net-next 1/8] dt-bindings: pse-pd: ti,tps23881: Add VDD
 and VPWR regulator supply
To: netdev-bot+sashiko@kernel.org
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
References: <20261202-feat_tps23861-v1-1-7d8320369817@bootlin.com>
 <179630770202.3146.9149495969686010628@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179630770202.3146.9149495969686010628@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/3/26 15:21, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The binding adds a controller-level `vpwr-supply`
>    (ti,tps23881.yaml lines 36-37).
> 
> --
> 
> dt-bindings: pse-pd: ti,tps23881: Add VDD and VPWR regulator supply
> 
> This adds vdd-supply and vpwr-supply properties to the TPS23881 binding.
> They describe the 3.3V VDD supply and the 54V VPWR supply of the chip.
> 
>> diff --git a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
>> index 0b3803f647b7b..6e1438e5eb32a 100644
>> --- a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
>> +++ b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
>> @@ -30,6 +30,12 @@ properties:
>>     reset-gpios:
>>       maxItems: 1
>>   
>> +  vdd-supply:
>> +    description: Regulator that provides 3.3V VDD power supply.
>> +
>> +  vpwr-supply:
>> +    description: Regulator that provides 54V VPWR power supply.
> 
> [Severity: Medium]
> Will this controller-level vpwr-supply get mixed up with the per-PI
> vpwr-supply? pse-controller.yaml already defines a property with the same
> name under pse-pis/pse-pi@N, and those PI nodes are children of this same
> TPS23881 node.

The VPWR for the PIs and the chip are the same, so IMHO I should keep it 
like that. I will add some note explaining it in the description.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

