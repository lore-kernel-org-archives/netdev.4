Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254386;
	b=jSqsjkxWJywW/BjEdsmdjR4mE/WHzntjp0WqDGp2IDFGGDH8G33bUM07XnngC/Dn+3e1
	 TtQbtQB2+BnLcTNjojLhgYrlK2dT4uKq4mgmDsUgIK6WkG4nZYhMtI0TwYvIP+xDGWarZ
	 CKF4wTLk6SK4GZ/AGoObGvHlO4NAG3MUVRjPXeuUpOAbWR7cfoLbi7Ahr96/tG/OmDsI5
	 pxA1pW1vVFUkYyMl0LjsJIMUFSNGBv2b6Znd1BP0Jkxp/nmCfJKrBrCn5s98UrbTqsPgV
	 8LwqDDIS9fHMlxyj3ezkxDQp3mbg3xRs5hidSw/ppA2q1HcxPthLexmj1xguXHoaA1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V5yRIhLDBtFZcEIraw5t6Q1ShLPZAAvG/C/vQIFCR3c=;
	b=ZILWzxFhSo+mFLh0FqRtn9KNW81drKPGOaGLMF4mIO6jCSxldspxmaSSNZVHLBkrauvQ
	 TIDwvpluapj1JJ7iSgudKoY/eNujUJJqN0jgxUAMpG8G8WYIZnnXdwWppoCl//L7bKI3U
	 qENvXsgAPBFeUnWd9n0p8iCugUJ/ovMS22598mdvTigLFxT+szlyx7C16JmjEqjAYqy+R
	 zYwGPejT1tb5AU/V8jDLZm64WgNUpv+AcH8oK6GOkhL2XUpC9NoE3gI5MeCpq4K+11jGi
	 XC8liNpUkiCaraZwVWtAkOoBl6WHTbsTEdBFqxi1Tp9vXUpdt1QavubwvtNEnFqZ1Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DQs2aWCj;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5A5606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F5A5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DQs2aWCj
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so1506261a91.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797254385; x=1797859185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V5yRIhLDBtFZcEIraw5t6Q1ShLPZAAvG/C/vQIFCR3c=;
        b=DQs2aWCjJQOPO2aritPdW3Va8Vzv0aB6XNJalYxxwbe4NyFg2oGJOrm9DIMAh3qD/4
         QSakocJ28RhXmtvlcH8R5h37fS10QCqUZS0pdlzxrnXghpow9mNcAsen7kCke1OnNLTk
         JocyDDyWHYZSw4ne+HfuYq3S8XCyEqy4lNd/HfTMzFHsBemsEho235fAaaAzBlaopfMq
         a0pdl1shQfyk4ZQRodEd2uTkjjt3su6nY9CzWZ+Dn0S+JdAIBTE2Ws70cIteHEzyUuTa
         UOGh6ZV+KBQn1JR7Y96oPsHhtJ4ut4cpmC3aHWFcVWtjCW/LkBVD/I63dkd6/uMaZZJ2
         1DDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254385; x=1797859185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V5yRIhLDBtFZcEIraw5t6Q1ShLPZAAvG/C/vQIFCR3c=;
        b=x21fTBIa7K90o9uFeEy0haaOPprJwHa16h2+zAhm+fp9qgMozid3SXzqVLWfFinqDY
         pceql6R0xwazVdy3heDRCA82Q7bzzy12LEcv1DXS7B0DorHI/eUsIscYN6h3PBNpqVJ6
         hJ+sVHVF2w75kEZA1o+uBMlUUGPMKkgSV9E6W7lzXnoscGM3LlGTvdlka4Aicb1RUQCk
         p2g3rTbX9hU/6L2vhx0clTuG4b/2swyENjkQrg1CLY3P/rM+/iIodV/MGDw4RCwsZVYd
         uIL6J+JHpvZFvyNQCD8lsQ1ryZ6edFliyjYYTo4swJPKSBBIzXtAB323yoSdAmLz+LQG
         PIeg==
X-Forwarded-Encrypted: i=1; AL+hErFY3RXv03lQ1yswRYIPbqMLN+ZvP8/OJCPFVt1/y9tR+5RzezYHbNwlSHxZ0LMLQDlIqwuZhfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8a4v74MabciRuthbn/DCXWWKbrTyEsd1Ss5ydXZzeyG4PkgUi
	GnLBnWo75Fv73ziCu7cBVpUuiu8CDAqsWJnP7Hbe319q5UqbeDUMUYwUqn31SjUwKg==
X-Gm-Gg: AZFdTZdBlFWVghV/ukAGI4vvU6eKjYyLsPcn3m978DbH2xktVvksx91rQ87FBJV2Q0o
	Hb3UQvWvhRO1y9C8PYWohK0sB99FkWtHgX9jXS13y03eWzLqiEJQY2f+pVbsy+sGxxzqWISLrsO
	/sNGsX3iasMcGm+j56K7nNAdy+j4YB3/HLMOpR7qXQX6rVlwTfoYesWPY+2gt/VYypSAWqieBXs
	q+IQaeNL+VKhhwSJdOZQRBkjrIEgJ4DwDCOHGOEj154qTMbJUkNJvSXoB/GuDybG0TtzYMLJT6e
	qTalZTVEW9wPNdWl0Du8YUxg0e6F4hM0jkDfho7P502Qi3Hd71glwwEYTWYvpEMR8Yiit4OYLhB
	rI6fbX2sx5/vhNJTqTEBd1TPNjXFcfhGR8G8oVQQVIMQbI0yICHPb2xdbcYG/JAaHzi0k6zosBw
	ODCXOyf19xck61HgkMfi/C6FJpVx3a4Vr3RUzGl0iMkWrmi8p3KJNg7Wkcmb5FFmpPPjgzLcUDd
	PWVQCK4EzlP20OIhgY5SbWkHMtmsrYNEThF0VnaQKaT/zTP/e7CHeDgweU1OjNw8BhEUeSKRtuS
	Bv6Cy2tezfdLnWD+6VU0y8hlyhKj+tncPSfMOHwwcDHFRz0YkythsaMBfLza2dLKeht3Ywem6V7
	18l8x9Qro8ZP+ns0CeFM=
X-Received: by 2002:a17:90b:4d01:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b8e0647c76mr4842848a91.22.1797254385371;
        Mon, 14 Dec 2026 05:19:45 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm18042445a91.0.2026.12.14.05.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:19:44 -0800 (PST)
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
	zxyan0222@gmail.com,
	rohan.g.thomas@altera.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS
Date: Mon, 14 Dec 2026 20:19:39 +0700
Message-ID: <20261214131939.1293092-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179725183259.3136.10270169650369868891@kernel.org>
References: <20261211123621.939253-1-jjc@jclark.com> <179725183259.3136.10270169650369868891@kernel.org>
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

> Could this interleaving happen?

Yes, in principle, once the handler drains the FIFO on XGMAC (see
below), but this patch neither causes nor widens it.

When stmmac_enable() disables a channel, it clears
STMMAC_FLAG_EXT_SNAPSHOT_EN under aux_ts_lock without waiting for a
handler that already saw the flag set to finish draining the FIFO.

That gap is in common code, not specific to XGMAC: on GMAC4,
timestamp_interrupt() has the same window against intel_crosststamp()
if it entered before the disable and already passed both flag checks.

> The race seems to become reachable once "net: stmmac: xgmac: deliver
> external timestamp events" makes the handler read
> XGMAC_TIMESTAMP_STATUS.

Yes. In net-next today the handler reads 0xb20, so it never drains the
FIFO on XGMAC. Once that series is applied, the window exists with or
without this patch.

> The cover letter also mentions a separate fix to the generic aux
> snapshot handler, to be sent by Zxyan Zhu. Will that fix close this
> window, or does the handler also need to be serialized against
> smtg_crosststamp()?

Zhu's patch does not close it: it only checks that the PTP_ACR channel
mask is non-zero before ilog2(). An in-flight handler can still read
PTP_ACR before stmmac_enable() clears the mask, or after
smtg_crosststamp() arms its internal trigger.

Nothing is needed in smtg_crosststamp(), which now holds aux_ts_lock
throughout. A separate fix in common code should serialise the handler
with the disable path in stmmac_enable() before aux_ts_lock is
released, covering smtg_crosststamp() and intel_crosststamp() alike.

James
