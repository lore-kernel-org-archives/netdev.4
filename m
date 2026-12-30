Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636728;
	b=Dg/0B4YmLHodjgrOVrBq5n5Ux9pBSSkxQixm4oPc5g0ZjXlj+9dZoy4PezF2YTthGzUH
	 L1SaFY1/fT1x7mhVGYow5MBi50OSsrD0itTVRNz/DUP1eE7v8uSI4C2UK1fbZAhZ+kTle
	 q0yBLYNkcqskQodCO6dwbBfS3JPxNp7Vf3AyIZlYCcDMA9DLXEQDKkJEJg+zMx9RqoBD/
	 ecPm5mmD8+ki38LHScM0/ojhn/D7KhsOFXfgi3E2FdLkR89XMzK3Rve2LtZ2vuKXIibsc
	 pe2zeyirgawFvmIE6r4VXd6lx764u4tYs2OVhnEtCKfk70e/x7Dj9dDtVgS4KjJ3cTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I2a6hy81AqtRNw0emSEYhyr76JjHcK79HnSP6ugPI5o=;
	b=cWbSiby02oojbuyJ/Y4a8kkV9fypSsPkYhnYKiPJ3HYN65x2DY2M5q3ZoSVvLeCg7pi8
	 AmIk7DdT9t+EdNf/C+ZEOPp8Bc8xTJ6b91wVgXL2I2ZvXDF3EZj0yDQrF5DQg9GvjPWBq
	 cPP24yW1t35FavfJNq0ymlDxy6H7+HDrgn3kv6bRRh/mJIVOZyxjj48dWTPtUmffGYpqV
	 OZEieAX/rtmF9+GBUu44NJVZFY9bDZW49HeGCKnPHOFMhostW9Eyq2JrtbVql8al6YmKD
	 y/rfDHzCLPiPK6V+voee/d1dmV1KlvKjBfHGsCBQZYaCVlsQf1CXkMstQR1ICNRdinQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FAA4zn73;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A94F606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A94F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FAA4zn73
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8686f509cc1so905142a34.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798636726; x=1799241526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I2a6hy81AqtRNw0emSEYhyr76JjHcK79HnSP6ugPI5o=;
        b=FAA4zn73MvOeTrVPQkXI+CtDmX8FokvXANNn+8cRT+6H7m7w/TwTKauDGXRWMOvqih
         bw//X16a0UGORkvRdRbM9LEC7TJwpeW8bk7DRAAy0wf8du+oceJTa/n22PO2E3OqADql
         PEilFadv2VVvgkBXBE+ebnS7XP16R+/w2DptByPWRhPElAnMuJR1blZt5IJbFGi8ufEn
         8Q+glCu7XcuK+/RYol4CxP1Igh6AbQarCb53kBWfi3FV48kMy30ARnXkUNskVw0oEJM2
         knRxyetHZksXMovpp2SudHhs9Z97I5NNSxEmRecfCT84WJ7U/qSirrhDCriUnt/65mY/
         UuzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636726; x=1799241526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I2a6hy81AqtRNw0emSEYhyr76JjHcK79HnSP6ugPI5o=;
        b=OfG74RCV6e6y6irV8e+R8qNmJQmJ6FV1pXtkSJnUdjHteJDS4joXyAen5S3aEzU/02
         a/wqyTTEV1M8UiNWJayLOW7X3AJpzrI/HHNQHKsemb2/wQuuNhrp3jzhSqV7Gdfvy0WZ
         M2V9og08hFc3AtQmdmW4fo8Em/E0RwC6tHOASkf9fLJRMNPDCA9TMSQOICQ4DLqKD5cP
         IbPUo/ayYZFS3E/Qq9t5RgJXsgCRMi5AMtiLPrPiYT/V/8GtesPnYqeKtHeWyWO2/eZI
         P1t6t5SjOT85FU4bgrCaEz+wDwqC/+OajAWz7JiceMrhckbieGsE4trZ4PeNNZSEbCjH
         L8vw==
X-Forwarded-Encrypted: i=1; AL+hErFWUhao+XrFIgd1/NC3RoT72lYis7+8KkFIRuOqlxy4WIzHRW68udmR8bAzb7RHuMzNZ09iOcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPRroQ+jnkqCdJOvnOogxLsCk8huaJm3/1A62kXEXw0aGTNIb1
	zjiIP/NRVgBvWpMkzpMSh0K3YdHA9GchzNY9v0om/c8POebaI0TQgAYaHZ0xMkgaJTk=
X-Gm-Gg: AZFdTZewG20crwlHineD5DcQbtCOrNYQCRc+dibi/nKRj0ScCpfQBY0vTmdCGr2i5s5
	dp6+NalxvK6fAM+H166qHffSa1qnz0fDwlJQODS20rDXzHrSWE2RpOS5MprBXXyS6Imdqx9rFvc
	1/pfsccTn8Ceuw27adtFOzewxg2n66JEIyFBJu3wK44xuAaSaJLANPjg/LzQqbC9qR5keoqYMiA
	uKab5IT3IssptDAdNGdBDpBJbPfoo4qYPKm0kh+ENpiHju3b/74Uayat8DB3RjiEy/zTsrrYdkl
	U2uC4Z4dq0qpUVI2EN4XmETpWS5pX6sQqe1sPGu10Mpg7wmUvmXBRwLI5bDweVUR0DPAWtph3zc
	wXY4yesssBvsXeCKUgeIGxLgHENSaosa+c7JbHu/1GY4VCcM+4BtSbDlDugUJ6UZ0qwsrGa/B1x
	3zUYzJ05OnL6TlHdfNYP8zheZ9E2HbMVlIhIYNmk8klgSSmkJ8SdlOCFmSKpnBjKEJw5bUe2lm7
	hpWrFqBJZn2JSyGhqVw03LzfgtKYazIryk8CBcZNgx2zL+L0wcrgmk31AjFGTVdI6DXaRFbm8x2
	VY+g21bxlVZ54BTyo21pZN3gOSHlA0qvweGWhgcg5dPt+SNEPSNHVlHCOnp5x2YAOjhdSLFUi37
	+QD8R
X-Received: by 2002:a05:6808:4705:b0:4d6:9153:2966 with SMTP id 5614622812f47-5899ebcc712mr22963255b6e.55.1798636726044;
        Wed, 30 Dec 2026 05:18:46 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm19120122b6e.10.2026.12.30.05.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:18:45 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Wells Lu <wellslutw@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Willem de Bruijn <willemb@google.com>,
	Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH net 0/4] net: sunplus: fix leaks and NULL dereferences in probe and remove
Date: Wed, 30 Dec 2026 15:18:24 +0200
Message-ID: <20261230131828.532340-1-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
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

These fix the Sunplus SP7021 Ethernet driver's probe error paths and
its remove path:

1. Probe never releases the OF node references it takes.
2. On failure, probe leaves the interrupts unmasked and leaks the DMA
   descriptors and RX skbs, on every -EPROBE_DEFER retry too.
3. If one PHY fails to connect, probe fails as a whole and leaks the
   PHYs that did connect. Now only that port is removed. The PHYs are
   connected under rtnl, so that an open cannot race the connection.
4. Remove disconnects the PHYs before it closes the interfaces, and
   oopses if an interface is up.

Tested on a Tibbo LTPP3G2 (two PHYs) and a Figment Design HW84
(one fixed-link port), including probe failures forced with test
device trees.

Andrew Gaylard (4):
  net: sunplus: release the OF node references taken during probe
  net: sunplus: stop the MAC and free its descriptors on probe failure
  net: sunplus: remove a port whose PHY fails to connect
  net: sunplus: stop the interfaces before disconnecting the PHYs

 drivers/net/ethernet/sunplus/spl2sw_driver.c | 71 ++++++++++++++++----
 drivers/net/ethernet/sunplus/spl2sw_phy.c    | 23 +++----
 drivers/net/ethernet/sunplus/spl2sw_phy.h    |  2 +-
 3 files changed, 66 insertions(+), 30 deletions(-)


base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.53.0

