Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432466;
	b=iOlHuVyuta+lMRzEgfZtnfD1RLX8lce4b/FIk4PZXZyzbxkfc1H4flCdKtJC2acl8xPJ
	 Wp2hYUcRGoppzopdKSxDEd3EpkH7IqYueOHpl+J0lsWYW6wAoiB6VH6Rl3nAtfx3vsVAy
	 kVtMX1Jj3aIymnHgMwyO0tNWMAvvwsUaS4yEqgUyuLNgTaDCxlCYUauzVugTBm/qyhSqX
	 iHuI76aHScNtSQPJR05bRYAItq5WS25F63DfQrfW7aN3f4DmgnzmAhvSYdl/Kfrzy7dLA
	 0w805ar/D+dFbeUbhrinN/Vl0NqJxUQfqZb9UGrfT1Mh99VKyGg0EpM9QNftIe6tTug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=tpgnXQZtCiM9JhEhlSRbEzY54YOqFCuQ05Jh+ASZHmY=;
	b=djHv5RfGbXZPHELPwhKLBI6D1PjubmefyZ5DOFH6+zQhwFZuBQ8ig6NH8w3k57+8jovO
	 lSKmkAkA8l3ZSeXDNiaqb/aBiqR1k5ZoQwB+dfOWHZ+CKlTcunAQi4LwOTjYx0BzwOpOK
	 OV5F4kkNPG0j4NZkBJcAeOZbJSpAQCPe1+1ExRI+xeEj1vMK5MRrhkClls9mE4tAMaLzH
	 md8UMANtl3HJx0wnhIkQ0Z3pN2Se0t74G52sy9PgwPSuz75NCkF0xO3bmThth59WGWwnA
	 f3f5g9IUKWkuaRGwGndPIlRlsQXY3BabKcKHNea5jyX19m+nSI/UJnzS13IXWms/12g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TNHPQ+Gz;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1FF606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1FF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TNHPQ+Gz
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so17432155e9.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797432459; x=1798037259; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tpgnXQZtCiM9JhEhlSRbEzY54YOqFCuQ05Jh+ASZHmY=;
        b=TNHPQ+GzVHJKqv4LcgueYcmF5xP5nDBZRXiAmFe07Be8pxDiCR7go+D5P1A+ELlKeS
         +GuFLicQeUUjvRO5/93N9Yjbjo/PzIf/EoDI1v8+m1uzbX50PyLbr3jcCh4YJ7LPJZ1/
         1/zJ/GJTJVLb18zAmRrGxmwpEZwOe4n9hJHVPpLuEuNRP60q6ncSXhR7jxPcnoDnFgEt
         8KumJsy1/G2VEEBFA2tspDDXu/PCSAHtziKtCOiqs7WGWCDtWbmXidc5ZMA+69zkhNYq
         QBj5ysaf1LuZvlxjefxS//0Kdy4IjsuTmFTeGxcNB9RSmot22T/RUrd2G++T3Qjo6pyo
         vDEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432459; x=1798037259;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tpgnXQZtCiM9JhEhlSRbEzY54YOqFCuQ05Jh+ASZHmY=;
        b=srp8zsiy0T4eY3qX1XSMZF01BreU56KnZsOjE/kViq2Q9rGLdO7+KiBNLKVWkN12gT
         bUeg+NQ87I/LeDYq4n3HHc1kzhx7nl9+plAaPia1MT9LYElWRN0jyzLyKsxwgBdfQYOM
         FN3nEM8V5WiVS4xkNuIQie62vJmLxVshLUkLtuoQNHzMmkbQNkRYSQGb5sa9qP4EreMw
         cJQZ/Q3L+rlB217NMjKUnE72sTcUxvvTZ+cxGkM85mXhxwQ8PPmQgq1GvqlnmUx5lUki
         EnAT9AOoN5c5yNHE/22XdzD2bg2Q38rkblWUyhpabVN6awQZRDz54GARTaNtCHyov/t3
         91XA==
X-Forwarded-Encrypted: i=1; AL+hErHdxB6PBI94W8ad1QcM746MZVPL/scWaQhGpAdZum1bOq1A4WbPG5fAgNIdllYInua/vF2ObkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEO/OQJ5OJ/41V3zJUgfFagcXO0ZDk60H2HMt8TYVb1yWdYLZdc
	7aNJwihqF/b8oqEpeYWdnr9Yr8Ws937Q0XZKNWvbYVKqeQqQ+DbqN+MQfnCm/P4YLg==
X-Gm-Gg: AZFdTZdk8N+Bq465L/FYihMyG0zwQcwUz3flYfEzgngU5xva0cVX2LmsPJxk/tTyoP2
	qRvufzGG03DXw/uMpDODTMjJhYZlWD2v3yGzY0SrIYBuCEr7gXK9x7tnp+FHsdrujIz5Loi7vSB
	Zx+BhgZQbRjg2gTcUlWgSGuaZCCA/JOoRUJTwIO5/CpgUlaT2ph8tS8lrHIMj0KLpk+r6NHRJ9L
	EvVxajjYTLma5wOorwP1dv2bysc34rWfLyhLQvrlcRfXYG9aVrbbB59rTLGH+KDwtXIStLfUtT9
	jmT8dq7b8hP+lkPPQzxd+uNKWhhK9jYzn8EXoOKckbpr6c8I2ZE4a4SB9k7yh0D7H3X/HqvAnui
	dgK02wmD6KYjBHC4Tty72YXUWubUqSpkeQwENMA2wWz2dfWSd0YfAsdhat1t+JgwzM9//TODpym
	REfAbKLo8X0YYcnqHi+imD98uQHU2OSSMBuxff9AZcXYw3rUiXiGXCffMrXi0VePeYNfN9aAubE
	XVCHCinu+wyIywtoVFlqSMpeSBD1MHgg8YSWFT6UepSjyHKir4lJGPVP3iBY57FxTyYmqZzpBQB
	E5Q5W7N7GGfkvN2kgbUlvrq1QcCTsIkctz1g0G/++C2ExSUZgJomLzxxoQqQdnom18/QR43ibxt
	nbA==
X-Received: by 2002:a05:600c:8b86:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bd936cc2a1mr39982525e9.29.1797432458678;
        Wed, 16 Dec 2026 06:47:38 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348a0basm45025665e9.2.2026.12.16.06.47.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:47:38 -0800 (PST)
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
Date: Wed, 16 Dec 2026 15:47:36 +0100
Message-Id: <DNM8MN8AJSLK.18Y2F6MW6JE2E@9elements.com>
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
 <DNLLXIO2T1YG.3EABOPVNM1PWZ@9elements.com>
 <20261215-caucasian-onward-5ff9b25317de@spud>
In-Reply-To: <20261215-caucasian-onward-5ff9b25317de@spud>

On Wed Dec 16, 2026 at 12:27 AM CET, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 10:00:23PM +0100, Michal Gorlas wrote:
>> On Tue Dec 15, 2026 at 8:20 PM CET, Conor Dooley wrote:
>> > On Tue, Dec 15, 2026 at 02:56:06PM +0100, Michal Gorlas wrote:
>
>> >> +
>> >> +properties:
>> >> +  compatible:
>> >> +    const: hpe,gxp-umac
>> >> +
>> >> +  reg:
>> >> +    maxItems: 1
>> >> +
>> >> +  interrupts:
>> >> +    maxItems: 1
>> >> +
>> >> +  resets:
>> >
>> > No clocks?
>> >
>>=20
>> No. The only clock (TX clock selection) is handled through UMAC's
>> config register (UMAC_CFG_GTX_CLK_EN/UMAC_CFG_TX_CLK_EN).
>
> So the source of this clock is entirely contained within the UMAC block,
> with no external crystal or PLLs involved and the ?APB? interface of this
> block requires no clock to function?

I don't know for sure, from the public sources (i.e. the HPE's=20
downstream that I mention in cover, prev submissions and u-boot=20
upstream) none of the fixed clocks modelled in hpe-gxp.dtsi is
attached to the UMAC block.

Best,
Michal
