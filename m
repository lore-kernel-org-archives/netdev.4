Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533693;
	b=xBW1t6/c2ryqZw8/gZoqn7tNoPxfQbhkAPCksag9OeNBar+FZ0iCFWCzZhdqPywo54s0
	 3noLxr8j8415PV+oNV0cApyBAYW6HLXE/VxO6rEFZWb2ZR8tucQ5q5vFSIEJrH6P5TEYO
	 Y1xW/rTeEjDRRXD5MsVbdYW6lf34XDCA2tzLZ+IvL6KUfZtFah3Z5dWXWV7iX9jP7G9QP
	 4TTdLkgGNBgsf2bm1hZVJxtme3F7lwxRVqC0TDDzYDnRvtIX1ZEI+7hp3AC8B2R7tTh9A
	 VubBaApJD1XSUWNzo4/N9NTI0jALyw//rcP/IEaoaJndZZ69130F1YC2PUC7BIRXArw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=8IisWScpWJrZ7ZbEzaoSqqLh83nWcuagMwv3N6n0sZI=;
	b=qXaOBa2UwjPIQTqHXtRzhJYBz9sww9iOomCDLm/UeZ1NkTpmXjvTX/rYkjUb6EKYvwLm
	 Asv3t6b0tie4ZJyp8xeeF54MRqfD4p8y6ZIk9bmf5novdlUt1kJpD4E9XfHpF17z8e4V6
	 a5vfda11VEs5PRK4uynVDQk4rJR2dyQQOhbSJLuC3ErRyuOgXShP6UOTk+068IZ+UvB4m
	 /p/DS3vIryy8BSibhdRnmTHoxMf9+ybfsBhYrdc8Xr1T14plTzJZCrM25ihKADIuHoVw2
	 Q065OrMch/qM1f3OlMUvJ4bebM2BXDxJFA1qkQNUC90ucHw2oxQOrPfsZ7blxzOtCMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eaJ8KmFe;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033B0606A6B0
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 033B0606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eaJ8KmFe
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so10931925e9.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797533691; x=1798138491; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8IisWScpWJrZ7ZbEzaoSqqLh83nWcuagMwv3N6n0sZI=;
        b=eaJ8KmFeUD0/Adso9KCyzRo5NNYLJvKTWyG87tK1/BHQ7J86BX9kOXfnrKDDz3qrs2
         At5rng9XIKfO5BL+ppHlAyJUdvsC3Y0FeE/+VahDv7l39QXquPcoG24Mc+XcWckpjD2/
         xfk0WdC/MJBGdeocscKc11j1ImdcYh1nOzPZO7GAEnFL/8cNvBe4Vnxk4jPEMwjgtmqF
         eXq7NMxog4PxV6nfmEvY8/c6MF2KJc6cZaEQ2oaLnpqzGexYT8syGJ0LLszOA7IKL7mT
         62GpRhDvOtWugBTfSFgnEIrhK4mXCvPII8MbX7ERDvNzhM1x9IkFKN0AZluyIaI17zaf
         7zuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533691; x=1798138491;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8IisWScpWJrZ7ZbEzaoSqqLh83nWcuagMwv3N6n0sZI=;
        b=o7oUM2hyzk038P24tOjLDXKiuokxc4bk6WBJ+56Jd44qrW2f0Y56ON6vAdXS+0OhIH
         yr/ZgX3HKHNsmOBsspYLMa8bzeXQh/7avd6JB9L1y6AunHBvdEiTPnpLfgBLQUTt9kki
         kiRm+3Z8nyzDzmVJW/BKmzWHDfJb0iIrh04fuz7K03gDWdEtiLGrcGoa+Zby96Fa5dAG
         Qn3H5RMoEiTpYtWSKakCenTIf7r2ZBnwuNtplnzGz8FJW0zZ1fg6X3scPeXaDcFsic8C
         XyQqamEZnOAj1GNWno+Wmp5DVGg2tLqjxsDoANUAt3IzJPc926MTQYr3yv1gYhYXRLBT
         EQsw==
X-Gm-Message-State: AB4q+uGqag4xiMGu9BM9rX+FdUT4s7VQpGmNWgXCtSjNYhrGAJs01tgf
	KMfTEExRkC2kZ4eCPDWlrc7G1f0SXKhYekPnomIfEK2+rA4RlayhaCWBYYzu5H69QutVa5nJadt
	5P8qf
X-Gm-Gg: AZFdTZdRRqGQ3+YV+f/B9Jnn+HBjoF4Y7DQ7rM890ow9HKRRV1ZX7TWDCQzwisd5OCo
	QLmr4PnuOxi14QqIsVphwj47mAkcSmoCxIsx+r8JMUwLsqFnVp+0lNDFKrPMZ8lIz24O7LwJKei
	UAOQOVhy5bm1DCdFB699UKNEWXIdWwNeZgQwlyGomUjCbEqvkrzXkcR1lRU8J5JUy82S2fkqCM8
	cj4PeoKg/1CT5tVnzzgdgMGlFXKXoffXTq4w0gDN6P1bwRLzZ7Nn/FAjdSs/fMNp3Gmvtzbd2Ms
	U4DvUgh5Sm/UwgFl6LIsf4eWhw55lEynixmZNWIB4tNKC5B1prZkY8+aBPNFXZKnxU/1u30P78b
	GVEKr81KG/ZlFCbvLHvBuDBSeDWzIacyAiqtBny3qiKhNKzotZ/TgDU2zGqu9RJbO2c6Js140fT
	PPNeH0+f2yh3iyHYLkMDA6YnqbRRezyjBf9otZNkAupa0i6HaWjPa6vIvK+a8HvuZK/WkVLg1t+
	29zcIYsonCK77ThhqcerWVP+sK+c979zY4HgFckK/l6aqHBqhoRm5asdOe1nHJhdbEJGzd6JYxc
	7hiNjUfiOMojFKoSY/CTDR6G2WTIaKOLj1rRL3hV8h0KMJxcX4uyn0KLzwxfc80CjxVkaCA=
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr58796155e9.15.1797533691362;
        Thu, 17 Dec 2026 10:54:51 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm6367189f8f.5.2026.12.17.10.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:54:50 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Andrew Lunn <andrew@lunn.ch>, Alastair D'Silva <alastair@d-silva.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH 5/5] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro:
 Enable GMAC0 Ethernet
In-Reply-To: <9d53ad67-33c5-4626-b98e-98c86393ecba@lunn.ch>
References: <20261125130613.4191841-1-alastair@d-silva.org>
 <20261125130613.4191841-6-alastair@d-silva.org>
 <292b18e4-dbad-42ba-9f1f-cfbe2af52148@lunn.ch>
 <20261125211335.719843-1-alastair@d-silva.org>
 <9d53ad67-33c5-4626-b98e-98c86393ecba@lunn.ch>
Date: Thu, 17 Dec 2026 19:54:50 +0100
Message-ID: <1jpkuz3fgl.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On mer. 25 nov. 2026 at 22:26, Andrew Lunn <andrew@lunn.ch> wrote:

>> For v2, I will switch the board DTS to phy-mode = "rgmii-id".
>
> Good.
>
>> and drop
>> tx-internal-delay-ps so the YT8531 PHY provides the standard ~2 ns
>> delays,
>
> Good.
>> while keeping ERXIE = 0 and setting rx-internal-delay-ps = <2160>
>> to compensate for the RX clock phase (matching existing dwmac-sun55i
>> boards).
>
> Not good. Please fix the clock inversion. Since this is a new
> compatible, there is no need to preserve old broken behaviour.
>
> The majority of boards should not need rx|tx-internal-delay-ps. The
> RGMII standard says there needs to be 2ns. phy-mode rgmii-id means the
> MAC/PHY pair will add 2ns. That is typically all that is needed. 
>
> rx|tx-internal-delay-ps are only really needed for badly designed
> boards where the lines have not been kept equal length.

Hey Andrew,

First, thanks for pointing this out. It allowed to unearth something odd
about this SoC, though not really in the direction you would hope.

Here [1], I was telling you that the PHY strap should have put 2ns on
the Rx path but, still I needed a 1.8ns delay from MAC to make it work.
This was not aligned with what we were expecting.

I tried setting ERXIE = 1, changing the clock polority, which is
basically worth 4ns one way or the other. Why this, on the cubie A7A,
no rx value between 0 to 2ns work. I pushed to absurd values and it
started working again from 4.68ns to 5.58 (maximum possible)

I think it shows that the PHY on my device does add the 2ns delay as
the documentation says. This SoC, somehow, needs a total of ~4ns.

I don't think unconditionnaly setting ERXIE = 1 would be wise. When
a PHY adds the 2ns, like here, it would put us in a tricky position.

We could add a 2ns offset in the driver, so the value in DT make sense
but we would have to make them signed. It seems simpler to just accept
show what the HW needs (1.8ns on my device, ~4ns on the one used by
Alastair)

Please, let me know what you prefer, I've change the driver accordingly.

[1] https://lore.kernel.org/all/1jecec3xnd.fsf@starbuckisacylon.baylibre.com/

>
> 	    Andrew

-- 
Jerome
