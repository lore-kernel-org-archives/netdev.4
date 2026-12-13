Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188368;
	b=meJaZ2u98SN7ojhJ75p4yC+0iqM8QxQH08JlBjsZ7IRYOKvtoWAU6BiDmlh5hSha7SBI
	 VgT/LiUtmSBGauWCeU/qsLgr4Ru6x9xhivhhOVJ9R9OYEtuJLy7iTTcWDjIt9lL05vlAt
	 n4PTw/O18R+jXh+Q1CTBXMDANO3xFAjjM4NRReLGYJu6g6SjiOOfHETpIpfZCJMVtHpUX
	 Mt4QtFRDjSyd7rYkfrjBgnRcjctivp4IWA/DO8i7XFfboyC8QEm1bUnnHU3hZsNBCCHPR
	 Jz/myUy2a6Bpw1R7hH55NyppYv9/J5Ju6DTC6WpVbe7akBylfnql+Qlm70P9mYc2KOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=rVPkngx8dLokngWQ2zAuXtajI/9THNKDPmQ/3kF+yfc=;
	b=AAqTYDkY4paDZDNJJtsDU37GGqk5ssTNIyk8rib/+niFdsF4ZjSrIZ3xTU1crJzwxXKa
	 a4heMWeu/05dHjLzFby6EA8A29699t5gXXzanIs1B1eRK9sdoQ9XC5L7VQlO42ruSeWoM
	 upaZiZ3WhKUUhAdypEBbZVilGfRzVCeykRLEDptLHsZko+Xj9GKaetxGLllVKnp0uF5or
	 CJR26eGRVaKpOX8XTP29uy4JJ0m3LctZwwx3MqEN1/r1SeTPS69pEYQ+PF8l6OgtWmKB0
	 sEo4ihggIFD+dWiOhgmRhU7Rg+pn3zqEBuRT58giNKww8I7RrhJ8nNBdcv6uc9oZoDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdLZ3MWc;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33F3606A330
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 18:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F33F3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdLZ3MWc
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so11133675e9.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188366; x=1797793166; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rVPkngx8dLokngWQ2zAuXtajI/9THNKDPmQ/3kF+yfc=;
        b=DdLZ3MWcdrmw0lOmfF5yCvsm4E3pAsAlu4OCbBVk92hgB2kPApqAvyQqCpAd09IdSC
         1LXlDb0gI7hAQLejpLYrBw9OqDkXWS3iFa7FshM1hbdeTTwe+nlvntg6AnJuyqBiOxM9
         ltls9y/hOZT6MxDoC+wz+WnMql/yALT01us1VBebChkgST7ndFCdH5bV3GXtaC9cbMDj
         sbOcrxbaNsvKRo4ZrrEizAKiUQEGh4TW5JN7YYB3elIA/SZjS6IwJDQAK0D3+4vyDHc5
         UQrSiEgHBRFU7vRqEJ7u6VWRsWb02/BiygpraqyDl17QDhs9S2YYk2cN2qIVayAWEPP7
         940w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188366; x=1797793166;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVPkngx8dLokngWQ2zAuXtajI/9THNKDPmQ/3kF+yfc=;
        b=ejAeqohxdkuy3zQemwWcGBfONpifCQEzq+k2z7LUwink4VivZqV0WuPu+VlaYdCU7r
         hikKbFENe5iSzhQKbPmOPvUW+oYnCAq1LWDr1ctoPg0q3LkLNZN3K0EE282hfAIepU+Y
         bveVfxB15ToJKtmvuXIRbuXzN2KogRgYH0bPIx3rZb3BufF1MXIKcf2hk2nW6OxgpEef
         M3bji2FFGkXJjiodhgW9b7pjHUoExU4LLs3oTjY5BtMUth8k02KgkxLq7NrmsYwySOqE
         hJWSCauPDExYBJWUISG4Odzj6PZeWq66UHrspE2J6Tg6hYgf2MdcmXeEFvv53ZQmOQOG
         2vQw==
X-Forwarded-Encrypted: i=1; AL+hErFrJxfCtXqdM8TfvZiLHYy5iukGVIxTaQ7ZOb65fJSe7JfMO5dPTj2HPau2UZcRxU/mbLD4G58=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mcxdbZogOBeuhsgpGsB28OBgbqVukD5vQ9kyZ9RuMthD0IF5Y
	hFKtWgdWZwCmABXFIwiuc3c7tg/1nTduzLPqyerm215gj7XIilwgw0un
X-Gm-Gg: AZFdTZcJZjyGyRvVv8qih3R2H4EWQ/NWazDLuLtjq7GMOh2iRKr9xCM32r/vnR/O4kQ
	bKyzFFrAB+F0dIs7D2gtzcEd5e2Fqgontd/Z4VuZ1r4Y2o4fum83e8T+R1d0tLcjOqgWv5q7mQ+
	w2rCj01mBW0KNqLPDTkOLeMwJwM+Rvof805fL+/1n2dd500h6SPPs31aegajRn9GFfuOHx1E/Gr
	WtBW14tCyOhmfDoQ1iTbB75W1HRPAxqhh0ZQWKZ2dXqjsWrbVdP66XoTgLKoILGz04C4ltlR2Ao
	t4rEPc11ErcwJZHLjFQ9cJCRMhQQ4bxH/Tte2odgJun0JWxdfeVV7IiqfE+/zVUp3dwWmdfTR83
	DP6OHHuaj/p2mly7IVwo0XXp3iGssQOJsC19cm+mXVAhWKzKO8IFsy8sG8dAz8hh5EflJGtydq4
	tb52GE32IHMvPbCr/ZWMdZSfchj5YwKHIGmPZZRn/mgrhRFCavH9kXT5APk9y7P8LuoqxkxZqeQ
	Hd9r5Eefak0Hw1u64Q3VLfc6bjRSv+9rp/Db50qdKuPREvt/8QYI2jbITnL2i0EdzVfQugqIP1x
	pgjWy8/b3HzE3ezdjv63MlsofxrAlb7p5IPZA9rwe42bkoQ=
X-Received: by 2002:a05:600c:3c89:b0:4bc:21d1:6aed with SMTP id 5b1f17b1804b1-4bc34d7db05mr87243315e9.24.1797188366288;
        Sun, 13 Dec 2026 10:59:26 -0800 (PST)
Received: from [169.254.83.107] ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm205143825e9.2.2026.12.13.10.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:59:25 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Richard Cochran <richardcochran@gmail.com>, Yangbo Lu <yangbo.lu@nxp.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] ptp: Protect max_vclocks reads with n_vclocks_mux
Date: Sun, 13 Dec 2026 21:59:25 +0300
Message-ID: <179718836516.57444.7265330551565884359@gmail.com>
In-Reply-To: <179717477469.3294.14679036407955328105@kernel.org>
References: <20261213150739.916-1-kerem300yt@gmail.com>
 <179717477469.3294.14679036407955328105@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 13 Dec 2026 15:12:54 +0000, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

- Discovery: Found via LLM-assisted code inspection of
  drivers/ptp/ptp_sysfs.c while auditing n_vclocks / max_vclocks locking.

- Runtime status: Theoretical (the unlocked read / TOCTOU race was not
  triggered with KCSAN at runtime). The fix was tested in QEMU/KVM on
  linux-next (CONFIG_PROVE_LOCKING=y, CONFIG_PTP_1588_CLOCK_KVM=y) under
  a 4-thread concurrent max_vclocks sysfs read/write stress test (1200
  operations) with zero errors and zero lockdep warnings.

If a v2 is needed for other reasons, I will include this information in
the commit message.
