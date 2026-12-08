Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695772;
	b=Gkct0yng7AP+G7273Qf1CWkvXRAGogiK3OZqoJoXJPyiUPBxvXGwaV2Jrh8zl7YOJhX5
	 HcbEJ0BLwZIGoNHF2oGn7WuFi4sXi/5PSl/6a7N8e8fvHpp+tRIJcbleHyNj1iwOHsviy
	 WDgDlScEfHKPggxq+wuK6czj9fRWmDiDKexqWPwUg9eBMftiyKVUBmhPLpGDCWovjOA4R
	 LhugWPtVU6RRF3D9hRqB6ZxPY/DcTr9XP18du/ln4R+KjtTw39xDwc5TFpbYPqBDtk5cf
	 FZJEADFt51kjqgtd8sFZr2BZ0orskCeVruQf4kSYdnWzZU84TYboGjpQJUg8L/j437g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/MQ+bJB735T1XjY5OKZiq3recuUj91X5JcKnEylNK2g=;
	b=ldhzGhHzI5IgCfT1yOyOr5220OxtFf9QVcHT88FYi+vTAiobLHdw9aR9nn8Lmuuyd2bt
	 qJgA+IXTuEPyTWUBnhwP8tjZeezMMVF4wpzJ16aIveezfpI7+CravgKDmcNmYOmd6CJf7
	 zqVbjlqMyNrV8Fn30apMMFMpNR19SbymhnV/+0RY3aoWQQ7z6WiEFof+CXxeEDBt0Vxsi
	 WD1puMadAZqMBxRlULEuRq9HzTAcjl/Cu/g8a/WejSeIEB4VSQWKGBGOMILEmKA76jzj6
	 9a2QNfddYdRJrKTcwYUaOE6n5UYpfXc2XR8ol39dtuvFrHRVzfz5HB9w/gGJ3XFjBEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfpBYzTi;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D67C606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D67C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfpBYzTi
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f03f3631b2so25189395ad.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 18:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796695771; x=1797300571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/MQ+bJB735T1XjY5OKZiq3recuUj91X5JcKnEylNK2g=;
        b=XfpBYzTij3bVNfeJ8cW+PKCaB6GMXV75Ndc0Gy+JWX6ca4rVo1bGYyMkoF+s9bxyEb
         4x2GXK1rRpdeVz9Ei03ZbDgTb0RC8YUKeP/IuBzhUu7JfuifwbNmG34BSf27BXVsA1Nu
         J+gyeq5f2lG4MKWtNldsXqdO8dlf4t/s2dq+XCBdnaq8S8FRqC/Rv6ChZAwpDvKUHfBW
         uXNS00lQW+OxZcjhovu9Hm7oMiDU8K3F+vvcYc01Bjm9gzEUdeZMZFSrnlyePFxzW+eO
         nzLqW012TG2auaiQ0Rw4Ly4uqPwfdOkHt6NPDWQIBGJ5KWurBEKuo4TsbkBue3Psui81
         jxyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796695771; x=1797300571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/MQ+bJB735T1XjY5OKZiq3recuUj91X5JcKnEylNK2g=;
        b=Df0adqI3VJ8TJxHXVhiCcXmcjutsnTlBJd8h4t3yNIBJj9L4vR7215zHRq8jm13cA0
         RZeYtJZQnx4QPCY8TmFD1nZBR/v9KODgh12h3Gc+wumqHcEhV9DNW9trSMnYpAtVESEL
         aKq0C25mRuWhuYHqKHx3aPeDXvgxUQ+GLo4+e0XnOzNNdSFuWINtYl/2u5ImO43Px6+J
         oEhafIf+d0DYW72dMLhvEpcMXGCX8IRJBjwOsXZAiHD/v/21b+XWRJMAiiMsrbtoqVtD
         F0kfaXZKfNG1hc9KcUIRu01qAsi11+rpZDff/wlmTOLL1f48XoUpihPdwYlGIz+SuOZR
         N/Cg==
X-Forwarded-Encrypted: i=1; AL+hErHCbXo5yDwI9NCAOXEH4ayKfGvYe340nkTZ7yo1obw8u4b/ZN7Lr+Uu7baJ0kpmbM3fIiSTHHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRB/grxuvxQ9Wy+24S7KMrMoSGhxdEXjWTwIM7dfthVwonm4Kg
	J2w65uuAzn1jLyDYWg/pdPBAEKDymFclMmgJhQHcCwhRsweIFTZh4s9e
X-Gm-Gg: AZFdTZewgHgRLEZoJTqNu8zK6aSdPKovcI67vOU5+iEHtKOqmfc8zx0w3vonx+PpLej
	l+IsP8Xh15ChLz1cLrMU5d1z57igfGCaV632XYgGVUnjDemU/pfpEYXClt90E1yJnHKiyewYu5Y
	XRLmK/w/sSexe5H0C6arZO7vyCjvzMM5oQG0tVEmAb9WbbCxW3k/8eHj0j/W5UdaUbGOXiSQoZ7
	odS+SUHY/3EpK+Lh0B1izkH+cZ2hPHU36PbgLDTup9QNO2MSapRe7r+1Pbroz8xbNwbWzHn6E9T
	bDTkvnc0neJAtmuYa86ZmRkI/EtdsNG85OEF6fjaKoDyeI4oY9nIqEsQUVPox1ysOQOkStq+kv4
	aCXsC/lYmGXfEYhBhXKa5OA2qKIgK9GtIPzV2jBXbcEa6upgXOmYU//lWrevnaH7CxP8GWOrkaP
	JWuy+xgFL5pM8jcqR1K8Y1fy8mEvtjs3CiCjD5aCmJLL4qP5S1KgjqDiRhIMX2pd8tL+n9B0nuA
	k6BSEdbpiLMKvws230cAHHqNldQCvS0ZUE8lCGPbqGxr71mQMCjpKfD0GSmdY4BFC4whHnaLrD5
	D0nA0tH3yfo3LvJgXSZaxBKUFbsHlGs2cnA0
X-Received: by 2002:a17:90b:5292:b0:3b4:c0a:9b01 with SMTP id 98e67ed59e1d1-3b5e0622d37mr9166056a91.35.1796695771431;
        Mon, 07 Dec 2026 18:09:31 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca72sm1637606a91.4.2026.12.07.18.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:09:31 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Marcin Wojtas <marcin.s.wojtas@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: mvpp2: clear rxq->descs after dma_free_coherent() on init failure
Date: Tue,  8 Dec 2026 10:09:19 +0800
Message-ID: <20261208020919.4118290-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179652651620.3307.1355683994831636144@kernel.org>
References: <20261206030518.2273300-1-0xbeac@gmail.com> <179652651620.3307.1355683994831636144@kernel.org>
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

Hi,

This issue was found by static analysis and manual code review of the
error-unwind paths in mvpp2_rxq_init() and mvpp2_setup_rxqs().

It has not been tested on physical Marvell Armada / MVPP2 hardware. The
patch was compile-tested with W=1 on x86_64 (0 warnings) and verified on
v7.4-rc5 in an x86_64 QEMU guest with CONFIG_KASAN=y and
CONFIG_DMA_API_DEBUG=y by exercising an XDP registration failure in
mvpp2_setup_rxqs() followed by mvpp2_cleanup_rxqs().

Regards,
Yuansheng
