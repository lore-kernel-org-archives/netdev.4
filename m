Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199153;
	b=fxDDNZqFUZptwvnYi3Pwr4Y+eqyJYfUd4M21ORtFN0PRNC4dY0pBVxl3RQClC6UGevYJ
	 GRYJxFe/hd8l8EdWrAAJ0x3CYVeSA7XAH3tj7YI3V+HKXvj1COYYL53eApeA1Z8AW2eL7
	 NoIMfdfPb1rhd8FfAsjhpNuKQ+sW7i9la2ooflEhGSJdMY4skirRMjKlb/ZWdyFeEMLC6
	 QM7iqmnrckxbMgseabonRIKysWET0wPJ0GWk0ZWAEFGuy0B8KxUPPWSLPTPaAtT4acr/V
	 34yTPl7Dk8HcRTLtM2fv8N3lUL6VmvRB4+gO2zEHCRVZ2lO6pwij6CKigRBB3FSznFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199153;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=As3DIjt2hUUmeowpYvYCKEf2gS+wntq/heT232Gkf1E=;
	b=DR5kzyLG524adYJI2YQ7LPTI7IPHTxuSQ8YKypEPWfqVxi9r0VFSnwq0IG5HRV3bve2u
	 jRroYVjYlEy7hW55z8KhH55bZeg5U6Gp+TyZB+6x0Srlde0WvjmgWXinq/Zm77NEqH8yB
	 4qJoUv4fYBW8HngHSbd6xJIAWkGCfzfAnnHqNQX0ODBlMQ21U9uVSSzkLiFk5FZwNAyHj
	 G032X7LMsqqIW5Tvg4VLkQqcVTZRbXvzuFaoaGFII7F/B0AWCyoYsjZyL9kslDP6rZ17g
	 LBJQW7mDOMm0MzD0KKoC2mq276Uejd9sAjO+0vvDXyMoU7Vtk1HzXkm2jxKZZQaiHkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78828606A32E
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 08:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78828606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-679aeeddc6bso12680999d50.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 00:12:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199152; x=1796803952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=As3DIjt2hUUmeowpYvYCKEf2gS+wntq/heT232Gkf1E=;
        b=qRXOZ2BbUKEuH+g+eo4Gh+Fm1V+tVAGGEu7AQgu34knG/U1hl/1T/EzHi6fEw6TtoJ
         Jn4Aus0kqm4QiVZMOK6Dg2D5RbZFvh3yj70UZBPqsrmAPqRzpdLGowYGPRtRCj8HIf65
         il+Fo/qBzJWIOqnZ2Y8tLZvLqdAAEINLnuUa1Ghw/H+8q9oaz3TN7nCUXJ9UAKdUnEek
         bC0r7I0UmhGyMPMg++w03JXxmz2N1v9Vx68HaQftsyGT6FOtVp2GxpAunl9hbMb8w2iY
         l5vkaBz080W6yyOWAlsGiV7sKT6teZRE988JXMZTZeHk/5CWwgqVVf7X3gSWAW27v/nP
         2LkA==
X-Forwarded-Encrypted: i=1; AL+hErEnVU91E953TOjXt/1ur3OWB19V1wkS87cL46dmcwXCqmSljfHYWNshCWXqAA0+vRxmjRIGU+Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zMay7V7Q389ZUCnjQsIHHG6l5TZ587F7D3ULI/dpuX9M2wjvq
	TpMFNEkQv2x4H46sMYpfUufsBGzw9k1y7nUF+t4u6mDy6+zu+bgTz+lr
X-Gm-Gg: AZFdTZc+2Bi7uaEEBCi23GH7zKfBDLmvT0mh4C+tyVPVuxKnJ92ETLNKYHJh7lGchDU
	arHjveCW+Fe+IHPjqHn1hIhAEz7+J93LFJjsunvj9k4QOYtNba/sWbrU7kFbYQiqzzbY10xmC9E
	FXXtClvhr1He67JVvoL9RbWtHN+uq88WWEdyZa+utZ148xsSNmVR1uf5zG+M98ImmyOxUuwcird
	UYeFa+Hf3M2renOqeB55cUoB0RnTeWyJRGY1apmXs4jmKPja6+AzIt6t2DmbYGadgifNXyl1jBv
	ZArNsY4RC5QGUlRrM7v7RYsVUgq861CVRdIX5VjcQInIWxSUJPm+po7Yo8+bXs9gakMzuyN70hL
	obv+UvIDIJK/vrmwfvRrrFdrVrQwLW1W309NTnVap22WacORUIS3YDFSBnESJNOob5S+ocKzZSG
	Pv/J0x3D6YrHxMvFNAlWS59UUWzkWrweTcOcKRZnUdk3sMXugi8TaXvKcJd5Vwmn/+YqHME1Ckj
	tyzSG2McTCaMdI9DxTvmE9BG3ySPO5qCMvE3yCP1RV9MmACY3NaW+i3sDGLxElwdyvz1KQREVEW
	om/PNHuNIADPO002xUg12Ur7fy6+CCfj+FgKDk5JrJ01PInDMU/DMgcQrF/TlHiRPk+b2pr9IRg
	5B/f069uyvDgji5vj5qbAuBkB9eG9Nq4=
X-Received: by 2002:a53:ac90:0:b0:679:a4a5:10c1 with SMTP id 956f58d0204a3-67df44234a8mr13446570d50.22.1796199152532;
        Wed, 02 Dec 2026 00:12:32 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330d552sm17711429d50.5.2026.12.02.00.12.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:12:31 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net-next v2 3/3] net: stmmac: Add Siflower SF19A2890 glue
Date: Wed,  2 Dec 2026 03:12:30 -0500
Message-ID: <20261202081230.6455-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-245015@kernel.org>
References: <sashiko-outbox-245015@kernel.org>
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

> Is MACH_SIFLOWER_MIPS defined in the tree?  Because that Kconfig symbol
> does not exist, it evaluates to n and prevents DWMAC_SF19A2890 from being
> enabled unless COMPILE_TEST is set.

It comes with the MIPS series [1]; until that lands, the glue builds
only with COMPILE_TEST, as the cover letter says.

> Does sf19a2890_gmac_set_delays() fail probe when CONFIG_NVMEM is disabled?

It does. v3 will treat -EOPNOTSUPP like a missing cell and keep the
bootloader's delays.

> Should plat_dat->has_internal_tx_delay and plat_dat->has_internal_rx_delay
> also be set when falling back to the bootloader's delay settings on an
> uncalibrated unit?

Yes. The TX delay line has no bypass, so v3 will always set
has_internal_tx_delay, and will set has_internal_rx_delay from
RX_DELAY_EN as the bootloader left it.

[1] https://patch.msgid.link/20261126-sf19a2890-mips-v3-1-1f808d38ab37@telaak.dev
