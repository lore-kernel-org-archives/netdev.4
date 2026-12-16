Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428749;
	b=DIOXUDfu+giEF9Yc+dmOsJbOsaFxyNKGrd1I2svosW2kAkkxVPZPF2F6/uHE4oE8ol06
	 nhWKdQNN7MCs6OrmGX0Vf1HgfsqFyhtRZvbXfePYZY7BzLqtu2fTaWt+pSug97CKCFjLj
	 gHQlsxSmBsQqZXodK9woF955p2uABsUI40BjDQMuvVn6W4OWPjvSCfqLnf5KAv9kYetEf
	 S4npHl739er10qX7JlV9043tfCQ7sqGBXn5O+hZvmLZa2E5gr/qITR3Bc+ml+fc8erI05
	 lpHfigY9Cr1UT55u9TICi8Qvr49jdOE013Bf8jC0bj6435fXbxgF048L/0g8cTWruMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=9BzBf08ArEo/6CnaFn9DQnYkiIcSnBoFTWz0j200fN8=;
	b=Rel6bfh+f3eUowMak+GB2vxAuVDfzcG1owA8YB3vqBjMNc+i+THzXEtkbTtEzLiXM3sR
	 6RvOxN0Qjjs29lVUO3Qn4gS050GPt+vL52hFyjZJEYQIcfz+tp5m6Lt73u99LddMw3LsT
	 uiZcrPymw04HsW4gv39EBlYHijK0Rr2gCN7f9YoTGMIe25KJrKxFyqhTqPiVTwbukFiub
	 qJKvoF+lCOn+H0htezg7OGvw8V2zwV9EqbV+T1JP2+8uKGcZKv8pN29g8+CNMjMvcKZup
	 CphgZM3zbqnvBJMxWKmGv+LUiMgr4es6FVvFpx9CdEXGhBjtufxQNbcdpJo2V620ABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KweAuqYP;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A39606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KweAuqYP
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so14875745e9.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797428747; x=1798033547; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9BzBf08ArEo/6CnaFn9DQnYkiIcSnBoFTWz0j200fN8=;
        b=KweAuqYPph4bIjBaRVKybWB0bEDTnrxuu+PLvWTyBwNEB6ZCWBgUJDLPJp7QCKcxZt
         9FHTCXL1kFGepaFVhDdhqQQMfrH5MaGwWKXeSL9QR2OOqloNvZdmxrwlHGe9uHnMo6QY
         J6xBjn6IQRKbsX5WziEx0jp98rReYxwsSxEll63siQOHJUX5n0JnzjpsfScaXcwEN91R
         Sw8Bh1auAO/lYPGi8RUnN7JTGADrWrms4MyXGbbD0EOCam1MwDDHMZ84qVQdpZWni4PW
         1BqF0BNu+U6TDm5jKGRPDW0kijni373bIpSmkeIpoCaG/p2D3JTYy+yGIi6sUbQ7xm9G
         45Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428747; x=1798033547;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9BzBf08ArEo/6CnaFn9DQnYkiIcSnBoFTWz0j200fN8=;
        b=oEN1wgYcCuzoc8PEu2U3W+U5KrJDhZSHlpi9b2v8cX0E5V/Ie4tqhAiPL/pI37o45L
         49vaW1tIGhHJD+PFciXT7DGzK3XiJoZENC/Al/tL7D3+SfzBW/7zZvd76MvNIngAgvC0
         /d8zqcW3bLjj1NjqsW4UQevfTlD9zQTZp7/3/Vtttz7E2ZtFCvULqK8oTqzGUc25GfBO
         vtwXCtXuf5OPZtE79/eoO2diMBn7b7/bFPmTw3XZmm9vCVOhlynq1IegLqa9wiUCD4mu
         /jLkeznVCZ14rrRGyCYd8FjYFKkVC5xsOCsX5FEMOrMWnONgLTd0d44eQ2aYoURpgvF1
         tXcg==
X-Forwarded-Encrypted: i=1; AL+hErGEJ5zOip76xXqzvuZH39kBKfYboKQE8Ym2h8fERDPwJnx7tvDFzOeiMm90TGnfl1cpP02CzT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uExpytY9Wd6eq8qivjomS1Dmp3XcH+yuVGipiHhNEAho7QQPR6C
	h48JrP57j/d3XwVKNl20UIOHEmDchiVKs9QHL//oz2mnYLqnJYgHE3BuYQ70fAEXyg==
X-Gm-Gg: AZFdTZeZjmgpXVP6+twQYTh6X+Hs1UX6texIC3Q0mczqAJx29Ym1OVsBD1tL4ltzVQd
	n8POTgnsAR7N0yzFJxG85rBNWwQGKBiBtriiBbdflA4laNhVwEVPIxgdCJ2EV1P0itqQHzoLyJA
	swbKR5cpEpEnds5SKuVRaUYvh85fm84CqsuTY6PZ9z0sa0Uhh/JiStm7IXXIGksKe4hmIQwrZMu
	tNGzIXoXRaOTcZ41x5b97z1xSR/hEFLtnfIgJxBcrrOfB6Eq5HJU8fUHCFknQy/qQMmcnW2qMb9
	iy60SBeoz1anc9eUcB5NcY4/ueaLeHAp/GRy5aIzkZV+ERTA5Lpn5Or+snttB/txF9wIYpZZcVz
	qV6r+JC+f22O/EnMFMw1xUlhPhH70FKkPNSuOg84OoSF21r2icc7ETGtHr7S2WhdiiTbOLZ/0UM
	92oP6dcqzhS4W95WhGGchMKtVaAWdfiSu2KGbD0bSGs6CSvtuxYEiVtLS1lkM3tSmfZ8bMLPDbn
	UU0vMa5OUAu9uqu7zpEiVQSmBvUNcI869KfPj2koLbP0Cxw9UmC9cr1YbqTh++miS7pj1YUArbq
	OWsf3eXzW/CO4RfUeA2wgR/d+O3dDFbn9RPgytDT8RjJ4MJ060AY5Us=
X-Received: by 2002:a05:600c:c171:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd92bfb86cmr44773075e9.0.1797428747311;
        Wed, 16 Dec 2026 05:45:47 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm169632165e9.10.2026.12.16.05.45.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:45:47 -0800 (PST)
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
Date: Wed, 16 Dec 2026 14:45:45 +0100
Message-Id: <DNM7BA7W4XS5.2MDYJ1BHQL5L8@9elements.com>
Subject: Re: [PATCH net-next v3 1/5] dt-bindings: reset: add HPE GXP reset
 controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Conor Dooley" <conor@kernel.org>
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
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-1-8197af91cffb@9elements.com>
 <20261215-modify-reward-0a509c68da6e@spud>
 <DNLKJW41MC02.3HOBSABL6Z1BI@9elements.com>
 <20261215-gazing-train-2627b7a8d0e5@spud>
In-Reply-To: <20261215-gazing-train-2627b7a8d0e5@spud>

On Wed Dec 16, 2026 at 12:35 AM CET, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 08:55:34PM +0100, Michal Gorlas wrote:
>> On Tue Dec 15, 2026 at 8:21 PM CET, Conor Dooley wrote:
>> > On Tue, Dec 15, 2026 at 02:56:04PM +0100, Michal Gorlas wrote:
>> >> Add bindings for the HPE GXP SoC reset controller. Consists
>> >> of a single register which holds one reset line per bit. A
>> >> line is asserted while its bit is set.
>> >>=20
>> >> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
>> >> ---
>> >>  .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 ++++++++++++=
++++++++++
>> >>  1 file changed, 40 insertions(+)
>> >>=20
>> >> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.ya=
ml b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> >> new file mode 100644
>> >> index 000000000000..715e26f8fe41
>> >> --- /dev/null
>> >> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> >> @@ -0,0 +1,40 @@
>> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> >> +%YAML 1.2
>> >> +---
>> >> +$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
>> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> >> +
>> >> +title: HPE GXP Reset controller
>> >> +
>> >> +maintainers:
>> >> +  - Michal Gorlas <michal.gorlas@9elements.com>
>> >> +
>> >> +description: |
>> >> +  Reset controller of the HPE GXP SoC. The register holds one reset
>> >> +  line per bit. A line is asserted while the bit is set.
>> >> +
>> >> +properties:
>> >> +  compatible:
>> >> +    const: hpe,gxp-reset
>> >> +
>> >> +  reg:
>> >> +    maxItems: 1
>> >> +
>> >> +  '#reset-cells':
>> >> +    const: 1
>> >> +    description: Bit number of the reset line.
>> >> +
>> >> +required:
>> >> +  - compatible
>> >> +  - reg
>> >> +  - '#reset-cells'
>> >> +
>> >> +additionalProperties: false
>> >> +
>> >> +examples:
>> >> +  - |
>> >> +    reset-controller@c00000c0 {
>> >> +        compatible =3D "hpe,gxp-reset";
>> >> +        reg =3D <0xc00000c0 0x4>;
>> >
>> > Highly suspect offset and size, sounds like something that is actually
>> > part of a syscon register region that you are neglecting to fully
>> > document.
>> >
>> I will ask HPE again, but AFAIK it is not part of a syscon register.
>
> If it genuinely is a device of its own, and not part of some general
> register region that starts at 0xc0000000, please note it in the commit
> message so that you don't get these comments again on the next revision.
> I see other devices with pretty suspect looking offsets and sizes though
> in hpe-gxp.dtsi (e.g. serial at 0xe0, 0xe8, 0xf0) that are genuinely
> their own devices which lends you credibility.
>

Will note it then.

>>=20
>> >> +        #reset-cells =3D <1>;
>> >> +    };
>> >>=20
>> >> --=20
>> >> 2.56.0
>> >>=20
>>=20
>> Best,
>> Michal

