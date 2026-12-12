Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062941;
	b=hFTX/kUyISyLTTEC2QeuWcFA8jrqWS6uvIpgRUq6yh9C9FUCoQ9e+Otd6f/IN00hs9SY
	 F3wJOgXr2WcVA7sCNUzDKhYlFLLP20h1B52Qe05s/q8VCf4WO3oGr4VwmoW1moMhTC96k
	 /GUohSexSiR2qih6mDqj8nAWhYsKnT0cLEZJ9WUw4nNAxqrex1DBNWGTWgoQUOFOngSSx
	 zod7aKyaqaTLMuJwcLTf+aLf/99DrJV/RuGlTuVRANzPZ9a6ptBmkWI0jg2qjo5iF+6yi
	 hD5zYZ9CoHO8wUy3pOnJ35t8uc7+1MJyB1RFDTdTJwUJmF59nBQxpAkOqf2rDBCMYDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062941;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=LhNVU08I4h4GehTRE3oqJ8EyInKdJlROc5neeZRdgbo=;
	b=TsT+0XmVSXooUTEWemO7RjAx4SH3nBKCyHY4cQHiJkkmMN8EcN0YYgye10chljgrDjHP
	 m75162iJgcDIRpU33nVwqKf88yDT1dpt0dMW5w9BA7WHBdz8BAc49TM8yg6SaDk9DYzaB
	 /ah4r3llAN6Vnj6ZeVjzGbhI/1nAjvAmrOtYIO5fH6HJcNMgGIXTs5hWpPnSBj9ApN5U+
	 agQwa7AAfkXj49JWis4HXO8/ZxGPHsk0iA6e+e+yJK4Y88s3iiqAl3hKYgViKLKf1ohTv
	 soX3VWIpb3iARIdqUygJF1SZ1d7EnB77MXxNkpYNHsZPzZf9O9O8Mofne4qKQJBO7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wNSnxgtA;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321A6606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 321A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wNSnxgtA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id DD2B84E41984;
	Sat, 12 Dec 2026 08:08:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A0A7760439;
	Sat, 12 Dec 2026 08:08:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7B38511ED0CCC;
	Sat, 12 Dec 2026 09:08:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797062935; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=LhNVU08I4h4GehTRE3oqJ8EyInKdJlROc5neeZRdgbo=;
	b=wNSnxgtA37m5XC+sQoS0AazHUca4MZBczGZrDhhziaEokQjdSK1K1nWSDbTTOQdbAcO1dw
	irTNKmBP7y0QFAkZV3lZoxO75NbJlmfZRozKCp7NW+HHqkoB4FfQWE5022v/6qoXNu6BKW
	DCdDGyvg4Ur6Is7qAmacugKU63nVLx5Wy8ITToYW72MtbQasBAb1zecLpzRdjwtjp+gcZ6
	ibeiLsg+3yfC2Dy7dMRhBKg+XHG2EtlrdyabEogh7TNIAx1/xtOI2E3EEeDsGnpY/xKfMQ
	7IEpgzb7mbYJbuvUJd3/fTDeJk6EdZqbGZI2VGCLreqzYOiF3tWExJwh/D5EmQ==
Message-ID: <27ec1d88-276f-4659-a180-093e1098b5de@bootlin.com>
Date: Sat, 12 Dec 2026 09:08:50 +0100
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
Subject: Re: [PATCH net] net: macb: Fix MAC phylink capabilities so that it
 can activate rx flow control
To: Andrew Lunn <andrew@lunn.ch>, Tristram.Ha@microchip.com
Cc: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261211025047.12777-1-Tristram.Ha@microchip.com>
 <6f142d29-270b-45cf-8011-33021c34af78@lunn.ch>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <6f142d29-270b-45cf-8011-33021c34af78@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/12/26 02:13, Andrew Lunn wrote:
> On Thu, Dec 10, 2026 at 06:50:47PM -0800, Tristram.Ha@microchip.com wrote:
>> From: Tristram Ha <tristram.ha@microchip.com>
>>
>> MAC cannot send PAUSE frames but can handle receiving PAUSE frames when
>> PAE function bit is enabled.
> 
> Maxime has dug into pause recently, so i will let Maxime correct me if
> i'm wrong.
> 
> asymmetric pause allows the Rx and the Tx path to the configured
> independently. Symmetric pause has the Rx and the Tx path configured
> the same.
> 
>> I think the capabilities work like PHY advertisement.  Just asymmetric
>> pause means the MAC only sends PAUSE.  Having both symmetric pause and
>> asymmetric pause means the MAC only receives PAUSE.  It can send PAUSE
>> but it won't.
> 
> I would say you are wrong here. What you need is independent
> configuration of Rx and Tx. That means asymmetric pause.
> 
> Plus you need to return -EOPNOTSUPP when the user tries to enable
> pause on Tx, since your hardware does not support that. As far as i
> understand phylink, you cannot express this using capabilities. You
> need the macb set_pauseparam function to enforce this.

Yes indeed, there's no current way with phylink to express things like
"I can do RX pause but not TX". Further than that, phylink says :

 * If you set MAC_ASYM_PAUSE, the user may request any combination of
 * tx_pause and rx_pause. You do not have to support these
 * combinations.
 *
 * However, you should support combinations of tx_pause and rx_pause
 * which might be the result of autonegotation. For example, don't set
 * MAC_SYM_PAUSE unless your device can support tx_pause and rx_pause
 * at the same time.

(This is here: [1]) This goes further in Andrew's direction.

[1]: https://elixir.bootlin.com/linux/v7.3/source/include/linux/phylink.h#L69

To me the best course of action is tu actually implement TX pause on macb,
Nicolai suggest this is could be doable.

Maxime
