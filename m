Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619276;
	b=Eyc5FZNYZzwkQoLNqXgyO+icep27F/bqwbB96kMtlCHDrK5yRFlGzwcQDV4j/RBZPBW9
	 uMcg8N+i/jkt3uS2vMBOkBpExQbNk+xA4gLFpFQoomedyUbIrIaZVGQUoR817Ibllyhm/
	 qjOBIbak+37bdg2wuJ0RwcGhVELcjmwUb5I94cHB6+P4mA6RqZnadQnRiKiXLNkV79cCr
	 Ol3PFi/02MoulXEogvI5nTm79L7TfBNaqh5WE96ptUSDDNhlLdaWSlw3XoCIDG0/KfvQZ
	 J+Pqzg3D++cJU8H4+Mt025reGq9U62aNbN61OFPjpAIMztPGw3tA35T1UNHliWYcJ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619276;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=a4BNodHAxnxBYsnTTGenMnAZ3MJ9I2tTaCIbTw8OBXA=;
	b=4ky+ieC4S2kw6H32StsyYTwKdYMlZSi7OyZR3P+xfvrvDz+PnaoUzUpYoPPI5VmXkCH+
	 bFxU6ypB6jEQ2WmEJtOvrgtmd6Mt/Yreegpjx3e6/lgFKI63ynCeslcAfrRPxRHX98OTh
	 9nB/Klv2BbwEqvUX2TO4ip3uwvIrIPXZPsLQJZmasR/CqzN3dBBFXOkPT35+NsPKcyi6+
	 qLhDp8iDmje87KE/iNgYcBf821UXU23apiGAy4FKBxG1PK7fnszcpE7lycnd+EQHDueGx
	 u+xBvIFO84D/5DNWPl11wtuGTbFLNbQEYz/Ndigbp2INU0mCH/7iy7RG9D1XrzGOxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i8EtMV3m;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7CD606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F7CD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i8EtMV3m
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A53A01A1B3C;
	Fri, 18 Dec 2026 18:41:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6E08B6044E;
	Fri, 18 Dec 2026 18:41:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D78E2103C1AD8;
	Fri, 18 Dec 2026 19:41:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797619269; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=a4BNodHAxnxBYsnTTGenMnAZ3MJ9I2tTaCIbTw8OBXA=;
	b=i8EtMV3mQSgIWaYXeTZetvNPMGMO14B+6CrQplwi6hShSkaqd/I8sYKzlUCncVr7cx7S/C
	x5EGsxM+o/7TGjWipvMJ6NvwCIr+QwNt4Nc/Ik9XitZB9ZZ36MU55CNaxOz0vhrGBV7An8
	NVV4+ZbPT1LO/7G+fsoMjEOqGTUY80JA2wF+cdRQS96jKCczlS07uNIFXwCeQ+X1AVBIOd
	33VihhONGQ+IiipaLMf+SMCOZ4O9N+8iulbrF8624bS6CPfcMbmd1RoELLZuRn1a5uuNmH
	Ckrm+czGG4aaZrrTe9s04gG9q15Q7Cxv44mGlXHxVzw53nNb8iUw6XSWMrUbEA==
Message-ID: <3273f86f-eaa3-4fbb-a843-0d3a240a1227@bootlin.com>
Date: Fri, 18 Dec 2026 19:41:03 +0100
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
Subject: Re: [PATCH net-next] net: pse-pd: report searching for a PI that
 waits for a PD
To: Piotr Kubik <piotr@kubik.pl>, netdev@vger.kernel.org
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 daniel@makrotopia.org
References: <20261218161229.3766387-1-piotr@kubik.pl>
 <b34cdc08-9ea6-49d5-b7ab-5ce779e0d7da@bootlin.com>
 <37f0ea0b-9ff7-4683-8f73-2a4635fc7918@kubik.pl>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <37f0ea0b-9ff7-4683-8f73-2a4635fc7918@kubik.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/18/26 19:35, Piotr Kubik wrote:
> On 12/18/26 19:14, Kory Maincent wrote:
>>> a PI with a PD reports "disabled" after an admin disable and
>>> "delivering power" after an admin enable.
>>
>> What?
> 
> I suspect "what" is about testing part(?)
> I agree it is hard to follow. I will rewrite it to show only what
> the patch changes:
> an admin enabled PI without a PD reported "disabled" before the patch
> and reports "searching" with it.

Yes, that's more understandable. Thanks you!

>> The comment is hard to read, or maybe it's because its Friday.
>> I think you can drop it, the code is enough to understand it.
>> With this you can add my R-by.
> 
> Thanks, I was debating whether or not to add it.
> I will drop in v2 and add your Reviewed-by.
> 
> Thanks
> /Piotr

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

