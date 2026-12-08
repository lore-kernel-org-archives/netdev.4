Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755753;
	b=yGWZXld3cFNwNY95bfDeQlMx66G+2ZqOnVnVgm/J+hC3e9ygcHMOoWq/sBgK5ubcOswD
	 9l5MHX4fdcoCEmcP6vSl9p7MJWUcyCafInTqqnl8Oq/Vhw16SSckOPM/aX5JZN+h7xNZM
	 8oO2GBZcj572h9KFXC5Nnzt1LkWnUBVi+9kMaTj49M/eWBudSSqDwwwJ8i4JObPd7oSXq
	 uPn2R6iToJYlT12zYeA6ogMtqpMCWA64FbwDTnuKzSUNZhoCEUw/hhb7/oOMxlYO8tUT5
	 IkIuegHW2KUNpXz03NPr4rpB+Pq8Wkp2CtGWNW0noIzNOA56PtiEN5jVuGzWL0LtJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tb39/vZV/e2mNVCvdKedq0xXyhMVU//GMpTAc7qygiY=;
	b=xbRRC6h47D/vB3FjJi52dIHBW2c7QUMjMJiJ/7owXwPjEKQ5+Tiogq07vJunIzT6QB2n
	 e1b/43KRjv2Bj0KfBKt3WRvZQdkbZa07p3KpQo4cVvPY/DUdV12zhhOi/+oJZ10+OVitB
	 YG4Q3W5j8JQZXBQ3wsyO6NcWzk77bztrNI84BnFQCe8wyZZ5UbSSIi6wwUWge5HYPVqc/
	 HyAL7VmMSH4LE9r1yUYjlgVhXRXNpgBIbMh6sK2na0+dJoQG4x5paF0ircajAly0Jd7cj
	 azUgxH/rpKkKZYLZ2k3g/3lFBic6kZseGDw41ksb5Bxj8FkVOqzB7MN0pARwqByY5Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtZoFIL5;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6321606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6321606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtZoFIL5
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so67384b3a.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755752; x=1797360552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tb39/vZV/e2mNVCvdKedq0xXyhMVU//GMpTAc7qygiY=;
        b=xtZoFIL5AJY3d9DpwV5G5qX51zF/ho5Q3miemcdoZ4UonsTarF22agDgz3uiOYiRaF
         8+VJaI6N2ozvorpVgmNBz30/NR44upwaFY233ztUEY7vlSwT6aFjWm6lghL1RxhoG/rT
         KA/HSvCWKDuxIDFeXxFuMlotRCSATE2yTCghh6od0CtD32gAnBJYhQkhg552bL0VjpBC
         DSf71y0Ok+p8K0qEFFs07l1U4NAcu2asOjijhfmXOPC90t48EqXDnt2842Hn7FN3Y9vz
         YIBFenMCMrVLMMG7eg9epN4jX+ajjd6ASEJfXfp9BOe/ZV5Kap2jHfykB5DTdylWZ+tt
         ahJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755752; x=1797360552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tb39/vZV/e2mNVCvdKedq0xXyhMVU//GMpTAc7qygiY=;
        b=BAVw2pe7REkEtzoQ/k+zilkijrGKH21qwPRcKodcHXbsMUl+3Opdx7WDPWaXjZddzu
         gCzAUxc4NOrKM56mtAc2vLDztaq8ZdhQRh0qRIDVtvkK/E9sQQ7LhLltGtJKGsD/Ut2b
         d4XDSIikLhxptRNwAEqOAKuk2beIZfPiPW5mcDWlqgSM53ZyY/5kohsqhQa3/g6l9HZt
         GLgchH8TUDbjR3Bd4yd5N4lofe28qOsUesas+v9afcxQORx6clJtmy8ph4tAIQLnqMFu
         D2+4PA7cYaNl0SJfKvm/+yrhlw1uxCSByzv60wNiEUFJS42iQ1ftPj4TOVOugB8+Jg6b
         TFIg==
X-Forwarded-Encrypted: i=1; AL+hErE0N5JjvdWzar/ZF4iqjLfGWn1mBmm+alNd6sayCvSFim761JEz/7HfY+vov/etJ5I5EXagrtk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoMdDzG/kuXTB1PqEu16mh1SUze/qcqPFyDAoXUxeTloVhwnDD
	eT2By7cZOAQNcC77RhXLXWpjiGnoyprpWeu46SGm89GMK6f9nwp/r5c=
X-Gm-Gg: AZFdTZdRSLmHuU4SY63yMamehmJO3QJKlorj+zUw57bSuht6qPIMHHEgVc52IUVI72C
	qWH0ZKhuraSWIwMh4FPf6houT1lfifN3YELFwKoX0DFQqpwPwPdUapvKYFw5bA7lp1GWsr7bNPW
	hjqI76TiiA2bMDGTdtimMSl4S3cw7amMDRGTxPMGBcv5kKjtlfoZRxZKhPqgESiJcosx1ss8DIc
	MfXHOh7EGdPrv3x/wL1ulV1DtAtUUOp7hBFGI+vdbc3dO81l6ex8BXqgsVdoQkwGbbvUArEEfTj
	NELTdfRxPyPkFI6seTMyxyPp6KmhtSrUQxHIDCm37nOCjvJfHgmjxxr7NxcQLAFtEs6GURGVN5V
	rD66qFPlUUUO5m3kvQhf8txGU/0Ar+c+Z6x1leKxXpkN9/5LHrqmBcOvOBAxkGAWrk7JRxEenIo
	wv2wXgHZE6NXT17pKgeKHbyl8Y8eZgt4eSX6BUw7YXRY8vCk5T2U7dPDs7oQ8825b24kVdTU0lq
	mHoSzzYTQ9LeN9o/PlSQmefYcECg3jO9dQRwYiOZggq364D5SSQ6HyaFv4lbj3oDRVa07/GLoRi
	AV7zKYpvqWsgpao93t3K3ZH/mQbaBep2ASy1+pSSXcB7w+f3FvZv6wxT+tBDg7EhxzDP
X-Received: by 2002:a17:90b:564e:b0:3ae:9944:3bf0 with SMTP id 98e67ed59e1d1-3b86f6d73camr475478a91.34.1796755752148;
        Tue, 08 Dec 2026 10:49:12 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b86fc96b20sm414465a91.0.2026.12.08.10.49.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 10:49:11 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Madalin Bucur <madalin.bucur@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Aleksandr Mishin <amishin@t-argos.ru>,
	Russell King <linux@armlinux.org.uk>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] fsl/fman: Free the MAC on probe failure and removal
Date: Wed,  9 Dec 2026 02:49:07 +0800
Message-ID: <20261208-fman-mac-free-v2-0-a547990b9607@gmail.com>
X-Mailer: git-send-email 2.50.1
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

mac_probe() calls init() to set up the MAC, and init() registers the
MAC interrupt handlers in the FMan interrupt table. Nothing in mac.c
frees the MAC afterwards: neither the dpaa_eth_add_device() failure
path nor mac_remove() calls memac_free(), dtsec_free() or tgec_free().
Once devres has released mac_dev and the register mapping, the
handlers are left pointing at them, and a MAC exception after that
results in a use-after-free.

Patch 1 adds a free op to struct mac_device and calls it when
dpaa_eth_add_device() fails. That path now also drops the device
references it leaked, which is all that v1 did. Patch 2 calls the free
op in mac_remove().

The free functions unregister the handlers but leave the MAC exception
mask set, as the existing init() error paths already do. This series
does not change that.

Both patches were compile-tested only: arm64, GCC 14.2.0, W=1, with
CONFIG_FSL_FMAN=y, CONFIG_FSL_DPAA=y and CONFIG_COMPILE_TEST=y. The
fman and dpaa objects build without new warnings. No FMan hardware was
available, so neither path was run. The series is based on
next-20261109; the five files it touches are the same in net/main.

Changes in v2:
- Also free the MAC on the dpaa_eth_add_device() failure path, and
  describe the stale interrupt handlers as a use-after-free rather than
  a leak (Paolo Abeni, Sashiko review of v1).
- New patch 2: free the MAC in mac_remove().
- Cc the author of 1dec67e0d9fb.

v1: https://lore.kernel.org/all/rc-b1-20261110-vc-177-85d2478ac4b9@gmail.com/
Sashiko review of v1: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/rc-b1-20261110-vc-177-85d2478ac4b9@gmail.com

Yige Jiang (2):
  fsl/fman: Clean up the MAC when dpaa_eth_add_device() fails
  fsl/fman: Free the MAC in mac_remove()

 drivers/net/ethernet/freescale/fman/fman_dtsec.c | 1 +
 drivers/net/ethernet/freescale/fman/fman_memac.c | 1 +
 drivers/net/ethernet/freescale/fman/fman_tgec.c  | 1 +
 drivers/net/ethernet/freescale/fman/mac.c        | 8 ++++++--
 drivers/net/ethernet/freescale/fman/mac.h        | 1 +
 5 files changed, 10 insertions(+), 2 deletions(-)


base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
-- 
2.50.1 (Apple Git-155)

