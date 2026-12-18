Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584219;
	b=MQGbQv/5M5vZtFDEJQuXf3m4naRhdpk9b0PL9bQXMmFiMG2wLyS3prutAY3ch1zbemyx
	 FSrjDlgegjF7wz0wrjXzjiyWuA2Rr+L1jGwvVz/TT3dgBSrlSz/4XIPyIRp7B2MXlhhh7
	 HQgciHnMShGROPuxARexw0Zwwz9xLfM5x/piPiZT2wHM609BjcQ9e2CMyre13Lr7pUSu/
	 7EfNzCPKWw4s8T5dtghQ/w55z2CqWB/TD50e9DvP3pQeeOzNp4cks4iHwQebwKDReoshk
	 UOQYheixj009AqYgnertIr18pQFGeALrpguGAufwpat6Vi3t+amqgY8xCwlV9aUBXCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=D7tQHRDche+mbYadlONpo0TqnhxYszh8v2j5KHUrb6o=;
	b=iC7wpvPXmSo9uPTXbgXtbvbnukmwhZNeNfxVAvTnKEegS1zWICQnPahfCZfVEUVfT4uz
	 ye0+BrpJacqQwJ2Ov0QpJMZGzsqfKcGSsbHG5VRcm6Al0qaRuQcImESW1d3j8Qe52ZpZz
	 9LLx4WNKOdrV5Wk0c5V6QwWS653EMHcqptUDMC4UDupniwieIhk0azsN+zotCy2pTIA9k
	 XRxsskIYCLufIqbxhW+t4uCrhBOO9YHkDFG8HzFDVqPjVeN5+/qY0ClzHcdaBXmDimou+
	 +sPUwVQZ2wx2I1Uhczr1CAHznnhLcBCE+y5BFO7Sk/qDwG6zGADBE308narCVM+jRIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=rGmaI1GN;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A70606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A70606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=rGmaI1GN
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so1524170a12.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797584219; x=1798189019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D7tQHRDche+mbYadlONpo0TqnhxYszh8v2j5KHUrb6o=;
        b=rGmaI1GNq3v3WNrze8c544bS5pxK9n1YhuzvlxVXYY/pd0Oqn0amQtrVnMyUozGbFP
         wU40k7G0lWNfnhfrNZL+c3xBV7ibgkGqi/UCA7xCcn7tXpuypO7P5zd/sJx/c0muE1PB
         Gf2iAjAWMDRlANDvHnYB7dU+OvQBUb7Zfzehe0Scohmftu+nzi5gxEYsl5laNvamyNg9
         My1VkzdUj8ByOeRONVy4V6nTr4wcNgj2ovEoCTppmwHnfdIuOSY8LBvDy2b4iunyNl1r
         p7VCmcXvSn0uq4niQz1vItwM5Y/TUhNA9kmtCF7+RtFO6afFGy4Vw/4bZtxfkkGY/mPq
         yvYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584219; x=1798189019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7tQHRDche+mbYadlONpo0TqnhxYszh8v2j5KHUrb6o=;
        b=e7gw+uUNVLIX4zw3ObuyfQLDEQqHluVwQOi8v7Tq9McQM3lXBmpgkw4J9Hnv1WsYFA
         Pj8uB71EhfufUYNk2JgC7pCtvubM3tYniIwGC0OTB/C+Fjjzsbr4KBBoxBAs5A+vFuBe
         247HAwA06w8jpxOyUQ4l6TCNIwCuLpoMIUa8/5u/lv0N+U6oSkSYb3AxRh43isW/n9XC
         aQJze/0G5+DnAN2omAnxPZsxTP3WRHCwrXtzlsexBugn0QcO5jwmedAYyNgZ5RJ8MN7e
         f0siXfUqwfmS2t06bYlfxgAGWI/qFSaun6tgwV7tKXD0cZL0GZGTpEwZfNttS1prVnFR
         o0Kw==
X-Gm-Message-State: AB4q+uFJb3zHfWps+zP06dYwXoK5g3gLyNio4IUThCF/qfhlxRkXQwyw
	4fzLiYaqCODxDsoSZQONYVLRl01QBHANCEC6D0FFi6zL0xySIXrh/gOozzqEHfpULeE=
X-Gm-Gg: AZFdTZe5HKts/VYuNANTl95DAasPBwtStyLV2XCzBW0JMpX6iDXbqhWvR4D0YnjLsCz
	fS24+eL+J6/k4e05fMj6D00aYyUZlgs+I+JmexJKaXe6G9UgRP9dYuDlCYlvq1/TD+icV3ZZBHR
	FhxY6froTLBkpAFktVG3AbASZGq3sW+mfvodCw4AoVD6doNLD1lsLVdvLJim98fXj2US+6Pt1aJ
	wz0qgrq0CJEHZ4KdOhdes1swzqqmQeMvDEwL3g1vUavHBATdYx7A20kxbZMdP8k8N4aDisdwXsH
	vMVtD99LUM3WOFK6y3N8zlO8dh3c/qZJhce/dDYugPPtOl20JeJXrRMz4/WQQmi52IeyxpAPfst
	mdxw87XRZcL3fz4+kA8FQKbf8PaCQEguk5x4sds/hSVffrcHT4kWlqkTlql6k99raq+KUaRSGdy
	MbqHdXuYdNyuW+GDx/REQbaD9UNJ1LPW31qS35AoJQQw9WDcS6Itm6ImvvvvcslpF2lwiw8X/n+
	sOSoMRQtkrDFF5OKAd6BY/p2sbynWoqWYL8UU3gIG8ExM9m4GQ9LZxtV024bnaNiLfPNYx1IktZ
	T6IksNo8qReiU5UWbr6h5ZCmgiDdZ0kqUiaFk1lyomd0+IBuR9i4j/5Fy0rpxsGWCtH34ngqgf7
	WWNEQ+aPqC1mYBJgFeoXdShuaH6J9dRDtCppwfd02iq6vpmUqrOjQ/GgL
X-Received: by 2002:a05:6a20:c902:b0:41e:b126:1260 with SMTP id adf61e73a8af0-429ea783353mr4829854637.60.1797584218686;
        Fri, 18 Dec 2026 00:56:58 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8fdd5sm8023304a12.26.2026.12.18.00.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:56:58 -0800 (PST)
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
Subject: [PATCH net 00/13] net: ftgmac100: Fix TX SG, reset/locking races, and Aspeed RMII SCU reset
Date: Fri, 18 Dec 2026 08:56:43 +0000
Message-ID: <20261218085656.3904602-1-william@wkennington.com>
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

We have been carrying earlier versions of several of these ftgmac100
fixes in production on Aspeed BMC fleets for years as we hit TX hangs,
reset/locking races, and RMII SCU reset regressions on real hardware.
Those downstream fixes went through multiple internal review and
refactoring cycles (cross-checked against the Faraday FTGMAC100 and
Aspeed AST2400/AST2500/AST2600/AST2700 datasheets) and evolved into
this upstream series, which also eliminates the need for downstream
workarounds such as disabling NETIF_F_SG or enlarging default ring
sizes.

Summary of fixes:
- Hardware register & allocation fixes (patches 1-2): restore AST2600 MAC58
  (TM) in ftgmac100_init_hw() across SCU resets, and honor the gfp argument
  in ftgmac100_alloc_rx_buf().
- Scatter-gather TX & ring fixes (patches 3-7): free TX descriptors in ring
  order to avoid wrapped SG skb UAF and reset ring pointers cleanly, reload
  nr_frags after ftgmac100_prep_tx_csum(), validate the IPv4 header before
  reading protocol (with eth_skb_pad() after csum prep), count TX stats once
  per multi-fragment packet, and reject TX rings smaller than TX_THRESHOLD.
- Reset, locking, and NC-SI fixes (patches 8-13): remove obsolete
  ndo_poll_controller, serialize resets against interrupts/NAPI/reset paths
  without rtnl_lock deadlocks or MACCR/MAHT races, preserve pause frames on
  NC-SI fixed PHY, guard optional SCU resets (skipping when embedded MDIO
  shares the reset domain and handling reset failures safely), and restore
  MAC_MADR/MAC_LADR after probe clock enable.

Hardware verification:
- Four AST2600 platforms (5.15 backport, including dual-MAC NC-SI and 1Gbps
  fixed-link) and one AST2700A2 platform (6.18 backport): verified 128/128
  rings, NETIF_F_SG enabled, TM=0x18000000, IER=0x0000019D, 15k real
  multi-fragment zero-copy SG TX packets (64B-1440B) + 16 MiB TCP SG streams,
  concurrent multicast/ring-reset/TX stress races, unbind/rebind MAC
  preservation, link flaps, and warm reboots with zero errors or dmesg
  warnings.
- Compiled against mainline (W=1 KCFLAGS=-Werror, CONFIG_NETPOLL=y/n,
  CONFIG_NET_NCSI=y/n, arm and arm64).

Related patches sent separately to their respective trees:
- clk: "clk: aspeed: Add dummy read after reset deassert" (independent,
  https://lore.kernel.org/r/20261218084215.3874832-1-william@wkennington.com)
- net-next: "net: ftgmac100: Segment SoC quirks via match_data flags"
  (cleanup refactor on top of this series)
- aspeed/dt: "ARM: dts: aspeed: g6: Add resets to MAC nodes" (depends at
  runtime on this series landing first)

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

 drivers/net/ethernet/faraday/ftgmac100.c | 484 +++++++++++++++--------
 1 file changed, 322 insertions(+), 162 deletions(-)

-- 
2.98.0.rc1.299.g237ac43ce3-goog

