Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689966;
	b=CBqQ6xdcIBuXk2yWYg4qVyN+GICs2RaFJgJKcS9eTXxfpJp+/ew8s5NG45BVXV97iO9o
	 1Vc3tzIj9zvGfk3XEvDFkPUq1bQJfjAxX30m20vrltTIzh/qBRLXSHi0WhtCrkEHVusBo
	 01CBlSUltJQIYY9MGmyXrKIk0PCKm+1Lpin4lnWLyDzv/TQPTKJ0Irq9rqpwo1Q8QfL9a
	 H6RPh/lKzpEjh5KEpfc54ddU4SlWOVGlq/uVumgi5Q6jehyY5eA3dX1O5izAqtOCxwThi
	 2IPXMbLlWc3k0VXm2MMetAqfYvAd9CyO303XUTihaOQlgyIK+/JSUrO7FMSTlSJyE1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NA6eltqlWCpk+H5oo8x80LTtkfUdW3hzyOOAdqZ2yxQ=;
	b=uw9MF6d2DAOb1+USPXkO0EdhrPdwlhaQV8rnEA0c4PS2yIWkbWRyVbH+5XBLNnuSCRIc
	 Tb7EvRlo9K1qNPqZhHh4awfwnSdasX0rkj6mKxdWcPv4i1+QNJr7yRk230W9xgVXFbapx
	 sF/iIpcoAYfNBhvswSUzw2/KRbg8vaQ563PBbvfEE8B2UzgWSfEiCDsMBUGk/ZoxPz7h8
	 c/8YsRsT1qIXa+rficW/tJE6X1RoKad9cRz6Kn8xpszxXnPV6yc/71RNUBr4tCsuMaj7e
	 iGP6SMbm9A9X13cke7uNOpCENMIyeoeXkPr4eewYkYCLiTxyWa8RGB3NY8TKmotowmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldvGHejh;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353D9606A6A2
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 353D9606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldvGHejh
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so5230754c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689964; x=1797294764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NA6eltqlWCpk+H5oo8x80LTtkfUdW3hzyOOAdqZ2yxQ=;
        b=ldvGHejhTBHSSYIDVzjBMKtkiKHIhelNXqmzF6T5Du36F5NVPciHMJ7mnXZh+wGGzp
         QNB+W8HOlBOkMjoVeak/bKQYDRkcamqhMbnmnNLHOHT0Fo4dNxrtciiRdeET8c0P/fY7
         2dutdVJtOkfGGHfBuq4IRzOzQJK9hKl7BdX/JWXlhUMWXzGUEfU5mc32bGVDWRxC550B
         vkvZU4dgYC/xcZjeGpwx00W/hcCCS7m8nzEvbeKbfC+9Yd5H72hCXh5dB0Pa9yM6uIdR
         MWm09I+bgsKLkbe63A3wsJ56Vgatoa+eDpndBiXyeZ63KkQlnB7pCBGsJK/2u5HMrEAw
         ct8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689964; x=1797294764;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NA6eltqlWCpk+H5oo8x80LTtkfUdW3hzyOOAdqZ2yxQ=;
        b=koSqIgiouh4za3yb2ZDq3P3iITo5FIvEsUvaHG4nYjpKbnxz7fYq/sNQk7KqQGUjUt
         lURKCV166Acha2Hna942xl17fUrAVRPinZZjp17MX/39hvninlNj77iprkzUMf1owgPb
         9nOSq3EoF0b0rz8wKd2gO8oxaTXDZw/EJbtyodCXAtgefXhKlCJDHh29AqcxdtVvkorz
         TLWhvZ77au+LdLqa1PqN1bp5dNsI99YxHb/LRBcmMRZw0uHZP5fjH/LB2zU/6ExWeLTk
         8ZD+6aiIswynHIAezbTaE1K6AwWOyqqARfU6zd8tcyCZ2Hp8m57SPV3hAXHFTT5vkh4H
         QOEA==
X-Gm-Message-State: APuU4Z9uPGzWCqbtcRLZDCbBcgp7XsCaY+51SX804BCcd7HJJWzTCQ81
	vcOJdi0/tqavULOJXnPZNONsNt+71hENPn8/qzkwakgGGeAHUpdhZnOdC8OevQMUQy4=
X-Gm-Gg: AZFdTZdMFEw6T5FM77s+I/Lzqo4jqC6zkCOVsFkKqESu49lryyM+DAnin7YZNAAMm4l
	pjqsk11efEwpsvEAHYh4Dg16L4lNLNVOGnGmXLfusSrzZQ0FdcjgWfeyDAvNlz3gNytaqK55hoI
	PAnMbByYZnecxCRVvE5KzY977B3gBIub4Mbg+9WjJmmvHYrI/kOEB0MNbIcTZ0VFkGWs/VZbb4x
	7/Rr/Z1fzXp/jz9fa3Py19h0TjfbvoAAX6DELN3ttabLw2T+JoJGaNLqYbHjIUpMmaXfCAlOiMd
	augAShpSYH2dAvikNJaY3JyCtaymjjcBIeUr4ZdWQy03HtmwpKVz5eExtvWg/V0CuL+yRuSR1ww
	SdYHmzgGwPWsLHZAiUrORxaT+XJk8VCcKuMdnlDCOLuhAQSCHSIje164MyENKYI4kc85VvqnumD
	cWfLr7FUkK2ojTHy0OhH5JAkM1jXiSfNH4XDmO3dgASuMAntFcdws0Af2D0xetff5onX62qEnm2
	gpW5PhAlt4WOrykvM0qEVDsH6YiXHD/MVdBe/xTlZoEie6+KMNWaEy8Kca5IsI3JvKM+qYF1Wu5
	96CfAyOr328Wc5csuAh9BYkPzjCMLtTx3/n+dykjmAOPf3PGYhfiI2I7eOewwSl/qxMKM/+9lZk
	sYEBdxEQgTC+EKKA4slOJolcfEclInmQePI7wxnLfzcO5hgbPFNasicF3RY4QMdxP8hrj3S1i2Z
	IWLLwHampg3diJ8kgf+w==
X-Received: by 2002:a05:701a:cc82:20b0:151:6e80:baa9 with SMTP id a92af1059eb24-1b5d70c4fc1mr10981379c88.12.1796689964014;
        Mon, 07 Dec 2026 16:32:44 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm39761061c88.4.2026.12.07.16.32.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:32:43 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	arkadiusz.kubalewski@intel.com,
	jiri@resnulli.us,
	jonathan.lemon@gmail.com,
	milena.olech@intel.com
Subject: [PATCH net v8 0/8] ptp: ocp: fix SMA routing and DPLL selector reporting
Date: Mon,  7 Dec 2026 16:32:33 -0800
Message-ID: <20261208003241.28083-1-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The Time Card fixes from the mixed v7 series are now independent of
SJA1105. Neither driver series requires the posted PTP core series.

Changes since v7:
- Split SMA locking, encoded selectors, auxiliary routes and frequency
  reporting into individual patches. Use explicit mutex operations
  and destroy the SMA mutex during detach after callbacks are removed.
- Include disabled inputs in the frequency-reporting fix itself.
  A zero input selector maps to 10 MHz on SMA1 only when the board
  supports that encoding. Other empty inputs report no frequency.
- Keep the bind-time direction fix and DCF output fix unchanged.
- Separate the ART 10 MHz selector fix from ART capability reporting.

The pre-existing both-enabled disable/rebind corner case and ADVA
capability advertising are not changed here.

Previous series: https://patchwork.kernel.org/series/1224818/
Review: https://patchwork.kernel.org/comment/27445189/

Coding-assistant support was used to draft and split the SMA/DPLL
changes, prepare host regression tests and edit the changelogs.

Local tests ran the driver and DPLL helpers with modeled registers,
covering 16 empty-input cases, 768 rebind states, 4,669 input masks,
SMA serialization, DCF77, and ART selectors and capabilities. PTP
objects built with W=1 and KCFLAGS=-Werror for x86_64 and i386
allmodconfig and allyesconfig. No physical card was tested.

Ahmad Byagowi (8):
  ptp: ocp: serialize SMA routing across sysfs, PTP and DPLL
  ptp: ocp: program the encoded DPLL frequency selector
  ptp: ocp: preserve auxiliary SMA routes on DPLL changes
  ptp: ocp: report nominal frequency for SMA input routes
  ptp: ocp: recover SMA direction from both enable bits on bind
  ptp: ocp: correct the DCF output frequency
  ptp: ocp: correct the ART 10 MHz input selector frequency
  ptp: ocp: advertise only selector-supported ART frequencies

 drivers/ptp/ptp_ocp.c | 185 ++++++++++++++++++++++++++++++++++--------
 1 file changed, 149 insertions(+), 36 deletions(-)


base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
