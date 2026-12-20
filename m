Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731896;
	b=kHAqxkyctUntRyNfWKygua6LTAqqqZisR6MPatCZDSb9a+K4HDnwlSfahQrh1xEiV7ox
	 MPcZrSf7Z+r14hoF/Fwr27jDiEtrAV6nD1OXciQLAN9Ida5G+xDm4bz7RGegTOMVzgBh+
	 Y0KnmIlUoqRMnkdRnnr7Dum5u8QAWR6B6rw+SAmaMrM6Ib9YStNT1xXApfM0a4JeqeA26
	 uv0mo78jG62p1YujUvvm3K/oGuRvWMLfLXsfwHHqLo4f9FxbAkxDv7OQb/0NN3CbN9tqp
	 8R6iRO40JTK73znRafmQysZViFOuaiF3iCEZxBwOOK7pWxLVktztRQ0nJBpBrPaQfAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nl1ej5QUcbNyr/t3WsmuZoObsC8ylWa9u+emqEZA6Kc=;
	b=yWX1GkcRfSKCM/LD+V/+Ygwmb7w37gpMqqS6oQHMTpHqvzF9UcTlP7gptHQNs3HlXwQp
	 yDji0HR/0m9UtFICH28oqrmWm7Pu7duVVmoo+BXAA7vd/IlgF4emt33XJT8eD/lxjonBS
	 /lrpJ3KKFREn8wdcGVP+O8KRuLfVUGiNVPnAaaRNCl4Zoh1novgyh2bI6Fu/xbNHcZhxx
	 UMdlkGsQdnDCswzrd8ur6cFpdFgn0pebGKgJN6eOY1TVjI9a6Vzv41GvpOIpC8vuoWf8g
	 opt4vt/cw8fFpzS6qb/svMYbVk1Iwq30Ivc6rsthmeC78VDBbTgK2joNrzsAYC1IWbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nxILsq6o;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D0D606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D0D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nxILsq6o
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1481681b3a.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797731895; x=1798336695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nl1ej5QUcbNyr/t3WsmuZoObsC8ylWa9u+emqEZA6Kc=;
        b=nxILsq6okmKVyZHMuaZImpIjqyClC9o4sVLctpz/aAQqeMV6J2+L/LJIuXA3/945Ag
         RoAAzlGkaxxpq0opdD6MuM9NiEIV12fdgwitv86psHU2ZcHfoDJyFtYwp6M42rO4+n1o
         e3zmlus6L/joVO9SNuTYW9gYcbiDn256vhscONoTSlPE+86CnccHs6ZZzSiVD7I8c9pu
         g1HUAz7IQalrwxR7JRtSGjWDogBTTZyU9jZN5jrqoAJ3/h3NIeVAM9xT2ls+TW4bMPJN
         o3porQSTSKRaWZbyTQwlTxwTdJxb7VqjM3TtFH8J6x4L88DhP0gdCdSmcBNJzC/JA8Jf
         341g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731895; x=1798336695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nl1ej5QUcbNyr/t3WsmuZoObsC8ylWa9u+emqEZA6Kc=;
        b=sLfSxFUjC2jNnOHBgxvAapNbLiIeADbXN0zdus4HsZzn6UD3nxDLdt5R6Yx3MP9gWx
         r681N538/AsH+7dOygK68p3rUvR/xsaUtvx4zSL9E5OeLfXPKufChp92i0ZXraY99C7y
         BH32CSUmQPCoVdPEX/cZz/0ZzbBTR4lfOfRIzDl9o70gkgX+IFRaTWKIbr4EPdFjEV5P
         Xz/4ZuWJGTzQYXIjn7feRiCnU+nfzXYhBtyIlXxXadWpU+k/0P4RTldNS1/HtqtN1TcJ
         N6PHz2UPphWuNnjCBuFcFt1U2B3krQJei6ntmZIo0/eHYOlgQYF3u8HpARyRCvUqKMH6
         iPmA==
X-Forwarded-Encrypted: i=1; AL+hErGPfz5lsTL8afHgp9IsuxsYQqF1Smt5yJd96iJcq77Z7I6Npfp2AeJizQU4GHP2rC62kS2+bPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkipeD+8+lImY0mrrX8aWSMcWqVqfDbyGn1f4lWD1qXP4S0ygV
	lrHHdnN6pY4cclFelk7Qc7SuFyhp6wRrr7ZkM4NkpeNtuzIqjDYhfzZFdrgYG4PVAQ==
X-Gm-Gg: AZFdTZfUgyBs50GAiYWKtX1AkptN0wm/Hck/aDgTHoHtjfU9qcfzwFTmY/en6oqwGxJ
	fpXV9wc3XhL2STjOBsQIiqL9vhmN7rh1tMZZGJ5dH6DJsD7fBnX1GHLz3UxGy67kQ3RjYio8xwR
	7KYeBqDfwDCHnh7Yj8cp/U/QMeNwoinsvdY5+K1zDeQGAAOkiMau4KBOTCodnWuSVT2xbTWJWb9
	dprMAEUNssiY6YVknn9n33pqYtNCGTjQD2KCJLZ4cZJlbfOQZJIyD1oNwjyjPse0qQHy0LcA29F
	E3Sv+VEn4MxuKZUeMevqA8naEpwChxAho6vctZfqjgnlOgEH3pJMe2yKkeE6SKLDtFL7CSuo7v+
	107cNFy8zPZRaoFcEPHCzfuTQNJ+3AgYKbsnCDqjbYLLd+Yi65HS0RK5aSILjrEM+r7qykW8Ela
	D7DfnhfqhGRZrA8UCOih+a8lnJTV/QGcx2+Z93H16ezPMN1UnN6KxYQ/f4Bu689ccNl7ziR32ld
	rIknZygTYZK0wBpGa6Z1Ebu/tFHLLz+RwwzwuDP8eV7H/V9VXZsapydKqhW5Rip9Cry53f/YULt
	XeS3lyEeLf1erpO3cRvqTldVmfq/guGmGU9OuSyMcap8Gppp/C9fxq0LNjV5Z+OX1gmjNeJ9IVk
	NEa/b5O3LcmAYI0g1OJBHzT15COc5sPCY3B7s+g==
X-Received: by 2002:a05:6a00:2d99:b0:8ef:6ab:454c with SMTP id d2e1a72fcca58-8f24612d307mr2700933b3a.34.1797731895463;
        Sat, 19 Dec 2026 17:58:15 -0800 (PST)
Received: from cantal.lan ([58.136.75.69])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm2126061b3a.10.2026.12.19.17.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:58:14 -0800 (PST)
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
Subject: Re: [PATCH net-next v2 1/3] net: stmmac: xgmac: read the timestamp status register at the XGMAC address
Date: Sun, 20 Dec 2026 08:58:09 +0700
Message-ID: <20261220015809.1753995-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179772744365.3147.5990565625174466189@kernel.org>
References: <4bde13cf59e3b53c828cc86871b6f78cc0f8d1be.1797505982.git.jjc@jclark.com> <179772744365.3147.5990565625174466189@kernel.org>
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

> [Severity: Medium]
> Can this FIFO drain race with the dwmac-socfpga cross-timestamp, which
> uses the same auxiliary snapshot FIFO?
[...]
> Should the drain be serialized against smtg_crosststamp(), for example
> with a lock that both paths take around the flag check, the PTP_ACR read
> and the FIFO pops?

This was raised on v1:

https://lore.kernel.org/netdev/20261210053606.855102-1-jjc@jclark.com/

The race is a bug in how stmmac_enable() switches channels. It affects
the GMAC4 timestamp_interrupt() handler in the same way, and is only new
for XGMAC because external timestamps did not work on XGMAC before.
Fixing it means changing stmmac_enable() for both cores, so I think it
is better done as a separate patch.

James
