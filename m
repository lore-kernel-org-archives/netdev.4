Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796542009;
	b=MEVmUbAn+BfFN/hnilSnCoq6+j0GRkjq6LGW+YIqkFsQ80Tl9k7zWhznx12BeSnrKXt2
	 t7sooEaz3Ic7wls4jJiBRc9ewBYQD9PvzmGq43etrCY5s6ioVq7psI0Y6JvHpUcQrXTKu
	 JDQR8dRq07KFWST1ELrpEnZsYiy7twxlcZ3/Q2G6tnUaXD/jzH2JSgtzlG4ck0kIurVlO
	 NWa1IE89f5YFiLRm9QeiYfDspylubq5BgYUcaWW+88bvEwigMAE9p5js3ITQSnk+OHvH9
	 SIu0oeYzKPpAqcrWlQHDOHpEOBzJrcyf/lnSgc60CbSce67FlEG3myEVjhaBXlDsrdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
	b=4eCJww8K6yHvU2ncAyTTwT4EV7f3DDpfOmMXrBCYI7ow9PZnWi0PyfqkVSEEaDHw/hmm
	 mGD+RtkSGrA5HRR5eVGhso6+38EnXEO5Eyic+tEFXxfvCyCjo6uc0UsaMCx+5EL89luqb
	 oJDkm4gbvv8SdbmsXJhYgnpFZqc2DH2RI4HmSVIUj+sbqi/oWaNo8bS/CmAiRbGJ/pQ3H
	 FWg0at1eHwAn21zfnVxPmBQjFDxTXRCkOdu5hxiFotKgx08a6X3CcM4KGT4szTqYY9S0L
	 WQQEIEqNzez+cUhkHvJgV904TGwYo927dYjdgr4+LV9TBBIK4TxaN5mHRLTXba8VBgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxaBYSZn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22E5606A322
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 07:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A22E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxaBYSZn
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4932b13c4ccso1321077fac.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 23:26:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796542007; cv=none;
        d=google.com; s=arc-20260327;
        b=TEJrYK4Ep9N/pPGA4GwzZcNmTFayE1lYoxSmQ5PQsUx/b20DBPtoxdlmiBHSD5gvUU
         QYCHxQfUY74785P6iDgHSyOU8LyaWlnpvY77IIrrbUQ58LXt1Qk/kpGqww3XyoqszE11
         TVhfXVXekpfoAdUEEmIDDU0VHjpDJciDPPOWxV17hrRg+MeqBLcUHS5xRL2Wquecof2k
         QbNA/ulA683dJx9IcvUypTSiu1Ck4tm+7xB7zS3a2TNwKDF0fDOacKtwqzM5j+ZJvhR1
         NvPx/JWkESDW767dMMMB3tB+YfWQi0wXrQ1cERrr60Yu39467deptoQ11BatusiAY6kV
         /LhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
        fh=fqqN+cVDZhp9l5okM8bmCJCUymgkYfwRDmazHo7Ebvw=;
        b=RgseB+n7xNx74nUEd+l+e83Iqy+2WeJGxCXLy2xBBTS5uwpSU6TdXXS6H3XtCsidK4
         qumxAmo/3vJhr/QV9DsRbVrZ3ji1yvfYiFYA8xFhnhPAtU7MwcZQiNuXPw4KGcPvZn/v
         ea7Zwn+gvUYiMT4wLtTjTb0UZ3h4BYoPII1uw0wpBZEww+wUzQLlyqfNMoeR53HXceYC
         eM8rN5WRpBYiP/o8NVxMa3p5xwIXKe4Fh1v9mahAEUlvxd/KXaEI7AExzwdezxExmvF9
         1iNhfEFYjODbL0w4z+6O489zvA3zIMFK131I3zLjOuMutQcNuC+kpC3jjDa88O81PO7h
         TnuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796542007; x=1797146807; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
        b=uxaBYSZnFHiwSZTiIU14DIxGp+MneLSS4WiVpSRx/hHBtf3/M5B+IQ39DrSgtx0CWS
         gcVO9YMJhUS56XfEo3fLpsdWdX2G3FyMmZkoFLBT6Uraoaf7tQOZc5GG7VS2Lta0zELV
         StAhGnUPWh88ne9Xtq4uVdUjssuuY2r1yMDq9+CxEptMlbE8h5ZsItg+p5oWfeznUR4D
         DhF+w3Wc0+IkYMoDVTX/mJU8TrUnL8SDZRKOX/nvg9ey+8xB3WoTw8XT3THMZfRXVKhG
         k34swNWV/Qw8qeLKgSCorXvQRMSOIomQtVPdYr3zX5v8siA3Rqf+NaQ8MUtMCcKY45Mr
         P0gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796542007; x=1797146807;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y3upMmxAWEjoewj2cPc9n9DOCvaunKc5Ue6LWf1YDNk=;
        b=aYEjrmKZ6+3GqNn0UvePbeXiZPOE6wcbyCy/uSAhwKfhIRN7krFMHr/9DD4m0nkbFm
         I6YEcOfbmvLAIB4n/BSUA3slDCfp88mSw1u/1MUkQ/SdEZeZZBazU/1/SYHJ+XUNr/fj
         WrhpolmiFi2IBl2zKRBXadA05hNQ4SSW+22zSpt+K94I5QlSJXCBp0G2uQtXM/WkaBcb
         scwd4DPoL0YUmMs/LG8VlIswLZGvH1zFQA8RwzXb9RJXB6x/t6zZRRHnmw8jiVs8C0tQ
         DGhkEsyR5hHjeStI9/sulgWD4ECOXZNN6u/bXGWUuGt88YpP6Xd9OZc9Jdan9C2xXSyI
         QwUA==
X-Gm-Message-State: APuU4Z/pHoyBTqE90K491euFZGWTM8grH4yH6qMbjKLnDzoGZzbsVmRs
	EdgtgIe50kUnhb6Ux/wPSdUFo8IVNvCDD6nTRy/l0o/1XtdT4jX515CSpfGT7kwlmww2yQMsfIq
	3IqPnXby5JYV8HJJFhDY17W00cLeFmUc=
X-Gm-Gg: AZFdTZekVHX3MBgO8fOi1Cc9Z3RTwbc6wGx2722COrx7xD0YtMm2UzJRNJPdi0cDI9r
	TduqI61jlnxRlfFjpDE4fRTqPz1u+7fsqLF+CUJddTY1Xx/PeBatQ8gSW62xOlgSoW9L/wi1Zmq
	fX6eR3+147vCu8Xi6U9breEurLqRS98SU4q0H2I2/9auNJFYm8nd417/sOGUeYemxJuk//neanj
	+bCFPptyCmVos8UyYPO3Dxam5+LbIn12egZP8KsADooILu0JKffM3BVatjRhgQXRWhDJ6RJngg+
	xOsPUBFHGXwDUT/RPFPqdKEBsati068039n876D6NrVM30h+Dyd0tYz+QEDRgEfP4hPgODAgkTh
	iz+j2AC1feyp+p8FswhA+yKnCPU7ygLKeShKsIf4Gi1qcdARo5785mnlchqQR1YHFQFmOOkmtNF
	iK/kyFh2jav4BnYl2gRWfoAseTzOiiGac=
X-Received: by 2002:a05:6870:9d9c:b0:4a9:4cd1:416 with SMTP id
 586e51a60fabf-4e3d6612109mr5653110fac.23.1796542007604; Sat, 05 Dec 2026
 23:26:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204143652.386911-1-wafgo01@gmail.com>
In-Reply-To: <20261204143652.386911-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 15:26:11 +0800
X-Gm-Features: Aa3M54oEGw4wH_fksqTkck3ZzfKDzye9qY57xMYIsbL5X3vT6Coq2sU8uvL4jAI
Message-ID: <CABOQOSVfr-ryxK4WW22Dpnj64DsoyxLeB5+=V1QMxsXLakwuZA@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Russell King <linux@armlinux.org.uk>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Sun, 6 Dec 2026 at 15:15, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
> family SoCs (BCM6755 on ASUS RT-AX56U).
Vendor sources note this as systemport v2, but since there is no name
collision with bcmsysport, I guess it can drop the v2 part and just
use bcmbca_sysport.
> UniMAC is the same as in bcmsysport, but the DMA engine is different
> (DDR descriptor rings, 32 byte RX status block, TX completion written to
> memory, other register layout). I made a new driver and share only
> unimac.h, like genet and bcm4908_enet do.
>
> Questions:
> - Is a separate driver ok, or do you want this in bcmsysport?
> - The controller is reset by the PMC in the vendor code. I use the
>   TOPCTRL flush instead. Is that acceptable for now?
It might not be not fine with TX frames still in flight.
> Only one RX queue and one TX ring, no Broadcom tag yet. Tested on the
> WAN port of RT-AX56U.
>
> The board DTS using this is in a separate series:
> "ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U".
>
> Wadim Mueller (2):
>   dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
>   net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver
>
>  .../net/brcm,bcm47622-systemport.yaml         |  57 ++
>  MAINTAINERS                                   |   7 +
>  drivers/net/ethernet/broadcom/Kconfig         |  13 +
>  drivers/net/ethernet/broadcom/Makefile        |   1 +
>  .../net/ethernet/broadcom/bcmbca_sysport.c    | 891 ++++++++++++++++++
>  5 files changed, 969 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
>  create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.56.1
>
>
