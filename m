Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894070;
	b=aI0g5ntDyyYSog7HCP9Z6ia3ugGxX6rIPwHwjJQkhrF6QPu7vWlQ+bdb1yRBAcVylJSC
	 1l54loeLTBGMfXqtso98O/l12XbnsNPfrxRcjAsVfprBKD3ny+chbNefr+D4VQFNPMNe5
	 8K5b8OsAf0eRD+1kUUmA2hwvuIOTN4xZiTBfrqjzCfpX1apCh0C3tJax7zksqtO7Xg2DR
	 cI3dFGHuKGPM8KVTN7pc67liTnDi1aVUaw+4rpa0WOWBuzNK4rri/w4y0ECuUqHAJfBSi
	 zNgqA8qYtUjBk0G/OE+FNkpe6r4FXyA7fNbBxWbCBz0vB89F7dIVfLwhfULeM8mb7Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=1doxnwOHE6dsoQ8DK4DeZfZ/sLO1KmB9vz3cJlWNEgg=;
	b=1Z/QXby5dYifswPO+jj3VZC/bm1bJMJsXJS/h7jaB9jn2HKCsfognbIVkhYP75PdWBnR
	 5M6//EmBEVDkReXyPL7tm+AecEzbP9ePouVWAIZzcFhgTOa+2rYUKYRiXuR0a1J+mcr25
	 cRRnZ8SCAsFUnEsZkY7JWubpCgBm9NedT+o7ENei7954yxmw0oev0ijOYIq8wCcGPKmlk
	 yqqesoKqsX4rofKb5GFfHBr/2AN50mFQfWtEukDB7diMPc3teBTaCQ4Yzyjc3RmlSw5wY
	 skPno8KmW1fzMzK/PQ4XH/APGAQYVK0QffsihV0jB1uZhcoPJObhfuYOdZpeHvfsNtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=IUBxBgSB;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226E9606A337
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226E9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=IUBxBgSB
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c567aacc198so45999566b.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797894068; x=1798498868; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1doxnwOHE6dsoQ8DK4DeZfZ/sLO1KmB9vz3cJlWNEgg=;
        b=IUBxBgSBD6gF4agg1aqYLsk/96lzz5syqaLgz/Rt6Z7TuK3QFHkEludVhA5nML65ve
         2mO7p1BUEJkZIm+25Rq2+l8whwdzsczjXK67MA3IouQW0RI55SwdVPrgdopb9KBc/Igp
         BU2MB0fvVlDJJdv2+QfoTbAUHv66xm6IuEu+8dpJX5GB8x6/j4g4qPaTZDjlggD+LArb
         j489D13+zdCgVaUwKtW5fs4153DNMRvSCsMwApYJMrgpUMdvjP1KMv1lEy0/aihCQYpA
         DpD/hdRmx/r6OWa+lnIeKVTg7J4sS44ByB+puJOnglOuZrx1rCTCKlJJGiJVqlfHY2xT
         Dqjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894068; x=1798498868;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1doxnwOHE6dsoQ8DK4DeZfZ/sLO1KmB9vz3cJlWNEgg=;
        b=xkydG2Qx9iqGQkjeFoxhKYlVaa1p/5MYqubLtgAXwqOop+xzH7gjeaD5KR1HWJ4Fjw
         oV4ORBCqNTWhTNh/TG2TjFibqTuGXPQAxs7l0sze7ayU2Z4cUVzx4J7c8qs/BZVNgMnr
         ogEmKo4MOi8GpPIBw8gWHL57G/+k/5wHs8Y3u1hMXjjGR2/OKsG7/iL5EFty/2OqFHXX
         WI1zzogtaldK2KG6693A9mLo4mDZEI2SfMO/9mSCs0+XcBlDV04oBZBnnj/7j/KZExOL
         Wv3gcdrf2/mDc2LuzLZHDIeZIQBMtzPBesbxgIIhMvdVeoQ/T/V4s3sMF7LYcUM/yYGk
         2sAQ==
X-Forwarded-Encrypted: i=1; AL+hErEX9x9vCFB9eAV5dztg2DUXsfmexDVhniieQTr+l3rkr/NODD8vp/d0FY5C9VBnD8ADS5uuT0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0KU9yy5YFE/n3DmBl6K/OqN8pTbbKwyuzCFN6jXEWV500Mmgo
	hT2/7YRMYPoAqZWjli6BvNvc3NHr9iBcDB6HQi6JIbOnsurYGBbxIMQ7zftgyNPQCQ==
X-Gm-Gg: AZFdTZcZN/TE8/RijxZTrjUrkmePiDwakkeGeiTlgaG1uRB03DP1MIEUUUKxc1nS/nI
	iy0BjDtNEIJiHuQUh2r3PeQY5ugYOxfjpVJgU6RH5nXLZVzS7yGLhH3N6gOX9DrKTO83sg7HTGG
	zW2cmgHLn4bOySBh1sdir1bi8ui8OBJRrI/Xq5rb+zTZ88qLVZbOqU1A998vSB+5HBJB+hC7+Q5
	X3g/YkdHLGgOAv6WLeVF22vNHtkHWCdTSKunzqbUCtI2R8DHsMU+UmbzClCymrNJYyEbM+2WQ1o
	WK0q44X1lgoyWgOXoiD+ILDry0yDgO7sh0EsiQ/Ay5cqyL/qv496DeTJGHbkBJ1CbdTMthwdv9N
	2U97wIpT+JfQbJAHC20EqZSSgLSCQ6faIL0PTVCE6sNOJZrsIIUPYGO/7cQ3/50MH31IJiwytyz
	NhfLd16mrGpO/HNXfzeoIeNF7vCSIWrSgI1gYdT1OR2ebNgsyt+Ze2Y4mMDVovt3eYqb42z0nqe
	BqnwQxWi3yU37OX7OzeW2+p+jy5GXwXVfJTtoHUUIC6XOjf30cnWBhrRPNAK4SCO3YyXLjVnG9M
	tecurnM1/tVtrd/2/weHNQVRzQOAOIjn1CQCGXKHhIJeboWmKHvxX2kbG+bEvsWyjY2t/rzMFbe
	fp/ZmPgZuabCiOyM=
X-Received: by 2002:a17:907:9627:b0:c55:4b52:67ac with SMTP id a640c23a62f3a-c599c6e13b4mr598305066b.42.1797894068476;
        Mon, 21 Dec 2026 15:01:08 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376f3sm198031066b.64.2026.12.21.15.01.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 15:01:07 -0800 (PST)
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
Date: Tue, 22 Dec 2026 00:01:06 +0100
Message-Id: <DNQS97RVBW38.2T8Y0GJN7PB7Q@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <ratbert@faraday-tech.com>, <marcello.bauer@9elements.com>,
 <linux@armlinux.org.uk>, <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <179787964602.3147.1865819792049186051@kernel.org>
In-Reply-To: <179787964602.3147.1865819792049186051@kernel.org>

On Mon Dec 21, 2026 at 8:00 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] In Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml,
>   the SGMII PCS used by the PHY-connected UMAC is described only as an=E2=
=80=A6
>
> --
>
> dt-bindings: net: add HPE GXP UMAC Ethernet controller
>
> This adds a YAML binding for the HPE GXP UMAC Ethernet controller and its
> MDIO bus. Each internal SGMII PCS is described as an ethernet-pcs@N child
> of a UMAC's mdio subnode. An if/else on use-ncsi then decides whether
> phy-mode, phy-handle and pcs-handle are forbidden or required.
>
>> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/D=
ocumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> new file mode 100644
>> index 0000000000000..29e0277af8c98
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> @@ -0,0 +1,151 @@
>
> [ ... ]
>
>> +    patternProperties:
>> +      '^ethernet-pcs@[0-9a-f]+$':
>> +        type: object
>> +        description:
>> +          Internal SGMII PCS bridging a GXP UMAC to an external SGMII P=
HY,
>> +          accessed through a Clause 22 register set. The internal SGMII
>> +          PCS used by the PHY-connected UMAC sits on the NC-SI UMAC's M=
DIO
>> +          bus, which shares that UMAC's reset. The NC-SI UMAC's MDIO ho=
lds
>> +          two SGMII PCS.
>
> [ ... ]
>
>> +allOf:
>> +  - $ref: ethernet-controller.yaml#
>> +  - if:
>> +      required:
>> +        - use-ncsi
>> +    then:
>> +      properties:
>> +        phy-mode: false
>> +        phy-handle: false
>> +        pcs-handle: false
>> +    else:
>> +      required:
>> +        - phy-mode
>> +        - phy-handle
>> +        - pcs-handle
>
> [Severity: Medium]
> How would this binding describe a board that uses only the dedicated-PHY
> UMAC and has no NC-SI wiring?

Already answered in the previous revision, there exists no such board.

>
> The PCS for the PHY-connected UMAC can only be described as an
> ethernet-pcs@N child of the other UMAC's mdio subnode. The MDIO bus has n=
o
> node of its own.
>
> The if/else above also requires every enabled UMAC node to either set
> use-ncsi or provide phy-mode, phy-handle and pcs-handle.
>
> Suppose such a board sets status =3D "disabled" on ethernet@c0005000. Its
> mdio child and int_pcs0 are then never populated.

*If* such board would exists then, this assumption makes sense. I believe t=
hat
I have described in cover that this layout is a consequence of the "weirdne=
ss"
of hardware design, i.e. the internal SGMII PCS instances are both reachabl=
e
only through the MDIO controller of the second UMAC block.=20

>
> The driver in this series (drivers/net/ethernet/hpe/gxp_umac.c) looks up
> pcs-handle during phylink setup like this:
>
>     umac->pcs_phy =3D of_mdio_find_device(pcs_np);
>     of_node_put(pcs_np);
>     if (!umac->pcs_phy)
>         return -EPROBE_DEFER;
>
> With the PCS node never populated, ethernet@c0004000 would defer its prob=
e
> forever.
>
> The other option is to keep ethernet@c0005000 enabled and give it a false
> use-ncsi. The driver would then register an NC-SI device and call
> ncsi_start_dev() on an interface with nothing connected.
>
> Without use-ncsi, the node would need a made-up phy-handle and pcs-handle
> to pass the else branch.
>
> The commit message says:
>
>     The PCS sits on the NC-SI UMAC's MDIO bus, which shares that UMAC's
>     reset.
>
> It does not say that every board using the first UMAC then has to enable
> the second UMAC and declare it as NC-SI.
>
> DT bindings are ABI, so this layout would be hard to change after merge.
> Could the MDIO bus and PCS be described on their own? Another option is a

Also in the prev revision I answered why it would be worse to have it model=
led
like that. This whole remark is *not* valid given the actual hardware.

> schema that lets a UMAC node exist only to host its MDIO bus, without a
> netdev role.
>
> Neither of the later patches in the series (the driver patch and
> "MAINTAINERS: Add HPE GXP UMAC entry") changes the binding layout.
