Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364537;
	b=LmbROIAvmpi6p48txvEZSy0uCwyUgvGDwBQrAiRtvgXeBB5dZjnilONoPvOx/GVlkGiZ
	 S1i8tlXWDnEkqSngOihzkIzbQMwjkzqx7XQ2AucDVuJSybIOeMJPVU0aQqkRH5zUmjeDr
	 eUb8OhAj/aAhD9lxeBVU5DciIAmb7gJWBOv6Bzu2oaM3syXZtdtd0AZ5Q9h6wA7/hR2WS
	 Vk0h8lJLTVgGSJ/f9DsAmZW5iCxKmNBi7mMWaEpUfCRkEQKGN56byx0KpeDXJqo1GZp/t
	 06H0i21UjjUJECgKXJWFPvFY6SDaCKGQYvKVBMj2d5IloW4mmE9IqQJeEllsC2m1fnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=03/ZhTvArIKIQcqFtvABDb4hOZy7YJQGxpmJLD1ow/g=;
	b=evlm7wLJ4TuzyVYy8iqhB/TLgwsmCo9gbEO9yoEiE3nEPSb1P/G3kvDoc3LXSnYtAZ6p
	 GFv73Ar+zOLxiEA2tKEVMlbaC4SmmiALf7fIoB7HjzZxiWaLmwosWBht3NczGy8jR3wEQ
	 oK99CdpuMmNvysBzmjJdzQyeuJtkAsmCvRlJ1Wpz4RZ6Bp9N3yYBzdyoESdmt2LRN/day
	 5MtG0uk017+8YKT4PpmIfqfWprRDg82fLShH7Dict06bfFYTOFQ7LfyG8k4IEzvjEHDBh
	 w/6Yu7YYCo1ybMXLVqWrLdkBsTNhKwa5qy0HjjFuhbNLF28kMQqKa4j8MKsEZggVnyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=RZqr2CDa;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7345D606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7345D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=RZqr2CDa
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e47347279so875273f8f.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797364536; x=1797969336; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=03/ZhTvArIKIQcqFtvABDb4hOZy7YJQGxpmJLD1ow/g=;
        b=RZqr2CDahD8Cpum4qbOn061u+cSXUXi1IXuxSrpG5ECVyLvwGL1Ki/niyEvUR7n80L
         3gl2fWgAmwk5Sc4S4v2NqfQl2uegLz0FqZEcY6MfqDHRj9WuS066tmc9OlBcTLUf7dVu
         DD1xUP86+/B6qJaW6yVBw70z6nsEpa1bA5ONrq6SNKq4DXkUNDhFlC5hIXwottFGNQR/
         cQYnFhMdRHXwRBdrXfKxsbHJBfj9KPQwWfk2JOJ416e/MwpFrSheVlPwkCsY5lt0NFkf
         kL9HowTIjJSJe2gg7QeB8C+3ktOcpblWWmMngBpnoM8OYlpEftEQ72ZPDIq7bKYEe+qj
         kKJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364536; x=1797969336;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03/ZhTvArIKIQcqFtvABDb4hOZy7YJQGxpmJLD1ow/g=;
        b=unWFeg0PKtFxMx87xc/2AgQtiWiS+hlLzJSwAK+KVKDhEyNDVDw+q8M6X8VTGAmeRP
         ew7mi0bviDkZsQRMF6nSlOV9kMbLjDi8IZ4Y4NeohPmC9p5TeM5gNO80d1BUohc94g1Z
         M0TEI5f0GqMUfEMDWV3f0WsYSq+KKnt8SBU8ZnZ9pOnw5bnFVlUsm/yRsLl2M7NXvdOg
         FHGivjqTUs42OuWeIXElMKMpYic5sTLstvbFGctumnZGFwcGIvxDQvW9QLwB8fv2exkx
         96N5n1VAAUIIp+TCFHXSN/ZrWzZ5ahqZrptHEgfykkSxzuhz5rQ83wa3CQRg30xydjVW
         qsDg==
X-Forwarded-Encrypted: i=1; AL+hErGZAXqZd7ZVO5GRp8vS1arxsz2/jD5/0A3iyYSB5J9aYa84gkJGANmY3Hxx0TNd/251h88gybE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkNUNItAvSwu/688zNzs4Jz9VkBCyCxAFBA3rduvig1t8hJ/Ra
	F12sKyXH4Dwq58htpfep+PEGNgOfKUVqZ44L2N94KyTixINyao7Z3pzikHwVQXQl3g==
X-Gm-Gg: AZFdTZf+HQCZ1ARvSbsVj5tde+2pZux424crMBUVeTAAMGspCxNSJ3e/m8X7NGE6guU
	x2tHwJhtNvET0bHIhwIxNOK/6tvVMBs9mO4ohe/VL54QWHDmA1F+OcFTDKcYqvqX96tcJ1NnJFi
	TWMC2c6P912sgHghVU+UMdhmcAU99iE/68GdsYSeh7re5OrcqvQlAWasCL1bzKxlelNwTpe6Y1U
	yebse5Nl3dID1h4vDcPsduHUKSY/Osd640ajhQPQq1oKSgKy0G55GWeI95xc1EqllFp+RWtVVmL
	WamhmCxywi/grE0FAJdao1rQJHrp49ayPqFNyHT6HXoulQvzBpax7HY9Np8CT6DN36IYdk8N8w6
	SL+r/rfvZgejVyeZNAbv1gOW1DX0fUyLj8bmb+/6vRiAqb39EUZElX0GuXexvN/DsWT2SSr1Ib9
	UIxp+atd2mgvHXTFlrUww5AleBfFIi+eGQnYjtwgImlCK0xWg7OPwKTEinb4Tj3TmsmSsVvzBcY
	5iOGCUwBfAtvql+wZC5EyZ/VqvbksuiWegkIFVwBgltRiQHgfy+awa4kfgMtDd4D6cn4ZewuD0Y
	D3JjwQKc0IqUN3Kcwfail/LlDqhP2kvAFhDPMA==
X-Received: by 2002:a05:6000:22c2:b0:4e3:4950:313 with SMTP id ffacd0b85a97d-4ea5ccbf6dbmr492649f8f.31.1797364535801;
        Tue, 15 Dec 2026 11:55:35 -0800 (PST)
Received: from localhost ([2a02:908:1578:7a40:3fc3:ae4:1500:f645])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm615069f8f.44.2026.12.15.11.55.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:55:35 -0800 (PST)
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
Date: Tue, 15 Dec 2026 20:55:34 +0100
Message-Id: <DNLKJW41MC02.3HOBSABL6Z1BI@9elements.com>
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
Subject: Re: [PATCH net-next v3 1/5] dt-bindings: reset: add HPE GXP reset
 controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Conor Dooley" <conor@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-1-8197af91cffb@9elements.com>
 <20261215-modify-reward-0a509c68da6e@spud>
In-Reply-To: <20261215-modify-reward-0a509c68da6e@spud>

On Tue Dec 15, 2026 at 8:21 PM CET, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 02:56:04PM +0100, Michal Gorlas wrote:
>> Add bindings for the HPE GXP SoC reset controller. Consists
>> of a single register which holds one reset line per bit. A
>> line is asserted while its bit is set.
>>=20
>> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
>> ---
>>  .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 +++++++++++++++=
+++++++
>>  1 file changed, 40 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml =
b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> new file mode 100644
>> index 000000000000..715e26f8fe41
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> @@ -0,0 +1,40 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: HPE GXP Reset controller
>> +
>> +maintainers:
>> +  - Michal Gorlas <michal.gorlas@9elements.com>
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
> Highly suspect offset and size, sounds like something that is actually
> part of a syscon register region that you are neglecting to fully
> document.
>
I will ask HPE again, but AFAIK it is not part of a syscon register.

>> +        #reset-cells =3D <1>;
>> +    };
>>=20
>> --=20
>> 2.56.0
>>=20

Best,
Michal
