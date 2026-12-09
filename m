Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810274;
	b=FY4lakkY/hnAHUbO9Jju8qpyEDEpXopdJxS3TlYq12tD8lJFNV8D8sudH+wd8UpzLMSz
	 PVOxdGSHfFr6H/qGtzQkFfOX+5fkNZNuP//MwY52iBdHVtRU9yn0VUMxvLYQw4LHMjP3Y
	 xu3WBPCFZldT1SwjDKgxye+Ed6iZ16guirDd8GTVZcOTs2oxvuZgLXPcb2JVSVMYOm8U3
	 YJIJuzkS4f/Hgwj5SMBeVzuy1ZRFlTFAr4ktFuiaCUvF7qFukY+qeM6r4Ulmy9fD1GGDB
	 uuJ79Gtqoa69ADCcg2Rz+MG3s/WhTaZz8YYgi25L+Buu7dZ4qAzB5mK9LVS5c2Id7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810274;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=D4OGLLfSzdMScCwW5xJz7WBPR7Iy4qFkKSnZGkXUi2s=;
	b=nQ+345r41rLyNCqxq+deOCRIFKHXvlZafWw/HEoFplvgTJMwRmgeXDLSqBm8pZUcv2kd
	 ROFupgzq7/7GUXUPhxZ/+xF4lBYmOX60RtK8+LajgiX69BTt4sbDg0Et3DeoupxISvHKE
	 nGD2grXHoRBr9WLrnGdSs3CsCPNfwib4rl0t/mhx2s+ijnJ7QGyTcvyxHlccnyTnrbOnb
	 QaOVMlAcqihtz8qa7uW5K9OJCsBAfguJK8k6y8T871RDJp8acKqRWxKQc7h4q4nvz83PP
	 cGpboEAgpM5W/7/OtGa5YFvuZ6+l5F6eLQkW7sig//vMOk5vKQ3Xgjnsl/iTBHPq+ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SW8o2SnT;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D33606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SW8o2SnT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E97FAC08CA3;
	Wed,  9 Dec 2026 09:58:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D7B8B601DE;
	Wed,  9 Dec 2026 09:57:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3357B11ED075F;
	Wed, 09 Dec 2026 10:57:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796810271; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=D4OGLLfSzdMScCwW5xJz7WBPR7Iy4qFkKSnZGkXUi2s=;
	b=SW8o2SnTm9bR8fWzq1aNHpXIfcp6aqp1yEWXJ2Q0yzvu0IzwuoW+/an0seRdIr6Lj0rBx3
	JhoVkKZotjQqgiUfllqqeoaBK1FR4gxFxxqXjK2sraYPDgdswml6elVtTY1cgRAR7SSf5F
	CY1306ArRQ3419GSNysU3w7/VZciAx+/08KoKmKk9zGI3ypd1aLei11uXR/wS34AS+76XK
	PPU8KPUdg8AP7SeBpWFujJIkp+c3DuwWAWoRxn5L5QS5aV1s8DOdQ49KTDGq/vncwsyhld
	f41WN31AGutEjvQA5zB4RYH7V/FDWik/FH0anLf7EIxPUYVLEYk84r2qUtP9Iw==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 10:57:47 +0100
Message-Id: <DNG42XE14D47.3M9ZILT5HRFDN@bootlin.com>
Subject: Re: [PATCH net v2] net: macb: subtract TX ring DMA base when
 computing TBQP index
Cc: <conor.dooley@microchip.com>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
To: "Harry Bit" <idleassetsd@gmail.com>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261208160357.61923-1-idleassetsd@gmail.com>
In-Reply-To: <20261208160357.61923-1-idleassetsd@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue Dec 8, 2026 at 5:03 PM CET, Harry Bit wrote:
> In macb_tx_restart(), TBQP holds the lower 32 bits of the current TX
> descriptor DMA address, not a ring offset. Dividing it directly by the
> descriptor size gives the wrong index unless the ring base is aligned
> to the ring byte size.
>
> For example, with ring_dma =3D 0x4000, slot =3D 8, desc_size =3D 24, and
> tx_ring_size =3D 512:
>   queue_readl(queue, TBQP) =3D 0x4000 + 8 * 24 =3D 0x40c0
>   tbqp =3D 0x40c0 / 24 =3D 690
>   macb_tx_ring_wrap(ctx, 690) =3D 178 (expected 8)
>
> Subtract lower_32_bits(txq->ring_dma) from TBQP before dividing.
>
> Found by code inspection while bringing up Phytium PE2204 GEM (not hit
> on hardware). Compile-tested on arm64.
>
> Fixes: 5ad7f18cd82c ("net: macb: Restart tx only if queue pointer is lagg=
ing")
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
> Changes in v2:
> - Shorten and simplify the commit message, add a concrete value example,
>   and note that the issue was not hit on hardware.

Brief, has all necessary info, easy to understand. Thanks!

Reviewed-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

