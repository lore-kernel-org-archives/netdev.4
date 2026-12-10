Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880985;
	b=FGjQYJdlDyzmJVwqo335Pyj3cWrB7X7CvqqLN3XGZvbQHc9jQ4gqq1+BRWodBUSv338j
	 oMT7Z2gBashY9CMaHE51RZHHxiYDZWL2Tn+l/rYIb10oU/eyDDQMvHHuU+4hbjALASLEP
	 +39SLr6yaTpoii6bD/ddGbwACxgkO+3hgRH6jiWC29hc2PA1rcg3Zi/a/87LSblKVQTwP
	 /sUDvvmn/CUZyWP4mqHUueysv/aguDuNMI9TPvkxQ8L3NY4kvaLAjTTfhh6d8nGWjyrr9
	 Ty5XJjTGx3v4/jmeSLT2j4hxLYm7PiQApMfteQVZlOwGX99dHUCIDzWoo+FUm0GWD7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OvEAxfnHiEubg94473/ZTyizrS/G5vN+HeJqmW2SREU=;
	b=GGJrw7iYxFkZK9q4+hxX4E2onSb0XUTFaC0cdAwlAceA1lmN+jpNHPIIEqwe71Tsw2AM
	 H7QfAV5WCtX4GpOVevFWttq1M2t+OQ9pSSENOz+pxS6s1TzM1GtWkCzyVGg/PROA/vX+z
	 hsycvnHg5CFx07/khq/nuS2apuNfGqqdOVWZRvrk/4Vzw56CRrQEOKldbj63MMM1sCPa1
	 hsy4A5MVAo4vp80OrQHnQzSix9pQO1pAavnRNEmtEshspeRN8NLAmbKvaD6EzCvmEuoZV
	 0g5T4Y4zstGNQDCfTrIF6KMqm0y2ofKD3OfdraHHJHJx41/zKirfwDkk1Mz2KqdVbQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="rWSwZo/X";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0FA606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D0FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rWSwZo/X
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cde84cb8803so91179a12.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 21:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796880985; x=1797485785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvEAxfnHiEubg94473/ZTyizrS/G5vN+HeJqmW2SREU=;
        b=rWSwZo/XSrJHOr6/PdVaSgPpNuzcuJj7v38Y6xZ4xDsGVJx++pyDfKPWt10GPYEw9k
         W8weY8Qu6gGf3Wr8WtNz+yPLnFwvxQEUbUAlakD8/4qKXhaGXJx0jL6cEjj1bhWnC7VG
         1zUFiFCNL/1BrR9HwLNPkEAHN/VFn/Uhglhs+vt1cJbP+pCuGU66dSsNygErDCAt4k3Y
         mkd+n8dTcuc4MNx+ktsS0EJtI0kTYZ2PFHYBvl+0fL0NQC5JG/jShUgldydeVePsklwL
         E0NaFiORhWUFzK+P+A6iURogZ/XtKM38Q04+BRzXVR/CW7uGD1ED8OtOXpp+wMPnTSQz
         EVTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880985; x=1797485785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OvEAxfnHiEubg94473/ZTyizrS/G5vN+HeJqmW2SREU=;
        b=bm1q+ohWAVocSXB+9jxJda6IRS6kHLuaMU02MTtU3GTdQuU2dY/K+28CbIqCUOuzFs
         KhOl/gtyFL1imoGXP40Vto3XjV2AWKfkuk8PtZzwsaDJ6rtuPSux6js+MNLXC4hKOeKp
         Jr2aVdaqqvjdT4uZWYJ5GKD6ylZKJ85Sas55YsrSNsxYJvCquJ496Lkjj8hhSd7Z3R79
         USF8DpWWI4DG/7tiFn3+MJeMUbXBB/sFsE0fdlPAJpI/x2LyHG+Gei1VeWzqcjqxI8EG
         pRJE5zKbU3TfaM2HBTy7ET9b89idZeHS4GtqFTbtKPplTJrButQ1R0W0LICq0RL7cqew
         0zrg==
X-Forwarded-Encrypted: i=1; AL+hErGevxNyNjYZg3clMq1e4ntII6epB565H20EfQM4ldXthqkZuxP5SB6iuYVk3bgoHoIRS2bgiOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuCl0/f6+gR3e4DgL3bVElW2iHiJJI8VLDRoC+cvf7zKj5AzjC
	3hqBn+a4T8jyRDa4ZwtgQoubdYwWdDnuKpCLAyCl/vyhEjiImSAFOAMcefWlimge/Q==
X-Gm-Gg: AZFdTZfvtETfVN5rYByG0qsGQi3Dxk5kA6ztGl+b38FIBo4nYDKqPzqAUw2ATpwXpFn
	txN7pXTvk8/I9MRNRk4uOty6FzeivHlaR9k2Ica3/xkMjz0rGpvbch5LknfKbxFbX31yxNQ/S0L
	Tf+K/68/yWb0s48cOHcPf8fYe3ZP96nh6kPh586gUepRS7CfXvQKONaEN5H1NmEtBljo5NmTwqw
	Fev8XjsqLJDzJhjm/sRon0NkDIA7Enzeudx00BV4rBuMq1Yhy/LVRMpzKQZPAjDUGX0fJrfZAkC
	tm+qzUkU7oW7pqWqMJCf/ebUl950F8ABmpex4YM0mDGE1lLbo6RQNZGA+AgGA29SrHum5iBiYlA
	79GdlgfWNiHKriVZK9/HYocBi7BzHpnxWZ69rrCeX9qhk37uL+8RGyQIoJyhfjp86ISc3zcrM0M
	5rY2ChOMbCLNReHX6Gu+knsEoBVKjNBeNml/wG/K5ewb7LVi7VLwUfMpaEphe0DbmcfE3XTe0+/
	WvoqzzidVhbAZ+XWegULrYw9xtpIB2FuvlXXQHS7zUoj6rgyJiZFdhqwPpAbNzDSzNbXn3ZHNLj
	CH+WpAchOi/e7j5VIyyW6kiZKXqwd7IJMIglLVgUY7hfFAoWWHCtfsxKHHaJxLz+lSPuIZt0h75
	BKzSOaJHAAT7mR98fxp4=
X-Received: by 2002:a17:90a:c42:b0:3b8:a67f:ad8c with SMTP id 98e67ed59e1d1-3b8a67fb8femr246178a91.11.1796880984683;
        Wed, 09 Dec 2026 21:36:24 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a065d800sm1566315a91.15.2026.12.09.21.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:36:24 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next 3/3] net: stmmac: xgmac: enable the timestamp interrupt for external timestamps
Date: Thu, 10 Dec 2026 12:36:19 +0700
Message-ID: <20261210053619.855170-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179687389093.3148.8654486438985964993@kernel.org>
References: <48d549481bd38de9be4cf9f5f05ede6274ba8d2b.1796744156.git.jjc@jclark.com> <179687389093.3148.8654486438985964993@kernel.org>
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

> [Severity: Low]
> This fixes a user visible bug, but the commit has no Fixes: tag. It also
> doesn't say whether it is meant for net or net-next. Should one be added?

As with 1/3, I'll add Fixes and Cc: stable+noautosel in v2.

> [Severity: Medium]
> Is TSIE restored when the hardware is re-initialized? This
> read-modify-write is the only place XGMAC_TSIE gets set.
[...]
> There is also a related pre-existing issue that affects all cores. The SWR
> is expected to clear PTP_ACR as well, and nothing restores the channel
> there either.

Yes, this is an existing issue: stmmac_resume() does not restore
external timestamp state after a reset. It would already happen with
GMAC4, and I think it is better fixed in a separate patch.

> [Severity: Medium]
> Can enabling TSIE here race with a smtg_crosststamp() in dwmac-socfpga.c
> that is already running?

As with 1/3, this is an existing bug in smtg_crosststamp(): it drops
aux_ts_lock before it triggers and reads its snapshot. It is fixed
separately by:

https://lore.kernel.org/netdev/20261209121054.695949-1-jjc@jclark.com/

James
