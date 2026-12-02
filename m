Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192764;
	b=AcvFE1DbVhNmQM3ljnlOaE9NMr+9P/xuGYA8HQk/qRQ6qu+BSPD4sFXSsPXCPB4lmknD
	 VSJLcLG+pIpeohzMgBRVI0sEVI0H30dL773YOGpKZhiy8Rt9h7INdGm8JkOAByHy6Ra3a
	 edHGgwRyRhYicbC2XePBk/NNuRxxqowkZXYGINFq0+qfaziqNyaXZGCdO0+hoQCcb5ala
	 hOQHw6CCkhyf5xSdezklPsSryaByLamwmTch/Ld1hjunmxko7oVoyMxlMPM6BOjHV/98b
	 pMl3jTfZuZwyPtUOrM+pgQ59qyzTQ8K8M2Pb0sCeaIVM2Al9wmqRVCuJuBfkjxeRulA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=gzGkg26BS0d72zw5D4m24g90spKiBbef99rz0VSAwx4=;
	b=f3GQaDzSN5kahilGZ0r8LAaE8lGEyrrzXDaHfBoj1uindm7jcmA3Aq5RHBIt10oq0p+c
	 QdKdNitsRk2wMi2HDQ9u1KGHtkSi/dt+Ogj0Uq4Z+B4IU3ECX907382XESR2+CjzUNnVs
	 osjsudZY9A2MF2CLZ4wm2kIFL1cy1ZTgNRc/+lHpds7BbTTRBGoZbbZc1y10i/ugQhi/F
	 WMwIA3azvqqTIPHaNgWVASs4HlzxxcRvaSyB6a6wDXPqJA7hPqoe+kTHZIo41ptBPWwS4
	 Rh2ViPzzzPbDqP6kOA+aSU8Z/fii1XQdRPhB9QzMqycv5IpOntMnqGg9pW9tOQfJvxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vo4RKIo+;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A313B606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 06:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A313B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vo4RKIo+
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-483d290f398so6524314fac.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 22:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192762; x=1796797562; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gzGkg26BS0d72zw5D4m24g90spKiBbef99rz0VSAwx4=;
        b=Vo4RKIo+o1NjSKhVP0ig7ZjTcw5ug/FOzVPpQusWVK4diIVseW2Ap/mEHJG8J3n5zq
         Ak97DzJSYOu9rftNinxsHp7jkQDxoghxcaQ50TSfumKvEVU9J3gPPb0RAMZGLW4S3urj
         KQlixU131m/gxeBboLLzpNeuNkRs4JAbjWY2T0KZf6dmwcxqzigrfjR/h5g1aKXtz0LH
         U4I41YIxN7mpzOKjzM/OTwd4LXFVzXU1baiQLAQolb7yxw9DAKlDIql+KAwrVDnFr/Se
         Hgj+tg6N9uCkaTRkgkAtI92nVzTUZIPSEds+NYt1678R2A23hdYdlCHoO/yNKT2iWN1K
         jOhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192762; x=1796797562;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gzGkg26BS0d72zw5D4m24g90spKiBbef99rz0VSAwx4=;
        b=Fq0cBPqPUn/J2UobGOoCoGUXxCrmG9qWc23/jw8qXYPSn6Mq5nfY5Wjpy3ktNIwzh3
         bF1v7UgAw/AYdesHTwwFqAeihOH5IUvqeZWNw+n6lCXvljZR6dYW8oNLsThWAl3T2YpJ
         euSkO+nvJ+6W0YqF0cuc8gOTUKFBE6tFGElOA/cS1DVI3heoA9V9lPHGZTd6v+tZDSOj
         UoC/1m//MK+J01/q9TjjVtH4xHwvQ1o0U84VlC6Cp38QLJY/9qixrv9W2ng2UHm6R9uX
         FlxeGDRG5uoJAdwJ6DWj4Ns3Pt8tzu9KbP8qElLyXd2bNWdPgiqYCV2y3+fYjpBLtcoo
         z2XA==
X-Gm-Message-State: APuU4Z/qxVJacMZsL1e1tIPmOR1C1is0dm0dr0HfZfIQWzDNsryEwkub
	YavYWYts0IScNEJhzWBFtTE/PVxCCXlKHHkQo3mynN11SHUD29+sv3av
X-Gm-Gg: AZFdTZeXFJTvdUSbQbhL6pYRZeWjyXb4RUq5445yZjLNrD3FzKn0LGjh2tUSceMErE7
	0vkXRQZw7g33STKAs29DL85NJuZ3yiVNV2z0x1LPosI64oLOkNolP1Uj0E5EdZ2cJbUl4hL2Nic
	dulDM85ZTXQd0vgJt5DRg5t9/u1CD99d30yNESoF3xGA9rhsIb2LMvqvmVFe8xnpB1LjjJn0Xxc
	M4KM8d6euM67qZHh2CiDqCp0+7mwLR+ijT2JZDkIwKr9Gjws8dyTy1pYIC9llv8kMC0f+/AiNGe
	I5h9ZxEroOe1Z/suqp7wyOf9QbeCi8DgbRTQAMzprid4dhI4c47MFi40PcxduLcrJwyxh5udVSf
	UdRPx6TmOLhMaVZ09SNMsPrTY4crCwLTlG6a1P0pfpC1Y25en/TXtqGO0maI/2zm3coN2gXk2bA
	u4x3aK251bFWICh/dZVhBJiXKXy8xri498MS1oFvtNPNDk2MKA2w76albS0hCwPxKpXqxYDtZtM
	+WziEfIkDLfwS6oE5EyjGS/OCKd9Wf6Ym1botMLRXVtHpJZeNTxrTqvhXfpIFBwtdg72Q7FF702
	4yFrYIRscTk8xWGmY7sAoVRRd3+1dSLEUZRxbdhnAbemy7CkahF4nsft7XtI7KsmySvzPX8MdFA
	RYWNhPd9xpifzDaQfrZYtbCCHu2VYmtnNRhg/pMLBOn9x7nxuz+M1bXhWbJpPUEhOvuohITVPn4
	H9eMN0jH8idJEsSPk6PkuRgqWf+L2io0Nsd0qjgfIcQZ6pB7BzVemRiA==
X-Received: by 2002:a05:6871:e498:b0:494:21ea:9805 with SMTP id 586e51a60fabf-4bc83c544f2mr38750390fac.32.1796192762604;
        Tue, 01 Dec 2026 22:26:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d766sm33499846fac.2.2026.12.01.22.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:26:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v3 0/4] net: stmmac: support ethtool rx-all on
 sun8i
Date: Tue, 01 Dec 2026 23:25:41 -0700
Message-Id: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XPwW7DIAwG4FeJOI/JmAWynvYe0w6GOC1TmmxAo
 0xV3n1e1kMv0yQEsoy/H66qcE5c1KG5qsxLKmmepLAPjYonmo6sUy+1QkBnDKIul3BOVY6pSzq
 vNI56MRqdczEOSICgZPYj85DW3X1VE1c98VrV229HiHeO9Ye93c38eZHoehsIVFjH+SxBhwaos
 54scNuGwIQ0BDBxgGA5QjS9757JW+p3/ZRKnfPX/p3F7Ng/L5cF2oEXxnuMrXs5nimNjxK/iwv
 eK+1fCory1DPYIcje+Xtl27Zv4my9L2gBAAA=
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
 LABBE Corentin <clabbe.montjoie@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

On H616 the PHY can count a bad-FCS frame even when it does not appear
in a packet capture. Enabling rx-all lets a capture see the complete
errored frames the MAC can forward. On this hardware, a 64-byte frame
with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
forwarding enabled. Both lengths include the FCS.

The sun8i RX checksum-delivery fix previously posted for net [0] is
carried as patch 1 here, superseding that standalone submission. The
remaining patches add common stmmac RXALL handling and enable it for
sun8i. The fix and feature were split into net and net-next submissions
following Maxime's review [1], but the posted fix cannot apply as a
prerequisite on current net-next, as reported for v2 [2].

[0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/
[1] https://lore.kernel.org/r/a91278be-9c14-4769-81f1-38497c38c47b@bootlin.com/
[2] https://lore.kernel.org/r/willemb.218976a7774bf@google.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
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
James Hilliard (4):
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h      |   4 +
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 115 +++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c |  59 +++++++----
 4 files changed, 150 insertions(+), 32 deletions(-)
---
base-commit: 0a837a30e55bbea2afb01cf0b3ec0c1d789a73ad
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

