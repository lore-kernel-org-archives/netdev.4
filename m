Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670838;
	b=uWI75UempmzHrq5112oShiqBCI6ryM+Bj2sJNsoC2GOfJZUSmLnnM1RK2MbhdFqPNNTX
	 TF1oae1FhnrYk0m3FncS0EX7ScnVUjItuQrA0f7tSkd2JejuwgNCnV+4IeGFxmyzrtuIU
	 sRVEXa4agv6tuO8IGvt3HUtAknF0a6CJ80OHVLiKEwY6byE3OX29INa+cdihlZ/aR50HW
	 O8tCWro36QSK6OkskR0UNUbYcanzt+sZiU8Yf3p6oZuCGqg0mcIKp7EyCbpc+nybIVys4
	 gmmxrjErNmAV9+AVfXN8sRH+axwI0kRDYoetHjx/aZSM3FLolzB+4ttAqfG8k2MCOLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=dgZh3RtqF9IvobmypQEFKyeUj7i1nuXwx+zNCHlRUFI=;
	b=bfbgTM8Q0CbwrfUDMyIExM2iXqMXiNGV9hrgTU+miiYda6sKhdRq07gsVX6ObAM4bsNG
	 CEBRf50b+NCzUiH+PLBzwKPp5cjptg160fCyAE4tOOKU/T9K1nZKtD7txnw/Oi789Jvrz
	 2PZAsg8gFr/LDfmsLAD7W2F7I+9foj6uE5dFmksZ2eKOwTQczdN/rnWz6fSqU6IVoKqkS
	 gGYCnFjVHLQmO1FF6bCDkoZO61zyWoEI05AQxKmEA80nog9i3+LsfewpP8ZnTHHRCMYEf
	 e6vful2JW65r/uJqcYM2tj3LWpMbM+24gkcmOJLxgk4ohZBf6+SjW3ez3Zg4vLh6NPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ns6nGmTM;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E822B606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E822B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ns6nGmTM
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-57ed36fe639so1597799b6e.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670837; x=1797275637; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dgZh3RtqF9IvobmypQEFKyeUj7i1nuXwx+zNCHlRUFI=;
        b=Ns6nGmTMzq/mCOWwlLjnYdKIPoX1Uw0JS5oHpbdR7aSX67yPE1dj+N+zMI6wcTb+0O
         6NmzEeGz+GmuG2dkQvL36+vu7m5GPn/RKdTEoE+QUcyt1qMajGxBiNlbReD+OKIclAOl
         h2SB9pPYXYwwgZ0tzinyQRN5b6fKfQ5CBYcqQIUhxdrK3YGIq1waYdxXoWnO6TxaYLof
         oe+Fcyugj+tcvUyG1SPM1ZUoJ3yRuboBuAe0l1O6VQAFBd4x2BcAiCGVNk1OlOklHxNX
         C5QFguuNL1iVQNtEUuSwgLaIMdth9fX75TQiukKG5wbCDYZWJz6lT9Tx4Zwlt22HsLeJ
         Y3ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670837; x=1797275637;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dgZh3RtqF9IvobmypQEFKyeUj7i1nuXwx+zNCHlRUFI=;
        b=Wd/6VUkmHoRH8ybsHTXykC7R1R67aCB4U6lO5OYCu753SMcrBVWn+oegPFoRgoo/x2
         2IV7MTcxpIqJew5ocaSNXHYvAEWKXkYtYlKYQywtojdxMs+ygFE/QeWxuRGzEyJDeMHR
         Kc+gJyL38+9xB+o6ZbkX6EpQTVCqr1QLIRb3LvdM6wlHiXR7FOz43DsCkHIOEOpbK0Sn
         pnJ8Rw9Av517hROAY+EuzeoZaKfhraqGy5hzcj+QPlET9Pf6PeXrrwA9CgfWmo3z5q+v
         ho9LFLHsTJDleWk3KnUmQ5ei1FdxPCOCF8mkq5pzLcQNv+n8mn8EVeOSbbkJRDiRF/da
         s2YA==
X-Gm-Message-State: APuU4Z9siAKkCJfysD1BuMhOmOCvaIQhywtuDmVr+hH2iDNbUxgUZ+iE
	OS7ePS8QuFclMUNumd+6pjfYi14dPFR6/ATQx4TFaQqQIM0Au+TtfmP4
X-Gm-Gg: AZFdTZcL+qk1gQXPkg7KmKxkxsAeRVzxLQW9+wlqxjM0MOEdzYHFAXsb88hJeMbMnao
	lhU6B8hGfAkLGao1hP53rPr2OGLIfLWmOd2sTcmI2Z9k1DToVluYh/hlsay4punWFSiXbaOf7aH
	MK8ByBm7zLW7e6dqKAXjXvGY/kKgkavICDcFGyfSS6ac0ljoElFFtTBNRmaiPvA2ZaFCaHIi0xy
	pCyf/K5Gx2QfNrh2cMUNYzmvmPu/4JfMFoO45Nd1byWlUitbshgNQ1scv/AianHKvblEv4MHYug
	RXwufjN9QutcVQ8fkUKTEmZKQBpMQHvvWepgh3FrCkPDuurJviaxFZcQtWTVIb4Cyt5QH3Jx1dT
	pZNbmUhsRnRJq1HlRS90K5mLLcBJMjRaz17GWhOBKxRnI09SeldxMXUUdEdv0fp7BIwm2NYHxSD
	m3HtZLAe1jWe2tMe0w0Iz/tUV6xl4iRVhLsqAFtKt8ro1Oj0Bk1VvxZMYPzMl6lgicRWyM2opfU
	CskZIkvwbwIld6stxp93TpKQ4cpE3sXhSvy5xQ3yvyEWs2tL9W6hJLwx5nEN/vqWbfFbtmhXSFr
	Dk9z3y3qHnn0Jj+Rgs6TVGDZiY+RMDqmgV/qDJzmv0fOB3nTVZpYmK9gXjHNr7j3Rsmf98i5xL7
	DZ3srzpKBfTrSqeCC2j0zSZTegKVOPXWF+Q0pZTEOMMI0fHMfOk2JoOD/+xfWTBySetUpBYq7TO
	gbM4gWCmDSdJvJhj8ZPiATIFpBhxoB0ewUa9zZhpVmqYU+1a4c82DHJWxGblg68SGXFVuynAwmF
	iBO
X-Received: by 2002:a05:6808:198d:b0:567:f627:67f9 with SMTP id 5614622812f47-57f203ec470mr12019641b6e.5.1796670836805;
        Mon, 07 Dec 2026 11:13:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:13:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v5 0/6] net: stmmac: support ethtool rx-all on
 sun8i
Date: Mon, 07 Dec 2026 12:12:24 -0700
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XP22rDMAwG4Fcpvp6HLMeH9mrvMXbhOHLrkcOWp
 CGj5N2nZYWFQhgYGyHr++2bGKjPNIjT4SZ6mvKQu5YL83QQ8RLaM8lccS0Q0CqFKIdr2eSRj9Z
 n2c+hruWkJFprY0wYAEHw7EdPKc+r+ypaGmVL8yjefjtMvFMcf9j73Z4+rxw93gfKMJCMXcNBp
 0NlVSDUkDBBKJMrDHptnU0I9miAPJnClMmv+iUPY9d/rd+Z1Ir983JeIC0454/OYTT25dyEXD9
 z/CpOuFXMnoKsFBWBTiXv3j0q+k9BUHuKZgVUCBY9kA30qBRbRe8pBSshIQaKbCi9VZZl+Qb8V
 r4G9AEAAA==
X-Change-ID: 20261122-submit-sun8i-rxall-v1-2666ccf2a020
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

On H616 the PHY can count a bad-FCS frame even when it does not appear
in a packet capture. Enabling rx-all lets a capture see the complete
errored frames the MAC can forward. On this hardware, a 64-byte frame
with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
forwarding enabled. Both lengths include the FCS.

Patch 1 supersedes the standalone sun8i RX checksum-delivery fix [0]
and can be applied on its own. Including it here lets all six patches
apply directly to net-next.

The checksum drops were observed on H616. The register races between
phylink, RX queue reconfiguration and the rx-all switch were identified
in the driver and checked with forced callback interleavings on the
host. I have not observed those races on the board.

[0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v5:
- Count short complete frames as length errors and keep frames too
  short for an Ethernet header out of both receive paths.
- Opt the checksum fix out of AUTOSEL and document the checksum and
  split-frame handling that older RX paths need.
- Pass the MAC context to set_mac() and also serialize RX_CTL0 updates
  between phylink and XDP reconfiguration.
- Make either skb path use software checksum verification for a frame
  marked with a wire error. Document RXALL register ownership on reset
  and at runtime. Route live RXALL updates through the standard stmmac
  callback wrapper with the RX clock held.
- Link to v4: https://patch.msgid.link/20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com

Changes in v4:
- Serialize live RX_CTL1 updates, including phylink pause configuration
  and RX DMA start/stop, before using the register for rx-all. Sashiko
  reported the ethtool/phylink race [1]; Codex helped implement and
  check the locking change.
- Record the H616 checksum status encoding and the two stmmac checksum
  fixes needed for backports in patch 1.
- Link to v3: https://patch.msgid.link/20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com

[1] https://lore.kernel.org/r/sashiko-outbox-247233@kernel.org/

Changes in v3:
- Carry the checksum-delivery fix as patch 1 against net-next, superseding
  its separate net submission and removing the external prerequisite.
- Rebase onto net-next at 0a837a30e55b, following Willem's review.
- Link to v2: https://patch.msgid.link/20261125-submit-sun8i-rxall-v1-v2-0-4de03fbde087@gmail.com

Changes in v2:
- Drop the RX_CTL1 lock and leave DMA start, stop and mode setup unchanged.
- Align the EMAC_RX_MD definition in a separate patch, as Andrew requested.
- Apply rx-all alongside the other receive filters, independently of RX checksum reporting.
- Link to v1: https://patch.msgid.link/20261122-submit-sun8i-rxall-v1-v1-0-607789772c56@gmail.com

---
James Hilliard (6):
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: pass the MAC context to set_mac()
      net: stmmac: dwmac-sun8i: serialize receive control updates
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h       |  14 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 196 +++++++++++++++------
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c   |   3 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c    |   3 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   7 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  10 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  77 +++++---
 11 files changed, 222 insertions(+), 102 deletions(-)
---
base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

