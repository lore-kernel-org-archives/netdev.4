Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663709;
	b=eEaPOD98ycE5+FraIMu+Py/lR6BfJuRWqfSSWI54HFkjvXQhohBb8gnKXGVOGeQmYXcL
	 9+Ixzrx6A2E7i4iT55dFxBSjneXNOgVyWSPgo1tE3baEUu4tdbqYFoz/qKszmGH7WDiH5
	 bVtbCZLwRJWNiRpDJ9fIbH2ENDYWQYIhFq0Aie8DHl0lfPM2VXJrsL0UhmS0ozqiuUcra
	 1DyFw304DjLA2nwu6Z2TNUdb4GRARdJR0VSv9QxkyDwQ7DNYH8bfikOUf9YIgUMn20IGQ
	 ALmR1KVd9slc3ki1a0t0VWZ8Mxx1qsk+ONoNAe4SaH9Bi13/81KAVz7KFbOeNAIM9Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mNV+0Fs6NeEy1/eZ/xJOQiXC0s3npt2Y78WL2croNSQ=;
	b=gOP42nLBrsTJD+yD5/K0HAl+8aVCTMYO/JLQb0P3uBmWdM7XqmuCOMYbSCeRpt+3doN6
	 dkUXQPNjL7vJbjHSTTfmhexc72J9scxWX+ewZMgMoTOvP+fEj6N4vmTbpHQauJy/P9SLo
	 XiP+2y7LOCJ3cdSnIpbIErSxfX8LNea67LuACbANECvaDnBgMJ/LEGNV5suiwdcagHNeH
	 oX183eAN3O4S5AoHKbIh36V6FfSVyAjfRgSiLGSfKqegV+cUj7A2tcKy3Qt0/KWYMaBaR
	 vJwdOAQxKKkOKltPo5+/qRzIAUJ+ZrvZhJEP3iF1OqYoxZhVMFy6xgVoRe9LXCP5R2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gNR7XNnJ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D902606A33A
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D902606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=gNR7XNnJ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f4f5bf835dso20031275ad.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663709; x=1798268509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNV+0Fs6NeEy1/eZ/xJOQiXC0s3npt2Y78WL2croNSQ=;
        b=gNR7XNnJrMmB5ehE9lvgD3UIow1Cfa7KPs2CYpCYP7rAQrTTsUYFX8AN8h4OLAyufm
         wKgyKLIYERu5Qn0EJIJ2KA46Yo0YTv9TtKIiTO3NXUuUwYdIEWHuBLPcdJ21idYCjOMx
         V02LJkvgDYatk97YDX/2Si/8slpXs3XU2ObYSh+l196WZIzRtV0Oj/MTzcc10iuAHHWM
         Mxpio5dvWaAr/EWWIv6IwVeBFFSLC4eQ8s6T1K+cRGHT/OJN6P4OcEdSio4hYHp5rfjJ
         qPKQ0KtvbEtyjLZv2Yp7zvrbmWK1n012m09/GUHngmXTlX+kXhkKj6uHeSetWYev8W4m
         Q4FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663709; x=1798268509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNV+0Fs6NeEy1/eZ/xJOQiXC0s3npt2Y78WL2croNSQ=;
        b=nxzaYxJwYBlqqHmguAL8lNvAO1l4/ktSzqPphD5wLkt74YWbBirRDd8bwCpZIoHGTl
         DVjlIMraI1hbnihc3PQ03j1xMLEtIAhQFkqKIIssbm7ysb2zjtUdCNK+qQRE4BJJQiLM
         8yeL74dwNPsXOqKcCX4g2hfkd7BehEuPIkp8+ODPo5pxTwwBg1JVBYtvsGP7KiUbIBGD
         TJq3o7ImYgdv9wYYxTpvq/gSVNZ9iNii0EW1Pv3dUIIt9YstcjYeVYCXdrjWc7zpf6On
         AlspGi27dJYR8e0C+H+Qd5/Uk1aIBkPRwmRy3FXn/iFCkUmltPXL6fMobZJEGGI8yo6x
         VS/Q==
X-Gm-Message-State: AB4q+uEmBbPWFeaYs1S6MidfB+slDMIt9AAiCrQ6C44RXfInvtaM2s+N
	EzjW6hFOA6iW+C+Bk4UfVAEGddZBDWKlZjnIB5Y0pCCgRAmCXjuZhFkkm9fUD7JrOsY=
X-Gm-Gg: AZFdTZc2Rm6SsCoTbSQBMQ4uP6V7jOYXBk1TQOO+DiDuK3qCUgJXq4qQz2q9pQvnFsq
	vtn6sqhjQI9qYCF9s+ga6QFHKujZeM5ZOcnlmYmaZCkXFkjO4GTVvn/BEuBzAN7qYyxw6IXX3h8
	WB23Yp8A5Ic0YRMvCG8eBQifYomqNVZq1XXkp0vpoxjs4WAR3mlOKb5bMUf9y/KwXCSBSpGo7OW
	y3vliyAl7hEzZjqJmpE1rgMS+sJI7pyE0REejes2fBaqGKnmPt9AdS2h08EErC8jb/x3VBvNG59
	wAvLE3MQV4vuiRevXyOr5eDRD35dlCYX1gl1U4MzGHps4Lem9X1zaajM/Nx8AGcrPBSqJDuqcvJ
	+sQRgaO2pQ/J7Zra3oeKFslgQTD/jels7D73puCVzy6earLcSZTYcZ979sxYKmKp1V1JD+Suzfi
	5uM17QN/SooGlNthKOo9/VOjut7cU3dJ5SNgPsq5MGRtpifLqQi5zdumxNKMWXPhSTYMIowPHku
	9TI85YURAN0AvTmeE99Ja8CKBXE+y6uhOKiviNIX2oStD2XVOEV++Lt19KylXWXTie5vN7P+sgD
	Trde8P6p4pSwJAf6NvE0bPVUPpLQnWfydsVhbtXF8a4n3p+sIl52ZT6RxC5GY+i6Ou7mrQ7kYq4
	8rIx3z2KTn0uc4tsEcRzN6nCJ7oplxh5QkAM=
X-Received: by 2002:a17:902:ec90:b0:2f5:33eb:ac24 with SMTP id d9443c01a7336-2f58cb3ad33mr7541945ad.2.1797663708523;
        Fri, 18 Dec 2026 23:01:48 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm1470165ad.1.2026.12.18.23.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:48 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 00/13] net: ftgmac100: Fix TX SG, reset/locking races, and Aspeed RMII SCU reset
Date: Sat, 19 Dec 2026 07:01:34 +0000
Message-ID: <20261219070147.2228631-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

We have been running similar fixes in production for years across large
fleets of Aspeed AST2600 and AST2700 systems as these issues surfaced
under real workloads. Those downstream patches have gone through several
review and debugging cycles and evolved into this series, verified
against the Faraday FTGMAC100 and Aspeed AST2400/AST2500/AST2600/AST2700
datasheets.

Summary of fixes:
- Hardware register & allocation fixes (patches 1-2): restore AST2600
  MAC58 (TM) in ftgmac100_init_hw() across SCU resets, and honor the gfp
  argument in ftgmac100_alloc_rx_buf().
- Scatter-gather TX & ring fixes (patches 3-7): free TX descriptors in
  ring order to avoid wrapped SG skb UAF and reset ring pointers cleanly,
  reload nr_frags after ftgmac100_prep_tx_csum(), validate the IPv4
  header before reading protocol (with eth_skb_pad() after csum prep),
  count TX stats once per multi-fragment packet, and reject TX rings
  smaller than TX_THRESHOLD.
- Reset, locking, and NC-SI fixes (patches 8-13): remove obsolete
  ndo_poll_controller, serialize resets against interrupts/NAPI/reset
  paths without rtnl_lock or phydev->lock violations, preserve symmetric
  pause frames on NC-SI fixed PHY, guard optional SCU resets (skipping
  when embedded MDIO shares the reset domain and handling reset failures
  safely), and restore MAC_MADR/MAC_LADR after probe clock enable.

Changes in v2 (addressing Andrew Lunn's review comments):
- Patch 10: Dropped all phydev->lock manipulation from the driver,
  made ftgmac100_set_ringparam() and ftgmac100_set_features() execute
  __ftgmac100_reset() synchronously under rtnl_lock() instead of punting
  to reset_task, and reused netif_addr_lock_bh() instead of adding a new
  driver spinlock.
- Patch 11: Switched ftgmac100_probe_ncsi() from
  phy_support_asym_pause() to phy_support_sym_pause() to match
  .pause = 1, .asym_pause = 0, and documented swphy resolution and
  ethtool -A behavior.
- Patch 12: Dropped read_poll_timeout(reset_control_status, ...) from
  ftgmac100_pulse_scu_reset() in favor of reset_control_deassert()'s
  contract (fixing the Aspeed clock and reset controllers in companion
  patches). Replaced netif_device_detach()/attach() on reset failure
  with a quiesced TX-drop path under __netif_tx_lock_bh(txq) and a
  delayed_work exponential-backoff retry (1s..30s) without racing phylib
  carrier state.

Hardware verification:
- Four AST2600 platforms (5.15 backport, including dual-MAC NC-SI and
  1Gbps RGMII/fixed-link) and one AST2700A2 platform (6.18 backport):
  verified 128/128 rings, NETIF_F_SG enabled, TM=0x18000000,
  IER=0x0000019D, 15k-21k zero-copy SG TX packets (1428B) + 16 MiB TCP
  SG streams, concurrent multicast/synchronous-ring-reset/TX stress
  races, unbind/rebind MAC preservation, link flaps, and warm reboots
  with zero errors or dmesg warnings.
- Compiled against mainline (W=1 KCFLAGS=-Werror, CONFIG_NETPOLL=y/n,
  CONFIG_NET_NCSI=y/n, arm and arm64).

Related patches sent separately to their respective trees:
- clk: "[PATCH v2] clk: aspeed: Add dummy read after reset deassert and
  clock ungate" (independent)
- reset: "[PATCH] reset: aspeed: Add dummy read after reset deassert"
  (independent)
- net-next: "net: ftgmac100: Segment SoC quirks via match_data flags"
  (cleanup refactor on top of this series)
- aspeed/dt: "ARM: dts: aspeed: g6: Add resets to MAC nodes" (depends at
  runtime on this series landing first)

v1: https://lore.kernel.org/netdev/20261218085656.3904602-1-william@wkennington.com/

William A. Kennington III (13):
  net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
  net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
  net: ftgmac100: Free TX buffers in ring order and reset pointers on
    ring init
  net: ftgmac100: Reload nr_frags after TX checksum preparation
  net: ftgmac100: Validate IP header before reading protocol in TX csum
  net: ftgmac100: Count TX stats once per multi-fragment packet
  net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
  net: ftgmac100: Remove obsolete ndo_poll_controller
  net: ftgmac100: Serialize reset against interrupts and NAPI
  net: ftgmac100: Fix rtnl_lock deadlock and serialize reset paths
  net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
  net: ftgmac100: Guard optional SCU reset and handle reset failure
    safely
  net: ftgmac100: Restore MAC address after probe clock enable

 drivers/net/ethernet/faraday/ftgmac100.c | 544 +++++++++++++++--------
 1 file changed, 370 insertions(+), 174 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

