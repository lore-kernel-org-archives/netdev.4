Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763242;
	b=VLsGFHpqEMF39Q0emYHlhKIG+mB9+q67QcBii/aOUsk8FTPYvo1O4A1bTnl5eJD9n435
	 0gy7j+oJbt3VGVaWHHIhUIp6zrA8+FuNafiyEBEy5k6WvcFA0BeLnC9xsUDiBCDZ/WHQy
	 OqcMaXW0oFWiJ6PZeYufon/hmjkz+GMCgbMJSX1hlXj2EsDPI0amqdzMplIPKPRQwh+Kt
	 XOg+keWw2Y3+fBqlii3KXGmhf/Q3QNfDiUILLgnE30GFfOyRUi7tsnINizmEoZPvH/doJ
	 r6w1c8p7O17vhJMGc+eYk+iKUwFpXLZirB4lsgxPjn+gSF/psxADEfwi1xBFm/buE8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uXTQvQU1iZV5owGCOM9nmR7YH8n5GfoBJvLhDOEBjkE=;
	b=SCWREKughLFZCR/IgZ80o6jHT51AeS8Ct9g6Qu3VUaYuto7jY6gIITs7Ds2qzgBD4GiF
	 EQPW25qM2sV6uNkCPVdX7VgZNh/RpyKBMdVQiZhcDuyIrzB4oCaFROLR1TRiq/pEdWjjR
	 whVumZlLCkR3u2c381LD4Yy5UVGDM8RfNHvrM3XP2HKQCqxSSCDioaczPLZU9kLyH0tHD
	 v3lBImNvbRI3O7+Q5wqmZ5Z8EDaXQCHSfQT+meQyubDEV9bswo4d9yycbS9AS+Kgv7DH3
	 ivFfuNIQf82nP9023eiiUY1F9SkiYRw1n4dhwR02BHClolAr4Y5WwiS/ufgRDHgfoDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jPovy755;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92D8606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 10:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92D8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jPovy755
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so2613399a12.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797763241; x=1798368041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uXTQvQU1iZV5owGCOM9nmR7YH8n5GfoBJvLhDOEBjkE=;
        b=jPovy755Y5uAFN0UtLCGSR3A2VA/hYAqy3TlReCvwFVN9m0uQPjbMLEVYwr35CHmuH
         Ol6yeyg4LPbKrzxrolK7Nx0ojToUnKwxey4zUBzN7GNHQ/YPXYXfdsJD+9HjkPy26Hhj
         jcGZqcPxmU1Ka1cyd7Y9nZZMrXf+tz+Mr84iu+TemhK9qkfXTRj71Sdq2GSSxBYqvq74
         53OokCOTGAyFu/xQ2E/YqR2vhkOa7RPOqAhfLiITLdgBf+Q+S4r4yXKdbJTTh6RpukJw
         ieU7GTRYMy/gvTAMyIV4SCasr1RBNYNlZWVPzaIjP4LUFvQwbhx110F1366yq4ul7q4B
         IX1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797763241; x=1798368041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uXTQvQU1iZV5owGCOM9nmR7YH8n5GfoBJvLhDOEBjkE=;
        b=dtU4Hl5AS1bnbyf2A871h2R0+4BJkMKDB6YLj5otFqthHef2kYQf76/DszVGXTId1h
         Xrr9jqcDiFzFbu8CYxydxzAinZrhpsQvsZQy4WR6LEU/6LLaDaQKrA4PVrfrpoElLBJ3
         69ZClBr9JccwlI5QB33/BQEWnUQ+E+TAqGHcCEoG70VNQFFKPEZ7BGKmNygcanZ0d7G0
         9mfiGI6ju74SzrpqR527iy1CYb1oX1nF1Ck/BUaVlmfhb/H8PpZl5YKyeyktRs1vny6o
         dXeDJPnCeYBZ39Sn3i/bn084bmNilNV3/1uo4MfGIDILeoWQRntCrNr4hJUolNBMyABL
         XvKA==
X-Forwarded-Encrypted: i=1; AL+hErHA8shbIviUPbwYAAs2sHJe6ofTcf6oZ/4H2K6SRQoHI5hcgILJmuY47mp2qKIYpD+saXtW964=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj1VVGZtjriKf6wP8RJDbdoqydQ+ANyNamkxJjdRnaeGR8nsb+
	ZWo4kCKW9Dyjl/2f6hjLWyR1cP9N4bjNQqq4VkPxTtWCYYrvV1YVkfTUcic16jjmbg==
X-Gm-Gg: AZFdTZfFae/pHUpCICklsnffz5w0pI30hXzXyIOKRrX41vVxc7JAb0/Ge175Z+iUte6
	F13wmBR8vWEAcobWOhYrlqjtbWs6aRpDJoRBQZJ7UuRDRGss+jXcD2eCGYjJRwiHNp5fRyM4W7i
	l5EmYZCfERs5Q0aehsyiDaozPk9MWa9shFPse7wd3vJE+yWRSPEfsX6c6Lkq8tqoPkb6ZXu/o0U
	wVlRuS+dCkmfzHT6EI2jySE0GQPB/oAsJ+ltPylVrER3Y17pd8FxFeKrhpx18Q20MljW7zEarTI
	i3tzWHgnql90CcbvBlCqiielmd8fsg/ua/WbaXFYJGjwxBD68IidsVY7OVWpvI5dC7nMExdknlI
	T8mcJki6cNf63rb88B7OiN3wxggYkDzDz2AGy2SiUBH0iN82twUTF1cxM4LrUc2+NUJAK5Mnfih
	NIi2+PhqTqvvU+loYyIFSVH/aSS/cb91iDPklyfh6ku6QVkSfsb2DKR05J2JG1ZA2VkL54vgMEj
	kdi8L67kYwASH7ROwYcFW7ZO1jfll91dt8BDgv1GN++1vDHch6JsjEvELPIz/TPDr4yMTGfRTWq
	JByPCtmrcWiXALVCgNIrcwYXfzwIS+RoIEs+tQMGnJkIWgjR1S21ChAiC38gSxGPjSvsBAepwVT
	jAqoKCT0m7fm6FB6fESJExHGN9pyR2gvrj7ky5ZCgjKO410eq3E0pCel//QY=
X-Received: by 2002:a05:6a20:eec8:20b0:411:1fb3:5c7a with SMTP id adf61e73a8af0-42cd2a6c542mr2266360637.65.1797763240957;
        Sun, 20 Dec 2026 02:40:40 -0800 (PST)
Received: from cantal.lan ([58.136.75.69])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a28bsm3090133a12.7.2026.12.20.02.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:40:40 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	zxyan0222@gmail.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	rohan.g.thomas@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Ahmad Byagowi <ahmadexp@gmail.com>
Subject: Re: [PATCH net-next v2 3/3] net: stmmac: xgmac: enable the timestamp interrupt for external timestamps
Date: Sun, 20 Dec 2026 17:40:34 +0700
Message-ID: <20261220104034.2151799-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220015822.1754064-1-jjc@jclark.com>
References: <4a155a3ff6cbffc68709c086c96db8f2e6f5993f.1797505982.git.jjc@jclark.com> <179772744651.3147.18070904436086263491@kernel.org> <20261220015822.1754064-1-jjc@jclark.com>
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

> [...] The close path is existing code shared by both cores, so
> I think it is better fixed in a separate patch.

Ahmad Byagowi's patch "ptp: shut down enabled unassigned EXTTS channels
on unregister" already fixes this in the PTP core:

https://lore.kernel.org/netdev/timecard-ptp-core-v7-resend-2-6bad78c9-ahmadexp@gmail.com/

With it, close disables the channel via stmmac_enable(), clearing the
PTP_ACR channel, STMMAC_FLAG_EXT_SNAPSHOT_EN and XGMAC_TSIE. I tested it
on Agilex 5 with this series and it fixes the -EBUSY on
PTP_SYS_OFFSET_PRECISE after ifdown/ifup with a channel enabled.

James
