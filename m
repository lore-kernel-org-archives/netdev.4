Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755885;
	b=HItH5BV90M+2/ZBx1a0XO2pgtJvk3HVRpzDLSiPw48SLfW8vW63aEyUoCX2z/NBpX7Ch
	 YljFmnQEhktsjuRy9Yj6Y+k8S7XuVUXVK67JyaDo9PerU/XsEC3aDSxiGRJ/iAuutwrn2
	 dfNciKXveCQ97tqi4mTaSIu+gTs77VoazZ8CcxQHbjmVFmB+CZ6WsRNC0568n2GtaiDzy
	 Ft90+x8z4bljBjTDgXZ38UZObXbqGb5A36WH7uE58vWJIj/NKF91o1WxleDjwujBr8QjZ
	 tIWHxGOZB2N6NS8MNqN2muuEE384v5vO9CNxn2Ila+Vt+HAHc1O+InyNvX9kW2NwF/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e5wOtuV7GZuMvGC0DyxhGATZDNdJnc9M29GVcI9tD6o=;
	b=jVSRVOsdjGi9hodj19na25rv9wp62Eo3b9eUjVYXeQMBrNkGsITrk4TH5z1SHTH3cprR
	 CGRVWoufK5aYRsbvpoAscjh2u39KWRnRjgydLv5kwF7UuR215n5ARHL4vpZW4yXdSs4X6
	 Pr9fg1FQNDwylFzrScCB9yA+U24H/P9d2EnQ0Tz58OocGxjQJTBG9P+pg7s7i2rntceV3
	 VXOJ+u/BdGpqARjXi2Ec+Rg0O3hQ5B/c/FMiUtij7BvxNzRFojpJwE7TMqeYBK77U/lZD
	 TGdf2qwDafwVSrXiXAZvX6M1/UhzvrbvHX1dixadCzmJtvPw8Z/l+QziYNw5iWIM9LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=XAlvCIYY;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF40606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=XAlvCIYY
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f47a86637fso18080065ad.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755884; x=1798360684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5wOtuV7GZuMvGC0DyxhGATZDNdJnc9M29GVcI9tD6o=;
        b=XAlvCIYYrkyn4ymxDQdWlxxOl4ZGnQzcMOGctuyjbY5uR9rKDrD+qOjLhHrwT5zKnD
         QIEkPyoN+rDq/URcJxMw37a/DejWvf2j2jj+2ian9Yq/ZpmWf8wAcP08MwyT1wLZ3fAB
         8k96xH5Cpnale15vPteEwUCMi0C8Ztj1Gbl35NC6Gb3ENU7JqlKRItjkBWt1JdGlhp3l
         hL/9SauMT7ykptbGhYc8XotYsJDG0F7Rkiua2sgqiJDZsAKlq2UnNKP7+/ZlO1X4ocpT
         TaXKiLLsQLPnyykWle+lSm71zHBBvOtUu8telHmJ4SgOXlq07RSSuv2UF/cX4nbOnGjP
         LKIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755884; x=1798360684;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e5wOtuV7GZuMvGC0DyxhGATZDNdJnc9M29GVcI9tD6o=;
        b=peYqJhx3qCeBBmfgeUmg+/It7qPGh6s67zeyZT/Tc4cxf3p4YzNHHiS6k4j6bortYt
         thG6yszKh0DgLexq6TCdnyAs8caqQOBdvD74E8WmEjQwUdx0mLSI5Y8cMonolh+rUsaT
         JYSmLv4dSUQuK2ywg1GIun7ysNO45X7ZuHWsJWAWPjckSxGQXBjUEarlbxFONxq+XxXG
         pHqK5XIJGmaDoquLv9K4Ubav7j7WhyshfAqgi2PzvjYwdnHjxhGceSCqhX0/s+6imgBj
         QL0JxGmMVjZDpK7CIxAL/Hy5xyvYbMXXjfJv95c8zfqlRsvVTZyc7EluZwacBgDOJqY6
         DXZw==
X-Forwarded-Encrypted: i=1; AL+hErG7eAMJTbZ1isBpqjZ39bMmXJfqoW9wtm+RDC3uXgBlClellRajP7wYP1/e0cmp/JfkCaU11ec=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOxZDYzFqnQZU6HY3/Pe220bcSfaWa3YGYK9PUXraUjUcXXmRQ
	tP2IqECnCZ2rsnfXBdf2F0rJlk9R50T0LE+QCWP79QjV/nhwzyFCkGazc2N4NLTG8qU=
X-Gm-Gg: AZFdTZeVNJCsDbDrKOXXesobLaYUbxanPBTb3VBJJXE83x839/8shmc2bUAW+BcK/eZ
	6uIScXJQ2UE7kR5KDcER4b8g1wwlEzptOlpq3dlAiukLRnN+2Idb5h/lmPU0Dow+oLv4gz/Vo6Q
	tlq6/dhQbaAd421otkPELio/G5DAXJtpg0zQ/4/F7TxzxbjkTy19WExfzeEc//JfvHT/u2qAD6N
	qsOoB3t0dAVG5pH1OzQIVWh3kj909l1nUGT8p7uqsl2Ub5h2WV/M0uez2ol0i0oTK2BrP7WI+TK
	s999ZQU7SmiOwohWBpYrxIi//HKLnZIem6qvbHm8+UH1Y16UIO9dGByIeL3bOBaSlTqAK5CXjd5
	+wB4xS2zyJCOldMmCHAIoYJ5/SvxfQ26onCH+bk5AjuKCtQX8kjtwzPabENDBqu2S2pRmb0TnBA
	q0Hri+89xMkT1k3iKlNbMW+p2GnpTvxiC6fnUyIAwsfR9dw8sfZwEm9yyguvCV8v/j6lkOdEeha
	KXjK9f4UQaHc73W+hO8yYDYU8r3n4KvVapUxYdY4afHwX9YM5lNMhNU8r4QIgWPklzs/lFTuyuz
	aIQMECX29SCytv25J72Jl6YWzNeIjHI5SLUQW9kLHCWAM9cXQOpES56nsoTEO9dfarCdvYpxw9o
	gl4Lzyw1bZV6bxZ9e6/7yG+XJy3Fu8qz+Z3C3PreoSPiSxB9s6Cr0DgdM
X-Received: by 2002:a17:903:1a6f:b0:2f5:6ab8:dd46 with SMTP id d9443c01a7336-2f590d90cd6mr34012205ad.19.1797755883607;
        Sun, 20 Dec 2026 00:38:03 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 00/11] net: ftgmac100: Fix TX SG, NC-SI pause, and Aspeed probe/reset bugs
Date: Sun, 20 Dec 2026 08:37:51 +0000
Message-ID: <20261220083800.1-1-william@wkennington.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To keep this series focused for the merge window, v3 splits out the
larger reset/locking restructure into a separate net-next series and
keeps only the 11 small, self-contained bug fixes for net.

We have been running similar fixes in production across large fleets of
Aspeed AST2600 and AST2700 systems as these issues surfaced under real
workloads, verified against the Faraday FTGMAC100 and Aspeed
AST2400/AST2500/AST2600/AST2700 datasheets.

Summary of fixes:
- Hardware register & allocation fixes (patches 1-2): restore AST2600
  MAC58 (TM) in ftgmac100_init_hw() across resets, and honor the gfp
  argument in ftgmac100_alloc_rx_buf().
- Scatter-gather TX & ring fixes (patches 3-7): free TX descriptors in
  ring order to avoid wrapped SG skb UAF and reset ring pointers cleanly,
  reload nr_frags after ftgmac100_prep_tx_csum(), validate the IPv4
  header before reading protocol (with eth_skb_pad() after csum prep),
  count TX stats once per multi-fragment packet, and reject TX rings
  smaller than TX_THRESHOLD.
- Cleanup, NC-SI, and Aspeed reset/MAC fixes (patches 8-11): remove
  obsolete ndo_poll_controller, preserve symmetric pause frames on NC-SI
  fixed PHY with phy_support_asym_pause(), guard optional reset control
  and phydev dereference (skipping when priv->rst is NULL, priv->mii_bus
  is present, or netdev->phydev is NULL), and restore MAC_MADR/MAC_LADR
  after probe clock enable with a readback flush.

Changes in v3:
- Split out the locking/quiescing restructure and external reset failure
  recovery (v2 patches 9, 10, and the recovery half of patch 12) into a
  companion net-next modernization RFC series for the next cycle.
- Patch 9: Switched back from phy_support_sym_pause() to
  phy_support_asym_pause() so the MAC's asymmetric pause capability is
  accurately declared.
- Patch 10: Reduced to the minimal NULL-pointer and embedded-MDIO guard
  around the optional reset control block.

Hardware verification:
- Four AST2600 platforms (5.15 backport, including dual-MAC NC-SI and
  1Gbps RGMII/fixed-link) and one AST2700A2 platform (6.18 backport):
  verified 128/128 rings, NETIF_F_SG enabled, TM=0x18000000,
  IER=0x0000019D, FCR=0x00100405 on AST2700 use-ncsi, 15k-21k zero-copy
  SG TX bursts (1428B) + 16 MiB TCP SG streams, concurrent multicast and
  ring-resize stress, unbind/rebind chip MAC preservation, link flaps,
  and warm reboots.
- Compiled per-commit against mainline (14f0bcf3021b, W=1 KCFLAGS=-Werror,
  CONFIG_NETPOLL=y/n, CONFIG_NET_NCSI=y/n, arm and arm64).

Related patches:
- clk: "[PATCH v2] clk: aspeed: Add dummy read after reset deassert and
  clock ungate" (sent separately, independent)
- reset: "[PATCH] reset: aspeed: Add dummy read after reset deassert"
  (sent separately, independent)
- net-next: "[RFC PATCH net-next 00/07] net: ftgmac100: Locking cleanup,
  phylink, page_pool, and 64-bit stats" (stacked on top of this series
  for parallel review while net-next is closed)
- aspeed/dt: "ARM: dts: aspeed: g6: Add resets to MAC nodes" (held until
  the net-next locking/quiescing series lands)

v1: https://lore.kernel.org/netdev/20261218085656.3904602-1-william@wkennington.com/
v2: https://lore.kernel.org/netdev/20261219070147.2228631-1-william@wkennington.com/

William A. Kennington III (11):
  net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()
  net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
  net: ftgmac100: Free TX buffers in ring order and reset pointers on
    ring init
  net: ftgmac100: Reload nr_frags after TX checksum preparation
  net: ftgmac100: Validate IP header before reading protocol in TX csum
  net: ftgmac100: Count TX stats once per multi-fragment packet
  net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
  net: ftgmac100: Remove obsolete ndo_poll_controller
  net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
  net: ftgmac100: Guard optional reset control and phydev dereference
  net: ftgmac100: Restore MAC address after probe clock enable

 drivers/net/ethernet/faraday/ftgmac100.c | 118 +++++++++++++----------
 1 file changed, 68 insertions(+), 50 deletions(-)


base-commit: 14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0
-- 
2.98.0.rc2.307.g244b56dba8-goog

