Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638724;
	b=lzcx6EIivmhmcNKneIO4ewb+9eceRsHl43Zz9kW1QeWNPomXGXcr9plCBA2k04OJIoLy
	 5MVJnazxk/IzNkxbBG4QwnbjJ8j3IKYw2nhwvXxRgkwHfglQSuiVcXrXU/yarAZ+OPd19
	 l9K11OIU8ZL3q9G2jqT9UdxMEAXlbB3s0Xq3TdTWVexfMVZwGAe+IHQoW6x84V4roMqJ2
	 yP4/tvWX982LHND4/gDGyQfF5UhY2SGp4/uI1+D/Ik7Uz2q83SO4damKX5kdyYQJF/5RK
	 vmQi/nAERLyEZJv6UN6ZXvyGaiiUDGSV92sDAqq8iJYmhrueimG1/TxSask/hNRXf9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638724;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=WIIw1WvsQFccpxY3T3Hs9P50/pvSsoyQtMw8CBJlxOo=;
	b=PSawlcfCB4z1eD8hd2Rd+VoU7h4Zp+GrDECvhfYPw5DBtNh1G0AlOHEWSfPdm2B0230N
	 sjVNTXdzlYtUhBztKy47pouJ1u1NpdG59yWnPZligHsHU96vtvU7scWaKohZu2hLxZj1m
	 b4ozyYrK7E/XckF7Sx4rP8Ttv2n3mu2+wUisRAsY875AuP/93/SjUk7SVVMU4HDE0vK7m
	 E3T/n3AkdVLVyTZCaYLmzdFPXGlpsscaf6INyV703IM2xrYCDk7LpxNn/+K1lhBESsID8
	 9wrSQaSKurLweNIz5RLOqoOndmZQAGZx9XR96Ph7Vsxh47fz8Hk4i40bP2dbWUnwtgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Otamo69H;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C5C606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C5C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Otamo69H
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0BD33C01335
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:18:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C9A4F602E2;
	Mon,  7 Dec 2026 10:18:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4DC9011EA1C8E;
	Mon, 07 Dec 2026 11:18:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796638721; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=WIIw1WvsQFccpxY3T3Hs9P50/pvSsoyQtMw8CBJlxOo=;
	b=Otamo69Hw1370Gj7ajduC1aNa5XfVu6E/o+0JNfTVk7hcb7Q0zSVDtJgNuKKf7UpSU8mKn
	a+C1LOQjA75xm6Ue+u3t5tZtRDGYQu5zv8fMQNNZkbcZ9lyRcdPO/temhpd+4EDyPdynSr
	PWVRJ5pYtlOYfj3pjcXHUB1XHmO1UC6iHXVSoMAd3SH7E3/45OhKhc8+AUNC/y6pXvYIoS
	4s26HTvi9FlKFKCUf8g7RcAFWzphRQTKxSn8CYDpo430G8bEUhwjC9lGtYVmlw7rVWIIxx
	Ot/cw2TytvokNgcBAi+ojzJeTt6NGLXK3RP8JEjB7UQvB16Zk7bfEkDnhWZYKw==
Message-ID: <036b8e24-8183-4830-87f4-45ba1c54e194@bootlin.com>
Date: Mon, 7 Dec 2026 11:18:36 +0100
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
Subject: Re: [PATCH net-next v2] net: pse-pd: pd692x0: Return
 FW_UPLOAD_ERR_RW_ERROR on I2C send failure
To: Ian Rogers <irogers@google.com>, Oleksij Rempel
 <o.rempel@pengutronix.de>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
References: <20261204211837.4039719-1-irogers@google.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261204211837.4039719-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/4/26 22:18, Ian Rogers wrote:
> pd692x0_fw_reset() and pd692x0_fw_write() both return enum fw_upload_err,
> but return the raw negative errno from i2c_master_send() on two error
> paths (sending "RST" and sending 'P'), unlike the other I2C error paths
> in the same functions which return FW_UPLOAD_ERR_RW_ERROR.
> 
> Return FW_UPLOAD_ERR_RW_ERROR on both paths so the firmware upload core
> receives a valid enum fw_upload_err and reports "read-write-error"
> instead of logging an invalid error code and reporting "unknown-error".
> 
> Found with Clang's -Wimplicit-int-enum-cast on an x86_64 allyesconfig
> build and confirmed by reading both functions; Gemini helped audit the
> warning and draft the patch. The issue was not triggered at runtime and
> the patch is compile-tested only (LLVM=1 W=1 -Werror) because PD692x0
> hardware is not available.

Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>

Thank you!
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

