Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340802;
	b=e5zCoEsraFY7fyzrFhnOOL2C7UCKhOAqnwscnBPiqvxTHI8MKqGOyyCGTqTN1f3t92CB
	 LjX8h1Hl5luGxuux53NmotIiuOrRIuvbJbf8kVQUEvUb+jyfUmkqimy9X2ILeRmujWSaR
	 dOwmvxiC3sY/GDqdV8ApvMSw7Bl8wP/CyT+ZZICRr63oFoQXK1KShK4Kd7hMaxK3EMnS2
	 qCXjsCGWOkRRYvI64pWN1xlZOoeDVMLKdmE4vUPXPPxVyAiBosLD79IgOYoW2gzxwgk8N
	 phxZo+iqwD6I4saQA8OwJl+iNFiknrS5QRmy09fNP3JWVMrAdFlSiIc1H3DA6XExjnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=hlQuabSytUHTcT9DZEyRnw+QUda+y6ku6S2Ydn3Nd90=;
	b=bv+GeMnwWiqbwKG7hT/OdyV+x8SXAJv5Bdgg5C2+EoFFju/4MQ6aNGtoxtXp+Gnb2wl2
	 ePYntYT/PkMV5d2PO554L1RdgIuwDEua4tgvgYs3DVgkK53YkExVXySIOmShYQ+ij9KSH
	 iSK/VcHagWsB15T3SdIgpTo6xLT8cQpF1dN6xpFBK9EnawbUUDwRCFgVPFAlth0+0S/6P
	 yNCrKsCU1hwyqlQLw/0OhHX9nnXFytSN5wYTSr2Rs53iKJwTy72MqtBcH260VGvXa5lSg
	 WEwJLnOBACllmvasWYzhx1f68A7petKSzGwJOyyu4XUTDBSV3G3f5TlOLmbMG08NH8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=SvoHdYzb;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9314C606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9314C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=SvoHdYzb
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c521de65d01so133414266b.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797340800; x=1797945600; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hlQuabSytUHTcT9DZEyRnw+QUda+y6ku6S2Ydn3Nd90=;
        b=SvoHdYzbRjMS+1lWk7uTwMd2jxN/MJB5DesXtUdofcxv6g2G3WPBWeop7njr/4C7cI
         426/BGtIzFNqmh2/bPaQ99RhYDpQVmQn2yFjCuDHN6p44mvHijpw/y+q+PGGTE60RiT3
         d3y2N8ocMM8zCnmCsvi9eZTfnGGyTfadhHzvEZByarZHM+0J2Vm0NXOChAI48V+e8/gQ
         O/+GB8dOHrXQgWgv6jJkYjY9Me/8EzJTXLJmpZpHv3J+EuXLj7fQ5NEjlt+PuaNmsmwg
         sfyHP06+CWXu5T6pMdx9qedQ4kzMUDFXRp+LbBMh9bf/Xux2efwZ/J77kW9vFY97aLbM
         DgXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340800; x=1797945600;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hlQuabSytUHTcT9DZEyRnw+QUda+y6ku6S2Ydn3Nd90=;
        b=jAUxW1q0KlQDHcJQbkrx5Obwx088srlOEDs2bAU9N62KK5uXbbzwUmR8ZaIeMj5arG
         SDUyc2B+QXm9XU40+kKigevVqOD48LPSQbXOGAZVzLxEjRl1TXVLttZpjTL5HvD1wRMe
         3c9+dIWWrHx7/cIYC0Q1HVRFXRtAWRYutrgbkvADGMlCs93VDwrX2M2Jp4eKiuiOb3+K
         dXxCbX0H/zn99ucQxUy5jIr1L8+RdY1acQA8FOvs3bEmnEW81uMDq0ShcBEn7MX7+zXr
         omnDg0N1rS+gZwy16DorwYaDEW6eMS0gLIsTg9qZHrFtlvbdz3dW/o2LoIc2k/f+X0rQ
         4GlA==
X-Forwarded-Encrypted: i=1; AL+hErGMN1pWfQO0VElB3p2q2Pmw/sqbNIMbxlVvpRyRYzDzreOsCLG3fvBp43mG7e3Vy42RsAQVt1k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BTTlHbLXV8zoZCiitagLa96YK84PZJudnjKysor+IM3D8+Opk
	lPjjN0H0RswYjrONuwI5tyYMUUelNzI3CfeETI1Yep9ho1n97scRzw1ZRlEZbpz7ZQ==
X-Gm-Gg: AZFdTZf2GmUkAPkUdcwuKAYx3jFeAcBQBdWE/rnvttKXjFTUZVmqH37ENApHoqFgLCu
	r4XgzRHRiEKnVV/RxQO91R9rBW4wqmHJb+krVwha6FEanYUmaN6Pyp/Ky51oWOj8XIOuDfD+wI8
	4mrgfyAMARukvg7xxklEKKrMTk3yTJ9Fmx/KIqGglw0Dqw3/305jpVp4PO1DPqlcZjmz/8mfYYK
	v4aCw0lQamKsPQTTY1UBZLsAD92903hD6on57okLOtbkNPA3JjE4vUQjqRpBsOJ02HXKIHb6Ysi
	ptT60NFBrp2LNyFoQfNYW7i5KWNcx/MtCBHTNHugauDWP6XBukvgg06f5P/A/SiZPlXFLKIWWJl
	RhKV4V5mnbTRVB5ZgKsC14+gR1kj3qUMIcMXicYXBFxr7f5QURZjqjk+K1uGXhRks0395jvxdtZ
	cNB9Zy3lKyOhxkkwaFQB0Skz9Tg85TEixNorFTKe+03qamyTsfawDrRmLMWBh4msZSNYNVJUZcs
	e7peyg33piiFUS/IK0LhxavhsEtSof7wWHwIQcQ+PY1owhFaGWoDZtShjTY8Wc4emWREfV6KkSD
	b1CMiBsBZ8Ghgx+EiLpmZ2IE7Lnasr9goA==
X-Received: by 2002:a17:906:a48f:b0:c55:fa75:3cc with SMTP id a640c23a62f3a-c564b28f773mr174477266b.22.1797340799841;
        Tue, 15 Dec 2026 05:19:59 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59aasm3724349f8f.30.2026.12.15.05.19.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:19:59 -0800 (PST)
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
Date: Tue, 15 Dec 2026 14:19:57 +0100
Message-Id: <DNLC4ZQU18D4.BIHUSHY0TIZM@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v2 1/5] dt-bindings: reset: add HPE GXP reset
 controller
X-Mailer: aerc 0.22.0
References: <20261210-umac-v2-1-a046cb62323c@9elements.com>
 <179729471678.3136.14065000410743646590@kernel.org>
In-Reply-To: <179729471678.3136.14065000410743646590@kernel.org>

On Tue Dec 15, 2026 at 1:31 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The binding in Documentation/devicetree/bindings/reset/hpe,gxp-
>   reset.yaml describes one 32-bit register as a standalone device.
> - [Low] Claim: the binding file
>   Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml is never=E2=
=80=A6
> - [Low] Claim: no driver or DT consumer uses 'hpe,gxp-reset', and the
>   `#reset-cells` specifier is an undocumented raw bit number with no=E2=
=80=A6
>
> --
>
> dt-bindings: reset: add HPE GXP reset controller
>
> This adds a devicetree binding for the HPE GXP SoC reset controller. The
> controller is a single register with one reset line per bit. A line is
> asserted while its bit is set.
>
>> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml =
b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> new file mode 100644
>> index 0000000000000..715e26f8fe41a
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> @@ -0,0 +1,40 @@
>
> [ ... ]
>
>> +maintainers:
>> +  - Michal Gorlas <michal.gorlas@9elements.com>
>
> [Severity: Low]
> This patch doesn't add the new file to MAINTAINERS. On its own,
> get_maintainer.pl would send changes to this binding only to the generic
> reset framework entry.
>
> A later patch in the series fixes this. "MAINTAINERS: Add HPE GXP UMAC
> entry" adds the file to a new HPE GXP UMAC DRIVER section, with Michal
> Gorlas as M:.
>
> Is it intended to list the file under the UMAC driver entry instead of th=
e
> existing ARM/HPE GXP ARCHITECTURE entry?

Yes.

>
>> +
>> +description: |
>> +  Reset controller of the HPE GXP SoC. The register holds one reset
>> +  line per bit. A line is asserted while the bit is set.
>> +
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
> [Severity: Low]
> This might not be a real problem, but the specifier is only documented as=
 a
> raw bit number with no range. Could the description list the valid bits,
> or the ones that are actually wired to reset lines?
>
> Out-of-range values are already rejected at runtime. reset_simple_probe()
> in drivers/reset/reset-simple.c sets:
>
>     data->rcdev.nr_resets =3D resource_size(res) * BITS_PER_BYTE;
>
> That gives 32 for a 4 byte reg. fwnode_reset_simple_xlate() in
> drivers/reset/core.c then checks:
>
>     if (reset_spec->args[0] >=3D rcdev->nr_resets)
>         return -EINVAL;
>
> The compatible also gets a consumer later in the series:
>
> - "reset: simple: add HPE GXP support" adds it to reset_simple_dt_ids.
> - The UMAC driver gets the reset through
>   devm_reset_control_get_exclusive_deasserted().
> - The UMAC binding example uses resets =3D <&gxp_rst 2>.
>
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - '#reset-cells'
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    reset-controller@c00000c0 {
>> +        compatible =3D "hpe,gxp-reset";
>> +        reg =3D <0xc00000c0 0x4>;
>
> [Severity: Low]
> Which hardware block does this register belong to? The binding describes
> one 32-bit word as a standalone device (reg: maxItems: 1). Neither the
> description nor the commit message names the block it sits in.
>
> In arch/arm/boot/dts/hpe/hpe-gxp.dtsi, offset 0xc0 of the AHB window sits
> between small, tightly packed blocks:
>
>     st: timer@80 { compatible =3D "hpe,gxp-timer"; reg =3D <0x80 0x16>; .=
.. }
>     uarta: serial@e0 { ... reg =3D <0xe0 0x8>; ... }
>
> There is already an hpe,gxp-sysreg syscon in
> Documentation/devicetree/bindings/mfd/syscon.yaml.
> dwcmshc_hpe_gsc_init() in drivers/mmc/host/sdhci-of-dwcmshc.c reaches a
> control register inside it by phandle plus offset.
>
> No in-tree DTS instantiates hpe,gxp-sysreg, so its address range couldn't
> be checked. If this word falls inside that area, two bindings would
> describe the same register with different owners. A one-register node
> also can't be extended later to cover neighbouring registers without a
> new compatible or a change that breaks existing DTBs.
>
> Should this be a child of the hpe,gxp-sysreg syscon, or take a syscon
> phandle, rather than being its own node? If it really is a separate
> block, could the description say so?

I have answered that in v1 sashiko run. The commit message also already
describes the register.

>
>> +        #reset-cells =3D <1>;
>> +    };
