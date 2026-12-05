Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491336;
	b=uTcud/06srbh9qd24xDRU21uiPK+1Z55USJgTpTDTNN5Av8r3thi/6fgGvLatwTMhQKz
	 c2CS+i1rlEicscmnEjGIrxF5A9TwHSrRaJgashA00IwbeGWXviNsNEqHWTZQ3qQiTQbi4
	 JLqFBCXOvjdC0TYlyFGTu5Dx7ByivcNqva0Y5DQtZQw2Ii56AgWjz/c7wxBwlCQrGmITg
	 V2D4pUeeq6wzqlnxoiQCrXZ1A4r9S1dBjMzpgGW3jEzrWYdqWm0DzjLrRiYl2Y6g+2WE0
	 9H9tUxCOmDrncpwYq8orM1ygItcvqW0dnFS1VRE8xAhWn552enn5p4wpuYuIHYNzrgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NUiwcorMfX5vjwskrChYeX5wsBnJmC3k5TVWcIGxjNQ=;
	b=oaY1kYwVtWAlyDLPR9wI2arNn89pFHGOuDJvWi0i2ZSt477IsT71hXmsr75LtWlTRiG7
	 2cN/gF15445GqP1IUk1JJnVH+PjV1H2slpbh3cFPMPZAc7nGfEjWqzE8iLkeDcNqnkgsU
	 OF8dG5HAzHx17xJAtYgQiY7UGempj72YB53ATjtG62mjorfDBnFHDlEKjCF8DZxSYI12A
	 nhQ4ioOWFPdIIQjb//RDGmf1T7umYW0XFzcVvcpbVmt/FOmX2oD1hm8/SF5GSP7SsiUIq
	 wTj/tN14vh08xiK1D7X/FY6YjfInz1zk5zgcDobf1Qi7W+C2O3ISKTVsmIirVdtjLlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rhnWD0L;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B22606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B22606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rhnWD0L
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso779236a91.2
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491335; x=1797096135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUiwcorMfX5vjwskrChYeX5wsBnJmC3k5TVWcIGxjNQ=;
        b=0rhnWD0L4clKal5LpsOLhK7//WVv6wEY5+A4GnTMQ4L9XquUdhjrgC7G7OvH1AqFce
         FTDNJdoExYbnbf7xaUBDiXwzfC0XCXWaojAhZA0fe/vepw64i2sfIx1B/rivP1/tGau3
         M428vyz+/om31XdgfT+yUVP/DgzZ8VIQPpgrnwZ2IQz7+/piqwMng+GLYo+/CTxozPz+
         iC414x+xz9j9XMnCtS2a6XxfaLHcnt/rJu3jzivmMGSFkox1ZkRhGyoY8GyFI0yOn8Tc
         yJnK8ce76KJUZrgc58w+ZBeK7MJtWIcYAzzsaFfYIwZ7pyi+BroVFl+QKMTO2M9LIoK6
         4Irg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491335; x=1797096135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUiwcorMfX5vjwskrChYeX5wsBnJmC3k5TVWcIGxjNQ=;
        b=CcupYNeWs5rY4XB1wcdtnqFf+YsSq6d9Adg0h5NvCxgJncHXIBhowWsJzKxBNGaLWW
         uRS1ZMWLydgW0CrFkqfHljI7G2R4Gt7tmzUKME2wdW10ZtTHK8pMg6FHcUlFXT2+6ZFS
         t79njgXlX5ZSYkn8rs990qMptQkDcC3scEPj3tDNDfcJoiveQFfOd8rn4PK6JvS9rjzf
         rC55sQVHNX3UWT+Gt/nbUZxq46frwb35JdS24RzzJTuCaipVQzp+fjqQf5LiMgEfB9+n
         +lFSUhNXGiGsJhtOVKjmd0CY7q0UuS2KQGXxIIvp6nxEN7W4KOnV6y7Vk9VMfIa23I+r
         v+Hw==
X-Gm-Message-State: AB4q+uEZcSVfiz6dK+xBlvsi8teSWzDnMP0j/im74ukX/jYa+2OHvRST
	AJ9Tzy+/Cjt3q6n2/lQOQLAer5Mb4TRsP/TWSHzt6FXoACKMd+tANpT4
X-Gm-Gg: AZFdTZeVaXA3bF30KCiKD2kWVoJRbTqYCde9GiZaxIuPXmByzmqdWas0/tFTWnoQgBW
	XyGtftbLKVtXFR5sK+B4rL3sfe8vTquMtBN11s8h1rSNiS64n6Z/6ow5JRelLOb/33vS9VpZnps
	6ecHhGd0UbXiH4nwvz9Qw4UbOSQrBbBMTn/2pBQR4HrZGm2pRR9yWdvYRYLjZEI7x+z5W4YXauA
	7Ob1TjkUyp9PrICbwzW0yYOQbhibLdNAJbv1koG+HIMHplhnRIfgMjdBr3JZmfnPuHo2QJ1jXFE
	hIPbBrXoVF381+YgZbULLg/fTdi5Zoc7ftc285B4MqzinRZwADc77ObbPQQ7NS04ANC1N9RIqAH
	IlWAF5Q1zKLljzO8pLI7KnADJeZVoWG4ZQ7JwzOigo1xPxUoYvQ0KPNkbPHCVL7B5CCwhsWeIV0
	14nL8WY/ealEeTqMhU3eNlOWfvTX8befyxBlumxxJ9e63GKtRzU7WPF6fq8C9AyyYexvfyNFgm7
	ytywW6zMjcrcvlMUoFve9nR5uemORwELSn2qrpXb8SSLIhME/jXYlVezUexqlXO8mTubYOQqtcw
	Qulx0krSBbJ+9ZShtRvzCm6hkgYIUecHRXI6ZfqBFj/9NsHW88SjR0iA306DG3KNjdWPoi1Rlzu
	idLJjt060x4nD6gx85IcIugaQOizm2ZqvT4ULWtnV7vrbeg==
X-Received: by 2002:a17:90b:3912:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b5e05d670amr5066961a91.23.1796491335549;
        Sat, 05 Dec 2026 09:22:15 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:15 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 00/13] net: ethernet: mtk_eth_soc: add support for RT3883 and related SoCs
Date: Sun,  6 Dec 2026 01:21:39 +0800
Message-ID: <20261205172152.3142989-1-hjf3108@gmail.com>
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

Adds support for RT3883 and related families to mtk_eth_soc. It is
similar enough to MT7628 that it can be added alongside the branches for
MT7628.

Tested on ASUS RT-N56U, RT3662F, an RT3883 family chip.

Not tested on the other chips added in the patch series, those patches
are RFT. If there are no testers for this,
I will remove it in later revisions.

Related OpenWrt PR: https://github.com/openwrt/openwrt/pull/26849

MDIO, the PPE and reset recovery are not supported yet. RT305x also
needs a driver for its embedded switch, which is not upstream.

The rt3883.dtsi ethernet node will be submitted separately to the
MIPS tree.

Ho Jie Feng (13):
  net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring
    setup
  net: ethernet: mtk_eth_soc: move PDMA TX ring registers to the
    register map
  net: ethernet: mtk_eth_soc: add a per-SoC TX done interrupt mask
  net: ethernet: mtk_eth_soc: complete PDMA TX on the right MAC
  dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints
  dt-bindings: net: mediatek,net: add ralink,rt3883-eth
  net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
  net: ethernet: mtk_eth_soc: add RT3883 support
  net: ethernet: mtk_eth_soc: allow building for RT5350
  dt-bindings: net: mediatek,net: add ralink,rt2880-eth
  net: ethernet: mtk_eth_soc: add RT2880 support
  dt-bindings: net: mediatek,net: add ralink,rt3050-eth
  net: ethernet: mtk_eth_soc: add RT305x support

 .../devicetree/bindings/net/mediatek,net.yaml |  67 ++-
 drivers/net/ethernet/mediatek/Kconfig         |   3 +-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c   | 383 +++++++++++++++---
 drivers/net/ethernet/mediatek/mtk_eth_soc.h   |  75 +++-
 4 files changed, 466 insertions(+), 62 deletions(-)


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.53.0

