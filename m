Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744179;
	b=CMaqke2NIuyfSb4paaIY7LvVixhHIzyWIFMNVgg8MX6xzvXi1UAyYmRFL8BTQaqUClKT
	 9OQuGFjSG8X/GWLZeWqQXLOP6K/jvd5rCQ0TLD386PnLfUKmISQ6Ac2MBcfS3roQ66zGe
	 RjJUb+5FvlMjI2o0Q7ZI2Tg6cd0ifMD0vXEglHZGKpZ1BIg361OHKOz3T/U5R44A8mPLP
	 HgDzBgsUq3C+P23BsbChEgfUO7ZHSX/DfNxjodbmiXJcHGky9QmOfqW2RUnt4Y2V58uhT
	 rTKKfwaqTz1X3Zx5gZ1s7P0RCHKrTGUCmwZG6w2yNUA+lfN6SbnfXeEcb9xVhRjB/Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xNcpJNHLNNlB3lou7HZd1w5d3Ui27qyqCh4xI/jn56M=;
	b=EEYlRCvmawgHaUhKALmzHXgxzet5oq7YEOuAuMX2KeZIFZFsEX1yxAdDX9NdzWWEabop
	 /zMS3lCGS3/0iQ7C9Jm5dQXiT1aQM5Wai9XQ5yU+fWC+ruRcq2K8cnS9SvmCwXr/9Mqy9
	 9cv4Yo3GL1wiXe6iE9I1lvF0hB5wGvrvqe4YknduaoBZbMS+6bDwMqvIaiS3l6MbWWdZu
	 i+H+QDU1EzooIPeAAzy8ZfOnSfWp2m+s0CzPp5DfFlhZaJ2K2L/0Eoa8ZLXyrXXXkhcs2
	 g7TAYpUHnaW3+bCS9vvibjfhx8ErzYumGLOpRFbelmqQCw1nbv2xy2J6QAMNPt0rwgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RatE+oDE;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F15606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RatE+oDE
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-cdd9779aac8so221185a12.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 07:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796744178; x=1797348978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xNcpJNHLNNlB3lou7HZd1w5d3Ui27qyqCh4xI/jn56M=;
        b=RatE+oDEz+IxZF2S1uFOm/88UFmLbfmTGvFPyWNFqCjU2iBeKWeMk8tHsJFdQkfIfb
         32+Wr2pPVHUi/dcc8eFI6zRzERgAw+Iuahn+Pt+Y/rVTlS34HwmhwDEKzWZ9+n8V1TQX
         UI6X/zd1p8fNFO3uyDRgrv6fZmYEvR2LTZBpQyjmhqKhAl2L7fK7m2LKFJYkXWZnBQ0Q
         S6M0jVDWjgBxpGserKe8uzTPaIC9aOEgldcdkgyVNbxsecAayJCgwPGUtw1A9eLbQeM/
         K8dXWgB8vFbuXujp22xReTq34Kfq6DAbn8BIIsOH4EktHooIdGb8mriC4BKwcuJeKvRv
         jo5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744178; x=1797348978;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xNcpJNHLNNlB3lou7HZd1w5d3Ui27qyqCh4xI/jn56M=;
        b=L7uRdKZ883b9lJkYh8mnWWNEL4Kcf+9U9pzBZwFGkZj9C4egloZvxgL2ED5HazSGSd
         fDSQQlAGSJKqWiVtcx89RSN/eAAmOIvYkIkJPdeRiVuEjKRESmbofavkbpFseV6omvnl
         CBgW75fAHuawy2K2YNVhpIsSfOgKbECWNIdbXblYzb6vTndwLYt4FeuTpsY12/yIQW77
         NQGoOsP7MksXeSCEjDY8+AdWeEsPo98u+t9/I1AGHbMLH5dgMqU72B9ueQN+x4xRk9YU
         LaFUtbv+7A5y3WlYy/NSwQbjVyTGEV00d2Sw/F53GBTf8xY2lE4M2M16fWr83jI/SlL6
         il/A==
X-Forwarded-Encrypted: i=1; AL+hErFZivyDC3JFN+gO+R4LFpvNOYb68dFGkUxdS4lA6eGLZRWR3B+746vAmdf2Zp7/VrRgE0HuC+U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Kk4z6uUu8dJF2z3I9Jdmn7XtHbmhTjahWjdG00ni9iv/p18gz
	suAGVgcZLlr1GKYYinKuWbnTxmH2PGrTDFvgvYeWkDa5wDBSjzDntmqQnBsBSNzxmQ==
X-Gm-Gg: AZFdTZcnVTk1M6Zf5+I9CQcP+ju1/9370uNXMN8fRU9pqGBsQ8C11N8dys6zcwbOUt+
	eyjIBD3R2DJFNdJd7feo3FMXpyfkd8z8Dkw55+l8+UJYjtTfm28Sk76WrO8rPWbYfE6fe6oG+my
	OGTF7e/dvnG0v62NlXEEa/xs60oswJX6Vpdvidtsc2H6C5+sm2UG5nsmXrVcdzS2e0YWx8BLxnZ
	81DGFpxFD0xUFs7vFPFqT4zdFqYdmhrCIguQQqbGkvem+TlNX9QcmnDNYKAJY46Xo7+h3ATTXd4
	diCnmV7AGSGV4iZ4UQMzvVYpTbN5d4TC0s3psST9Fthlr1kDDrPrm914vDKjAD8pvw0kIxOvLvi
	I0PRsoMT5ZeXAMVu9jDSzdl/kvF3w7t2dloxwYTEEuYBA02AVuE0UyrUiU+sWOgg315t4uFTKC9
	QRQakG+QmgWqklCwwa5wjS+MFNFbBmiaQQTqfFebluQ/Q42tNzZPh6HhaAo7yPcmdvvJI0j2lsD
	xH6n1+U5skavV4kWWoMmz35br+lnS19DoqPportgAJURtk4v2FejqlaSqrsEXY+njrU1vzEjhyY
	TCDBwc5KdOtcWFmYKqbOWGGjw/DQ/LE5aN4YJcfejJ/GQw73m28K5eM9Sea0xmUs1Z71Lcl/O7e
	IGG2R6XDBpVPQF9woKZY=
X-Received: by 2002:a05:6a00:e15:b0:8a3:23c1:c0e3 with SMTP id d2e1a72fcca58-8de2f38d09dmr12286049b3a.59.1796744178081;
        Tue, 08 Dec 2026 07:36:18 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e00458ce9esm5393874b3a.56.2026.12.08.07.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:36:17 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: Zxyan Zhu <zxyan0222@gmail.com>,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	Rohan G Thomas <rohan.g.thomas@altera.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next 0/3] net: stmmac: xgmac: deliver external timestamp events
Date: Tue,  8 Dec 2026 22:36:09 +0700
Message-ID: <cover.1796744156.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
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

On an XGMAC core, external timestamp events are not delivered after
being enabled with the PTP_EXTTS_REQUEST ioctl. There are two causes.
The interrupt handler reads the timestamp status register at the GMAC4
address, and the timestamp interrupt is never enabled. Patch 1 fixes
the first, and patch 3 fixes the second.

But a local Sashiko review of the fix for the second revealed a further
problem, which was confirmed by testing. With patches 1 and 3 alone,
with ptp4l transmitting and an external timestamping channel enabled,
the XGMAC timestamp interrupt fired continuously, a CPU stalled for
about 20 seconds, and the TX watchdog reset the adapter. This is
because a TX timestamp waiting in the MAC holds the interrupt asserted
until it is read. So patch 2 makes the interrupt handler collect TX
timestamps and hold them for the TX path.

This is joint work with Zxyan Zhu. This patch fixes the critical bugs
that completely prevent external timestamping from working on XGMAC; it
replaces patch 3/3 of his v10 series:

https://lore.kernel.org/netdev/20261109134506.2794160-1-zxyan0222@gmail.com/

The other two patches in his v10 series fix other less critical bugs,
and these patches will be sent separately. In this series, patch 1 is
based on patch 1/2 in his v4 series; patch 2 is new; and patch 3 is
similar to part of his v10 3/3.

Tested by Zxyan Zhu on a non-Agilex DWXGMAC2 board. Tested by me on a
Terasic DE25-Nano; this board needs an FPGA design that connects a
header pin to the EMAC's auxiliary snapshot trigger input, and a patch
that makes dwmac-socfpga take that input from the FPGA instead of from
an HPS pin:

https://lore.kernel.org/netdev/cover.1796460469.git.jjc@jclark.com/

A suitable FPGA design is at:

https://github.com/jclark/de25-nano-debian

I used an LLM coding assistant to help prepare these patches.

James Clark (2):
  net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt
    handler
  net: stmmac: xgmac: enable the timestamp interrupt for external
    timestamps

Zxyan Zhu (1):
  net: stmmac: xgmac: read the timestamp status register at the XGMAC
    address

 drivers/net/ethernet/stmicro/stmmac/common.h  |  10 ++
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 111 +++++++++++++++++-
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |   6 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |   5 +-
 .../ethernet/stmicro/stmmac/stmmac_hwtstamp.c |  12 ++
 .../net/ethernet/stmicro/stmmac/stmmac_main.c |   4 +-
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  |  11 +-
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.h  |   2 +
 8 files changed, 148 insertions(+), 13 deletions(-)


base-commit: 05827910a89999b962ed9ac21026b881b3f11c24
-- 
2.56.1

