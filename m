Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892799;
	b=EGD72a4UddeKof1kq3tb+m4J8gfRfSKQBXL+Iph4q8Tl/dpg+4ta9biY6xQNJ/oWdKIn
	 DXHNjgjkcd9BXwb4ggre/dApE9JB05wlgGnflZv3/Sdt0zEKwAL4CMou8M33KRkC9k9p+
	 SjWKeskZzgBIfI7jeulDudnAkc2qGDkaR2UIeZKWWCrJN1iUDlFQD7NVXSOf36E9Osy2P
	 kuCwB3J0IUKv8yCrVXdv1tGY4plONWbyH2k0j4/yUOYFu1EphSDWaV/4pw7WnoiibkhVX
	 dqYsD8ON0DtEr/8eDOOQFibYa/s1WiQjvSF0bkepCWeKpDyDV0TtRvU8Gm5eZMDgCKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=G+MELZ5RhcMxdYEkxo+mDAhF7hJxbbySWiRctEXn2i8=;
	b=5l3jHMebB6K/jL08I9eh7pmt7K/YTkvW5U2b7LwdLLSMoL6670I3nfzwdOYmeeDuwTUa
	 wmbPMp6xx9OUZ7NG2kmonUEZZWdqZOQSOQ1EJFO1gBS4TN8QGuUSH2EReq1dJW+zNUDBN
	 /6rW5ntbkgBlY6ZjXshan1SvhyplY+r2wci3Lf3i3haLJn+u1WJORDcq84ERbkPJ6/6eL
	 aHMSfxHnh429+2byW9vms/kYUIyFoIrKi/TCMGZdkh9kJAnKjGbbjyVEdXWO4B7EEinuM
	 3X72SsQUSv7NNX6SE04AD6UG3zE5L8UxCqckAGOOEHD/2uaTTXtltPx22+SxB6SGIUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=T3ABMLoP;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAC2606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=T3ABMLoP
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a192844so44151766b.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797892796; x=1798497596; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G+MELZ5RhcMxdYEkxo+mDAhF7hJxbbySWiRctEXn2i8=;
        b=T3ABMLoPvUoZQswZXVqYPuGgjgMMJsHBUZ6NXkXqVj9OWk6BlNfsOX6+mwlcam8NDk
         2qvudbENDWm/Jgdr6iq3wjrY4ngsa/cNgHoARZkjBEYststt4+o1m0IcHIkCd2icGuEi
         AKYj5T88P12KbyqLpV0b+MH8cZnY8XZUUYDGWMPBjMWwQfTw3matHX6N0Av2B9gEpQM5
         3z27BS5cTC8jw1+qTR/pxF2vhXKaVsIfhlGLX9MDZ+5Ze53KhL93re1hBG5bHaWDoUSU
         Y6m4jomG4Fi3+ofC7rRqf+RJyiDSzUFRi+gwz9MTp2IT0Xzuyr1Z5nbNLjlORnvAUllh
         xfnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892796; x=1798497596;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+MELZ5RhcMxdYEkxo+mDAhF7hJxbbySWiRctEXn2i8=;
        b=rd9Cx+/Z3qBO26OJDHp7IeyvHyUlv2hSgpp/SNfEiWldQyIQGm54f+fsqilFqjBrxm
         ktHNWfs1svxYdk2erjPJp1j7zYFZ5kIP/G9PY1YnfR0mnUc8AbgdMDCDFWOX+DA2DKlk
         jSYrluT1xa/ns3N6NJQAsb/SXbjzcqsybcdAB0DM6VHbUfhdm8w/hbebVRJaUC0modj5
         evMkhf+XXiqkJF7gIRFarbCuRpoqiGOLI5tPXmlEQUx4yhRDPeDiOXao74s8J/af4omE
         5bVTEGDYZiiNRUrcK+C4TZ1r+NhnY+0J4ZA6CV3gt48Wge10uoaClSO8JSKPZejjvvPJ
         CTzw==
X-Forwarded-Encrypted: i=1; AL+hErGONwA1gOWKeaDYlfjf6dVa3ck3rFV99FP3s0sOUR4wlC1QQsAtYMfg6ZHBuTQoudEWM5MgwkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQMPL7aDYMEtztluQbfZchdAVHJU31CNDGcXKVH4YJB1crpSAY
	AlBJsvzLMA+FLpPL/FRKb6Ga+17Z5tSuRxo6B2LsApeCFFZP2DUirubS1yM8R0cJAg==
X-Gm-Gg: AZFdTZfPr+J2l+UZvWQXYly6mt7c5OUM+iGsInNhmNsSW8HADUuTcnoPTTXjOpgSNme
	zdEBSudKoU1leLDZbkeQ1scF/vhepVtp2Z27XC7Ac4pgUqmyRsAFWU9T6eyGiLi9whHr4CjE1m2
	SoxJwE58a7UJ9jU+gR0wQbDMcLlR25pH2Mc9ITR0ySjIjUKTCVTVzacy5uldYZUQ3JtIsmySI9D
	NrPkjcdbnHG9nf9Md7daAZgRxdSHsiQ6IlpcY8y/55UlLyPePWGoMCIVW4pRQw3QI2/0jtl4Zvc
	XNtBX1yn17UmEd6dw1ktYFtzh10mpU/tXsRPMGHAtpCGrsASP2UhAoT/ZqjR1KaUEsehrjzOYCi
	OpfwTdUemliR1H/zNaSx3MYJ8fEa6Go/K3YK2id/wvavPpA+ax8jjLvCTDMtbrSziBYii92KO8I
	y0aj39w2DQlz2jyx8nF3m0jYhu6yQZcMDED0wQoWn1s/sbNEkPPiJep1bh7wzMXxQ60BBK7s6kZ
	Voqr8u+HePCSd3KA0gGMcjTcDF+PQaPLS+EOa83vOAQz44r2AIDkhiSHUJDQTM3Qq6k3FkRjRfL
	/6AAFeli93zdaXWsJH9rGUNesUsuSNS6F6GPDycpq1Q5TnXYExmJjxjw31XGR93IZe5oqLL+BhS
	+ThU2WZcK4XudjMQ=
X-Received: by 2002:a17:907:d046:b0:c51:bcdc:15ba with SMTP id a640c23a62f3a-c599c771571mr490650966b.43.1797892796570;
        Mon, 21 Dec 2026 14:39:56 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f332asm197516566b.40.2026.12.21.14.39.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:39:55 -0800 (PST)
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
Date: Mon, 21 Dec 2026 23:39:54 +0100
Message-Id: <DNQRSZMORJSC.1U2TH4G8996R1@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <ratbert@faraday-tech.com>, <marcello.bauer@9elements.com>,
 <linux@armlinux.org.uk>, <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 1/6] dt-bindings: reset: add HPE GXP reset
 controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-1-5b09ed224277@9elements.com>
 <179787964439.3147.12386142076949050350@kernel.org>
In-Reply-To: <179787964439.3147.12386142076949050350@kernel.org>

On Mon Dec 21, 2026 at 8:00 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The binding in Documentation/devicetree/bindings/reset/hpe,gxp-
>   reset.yaml describes one 32-bit register (reg =3D <0xc00000c0 0x4>, one=
=E2=80=A6
>
> --
>
> dt-bindings: reset: add HPE GXP reset controller
>
> This commit adds a devicetree binding for the HPE GXP SoC reset
> controller. The controller is a single register with one reset line
> per bit, and the binding describes it as a standalone device on the
> GXP AHB bus.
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
> Is this 4-byte register really a separate IP block? It could also be
> one register inside a larger GXP system control region.
>
> The commit message says:
>
>     The reset controller is a standalone device on AHB bus of the GXP SoC=
.
>
> No register map or block boundaries back this up.
>
> The GXP SoC already has a shared system register block.
> Documentation/devicetree/bindings/mfd/syscon.yaml lists
> hpe,gxp-sysreg, and other GXP peripherals reach their control bits
> through it with a phandle plus an offset. For example, in
> drivers/mmc/host/sdhci-of-dwcmshc.c:
>
> dwcmshc_hpe_gsc_init() {
>     ...
>     soc_ctrl =3D syscon_regmap_lookup_by_phandle_args(dev->of_node,
>                     "hpe,gxp-sysreg", 1, &reg_offset);
>     ...
> }
>
> drivers/i2c/busses/i2c-gxp.c uses the same block for the shared I2C
> INTSTAT/INTEN registers.
>
> In arch/arm/boot/dts/hpe/hpe-gxp.dtsi, offset 0xc0 under ahb@c0000000
> sits among small sub-blocks, between timer@80 (reg =3D <0x80 0x16>) and
> serial@e0/e8/f0.
>
> What happens if 0xc00000c0..0xc00000c3 falls inside the hpe,gxp-sysreg
> block or another shared control window? This binding would then add a
> second, overlapping node for the same hardware. The reset driver and
> the syscon users would do uncoordinated read-modify-write on
> neighbouring registers.
>
> Moving the reset function into the sysreg syscon later, as a child
> node or a provider, would change the DT ABI. Could you check the GXP
> register map and confirm this register is not part of hpe,gxp-sysreg?

Already cleared that remark in the previous revisions.
