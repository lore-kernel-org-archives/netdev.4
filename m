Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099921;
	b=bGJLJYxdYGVeCTkQ+n7kNaMF1CeOi012If2J/iv9hgqmEGGYQMo/zeyfCM/irfmBp6h2
	 SGJlRcnF1Q1ZrXMqJSPpvYUOqFAx8qQTpJMu/9Nncff6elBhvVS99BQLsiXkjobRCjchG
	 8OS63Y44IIN7W6phXWaX4YayLuoUXYB+cx3JAWXDoOxaCdG6MAu6PARbZQ8dNvPR/waBf
	 3xrgjni2GQVIiQRHCc+kvDCE+54I55rXLwRErgxPCi8rellc+k406RirxpypW5NQmh9wl
	 tDEfpqEqtyWAp3IsI2xKaQTRUxGcmsmcVFWaDxFMtM+b3Ix6uYjNyBU/UAg1HHHrVaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099921;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=l9YZeFM5dQs732QIWSL51I0G+w4jpGjvG/V+pjg8L9U=;
	b=qLByXvybq8+TGZu5QCpeBXOQYTFlzz9ruF+GOLpEo9QfLhiVcDGgnhehUHpcRWZ5gw4G
	 OZpRF3pZ+Q7TT/gRgOW8g9vU9q5tONskzDZgJ7rTjeoNznl+ABfuPUCxb6U0ObMbNWZeS
	 qveTgHrCiJCk/RxDAcgmaKTOafGGduGnLZS1RyZicnsB+32BCjGkOxX+oCj0AVgqdBuwt
	 1bDCZYPszCqrzg3glGYx6Wq4PhShXsfmHPLJ/mr/Pxv0VyIH+Vrbw3NAX8a4G+r0dojpe
	 9hj/ZoafKs2V3nehGslpEDdz27bWiv3A5tfSVnQ8eyPJ6skaymE0NEaBOj4bauKEF6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="FPZwTq/7";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124F9606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 08:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 124F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FPZwTq/7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 38B051A1BDA
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 08:11:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 04873604ED;
	Thu, 24 Dec 2026 08:11:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 62783103C0F9C;
	Thu, 24 Dec 2026 09:11:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798099916; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=l9YZeFM5dQs732QIWSL51I0G+w4jpGjvG/V+pjg8L9U=;
	b=FPZwTq/7wKpM6VLcCzIjrTgcOOoczQduFPIc0melnOSAFenLW8+wMLBUDKh+2zC1x5vaSc
	zxo46RwJkBUaFK8oNF0awhRxwR+99mEaelJY6Oj38k1YlsAwEQQhEqhVEtHIljYWdnn1T/
	XvXjGHS6km+kraqP/FpjWpnfQC+YzgNq6SQw+zeBiFySGDGeZ/AZZjFmt+K1YUlyzVmBLZ
	XycpvmpHQx0p2lTOqEPhRTOQINpRvhhEHX3g+Jc5vsf6rYlfpkAbBacS0+xyY0DvWrhV6S
	RHHIqpKU1hTjD/BfoJB90YrPe+zFCLlsP8geJmB4SIsBuGzGFSypZzb8cnX/xw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Shawn Shao <shawnq1@163.com>
Cc: Alexander Aring <alex.aring@gmail.com>,  linux-wpan@vger.kernel.org,
  netdev@vger.kernel.org
Subject: Re: [PATCH net] mac802154: enforce configured security levels on RX
In-Reply-To: <20261224073538.1581722-1-shawnq1@163.com> (Shawn Shao's message
	of "Thu, 24 Dec 2026 07:35:38 +0000")
References: <20261224073538.1581722-1-shawnq1@163.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 09:11:52 +0100
Message-ID: <87fqvn5c8n.fsf@bootlin.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 24/12/2026 at 07:35:38 GMT, Shawn Shao <shawnq1@163.com> wrote:

> LLSEC rules must be checked before a received frame is accepted. When LLS=
EC
> is enabled, mac802154_llsec_decrypt() currently returns early for frames
> without the security-enabled bit. For protected frames, it also accepts
> security levels that are absent from the configured mask.
>
> Apply the configured level policy to unsecured frames as level zero, using
> the command identifier for MAC command frames. Preserve the explicit
> level-zero and exempt-device overrides, and reject protected frames whose
> level is not allowed.
>
> Review of the receive path identified both missing policy checks. A
> deterministic test was added as a temporary built-in initcall in the test
> kernel and called the production decrypt path. It confirmed the behavior =
on
> the base and patched trees. The affected object builds with W=3D1.
>
> Fixes: 4c14a2fb5d14 ("mac802154: add llsec decryption method")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

LGTM

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

Thanks,
Miqu=C3=A8l
