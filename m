Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852152;
	b=yRhG1R3kkGBcUqmzIAUBrKu8gN0ENHPrv2yhwuKyJMLmVxbOF6eYIiunXTeoecb8/97H
	 74EYYRI7CO4r3C1s4ph5xOaA8ORw5kux2IUNd5Nw4OCCyJThve9knlFipWy2eWGd4sTx4
	 YeCpNkZTaaTq+kxKGqaED+jp5ft/txphiK+3z3W6mhcgxROKGeNG9nBU3opr6uG5pZHak
	 IeCj2xZjuLnbkNYZ5sUO1HHC3yoVKjs7xddVKJZtHCycQI26/XwmLeYUAOCgcARVxBDsU
	 JeJBDA1Jo3cvsAcIjUfah4yi3+u2PytMxekYlcw5Or7Lm4KQhxV7POlt6x+usSg7R5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=D2xyFu9W/Kni2S3L/VIHdRrgx875njRl8s2xXrzPn+Q=;
	b=L0cBrh5IKOqDneVigzm8AkSdHTGeefCvbFuhpXHXKbZhyKClBbKiNerGBJSL10sJQ/2L
	 QvtxCEQXbdG+byAdPXUemRc7V11kaI2Iv8TeLzJUL/mAEVdrUQ/IpHmuzJQQeua3UBtZ7
	 aEMA7nfjE4lUAYvc0ghDccjhByB27GemS3YXPTC7CoAun1tRHWOdUqGeeDrfFR65RdIur
	 t07XEuwoA2okbohdy9nvorTlbCsKxOdf8nqHXQne47AcPWR3AAXOCBEGjpgcWUlQ5khyk
	 +gNOsXFxV9X0dbG/fxvTlyYtRDtG/yzBn2DWFT+a7RTIDSmKzx3PtdBcVjx50Z1E33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=cmxyOKLu;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBF3606A329
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 21:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEBF3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=cmxyOKLu
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so993158f8f.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 13:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796852150; x=1797456950; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D2xyFu9W/Kni2S3L/VIHdRrgx875njRl8s2xXrzPn+Q=;
        b=cmxyOKLuHqx9UqDpS7F2Y/x/WOk7EGSO+NGXdLjj/F1/uVITW00utZdBfeIOcBW+xM
         Qcbzqurf1gtCAG8Fd7TiuIPHLlQqUohMf7FVoOITdV5TCrgDdzhlpXqJB/3hDc02cPM1
         oH3ntT+Vsx7hIz0jn/KY6MxnDNBXM6dTBGAU+jCSbA5CWFI3s9h75MpdhCehTKCVuf/G
         7jw/Ku2M1f0lFOhbT5NWv/eXmI/9uNCBaPyg63GX1ys2fG65nviJMxFA07VIIYQvAZY0
         7f6BUZK1Bjw/mdL6OWZgapXa9+VYLFxxDFNZ0M32QaCRDRRUoGWHGn12gbnfOwNvuxDR
         QLTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852150; x=1797456950;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2xyFu9W/Kni2S3L/VIHdRrgx875njRl8s2xXrzPn+Q=;
        b=L71fqQ3T8Dqof+lWNiUUPBKy9Hmj6Yk42HVVG+3mZ5xbkM+NYjWBzV1QXY3th5+1SZ
         aPfx2W8rtjNZCNRXBrSbJ9W1arw9L7GT1HeOF8xgd5gVBAjL2KTdxbLki26QpnZI4U2O
         kr7Mh8a5TMtQFEKfdIlMk0oodkXmB/KdtP9wf7mGDc82wh8Pk0SVQwPcMHshWsXvl0Yz
         /JGWSFnFqM8kANsgA/KqQaZgpMbN0y55X1xrxvYjRoI2C6x0or7aRvpM10URLdnFZeKO
         vNDkV+PiVJJ2rICejYUv50kXfXffPozd/tN2EZ+Gp1TZPy5bWJgy2qCV3OaopGItIEGg
         2aaw==
X-Forwarded-Encrypted: i=1; AL+hErEMAuJEIzrLJDIWqBOt0CXhZ+/9XAD0m0dzjd6jVYIOv7YUvdkh+RApSjkXy2u2mMPdB8ryk80=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MSUYgYH+swn2mY889wivDSTfK8zi12ehG5RD9sf8Nri5h9yvU
	AxIrviIvX+fSrPhgHtn4KjxXEPFS3npqDuqDB7NKKNvBIj4VKM8EQcv9Doz05dUDcJlOVFP6zjs
	cPkhfQw==
X-Gm-Gg: AZFdTZce3nRH/+vRkQf/0lJe/6turikBFcSSfcFbaRb6vho5NBd2S3dm3EuSL1IsIMm
	eyamBbCD5nLiXP072HFWlLM7/EmROrnPLnMCCnaXDTit8UZaU9u/nT9JtqoHXR77GmI9Suhs0fH
	Afrg3AfvPLr4QqvsEBo48sNRAAqQXJhjNkafEWe/xLraDWdbuPxX6Yc9OLcLrtF6XpISDBtKlRG
	Z5ySvGyqMn/XmBc62KgKufQcWUwb8gUl2zu5TUCQt6WYA/pIArOhmEJuY4MhJfINDe63Gwo7ZLH
	cWMouQ40A8a+NE2/w23xBlEyBGsAC9kgMGeJsf8bsdayklRDKBZ2xRlblEstQ2IPpFFZCvmGSaF
	CJ/QY5bug8R3yhSqD2yG/6ZCY+KvR8uO6gOLdIKMZGiUcmr6APQA+fcrl6xcdR9hFR/p4qQtiQm
	QuHJRIL83LqGSQsm/8E86v1qNz3cBtBybZR9fKng//A/eLAFxLbPoDyLLMsYvotUh8WevxK5x62
	RMuBjkVFiSVD/R3a9etXqBgdXbTifrGesQUuzAblGFSfurzvth04DQoHv1tjE6XDJlH2Mg8txry
	SFcBhiOmVBc9WfygEdWxGQ61PFN7DMrRbvNYe8GwMsGdzsnjphCnH5Rt
X-Received: by 2002:a05:600c:3acf:b0:4bc:78e:3a70 with SMTP id 5b1f17b1804b1-4bc0ed40540mr72674805e9.34.1796852150075;
        Wed, 09 Dec 2026 13:35:50 -0800 (PST)
Received: from localhost ([151.241.171.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0a96bsm6622435e9.5.2026.12.09.13.35.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 13:35:49 -0800 (PST)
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
Date: Wed, 09 Dec 2026 22:35:43 +0100
Message-Id: <DNGIXB9MB6OD.9Y6O4DM50QYQ@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <marcello.bauer@9elements.com>,
 <linux@armlinux.org.uk>, <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next 1/5] dt-bindings: reset: add HPE GXP reset
 controller
X-Mailer: aerc 0.22.0
References: <20261205-umac-v1-1-0796aa6e51c7@9elements.com>
 <179684248206.3148.17154029595477835803@kernel.org>
In-Reply-To: <179684248206.3148.17154029595477835803@kernel.org>

On Wed Dec 9, 2026 at 7:54 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] Possible wrong hardware description:
>   Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml describes=E2=
=80=A6
>
> --
>
> dt-bindings: reset: add HPE GXP reset controller
>
> This adds a binding for the HPE GXP SoC reset controller. The controller
> is a single register with one reset line per bit, and a line stays
> asserted while its bit is set.
>
>> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml =
b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> new file mode 100644
>> index 0000000000000..715e26f8fe41a
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>
> [ ... ]
>
>> +properties:
>> +  compatible:
>> +    const: hpe,gxp-reset
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  '#reset-cells':
>> +    const: 1
>> +    description: Bit number of the reset line.
>
> [ ... ]
>
>> +examples:
>> +  - |
>> +    reset-controller@c00000c0 {
>> +        compatible =3D "hpe,gxp-reset";
>> +        reg =3D <0xc00000c0 0x4>;
>> +        #reset-cells =3D <1>;
>> +    };
>
> [Severity: Low]
> Is this register really a standalone MMIO block, or is it part of the GXP
> system register bank?
>
> GXP already describes its shared SoC control registers as a syscon.
> hpe,gxp-sysreg is listed in mfd/syscon.yaml. snps,dwcmshc-sdhci.yaml uses
> a hpe,gxp-sysreg =3D <&syscon offset> phandle to reach the MSHCCS registe=
r
> inside that block. hpe,gxp-i2c.yaml also points at a shared system
> controller syscon.
>
> The example address 0xc00000c0 is in the low AHB control area of
> hpe-gxp.dtsi, between timer@80 and the UARTs at 0xe0/0xe8/0xf0. System
> registers would be expected in that area.
>
> If 0xc00000c0 is inside the sysreg window, this binding would put a
> single-register node layout into DT ABI that doesn't match the hardware.
> Two nodes would then describe the same physical register.
>
> The later patch "reset: simple: add HPE GXP support" in this series binds
> reset-simple to this compatible. reset_simple_probe() claims the region
> with devm_platform_get_and_ioremap_resource() and does read-modify-write
> under its own spinlock in reset_simple_update(). Any syscon regmap users
> of the same register would use a separate mapping with separate locking.
>
> When a single reset register sits inside a system controller, the usual
> approach is to make the syscon, or a child node without its own MMIO
> claim, the #reset-cells provider.
>
> The tree doesn't show where the sysreg block starts or how large it is,
> so this overlap can't be confirmed or ruled out from here. Can you check
> the GXP register map and confirm that 0xc00000c0 is not part of the
> system register block?

It is a standalone register (as far as I am aware). The HPEs downstream
tree that I mention in cover, have sibling addresses as separate nodes
as well.
