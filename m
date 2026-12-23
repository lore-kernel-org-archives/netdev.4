Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060606;
	b=2QjojO+3Py7TkA674Y6zWLzMmfo9aOra5B5e2XJxnAkEGmp0j12G2x7HBSNNXUn+ARMF
	 ykjamPhJ58SmXMlCVOyrWVgk+qRFsfWJT+gz+sEVTZEUOhDg6606rYO6Ml2hHIPuGT0Gp
	 Xs/i82M4e7Z5R8ijvWdYwSXXVn5q2EPRHmPv8w1FL8D5zbmiBwRyfFwGgtuJ4cabh0fUQ
	 2zdnoVTBLoMCU5xMJqhQLCbtxqGkDISnKaKEaSwQ/fVsQwellilSW33SBghzpM6UoNJGH
	 /WYDI1CKdv0CdEmWuTa+s9Gk/Zd9SOMwu6Dm+iEGcISEQT7dJzvxItO0rEDoI0ybhfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=0xl1rhxnYsRdWaCCqLaMf5/1adQQeUlbvQFyGwzSM70=;
	b=Qnwe2ClHJInU90EqtoWS/PaVGy23MJNdI3b9ZZaUew+XvdijBq3GxIKQeTT/jg9L3DxE
	 ggpMY7euOgE7MvozVYxpbXcnsqqKynRf/8Xei75Lap6chf8v7SGbqXTGZ8ChhCSki5z62
	 EPyL9+yD7kLtguLNCu+y94bXYqkpyuDFxCmuoLE+y/BdbBJO4TQI4wp5z3stNY1WtTzVr
	 Y8WKmQDHf2oF2Y2CNMLuN2XYnmPHOBHSCdiDcdKGatO3uTtQMrbQrpoHqkKoC0LAaZMFo
	 jrdNcxPsgwTLKG4Zb9Gpew0raFLjUZ/h59ZFOLj5N4AO/diHMfV9NEEGBI3b0DUWITQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="UH0/PlHX";
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E89606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 21:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=UH0/PlHX
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d28f75d62so342344266b.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1798060604; x=1798665404; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0xl1rhxnYsRdWaCCqLaMf5/1adQQeUlbvQFyGwzSM70=;
        b=UH0/PlHXAHMiApJTH8TTa3TTloMGNqoEfGTl2mePUG6QFc4rzuOUeQbDBRVCykJRl/
         a5eiQguEunzZMFEaxKl+Yqutde7XyKkfmG6mPv8KLyDSE/eysC7HSEENqQei+V5sTam2
         mfDsGBQ/t+6V7VQkr1LycvgfWig/KmHsY/OhbrmdxyXJWuaVZTma71Zr8fDItCOV+kUd
         VXxBp3uumTGfypNtKzhJDsPnyJd9yLAypzlGZAcwU4pjWd9GnZriQED55o7H6exOm8f5
         l7O7raR/iEQRKVedqjHjpNnCxlEdr+VW9NFYNfmbzvy0nHgtCNIoW4MR40bswCMiWJz0
         sMlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060604; x=1798665404;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xl1rhxnYsRdWaCCqLaMf5/1adQQeUlbvQFyGwzSM70=;
        b=rOFGYA8CARN33/Cdy1O9hh14Xl3YbRpM/f4Oe6gwc8KFWEuVo4pcqlbOMtSgTrKwjJ
         chyNvCs7LDgKHWljkqNii0Ntdblp4TFeJyqU6rNujGDfqxwy1TkAG+TY/wPYeNIBl3Bq
         PbfUULNyuF5ar5h9slLZPP4uzjd98KYl/hqrC2dfw7SF987tKHWOk/sLTqj6cNNRUv6l
         O/DnEuksk7k7oJ8pxUWxlFceI9yZdKFnNtTzAjc7oCrQ++iehc50lZJCc4g9Mn9tO2kB
         5Va2gvKrzeKvlGbhDUrt2mhUaGxMOnTBYRMZE0fZfdvk97QY33HP/26AAjz35JoP4P01
         YRpQ==
X-Forwarded-Encrypted: i=1; AL+hErHkOndARs+ruUgPe45gMkhNetWKzRjc8W/uEnElrMWKbOUECWDyNgZTWCC1lzkMuzDn12/1j00=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSgOw5hrD2IXt29040KBs/V7StbYpCvSC+mInksDbrkFwuOfkj
	E1ZfYkS9X24IhNF88PVjGWZ8Bid4E6YNnYyXNqbi5IgW/6csJS9GlGB0L7x5XnkWkg==
X-Gm-Gg: AZFdTZdw0DPS3h5R7x5qBpqqXJnZC6EgihTiak5hmDh9zrJfIBBP076VDCTc8KgmI2w
	WO/oA1DedJVuNMiClIltYgjrhMDofSKd9bWvvIoNKTZ0Tij5HvGso19M6SxR34T5iViWGW/g8jP
	vU2on2wRrQmkycjUDMaKKUsAy/COTjpIVrdj8S7nCfLNqJSEJ2AbxQ4wxjxsP4rE65Llj4TWeSp
	a6x1g8Y7lTbABES4WgTFj3EsYOEAHcAJOTRC63FYaPemektpzzuj9utpHEicvhrsJ33iJIfPEgG
	Ywe0beeU5mrkgJYlmFs0HejpVtMb18pD227U8mykW30wIBAMfWLs5MuLTEAtudybWtlehKrxM8K
	NK0pWBVdw2JNQwkTUvNLPeg96vFB9rhggD/rDJjvQF/y6c8MvhA5jwykx3VpbhhmuC0R0ysh9Vj
	rdCqLOLKyJYcOmc5gsORVcLgsll7OxNyUs5C3b1Bk2YinCPcIrmhvT9ZXVhvqayRx1kFTD4NGVL
	nPyOjw3qgBzPdcY2zJJPOVzRlj4NlyAZl148oTb2MEbZrlaoErw0SeXFlGJXB+Zv35yYGe6qXLX
	2JfyyymYJxJVdWXiFh8kPzu4SZTh/gVRAG73+V/YLVkUuxdONhudM3poAmmUljmd8rZMrmjvlow
	DbuSBhDvB7E3rFrM=
X-Received: by 2002:a17:907:7294:b0:c4c:ddd1:cffa with SMTP id a640c23a62f3a-c59ea81c1f1mr440230466b.29.1798060604245;
        Wed, 23 Dec 2026 13:16:44 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6386e5sm361757866b.66.2026.12.23.13.16.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 13:16:43 -0800 (PST)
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
Date: Wed, 23 Dec 2026 22:16:42 +0100
Message-Id: <DNSFADI4LFRO.2EAN29JTKISY4@9elements.com>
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
 <DNRDFFK56LWU.3USPL92JU0SUK@9elements.com>
 <d47172c8-6f0d-4c63-9c08-65e42ec20eae@lunn.ch>
In-Reply-To: <d47172c8-6f0d-4c63-9c08-65e42ec20eae@lunn.ch>

On Tue Dec 22, 2026 at 10:46 PM CET, Andrew Lunn wrote:
>> The MDIO as independent dev was how HPE's fork modelled these. Tho, the
>> reset line that is used for the umac also covers MDIO buses, thus I mode=
lled
>> them as child nodes of UMAC.
>
> So it is not clear one way or the another. But a shared reset line is
> always a bad idea, and often forces you to make two otherwise
> independent blocks of hardware one logical device.
>
> [You should go talk to the hardware design crew and get it fixed for
> the next generation of the hardware.]

I wish I had influence on how vendors design their hw :D After all, me=20
and my peers are just doing OpenBMC enablements on whatever vendors=20
provide.=20

>
>> What I *believe* could silence the LLM is to allow
>> the nsci block to yield only the MDIO bus. Not sure if its good idea (my=
 gut
>> tells me its kinda dirty). Do you think it makes sense? Or leaving it as=
 is
>> woudl be fine with you?
>
> I would leave it as it is. As i said, there are other SoCs out there
> with one MAC providing a shared MDIO bus for two MACs. They do tend to
> be symmetrical, both MACs offer the same features, so if you ever only
> need one, you pick the one with the MDIO bus. I would leave it to the
> poor sole who has to support a board with the wrong MAC in uses.

Alright.

>
> [I would also again go talk to the hardware design crew, tell them to
> stop penny pinching gates and make the two MACs identical in the next
> generation. The saved software NRE will probably be cheaper than the
> grains of sand needed for the silicon.]
>
>> > however extend the commit message, to try to give it more information,
>> > to avoid the comments. It is just a tool, so don't get
>>=20
>> Sure, I just didnt want to make the commit msg overly verbose.=20
>
> We have an interesting problem here. LLM generated commit messages
> tend to be way too verbose for a human and we ask for them to be
> shorter. Human written ones are sometimes too short, missing important
> details answering questions human reviewers have. And if the commit
> message is to keep an LLM happy, they often need to be more verbose
> due to the lack of context between reviews.

That's a bit out of topic, but it could be interesting to see whether
sashiko could include the whole threads in context for the followups.
Just a thought, there's a lot to consider in how this could even work
and ofc more appropriate channels than this thread for discussing it=20
(i believe).

>
> The happy balance is hard to find.

Indeed.

>
>     Andrew

Best,
Michal
