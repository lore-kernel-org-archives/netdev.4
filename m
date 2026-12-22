Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953801;
	b=XeOvjTyZvgdHl8VdD8PMj5adA9xZ9rI8euflqBIyzzCUKDBSDtxmjCYwdFCuNjO1LK+u
	 96EscuY8cAFx8JfoMa0Unq1XhXAHBWkqeXWd/VEruFmrfqBHOhjML1ieD62zizY/CCokQ
	 MRkigXCx7n/wBkSWrESlhiGINcxuL1Ozw+BNV0FhhjGfPqLYcIWxXtQUNstzCoN4JfN7+
	 Pau/yZxAgex0GcKyM5nojskDxq6+YUnDxbr5uVxpwKYAAPgP2zUrZfHhDRHFrdyxZktas
	 4IQ0O9jW0VHaJoykLwINj85qY8ZHLLbPc/+VrG9WXiBuVzYYPYUX2vPa1aNvs1nCvlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=XFy82n+R2n3pL1TtR4emaEhh+Ycv6d0WT2tdlKLliO8=;
	b=Nor4paHNnw+3MVSXfrllxm7IXDJjZ/yLI+IWZ6ib8i1A08dtevnbORIHLyuzxW/BnEDv
	 FGI0B5sQzXOXJxzwX2mL/lc8Y8Itfl8PlMi01lfqJLNIGYzGSxXTfwgaTH68fiM/6cezk
	 i56rRWcS6TbbWjADaKFCNpbKDgl48829L7Cv/LOyqUBMjsu877e6GXdUCiJuK3DIC/xMZ
	 L/Io8bpBgnlVC1zp6juxTnHL5H/xIjYVy7t3YWCo7YvF9Ahwfp5QIo+qcwuE+jvU5MOU+
	 H0fA+EUG9kCq4le9CagzCw9otXCJRbKyKplK6Yco0KnBYldH9ky/oFXQsZTCxTE057Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=NwPL6Rtm;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFB9606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=NwPL6Rtm
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f06b3122d6so561152f8f.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797953799; x=1798558599; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XFy82n+R2n3pL1TtR4emaEhh+Ycv6d0WT2tdlKLliO8=;
        b=NwPL6Rtm5ZYd3aX+RmZ2lLNNhiM8hvBdRqj7ooAaz0ekJRmymrisIFF2kJ8bJDKE4y
         2pmtE4ZnyV7S844ElQ474pb9rhgBKG4/W6MI9jRG9eqN+ODZbEwy8JjJbce7oy1OJkC4
         vz3LEtpANU13XAAmZduKZQE2EtJQlsCDxIxjWouzk1dlYVhjdOastdBWsa9LhBXu0bDe
         Ty55FY0aUqb6KNMvybTPRwVzC/eekyUfwMEgXGWZgfbuMiuH0GTdhFxOOLNVFlAdEeeJ
         7JqTNHkjTTK2f22nLH7+CREKXITfRBpaLEmopeOHcG1tgeJYG6EsjscePYv/0Vd5X+04
         l/CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953799; x=1798558599;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XFy82n+R2n3pL1TtR4emaEhh+Ycv6d0WT2tdlKLliO8=;
        b=veUAEgqWA4kLM4vkWrN6nW8xfmwlE5ux1IzZLo2Gax37q/xCp8MiR/KEK0JeeSSebi
         oPpue1EWwban/GpJhGd1OSz6JSKUs+x0QVy9ZG2LxtYdQPjYwDn7Gu/m9P1qraWSSXTO
         LLrkes1zyylCqvp3HjBwNYR0Y9TNfcwPbxX+mCZcFsHMfkfNx510nNReXUFPqLKrUsEv
         iBBSOG7pzFFMv7TdPU5agn7+ISsYibQIxGq07ouMXSZYlnMl+fFoumBqk60TQeBeqZzm
         GubX5h8R60OlYNSAR9okSDX68zltVxvzB9j3JUW8eaWDYQPKDUjBm6qt5F+G6neNCXsd
         ulbw==
X-Forwarded-Encrypted: i=1; AL+hErGG/MHje5kj0lx4oUYf0QCatOm1EEwPCM7hv1OfA9ea9LYqlJsb03iiXDEg4jj3ZQo82tKbkJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/I71J12N5V9zyftVTAtAcaxyVJ7bdAhchbI1UzvEtKS8DNGSb
	BEB3IwJeRptwHO5nYKvQcamWw9aLCO/7oC5edj9yS7laqbS0LEXzNX2LHdqtisIwtg==
X-Gm-Gg: AZFdTZd/VMhBjhFMeA+SmUCww04ekxHObGjuEIGU7gavTKtaH0ii8kbOiCAMeQtCUdA
	qoaNoFALQMVWm4nObwz1geAwUiPYbpsojPoqpH9WjDux9o2zYjxpozmZhaCIo6OJUV5lofA+tC/
	+PpZFqI+YD1ShR6ibV0rzhqvrGSP6O125+ygOvXW33qJd7Jz2fju/jtWqZqm2RE3gCaspkTJdzS
	5Edh1U/u/XyymXwiVDhTGkqxOehALM6PgYUI+uOBfUM4dU8vBF5Ct9u6d5i+edigjwfmvndQe3t
	33dzAkO5pXWtQxvZmB+EO/QbgoxRBFqo000erO+iav6+OzH1P/voGAUFSLP7t5hIG9FzBUWqsNj
	Ojut6HOixR8Fa1o9zFpKJTDmZFri2I5KqGTo+XdNaix5C+bTNKUic1JU7bp4Wj3105dJ9KUSDVh
	0rM6oRQIG8r37Kw+shkWFzlawtO1rZ2VgQZJBwx85glteJ+9knIXqRiI849E+qhcNVHyhDmJWK9
	77SwcIc6TB/6/j1cnrWn0BCrzzAb38vlufRCarNGnjsBwt9eRHMCjgiu4HmfUKfopMFWOEucwIW
	I9LNfTh6JwqCm8X+m0A+Sn7kT9K5fmxwhRZC0Nb7B/bmoxm3FHW3eSKN34D8r/BoFija+g==
X-Received: by 2002:a05:6000:41de:b0:4ef:21d8:f24b with SMTP id ffacd0b85a97d-4effb7a2484mr5486235f8f.3.1797953798981;
        Tue, 22 Dec 2026 07:36:38 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm4025418f8f.7.2026.12.22.07.36.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:36:38 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:36:36 +0100
Message-Id: <DNRDFFK56LWU.3USPL92JU0SUK@9elements.com>
Cc: <netdev-bot+sashiko@kernel.org>, <verdun@hpe.com>,
 <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <hkallweit1@gmail.com>, <ratbert@faraday-tech.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <179787964602.3147.1865819792049186051@kernel.org>
 <DNQS97RVBW38.2T8Y0GJN7PB7Q@9elements.com>
 <e10fb559-4ef5-43d2-a1c4-c69caa7fe58e@lunn.ch>
In-Reply-To: <e10fb559-4ef5-43d2-a1c4-c69caa7fe58e@lunn.ch>

On Tue Dec 22, 2026 at 11:20 AM CET, Andrew Lunn wrote:
>> > [Severity: Medium]
>> > How would this binding describe a board that uses only the dedicated-P=
HY
>> > UMAC and has no NC-SI wiring?
>>=20
>> Already answered in the previous revision, there exists no such board.
>
> The review bot tends to consider what is possible, and is not limited
> to what has been done so far. Are there BMCs without NC-SI? Would the
> magic smoke escape from this BMC is such a board were to be built?

Yeah, I get the idea.

>
>> > The PCS for the PHY-connected UMAC can only be described as an
>> > ethernet-pcs@N child of the other UMAC's mdio subnode. The MDIO bus ha=
s no
>> > node of its own.
>> >
>> > The if/else above also requires every enabled UMAC node to either set
>> > use-ncsi or provide phy-mode, phy-handle and pcs-handle.
>> >
>> > Suppose such a board sets status =3D "disabled" on ethernet@c0005000. =
Its
>> > mdio child and int_pcs0 are then never populated.
>>=20
>> *If* such board would exists then, this assumption makes sense. I believ=
e that
>> I have described in cover that this layout is a consequence of the "weir=
dness"
>> of hardware design, i.e. the internal SGMII PCS instances are both reach=
able
>> only through the MDIO controller of the second UMAC block.=20
>
> I'm not unhappy with this, there are some FEC based systems which have
> two MACs sharing one MDIO bus etc.
>
> But what i think it wants is something like having the MDIO bus as a
> totally independent device, so it can be instantiated without the
> MAC. All Linux requires is a phandle pointing to the PCS or PHY. It

The MDIO as independent dev was how HPE's fork modelled these. Tho, the
reset line that is used for the umac also covers MDIO buses, thus I modelle=
d
them as child nodes of UMAC. What I *believe* could silence the LLM is to a=
llow
the nsci block to yield only the MDIO bus. Not sure if its good idea (my gu=
t
tells me its kinda dirty). Do you think it makes sense? Or leaving it as is
woudl be fine with you?

> does not care how the MDIO bus was instantiated. That could give you a
> cleaner architecture for the oddness of the hardware.
>
> The LLM does not keep context from one review to another. So don't be
> surprised if it brings the same points up again and again. You can

Was not sure that this is the case, but it makes perfect sense.

> however extend the commit message, to try to give it more information,
> to avoid the comments. It is just a tool, so don't get

Sure, I just didnt want to make the commit msg overly verbose.=20

> upset/frustrated by it.
>
> 	Andrew

Best,
Michal
