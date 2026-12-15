Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368427;
	b=TFCMYxREdaCa9ixOY/YYXwm+6M7oQIsG9H0/eUgIwSPXIE+4E8HO9+v1WzRCL6Y8zJqq
	 bE8zTzBRWKkxmERGf6VtKQI5cYf/1XdqhT2lo3Fl3PGJB2L5+0izJizjkmY5kQGFAuh2b
	 q9dUcQSY0ZOwD2XnyNCXD6RoaSUoDlet5Y1U1OpbKiC8QDURysxprW4rt3nAgA8LrqFUP
	 ZcfxWC6NJRQQdz2mwfd/hdoRmdq8viILbJX1DQBHBpv4sghqliYnAGcRJkTvCDFhjRJJb
	 BFf1A5uxb0Fg3RN7e4hPtS0KBEC/xS4a8z0j7iZ2y0HLKvz1SFRxc1/9uGMPP5i4/8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=kvjBOnauAeSfp5WZjupik8G69MPXuusNOnDp197b6MA=;
	b=ZgwFKniNwH6efgjUShN5Mc8IvNLAH89zAVerFnLR++QR1ZcZuzYMlzYiUZoJ4OFZ13Ls
	 hmiFg3cH3rtJhR0K2Ly7WdyHTafxx/HICAMrz2t7iV0DHGgxrwv51NofdOf4HjOAWJUx3
	 o7RM1TjdqfUQ+SbwGXvEcEegGtic6YuP0yTIFTcZxJwQV0AGBbcHf7gqiQxhLJn/ip4DJ
	 MKNjmAPsCDDZroK85XU5JbpfMLRQstbUSD/SszYbfoGoOfWW7pxzRiTgUhHxKsw/ARa2V
	 zCEAht0H2/gEBuQSS0B+6LEZE3YEAPq1ZSsBmeMA5I9Zmxg0RxuhALGN9hqNi++9uoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Bhgk0HJy;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBF5606A337
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 21:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBF5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Bhgk0HJy
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492690dd5daso994375f8f.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797368425; x=1797973225; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kvjBOnauAeSfp5WZjupik8G69MPXuusNOnDp197b6MA=;
        b=Bhgk0HJyG2i0amyYpnsyJ2ZYHRjxZH5h5VI0zb/RynIJLU1mqdQJUZQbu+2YrCKVlJ
         j09winCQKoC9plw5hLhB7Ww0pTyYvwL8maXywXZqLCeKaqF2ANOqAYlQU5c46vj9BIgY
         AWrAFid/EUcwgJhIHGeUB42Zdkr2bIVuqgJc/4zmG04g6FDblliXXxAO2jFYBmEGmVdK
         TmRTpHcWNAV7ynarJZHWWFsP7lLG4GX4mgObbXdx4kaXDmzl7vGtlWq8hBPGuMg2hHz2
         FUUMrE1LD3We3FMf6bNsxPxGAzLbgb4dAPt5ZUKDW9/1ZDsCWL2foOs4AVbM+InhF+3m
         32Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368425; x=1797973225;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvjBOnauAeSfp5WZjupik8G69MPXuusNOnDp197b6MA=;
        b=TCyw6rOa46pCHHvWpK+KvYpxPwNSE3/AhwkXdkxmSRyhXwScdre7lrDeKHbr1Q9/tw
         0k3UXIVuOlAk3I5D2KwcTG/1l56Hvtdfa9DbuU8PuJnwAmLU219py43v1b6BECPhJERE
         sJ6I6jD6RTlR8mrTNf9XnkO6OGC/0DulqYAzBu3ImoAvtNrb4LbSsYukER30bp1RMYtk
         ddG1PrknWVcQ8dDeRFPbx/Lm/di/oOLhfV2rLOl6uO/nwetpONwReOSKeb3QgmvhmCYS
         DY4j7L1+arfa1a7/OMxKjCHKSXNJDiW3PIrN2dtLwb/mPHkp1FzQ9kwOI/wWNeMK2NeT
         lbxQ==
X-Forwarded-Encrypted: i=1; AL+hErE/MGgCg3UTR12FPxahq1wjo2MtJfv0MoV8GWX4q3a93EqYOfAY64Ih6LCU+n3AUWLxou5JtSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkjXbbuL++RjWaormYihOOxIB7+fI3Xglv3q5OofwQ8PGIMSlx
	n7zOvCsTRjjiXaF4KDd3JxOMo7ipO4j27c10CKs4AKEzi7fzgWi4AMskCmw9PGKHGg==
X-Gm-Gg: AZFdTZdEdRfKCee5GtQILHeE9+/qVxLCLIH1rFD6AIyFQWV+TOn0aEgmB/LFgcDmLzs
	ZCf3KXssjeptIEi3xph3oAuB3T/seYK8BohjnXVmiEIT+2aXFwuSlZ4vDZL84ZfnXcoYQZOPizv
	KyuWYJhv3rAqwe+W3V/cQShaqAMGBudQHwZGr1R0Jn+2Mk3c5OYBLs89qBAwutC68Cz9vXocB5J
	xfleZjglu1KC5LrHe25Mam/+gBCPJjpzXUFKREZMA6anW772zRaNx3WHequIl4oHF1NMNsfvG6W
	nsdFxLJUK1Uq2IMuAa/cnK9vY1pYn2NjFqFFG+i1rKrk2HrLqE4jF9tIaMXNj7y+RhibU6k3p1l
	EhzGnITKHmeSMUOJBeFV4CEWrrU7E8D89gvpNdE247lN+I5gGTbEuVMEncIDFRvbXDCFC9bCMot
	2V2DS3jzV+cjIUBYYM6KgGiZuHx5xJQOqry6Vl9xPLibQGmwcROLdhihUrGXIR02SaoSmE+eoAn
	g5iYSDakO5lkq18ZXrr7zNGlMf/1Pp5weKaADrCDoiZgasmNQw8UN0ELH+ZevSLJJ+oQEHgiro3
	KhZr5mnVcnNIPPs9McQwpB8KAyGJZcbOvWJGXaZQT5jncC2MNFysCduApks=
X-Received: by 2002:a05:6000:250e:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4ea7eebc515mr116969f8f.38.1797368425218;
        Tue, 15 Dec 2026 13:00:25 -0800 (PST)
Received: from localhost ([2a02:908:1578:7a40:3fc3:ae4:1500:f645])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm816398f8f.20.2026.12.15.13.00.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:00:24 -0800 (PST)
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
Date: Tue, 15 Dec 2026 22:00:23 +0100
Message-Id: <DNLLXIO2T1YG.3EABOPVNM1PWZ@9elements.com>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Marcello Sylvester Bauer" <marcello.bauer@9elements.com>, "Russell King"
 <linux@armlinux.org.uk>, "Tan Siewert" <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Conor Dooley" <conor@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
In-Reply-To: <20261215-hardened-wilt-936ef44e4a49@spud>

On Tue Dec 15, 2026 at 8:20 PM CET, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 02:56:06PM +0100, Michal Gorlas wrote:
>> From: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>>=20
>> Add device tree bindings for the HPE GXP UMAC Ethernet controller and
>> its associated MDIO bus. The GXP SoC is used as the BMC in HPE ProLiant
>> Gen10 and Gen11 servers.
>>=20
>> The GXP includes two UMAC Ethernet controllers:
>> - One connected to an external PHY for dedicated BMC management
>> - One using NC-SI for sideband communication with the host NIC
>>=20
>> The UMAC reaches an external SGMII PHY through an internal SGMII PCS,
>> accessed through a Clause 22 register on a UMAC MDIO bus.
>>=20
>> The PCS sits on the NC-SI UMAC's MDIO bus, which shares that UMAC's rese=
t.
>>=20
>> Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>> Co-developed-by: Michal Gorlas <michal.gorlas@9elements.com>
>> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
>> ---
>>  .../devicetree/bindings/net/hpe,gxp-umac.yaml      | 156 ++++++++++++++=
+++++++
>>  1 file changed, 156 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/D=
ocumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> new file mode 100644
>> index 000000000000..9cde099faaea
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> @@ -0,0 +1,156 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/net/hpe,gxp-umac.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: HPE GXP UMAC Ethernet Controller
>> +
>> +maintainers:
>> +  - Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>> +
>> +description:
>> +  The HPE GXP SoC includes two UMAC ethernet controllers for BMC
>> +  network connectivity. One is typically connected to an external
>> +  Marvell PHY for dedicated management and the other uses NCSI
>> +  for sideband communication with the host NIC.
>> +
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
> Please move this allOf down the bottom, before the example. Only when
> something is just doing an include does the allOf appear at the top of
> the file.
>

Will do.

>> +
>> +properties:
>> +  compatible:
>> +    const: hpe,gxp-umac
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  interrupts:
>> +    maxItems: 1
>> +
>> +  resets:
>
> No clocks?
>

No. The only clock (TX clock selection) is handled through UMAC's
config register (UMAC_CFG_GTX_CLK_EN/UMAC_CFG_TX_CLK_EN).

>> +    maxItems: 1
>> +    description:
>> +      Reset line of the UMAC block. The line also includes UMAC's MDIO =
controller.
>> +
>> +  phy-handle:
>> +    description: Reference to the external PHY
>> +
>> +  phy-mode:
>> +    const: sgmii
>> +
>> +  phy-connection-type: false
>> +
>> +  fixed-link: false
>> +
>> +  managed: false
>> +
>> +  pcs-handle:
>> +    maxItems: 1
>> +    description: Phandle to the internal SGMII PCS
>> +
>> +  use-ncsi:
>
> Missing a vendor prefix.

Will move it up to the ethernet-controller.yaml as a separate
patch.

>
> pw-bot: changes-requested
>
> Cheers,
> Conor.
>

Best,
Michal
