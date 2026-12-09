Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804053;
	b=0yXfpjlFc8HXvcJOafBYOZ0PyAeUevFkARYvNaIDRTA9PQCcvq0gDUVq7bOgZJwfKb7M
	 Ku5kJC8gKCVNmdW0zz5SoDioMRvQ+xrv+R86itHwI5Ik6sSwva7y0mwG6PddbjDZqnpmR
	 Tq1UaJNFcsi+rheQtAbzHbD0a6n23Cs4TEGAdA+0Ya4pQv7r1nX8xv9hQfHMSFyGmF5rJ
	 hizRNzRYb4i07i+wT5m/oYXBEAVKFrn5jjQVpAtRbiKEqqvzE6v/c5JLq+cL/YF+QNy1U
	 8izooBfcOcUSJ5I4w7+6cSYMoNhK0iayuWGdOWiwdJEUAov++VhhJ3VQwJujLIvHh1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FkVR6AiQXvLsspN17oTfnj5YGZkI0CUpU0W+ysw12YI=;
	b=kDN4sO9kf3TUwes6D6LJjTAnOXdbjDo2f2/I/uFVOhlE6RyoEW376TLlk6mbc8kGSXkr
	 GrL84H64upL6uA/258wzf9I3WGWbG5XKDdLBiJbiRVwWubgz15yMybTFXMuOwhbhIVHWb
	 +uYdgX1Stnm42oKRRInNPicQA4BtN2Uz0LBmNDsg+Ql75gZc18ESZQ+pHm6tOr4Dbu9ny
	 paZ2y0WYXj/WsUTdwoDKRTjV+jd6y6BqiOwCNIK0sjLnldf/Tt3g6fW1YaC+CR4gUTJqg
	 SCcuiSZ5sPSR3P97K6x/cNiF3/IFOWSwzcxz9RLG13tkmrAys5YK7i4UOat5vf11d0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsvUtxvy;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A8C606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsvUtxvy
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso757239a12.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804051; x=1797408851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FkVR6AiQXvLsspN17oTfnj5YGZkI0CUpU0W+ysw12YI=;
        b=FsvUtxvygXn1Uo6EgGdLh5uXApSRlfCl2EUKXwTvluHAAEeR9rT8GiomOjHxy582vX
         tSLqxhTF7SioC2vdckyC0ystTr76M4JuOMUe5Mph/qwD1lDySKJdbANdCSY779qayoo+
         qeZSP1OzHD1nzgBRDnmVfqMwG2bj34yATt5yy/EGZRQ+kKigRHx7idWF2hhkQRs97dd/
         EUDLXJP9kUCS39fqhtHVYo+btjCgl6qRUskbukeRLM9MkrCTnrpOSuiO0bhpJTRgjWKS
         gv8cT5XJIvqjB58De0Y4p/Dd58ZetdetI9PEhSLh2qZHLGwa5jQEvvX99rjYOCuG96qe
         uF8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804051; x=1797408851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FkVR6AiQXvLsspN17oTfnj5YGZkI0CUpU0W+ysw12YI=;
        b=QLV7RJF4LWY4DjXYIvhYnL4x/ZKdMS7JOpx/gBBaclefbL9gYdlBInQOnto+OfthQh
         43+CE2opTyPdVVQPCgZF1gOIYah3hvtpmF9UiOqRjc3c0vijA8SJrrr6wwD9MOjYH+wg
         ve5fwcahc9EEEaeHYgUCZPwHvc3EKrhqd0ExN9i1zMHpbgUMJ/MIYNoZ80q5S+igZBS2
         wKsg1s6TosngnSQ+Lurj30iNXxUP8MWtgnmnt1xTOxoIo/b42lT1T+5zUKj2nMkXiz2Y
         TpBnz137Ku3z64Ibu8ElC3I2Kg5yVcE9tLrhm56OcJcO+hG91uLElPJnowuLQwGM76D+
         B99w==
X-Gm-Message-State: AB4q+uFAVm2e59x0W6NwzQdmOGgpo/a7EiheQVRhxWVT+8c5nPfWMK55
	KJ432l73IsimmvD/yheRaCjn4kX8j+RdWwJItjccG1vcHqHwgoChfjRv
X-Gm-Gg: AZFdTZcPD6DUUWyDeyMtriTRytburthjPx9dSf7x7z/7tzrm0sLAgjeHdqcUKAUbOsW
	CrlkSsn/N2+TL8p9Qs2h81s6/94lbn2uM8qGovUTMj3tLdYK2OpdmT3EX1wpB0/Tum9rO9hpBiT
	Im5VGz6Y+1JL2ziR6rDuvqcPTGccIA3eZtMyb9eVdRfLulogKjxHqnApVp7A6hm+LMgRCbL2ZJ5
	8LCW8f0UhW68vWggpthXEtsn5gKIEnHYIoQA0d5RuevDVt6p2lqQ6bQD31MZ0ITubbCcNQeuApF
	2tKVNyK1ka0IF1twlV6DwuVGG9vUL3TWM98/Cs7tHCCsBzkNky2PZq0Bxq3wpVt7OEOKcbU8+7G
	a/RZcGMbl30NKs3b2JBW1NI87nt4apKMCfVwHeeAshZkp2lv1WTgfknR3Ghjez0gXqsCa7i7jD5
	E8b5Xwwlzln/kBS0BbxZP2XOGv8G/e5yHOl4Qfwpw/XoyE6xbYLftVPMSzJR6yBhUpLdZBOSOxH
	xm/jQKqN6aML8g4Dz5RWbe8taMeOU8BayfZH4jQrVTbaYbdcTjVLRirTYay054l0QYEnMp43MWY
	TVbMjECWB40WskNOyh2jc2FkDA==
X-Received: by 2002:a05:6402:a6c3:10b0:6bc:4863:5712 with SMTP id 4fb4d7f45d1cf-6be65f5099cmr672528a12.21.1796804050789;
        Wed, 09 Dec 2026 00:14:10 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be666408e2sm486487a12.15.2026.12.09.00.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:14:10 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Wed,  9 Dec 2026 09:14:04 +0100
Message-ID: <20261209081407.26294-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2e1563ab-3833-4fa9-9ae6-341829d9516f@broadcom.com>
References: <20261207221352.64396-1-wafgo01@gmail.com> <20261207221352.64396-3-wafgo01@gmail.com> <2e1563ab-3833-4fa9-9ae6-341829d9516f@broadcom.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/7/26 14:31, Florian Fainelli wrote:
> This is a pre-existing thing, but the GPIO could presumably be on a
> sleepable bus so we might need to convert this to
> gpiod_set_value_cansleep().

Yes. The reset runs from b53_setup(), so sleeping is fine there. I will
use gpiod_set_value_cansleep() and msleep() in v2.

> I was concerned this could introduce a regression on BCM47xx systems but
> those set GPIOF_OUT_INIT_HIGH and using gpiod_toggle_active_low() does
> what we would want.

Thanks for checking this.

> Since this switch is likely on a MDIO bus, the MDIO core can already
> claim a "reset-gpios" GPIO, can this conflict with your code here?

I think no. mdiobus_register_device() only gets the reset GPIO when
MDIO_DEVICE_FLAG_PHY is set. The switch is a plain mdio_device, so the
core does not touch it. mv88e6xxx also gets its "reset" GPIO in its own
probe. On my board /sys/kernel/debug/gpio shows only the b53 user.

Sashiko found two more problems in this patch, I will fix them in v2:

Thanks,
Wadim
