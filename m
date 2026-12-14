Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234435;
	b=CNc3L/OgYLs1fDwcTp5gCKAYGBnW0htFK0h6N8q3OBPKd3hiV85pQp4FJ7H8+syhZFRc
	 NPgkHofrycorih5oQdARaKkusAKQ28bxkhWRxND+2k4RT+dr4nFhKrfGfen/I99jpA4NZ
	 lEmEAggtSTtD72KEveplHkGfwXCyfX3fOON3XK9FPaIFZ4zLVynYLNWzkfNetywvE8/yh
	 ctW0OZxffA/s/v8uET9fva3A53JMkT32DDgcze4oZjqn8d+4rMKO1KG+2ZQa7wc/XCpUS
	 E7GOU3CCftN3XVNX4o8HOJtzPLMlA7E+2UFg3A0sjcUonHYtvazLO63qZWHT0LR7nqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pfGEgRAXd8iZ9u7eAFDn4506lKNxvTfPPtVdXoanVA0=;
	b=pfeTJI5xSKIHJTzDnGOLrtbAbAJWF/aNsYcLdcHR4A+VC1k6nZBao6QcKUP9wzWgNQdD
	 rSL7UWDR6hydOOGLKC81vpw2ZaaEk4bAbjOcm/EaqMXbRioe0LQGGJ9S5gH0HWkE2tP6O
	 ftla/mNgg6pB3lI0h0DpdcHFcHu++fqdoGSTOPzvabXzi4XMX47vZ6/ELkweawx6stWwg
	 LZGbsGt1U2bJGtIObePNECo7KLb6XcvtB3dgLXzb+wfhGG7HoqyflTRwiocUtdqoMRaWi
	 38LvBmHSoJb5jvXaUaGwN7fyVVOXvuApSg/euOxfI5J84RT0L7xj5TEKDyoGvyg/tKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNMP2jgC;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38379606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38379606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNMP2jgC
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so3789515e9.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234434; x=1797839234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pfGEgRAXd8iZ9u7eAFDn4506lKNxvTfPPtVdXoanVA0=;
        b=MNMP2jgCbq9f1xwcEw/Giij2TTe+gF9Rd0Yah2Ts77q3s364Re/ifndLCxrqGyEKrI
         OsOVgIH3B3xjUUivI0236gnfcUjFST66KVM5uwO89nDi4OgjELR6BTDJ4JrPoePnWg0b
         2O0BLEeMMRh5UkOOjNhJx0NkfDUTjqSA7j924Y8PoTIkdUrDXZzv9evj6C4zC9IRDoKd
         MUauNo+hQdE4y2tV4YUGfD8XACc/1IJQCm3zQxHv1ZFpErljspG2oyuewIE8u6/IkROF
         4g89qqCzrXaCIutwilQNT1zcbeI6K45VOOVM6IFR/Y/b2i4YS7u3bTEByIz77sB4lAR5
         Y6NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234434; x=1797839234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pfGEgRAXd8iZ9u7eAFDn4506lKNxvTfPPtVdXoanVA0=;
        b=t/YLl6Z4evK8DwPJKpV4U1GzO9TGs3lWOfJbIVerUTNWRwlP/g1E/b60VdInVTgeCb
         peO12jyJSRvFURnBHYZiUWX5Dwe7Ku7WLvxSU7egnZo4X2qxdJzCMafRSVItmI17KUTa
         eNraICWv6iUeclRRRWlqF254J60vFll7JmgJiQwhmqrdVBRGDhk/aUWGDrDpNg+aRbIz
         vLTMrsovg6OEscJYOeY1TSY85S+AM2IMNRcYCxSYc0iaZflIMYptQD+RHjfLNLRK1X3l
         ZUt/2upwg8q4mNCDyTCjSjPxioOMtGqTNFf2H80SJ39opp2u30tb/otne9pPm43RJWF3
         Wlxw==
X-Forwarded-Encrypted: i=1; AL+hErFgjQzX+tOrfe/VyLO+1QldHeZvRMtfNzuwvEVVrFtFljBwMC/rIL1Ig6JRNGkF7YH0C3eCePo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/755HdUIW3gob7oiuo2aLsWSIRTm3MRnSKHDahsv/O+mqjgYHU
	oeTHaysSpJ682fBmJ2lGfV8RYTriAJo+ze2hs/D49QvIO2WpXhij+zcE
X-Gm-Gg: AZFdTZcvWANA6ibcepz8X0fcMzAtR6O3H5k5sZHZlxBvCTwlOYu1+kfF5+HmLsgPHRP
	nsYeOSvGbRnlG6xcmOATZKq+qsOvxhsyURwqIoGKL4uE7gBFiMu0kIcpZ2HsYNMEWBLzZdKPN/S
	QQePVHyWSPBrLW9SiuM6B0zlVTqO1aUm2rR8PPT8Clvc86Q0b8u05tF7qvIQC0qTdaUdrP1Vcfk
	OSrhV8NxjG29z7RJeDI8TpC7paB4ovJUYl1Z9lAdifr7SGaIalWlCvLoAp547/gQT2Vtie7A5J8
	PkWiULVdIoxm9wFVtvQ4wYfWHF5hRnMnOXYaRsnrI0gZeUsMyFF68z0KDL6LKvInVL+thF1hA3/
	+Py2f49ESnB+2B5M6mQQkDGmojXNYcm/I5eLqLmwh2AK7SrvYGVgJmZ6SW8ZS1syVpsLEKi66p7
	8pfBhNOJZkBfJhg7fgkRoA3CFeuEqN/Q033JYakvhWIOFcGt6Zsp09N6QgK+rs5pDVW9BfwQJDT
	nnQr5yghZ3O6aTB6T9BioaFSa7M0+5o6UZ9fDwZ0UGpYY8YX45VeeO+592vxZTjK1GYy8XMLgMq
	VGq983RW3sYaYq7yYHvtI87UKx7XBbu1FuQUQcu+KAA1uXDdR1rMYEwRggmyPZMfJVNetAQLb6y
	jTqnebNaruSiPbjtoek7TNu86fT3uWlvkLouHgLEvkQHD7NeaQfF0C7FHBjffmM2zOcxwgqnhcs
	ABl529tGwxWPua6uj/
X-Received: by 2002:a05:600c:4f83:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bc368b45f7mr82879145e9.20.1797234433644;
        Sun, 13 Dec 2026 23:47:13 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm8644186f8f.9.2026.12.13.23.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:47:13 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	stefandoesinger@gmail.com,
	krzk@kernel.org,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 15/24] net: mdio: Add ZTE ZX279128S MDIO controller
Date: Mon, 14 Dec 2026 07:47:12 +0000
Message-ID: <20261214074712.1277898-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <595371a9-6b7b-4ad9-985e-66f0e659f4a1@lunn.ch>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <20261014072109.1759502-16-ghahramani.navid@gmail.com> <595371a9-6b7b-4ad9-985e-66f0e659f4a1@lunn.ch>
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

Hi Andrew,

A follow-up on the MDC clock. I measured what I could, but I have not
looked at MDC on the wire yet.

The 100 MHz work clock really is four times the 25 MHz one. With the
UART divisor left alone, switching the UART clock mux from 25 to
100 MHz moved the baud rate that decodes cleanly from 115200 to 460800.

For MDIO I held the bus lock and read register 2 of the PHY at address
8 in batches of 1000, polling the start and done bits directly. With
the LSP1 divider field at 39, the median read took 29.484 microseconds
with command bit 12 clear and 29.486 with it set. With the divider at
79 both took 58.722 microseconds. The PHY ID 0x84b9 read back the same
every time. The driver itself is a bit slower, because it polls every
10 microseconds. Afterwards I put the divider and command registers
back and unloaded the test module.

So doubling the divider doubles the read time, and bit 12 makes no
difference. The old comment that calls bit 12 an MDC divider looks
wrong. 100 MHz divided by 40 would give 2.5 MHz, but the read time
alone does not prove that, because I do not know how much of it is the
frame and how much is the controller. I will say that in the driver
and measure MDC on the wire before I send the networking series again.

Best regards,
Navid
