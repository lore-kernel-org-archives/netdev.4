Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734795;
	b=HHRNMrv0DETe2hAqnv3Tq1rrZwUEpnInuoWVJ+V+BWTciHPU4RyRkw7X13tlLI6hCQRi
	 jJKEiGtSnusgzmjx7/XzD8JeCVcunUNOLftmu1YdsIs5/qI408aajEEYg7FsSJVpExfgs
	 ffb5wlsQxe8U6+FU6g12QjsD/OWPEmio/doMEPnGpFpiWTjy9tt5stHhHPCHJq8pokAVw
	 QsRGBNCM6i6323gfh9OreBxZexwqpgmccvbqm8MAIuKDJpT1YZlivZEJX68MT9ZkXNpnI
	 5WiLMcbV8HyOe4GShcDC99FWMZppHlHPhQbQRuf7/LcgWfTVOC4Ivr11kGgmW3u7CNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734795;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=YuClPoKFndvtYmCgXZl+kQrr+cRoinIBwXMzJrjCwtQ=;
	b=u8kDhbI5EZ5C0tWXSWMQWpQxBHAPp5SEyVJyW7JgWg/YPqchSls78GPyYt7BduZJJBH+
	 8XcSShBcnDIJGgqAIe1TJztUzUCq7MFwoczcPo3NxSRg/Tp3LMNKj4hdY5PmwT9VH7Tai
	 gAdINpOfdltYpuEl+VK/kAk+BA9g/YS4URofklU2kv/jzz2KDAZSaRXUWORyCvJqjC7JJ
	 jmamSC8xqv5pqjelag1ZENjQLU+G/4ohPHlIIxaiau+0ayM3q6SdpfhiXAIZ0gDOIiz7W
	 r8FsaLl1nPk897qy/6mJiOXHQ+CrLzS0hg0PuTcLZaFxjt/6Ab2qme3S1C44LixtpVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G9miT1iC;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8199D606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8199D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G9miT1iC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EADAE1A19C8;
	Tue,  8 Dec 2026 12:59:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B539660259;
	Tue,  8 Dec 2026 12:59:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE0A911EA161D;
	Tue, 08 Dec 2026 13:59:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796734792; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YuClPoKFndvtYmCgXZl+kQrr+cRoinIBwXMzJrjCwtQ=;
	b=G9miT1iCNlsDbVmYASox8lJGmQ9s93c1SDl8jAREdGpXjtO414knG3B6iM9nmPHe1HhZmK
	GpLb5M7lXTdgqcagNMEgrP45drhIS/CRla59HKmDHKTFmrLw0qrx5Z3h8AEtzTfei66AA7
	tq/GRSruomnNTEamSE1xjMuYegySKhNGqtOKUiby5tut3CdZeLS59LSWHSHzoFv6yNH/Dy
	TP9ZNCQB/aQbdEYQz/p9ctebOtIgcxcq5IqwLTe3ntymawNtPDxj8Qa6Ey/NQdRm50XRlZ
	95AHbi7ryUwk79R9OSp1tCVmJGZ8y19gTitvODhahX7B1+QNdwb7/lEne3ikaw==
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
Date: Tue, 08 Dec 2026 13:59:47 +0100
Message-Id: <DNFDBQOO6W8Q.6R9P78TV2YHW@bootlin.com>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <conor.dooley@microchip.com>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: "Harry Bit" <idleassetsd@gmail.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH net] net: macb: subtract TX ring DMA base when computing
 TBQP index
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207155916.60538-1-idleassetsd@gmail.com>
 <DNF9OEO3JZFT.2XAXAWLHF2SR1@bootlin.com>
 <20261208113742.39658-1-idleassetsd@gmail.com>
In-Reply-To: <20261208113742.39658-1-idleassetsd@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue Dec 8, 2026 at 12:37 PM CET, Harry Bit wrote:
> On Tue, Dec 08, 2026 at 11:08:16AM +0100, Th=C3=A9o Lebrun wrote:
>> Actually, re-reading macb_tx_restart(), I wonder if we couldn't simplify
>> it greatly! The whole computation you are fixing could be avoided by
>> setting TSTART in all cases.
>>
>> I'll send a patch and CC you.
>
> Thanks for taking a look and explaining. I'd be glad to test your patch
> on Phytium PE2204 once you send it.

Actually my initial idea is ending up more complex than expected;
do iterate on your fix which we should get merged.

For the commit message, you could have sent a rework so we can review
before V2. Or you send V2 and then I review again.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

