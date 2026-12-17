Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498733;
	b=igNU84e/9UmQiQeDAdkjp6dYKGp30DWm4BNyFBPxq5sbVYrQexY3ATpbme7/HXfkDfvD
	 8rTYOs38eHfL9An4k8bCXf8bGbKiJ5vBkyYOYEZjsf8lbrr3VDkZN5anIN2LIJ0HrXpGj
	 6Ig5d5QAphvLrM6PHrlwkL8gNBY0gWPYiGY8kE5zW1qsCSXB6Nc2WVSVm61xfRIZouwsA
	 t/tNVxMmkRdfT0RiFp+HJC//9AHreHRMEIXCAu6RIzcM5q1WeXokqknQ82b8LRnoOqOzx
	 9Vd6JxyLTKe2lxXyipZiTJf6Nlzj4Ig/XkBzXGLxDcIZ3A5Ze3P3DtmIeh9g/9sI/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/xB03MqhBJTm6uLIjTBpYDufUEuUzmAU5dyexnXCADg=;
	b=I2M/pGM/zo4/JS1XjsBgsDxcpI63i9Z2ItULEMO38U4Y7DIApKzSs/MlJBEvms+I2Q4W
	 3nRNV6S18Z80v9Y1bWnvXTHp4pepWyQzGaYlPFD+jTQtId8yNbUkbCpAabLHMd5YDL+82
	 GcD7aQVHi2vKWGGLutum4hP+5PH2Fm/5zOhxUOGQnLt5WWnabWIucpBp7G/+VB/8DL4V0
	 TtSBQ27thimqwrtT56sLSADpOlPoQthfxUyEEJvTDtpsBiIMZz+iGK7r9Fx3Spf4lNAiZ
	 IiDFTALHQoX1zGT/qrDKM/qa/DSWY3HlmXGB1+iQi5XbQzN8H9dD2Dgd5ACO9GxnJww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=luxonis.com;
	spf=pass smtp.mailfrom=luxonis.com;
	dkim=pass header.d=luxonis.com header.i=@luxonis.com header.a=rsa-sha256 header.s=google header.b=XAe2UrAK;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3613606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3613606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=luxonis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=luxonis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=luxonis.com header.i=@luxonis.com header.a=rsa-sha256 header.s=google header.b=XAe2UrAK
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso250302f8f.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=luxonis.com; s=google; t=1797498731; x=1798103531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/xB03MqhBJTm6uLIjTBpYDufUEuUzmAU5dyexnXCADg=;
        b=XAe2UrAKOgYv8Y+wTAhWdI8f7WQQG4GXk9Y2j0ddc9xlFOF0MysBb9Z+SXpvDlaVSR
         nZ+PWXU1iDn0nmJ5EnvoDqali2XxHx/lfIauq3z/NgT+LQejRjihiHtc8IyBw7mvxHmF
         pCKIkCJHec0VH0NsJ8eJeFSHJrnHnWSQLlIWDDYa3OzsB9W4wfY95Oq3Qtm9LVJPo5fD
         cHxq0ASexcwMJFO3zmV4CEGBzgXK+zlumXNSZP2/pC2CZMxtuwPLfwn3MPA3xOlG08Xg
         ynIV7eZbMb2LFdRVO7VoVuBxn+BjXnrvn0t8bfhNUNfrBI7YtlrwIzM/RYPykoWwlmqO
         cR8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498731; x=1798103531;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/xB03MqhBJTm6uLIjTBpYDufUEuUzmAU5dyexnXCADg=;
        b=vV4O1fHu0Qhg+jmF1e1ktYJTuIs+R/P+OKkk8UDJSgbumOQMOlPqMSHw1BRZTkMWUG
         daZWKz4oxQRnZ6xJnLTdQB9Q/kk3OBzri5Kc/FSUQJmvONQYX40UVZh3j8DPYqwIGgPN
         sayB85mlcRY3tecL38ZRSqZb5Q4/MIPbmquCnBbAO4FZW+Q8fX9Wgu9MVRALApwYpkJk
         eUP78VdMraduvOqMVVwHQjUkzxZyCvZcS05DakIYZa/qlXm7o6N5HwR5ohwvqhFerRFb
         M8AWNtLjJ3DkBWhyvSikG6uzA1xQE3Ig+NvO9UyQW7bzr3wB9i2j2DUJO/JFHHd7cubj
         vF8g==
X-Forwarded-Encrypted: i=1; AL+hErEVaLm7GUyNjMhObPtPI5YxdLiI+sV1qlFikyz35V8bs69Ul/cPoVp+3hBFjdnjGsfxToLxPG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMdxFeJbFIvZfEUYu1+3eC5CoxVENUzQiS4Xs7b1KomuhFggN3
	4Zcm/xf5CRdm85mYqxod3fwV7I4D35JdvIwSMa3K7o8TZu9fKxSArbfBvT1VdOHliH0=
X-Gm-Gg: AZFdTZc81i+hiz1hpq/2NlnKP9/Hut/wOyHw6bIJWXNyewcco/ZODB/7b/aF+++UyKm
	+HwQQrs4mV7lN9uokx6nf1EWH3oWIGuMHzHS4CehnON3RjAwmGk8ZU/kiYlI9X8yu5Ci39xrIY0
	NySTUa1oojabtZNjpiqpqi7vWL+sNTYy6Z4TJro+x1rJIvA/f5pN5hV4guT5vVXqxaDF53tNx1L
	caKPUx61azwzKBytGrMPSKNnetX1cYeQBrAohZomzLiIXCurknmgLp/DIgQobmpWDXCOMJH6DS3
	fwZoGkqCy2cbwxNiVQazrN74DpHzcW5bDbwAdprjr9ArJ/AlfM0d1zne1rTeMTo0J6IFiUxD2FN
	foHcHDWLl9AflX86lxYMR0X3ahpEseK+06ADEO4981b/me0v+xC8HpdhkIoBbfGNk3mbEJWhiKj
	bURBZYp8xevHZvT2cQeBdofxqlIBeIMCOgSv5ycqbvGqOkEJ25N0D6RXWqhBkGUwpAQIeB7T1yt
	fNptis4REA3uwkOcNvhC5j22JGWRxAiQ8dKeBRnYbzlzWknE9qk+/Mqu9fZtrP/49Ug1tsCRVCj
	Wq4BWk08dVcdBGLUULiZHECiqXjamjw5Y/iYFIDRJov+He6wqKSSzqAOWZyepDcBEYYCWgOp55N
	ux7wMwFVBWASA6Ps=
X-Received: by 2002:a05:6000:2b93:b0:494:bf39:21a5 with SMTP id ffacd0b85a97d-4ec1cb166f0mr1549079f8f.10.1797498731234;
        Thu, 17 Dec 2026 01:12:11 -0800 (PST)
Received: from JureBuildPC (46-150-36-237.static.telemach.net. [46.150.36.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm10770493f8f.0.2026.12.17.01.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:12:10 -0800 (PST)
From: Jure Rebernik <jure.rebernik@luxonis.com>
To: John McGee <john@johnmcgee.net>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com,
	netdev@vger.kernel.org
Subject: Re: r8169: RTL8125B RX stalls with carrier up after RxOverflow fix
Date: Thu, 17 Dec 2026 10:12:03 +0100
Message-ID: <20261217091203.4028820-1-jure.rebernik@luxonis.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <997889b7-2dd6-404b-8e03-bb990305e04f@app.fastmail.com>
References: <997889b7-2dd6-404b-8e03-bb990305e04f@app.fastmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 21:43:41 -0500, John McGee wrote:=0D
> Pre-reset register dumps from multiple stalls show the same values:=0D
>=0D
>     IntrMask_8125   =3D 0x0000002f=0D
>     IntrStatus_8125 =3D 0x00000040=0D
>     ChipCmd         =3D 0x0c=0D
=0D
Hi John,=0D
=0D
thanks for the report and the register dumps. I don't think this is=0D
the stall that 9d71a9bfd9cb fixes, for two reasons:=0D
=0D
1. In all 180 stall snapshots I took on RTL8125B before the fix,=0D
   IntrStatus was 0x50, so RxOverflow (0x10) was always set. In=0D
   yours it is cleared.=0D
=0D
2. rtl8169_interrupt() acks every status bit it reads, on every=0D
   interrupt, including the TxOK ones. Your TX kept running during=0D
   the stall, so RxOverflow would have been cleared many times over,=0D
   with or without 9d71a9bfd9cb, and reception still did not come=0D
   back. That stall restarted on the first TX completion. Yours=0D
   survives hours of them.=0D
=0D
RxFIFOOver is not in the interrupt mask on RTL8125, so it is only=0D
cleared along with other events. With the receiver stopped and frames=0D
still arriving, I would expect it to be set again right away. So I=0D
read it as a consequence rather than the cause, but I have not=0D
tested that.=0D
=0D
9d71a9bfd9cb only adds a write of RxOverflow to IntrStatus at the end=0D
of a poll. When RxOverflow is not set, the write has no effect. On our=0D
boards (RTL8125B, 2.5 Gbit/s) it ran without a stall under heavy=0D
inbound UDP. Our boards are arm64 QCS8550 SoCs with the NIC on the=0D
board, though, not a PCIe card in a PC at 1 Gbit/s with VLANs, so I=0D
can't rule out your setup.=0D
=0D
Some things that could narrow it down at the next stall, before you=0D
cycle the interface:=0D
=0D
- Take `ethtool -S eth0` and /proc/interrupts twice, a few seconds=0D
  apart. If rx_missed and the interrupt count both keep rising, the=0D
  chip still sees frames and still raises interrupts, but does not=0D
  deliver received frames to memory.=0D
=0D
- Write 0x50 to IntrStatus (offset 0x3c on RTL8125) with a register=0D
  tool. If reception comes back, a status bit is involved after all.=0D
  If not, the receive engine itself seems hung.=0D
=0D
- Check the ASPM state of the card with lspci -vv, and try a while=0D
  with pcie_aspm=3Doff. A receiver that keeps counting missed frames=0D
  but stops DMA could also be a PCIe link problem. That is only a=0D
  guess.=0D
=0D
Jure=0D
