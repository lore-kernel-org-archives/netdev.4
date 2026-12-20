Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755915;
	b=mWRGZ1iWkhfUhp2P+Sv2kqZMwUVLnHPlom5sBG+Z2vRf9SzvgNjTkgVPH5Ol/ph2bxdT
	 YakirPC9FJTTM3MNotwCllIQJaOTuTZvjDBZQ8AZ50yQQCI3R/7SAFrtpMqZoo3tYsT6b
	 MwpssEj1iooMOZN/ncL3wg3V6sTb7DC5wtNsLGYdCXJ+x9oAyR9f1KHIAGSYl6jJCHVp4
	 1CmxHtNfko7FA/LAHOIRWG8tu9GjTVbAHOIpfrc0bhz/BdWTfVd5vnvn841muyOXvL52m
	 mLmjhuEi0uKjiUINCLCF7B2VBlhZPDHFWEqCRRlQLxsqMVo+EFvbbzxgIX7Se+vchXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NU4tX0wYRSdOscX2qYFgZE0VNdaIL6TxVeT619Ez0GU=;
	b=QqGtyA6Me6QcZ4GS0hlUPXJr0ivgomG0sDSq0gbv73yxIZ7wDKOB3WXMY+AwL4o1M9g6
	 jPvcQVLdN0Pp1iRxel7KRoO1bhQcsaeXcqyvULnbnS9lg/V+75nqZqBikn+sYenU5Rxr5
	 70c2TODYch4Y3LI8fTzbUsu0O6LowcY1cr+KQqt95fpBbmnCNdom8XrlYW+wHGDUFQoD8
	 NWM5HqptxRrwRMg2IlLsJ8A8FRTCSTlaP98fVMkPmVzHcS5SUECMVJpTFnGf/Xn69STCP
	 8zGN7oAbEBglo0vtEvBneqTvKaJ3wCoKOZgH73wUD4svAG+09/+Zoyqa8Xgihdjzprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=CQNYMLSX;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F84606A33F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F84606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=CQNYMLSX
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f59c999af7so4434085ad.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755913; x=1798360713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NU4tX0wYRSdOscX2qYFgZE0VNdaIL6TxVeT619Ez0GU=;
        b=CQNYMLSXPoO+I3Vu4pkdlTy0wrYJ6/HFaWs1thmqiPRipH3vqmooq6IHYII0W9egFL
         aiOZ9Hw/FaxRO3MIHBf2hg3Vzsqqe/CZ1Q/BQkFRVxfNF6okJWtVpdCQhyLSfLJNodr7
         Ds121JDdxjfIN7UaPoT8yfGAQjt9rrZPSjenz174EYare/GA0LGBR2iqo83UpknMboIz
         cw7ygUc0b9D3wuoOpfiN0nnUToPoqVnGNxeGIqC+9E4GrQq2nLonwFvhOo6WEbhnT/ru
         rFGoh0bzfk3bIUH0iv9gq6Oe5Cuaob+SY7GFVQScaOkXZ9D/ptgFVNhppnSmFO0L7ua8
         oQmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755913; x=1798360713;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NU4tX0wYRSdOscX2qYFgZE0VNdaIL6TxVeT619Ez0GU=;
        b=a6o9WQhnJHn9M53oIDmkOliu5ke68gBU3sLS0T9XoLG6aTWQFrhIacY5M0Ya5OmQXJ
         /FqFo67+UqS3BQ1vQAEHT62fnqLTNM+AKzQwE8Q/swB8e7YHP97zop/mfPfcreJU7bnG
         TuqL2ZTdRxcHpbsv9SGBXYEDgv8pspR6ugUc79XNSYehNDI8kIUtoBORjlKOZik3WIt0
         6Epog86BDenvkOPk8o1HnKQhs/mzGuZUmQpcVvNR8Ev7ZYo9t9fIVjLpCrDvVTH/apjm
         yE2x/Op0RjfzvpZDO7LrURkmn3tR6hurG3e2nBXNXmlUuySt0OSrC/KspQ/qw/AhAMjZ
         2I1g==
X-Forwarded-Encrypted: i=1; AL+hErFJFKQuw0h5ylPrFPYheNQWhA1KWGuMhNS0F8Sz3aUIWS2NYcRm/AVSYs42FHurnVuYr2S4+IE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY1QE7NdMEmC1ydh2D8OrjZ9bbiESXl2yagn6igORHJyOhdxxK
	B6BIlH/wdE20nwB4dhsx+yJ/5SQAOCG9yLVNOWYJUef3bflJWv1Z5TLj82baTSWWqqwdJpJvBd1
	md2DxB/g=
X-Gm-Gg: AZFdTZfv1O6QQR6RVXeSJ9DCqdu0v5n/HG9OH6HhDIyv22MKlkpMJfj/UjpPf2SBjva
	q+Orzyq7x3ZooJRM7ZVri3H6LPyBJoydumFCfg70JlZqDY+1WjsYZ0PfEd9cqDm3AEffkO6Lkq/
	Y0d8GvNu7nUrmPR8l391rjl4lz4y/fp8rC16o4qR1cDg7zXCBpi4dRYdpyi6bNyAN2UJKXy4kJ6
	Me3d6ZLeI9rndEi55ui6KN/4bvuwX95tmLFPsa+jBurzGWRwoEGSpOBNr283NLeZRSEjE8SPxOf
	niaxnve4ReZ5BY/A80t17XLt7e8XdnGpt+bq41LKJjlGW7x5No52L1xYpfdJCEthEEfWt2seMIx
	hX+e7yL/kkXj3TRaqKwR1WoJq2J93MVfB6lWdQ2yPhNqPQrGDzEd4RkxKBpEXzt+vgnFvzgNncz
	lv74ZRwLar37O+H2/YQhFljowJu0bpY6P7tPoWaq/yimsF4DAnVDrTs49+lV8X7oWY3wBwM9iPk
	grFZajwXW+w5951sjag6yA1Mu02QzGC+FT5ltf84JFQIBwtvKj2WLhcb19TMzhrkgAcA/wevtx0
	8JCF1jyIUrO8+rRRKdZpWrXUnNfTbB5CvkxS1ZmlqOsLkgOq6QcuvKjp/s0+72FPWBm05MgYAf+
	LDtG/u7hSQbq1mNIOVv9wwrgmsowBesSPhfQ=
X-Received: by 2002:a17:902:d545:b0:2ef:dff3:47e7 with SMTP id d9443c01a7336-2f58ccbdc5cmr32807565ad.33.1797755913278;
        Sun, 20 Dec 2026 00:38:33 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:33 -0800 (PST)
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
Subject: [RFC PATCH net-next 00/07] net: ftgmac100: Locking cleanup, phylink, page_pool, and 64-bit stats
Date: Sun, 20 Dec 2026 08:38:25 +0000
Message-ID: <20261220083900.1-1-william@wkennington.com>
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

This RFC series modernizes ftgmac100 on top of "[PATCH net v3 00/11]"
for early review while net-next is closed for the merge window. Once net
v3 is merged and net-next reopens, I will rebase onto net-next and drop
the RFC tag.

Depends-on: <20261220083800.1-1-william@wkennington.com>
Link: https://lore.kernel.org/netdev/20261220083800.1-1-william@wkennington.com/
Base tree: origin/master (14f0bcf3021b) + [PATCH net v3 00/11] (0f51445a5d6b)

Motivation:
During review of the earlier net reset-locking fixes, it became clear
that ftgmac100's legacy "lock the world" reset pattern (taking
rtnl_lock() and dropping/re-acquiring phydev->lock inside
ftgmac100_reset()) should be structurally fixed in net-next rather than
patched incrementally in net. Doing that refactor in net-next also opens
the door to modernizing link management (phylink), RX buffer management
(page_pool + napi_build_skb()), TX completion recycling
(napi_consume_skb()), and 64-bit per-CPU netstats.

Overview of patches:
1. Segment SoC quirks via match_data flags: replace scattered mac_id and
   is_aspeed checks with declarative per-compatible quirk bits verified
   against Faraday FTGMAC100 and Aspeed AST2400/AST2500/AST2600
   datasheets.
2. Close netdev before unregistering NC-SI device on remove: fix the
   ftgmac100_stop() -> ncsi_stop_dev() use-after-free when unbinding an
   UP NC-SI interface without re-introducing the netdev_run_todo()
   ptype_specific BUG_ON (close and detach priv->ndev under rtnl_lock(),
   then release rtnl_lock() before ncsi_unregister_dev() so
   disable_work_sync(&ndp->work) cannot deadlock, then
   unregister_netdev()).
3. Serialize reset paths and handle reset failure safely: replace
   rtnl_lock()/phydev->lock juggling in ftgmac100_reset() with
   priv->reset_lock strictly ordered below rtnl_lock() and PHY/phylink
   locks, drain in-flight DMA/SW_RST before external reset control, execute
   set_ringparam() and set_features() synchronously with rollback,
   quiesce IRQs/NAPI/TX/set_rx_mode() across reset, and handle reset
   failure safely via quiesced TX drop and capped exponential-backoff
   delayed_work retries.
4. Convert to phylink: replace phylib/fixed_phy management with phylink
   for phy-handle, DT fixed-link, and legacy embedded-MDIO auto-scan
   (keeping use-ncsi directly managed at 100Mbps/Full RMII so ndo_open()
   raises carrier synchronously before ncsi_start_dev() queues control
   frames and preserves direct ethtool -A FCR pause control).
5. Handle zero-length TX segments and use napi_consume_skb(): pull
   linear head if skb_headlen() == 0, skip zero-length frags without
   uncached DMA RMW on txdes0, and recycle TX skbs in NAPI poll via
   napi_consume_skb().
6. Convert RX path to page_pool and napi_build_skb(): switch RX ring
   from per-packet skb/dma_map_single churn to page_pool_alloc() with
   per-fragment truesize and RX_BUF_SIZE DMA sync, napi_build_skb() +
   skb_mark_for_recycle(), in-place descriptor reuse on drops, and
   page_pool_disable_direct_recycling() before netif_napi_del() so
   GRO-held SKBs flush cleanly before page_pool_destroy().
7. Use per-CPU 64-bit netstats: adopt NETDEV_PCPU_STAT_TSTATS with
   dev_sw_netstats_rx_add() and dev_sw_netstats_tx_add() so 32-bit ARM
   BMCs do not wrap byte counters every 4 GiB.

Hardware verification:
- Backported and tested on an Aspeed AST2700A2 (6.18.7) platform with
  both a 1Gbps RGMII PHY (BCM54210E via phylink) and a use-ncsi RMII
  interface:
  - phylink: "Link is Up - 1Gbps/Full - flow control rx/tx", 2x link
    flaps cleanly disconnecting/reconnecting BCM54210E (5/5 ping6).
  - use-ncsi: 100Mbps/Full RMII, FCR=0x00100405, 2x live unbind/rebind
    while UP preserving chip MAC with zero ftgmac100/page_pool/phylink
    warnings or BUG_ONs.
  - Data path & locking stress: 15,000 true zero-copy SG TX packets
    (1428B, zc_ok=15000, zc_copied=0, errs=0), 16 MiB TCP SG streams on
    both interfaces, 50 synchronous ringparam resets racing with >512k
    multicast filter updates + 3000 SG TX + 100/100 concurrent pings
    (0% loss, MCAST_FILTER_OK), 30x 32<->1024 ring resizes, warm reboot
    (75s, chip MAC preserved, 5/5 ping6), and 64-bit tstats counters.
- Compiled per-commit against mainline (14f0bcf3021b, W=1 KCFLAGS=-Werror,
  CONFIG_NETPOLL=y/n, CONFIG_NET_NCSI=y/n, arm and arm64) with
  checkpatch.pl --strict 0 errors, 0 warnings, 0 checks on all 7 patches.

William A. Kennington III (7):
  net: ftgmac100: Segment SoC quirks via match_data flags
  net: ftgmac100: Close netdev before unregistering NC-SI device on
    remove
  net: ftgmac100: Serialize reset paths and handle reset failure safely
  net: ftgmac100: Convert to phylink
  net: ftgmac100: Handle zero-length TX segments and use
    napi_consume_skb()
  net: ftgmac100: Convert RX path to page_pool and napi_build_skb()
  net: ftgmac100: Use per-CPU 64-bit netstats

 drivers/net/ethernet/faraday/Kconfig     |    4 +-
 drivers/net/ethernet/faraday/ftgmac100.c | 1251 ++++++++++++++--------
 2 files changed, 788 insertions(+), 467 deletions(-)


base-commit: 0f51445a5d6bdeb8667d5d68a88efe39a20b81f7
-- 
2.98.0.rc2.307.g244b56dba8-goog

