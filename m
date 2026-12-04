Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351877;
	b=dgUdi3ObkOtEIVdJKY21kI2hYO7zphln0H9eYqWCM6hgYFsD4cJNBLR+lnIVqvswuj5O
	 giF4LDcNqD9MWO6IRsr/dV9dAzMWj+TT1EoX1mkbLEHsyqTFZ6scm9/22O7XjRlnEcHkW
	 3X8/ICCvVV/GKsiEIj3D3huJ7OMFRV8TOSrUYKv2wZLZdIW8A/JutCrv9H46OJMR8KQoe
	 EhsvQkd0lTQfTXKHkGwAUHKRnx6YVue0Mk7pATmlZdzKYQz6GUf5wgqvkKqbx2+mHCODi
	 Wl9Do55GKRFP6FVm2zOEjiJtryh46glG9wwJKaSrPQ75yya+mKjdpyFPBPJNwPNDpYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KZ168Z4UQYB0S5tMoGtobWPahXm42E3kmwK4uvGXGV8=;
	b=gvkK4GTLKOwpbcHxB3Rk1Eoj515KVLiRcXeits9BT+j+kTiYeWNHLl8oHMOcogvSY5rB
	 2a2iD+tisHARJTXijv701f/PNPsQKHlyQRq88I4zjAv4++xS7awCTkIHTQ2lZ18Af6rZK
	 ISfiWQ9w5UJLiV6o2fv4NGRtnvHAWDQjRCt9KF5MU2fzw1gj5s/QV/BLF0dsTZ5cykQLw
	 DTcScQu4dpgAgN4njbVw0+5+V4thAk4WWu1IV2HBAXRjTsGl+95osmAXqzkN2dXTM9VvV
	 xnKOVgizfvCGMclz9PekBqmJmyWsTLHA14zgU3DVIfJRNqWKa6YKOf2yjNtZ9Y5BXtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHe2qTOK;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAF7606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 02:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAF7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHe2qTOK
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-85ac281604dso316082a34.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 18:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351876; x=1796956676; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KZ168Z4UQYB0S5tMoGtobWPahXm42E3kmwK4uvGXGV8=;
        b=nHe2qTOKY7kWsl8rR3KIWbBWVgQ0vmLrreOT9bmkuJUHOik1V0LE360jAGNYen71T1
         SlvUs8H73cR/iiIrBMOVXk3tlaSuCrmXwhz1GIcEjOjawbPszPuJFgRyfsvEMv9ZjaIB
         tWhHts7NmYQIRVmT1vP3c+uM4WVlUtVGHQyNApyUpPrHSPvSSmqRZt3s03vri9TiqpL6
         ZHN+wwIaADqmYZHoLDvBIs8KBeoUq1E17wtTegO/bV2zOoggTpIOIpt86liywpMFfxX8
         jbKGP/KCLf4ijHoiledfPNOnnmHidA1EN0syFxw7XEVdjcX9Uty0rICXV7sNKEfFQTG9
         uufA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351876; x=1796956676;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KZ168Z4UQYB0S5tMoGtobWPahXm42E3kmwK4uvGXGV8=;
        b=OdyApoTumwWHLtUkFb/E09lz7CwDFFqp90J6IJVuZvGZDVUn1CqAurrCi+fo9nQMtT
         jYmCaycJxy6KIbX3bVIAY+qMhHsgXENjdkPqxnH87b1I5FnunSsWNyJkg1p2ucWeGD0J
         kLOf57sQazI7Ie6q7dq+AjEzRBhzND+KfaVPdCaD7VEfG4/UGerR8m5xMvuVgdxiXbMO
         1DryqnNcB49D2L/TBUqRttvPf2pZn4NnUN6Owkk/pTGfSXuTH29e/w68A50SPnED+rhm
         J9Rem4h2cnOW38JqtmbEDP8RPT1xYFEYw/fSYo3/4h2JcbWk5QKu1XFxSBx3LnVZCw+o
         ZiFg==
X-Gm-Message-State: APuU4Z+ycXatabNHixnKjblP54ut1NzATeAnodC05mT7bK6n485jq65R
	He0UHtKDnbxhdQFgqsZvohqQfeX1hiStpGUqZ2QYEBFnojKsf3TJgEvK
X-Gm-Gg: AZFdTZcUt4j959zCzJi2Csustry9T8bz8+4uVAa4Txc7QD3lZz5I5NgpSAoOj2MT4XX
	XtYt6lH8uLDEEtZ13fI9D/9R/Nbm4PvrBTy+Vc1ZvM+oxfdcSzsLp2YMklGP+qrU3RNyuPxXhS+
	b9sd++vOMn1N0moP3uSNxIfElOvSGq2ci4tzGfCif/XOR2kzbGVAyR3cxLvy7xNmdxnt2Q2DYNS
	1IByQ4BTGKIKqeZ5tLiGmJwUKXffCqYhm5AnpU6exWLGxVPhe5ME9xCPnB/Jw/qjcrR2xNshHnj
	xp6t3hJOlcFDmE+zQ+Q62MEKAZgt8sCxWvXnTxQktOKDvgTS/T0NEVe01X+lEEmyDzGMuyWeA2T
	CdF0fH8V0hOVtBzbaKb3cIVx53NkRQCFIvNVAvR0hS9sXj7Msepu2X2T1A5w9aIU/Lq6quaqx4R
	B1z27I8z8eES1/0bEMMMUSxrJ4l4T9s+rKAcwShjE7yXmdrgBSSVB1hVkj65rnn+4HyrFN2Ig2V
	yzGJq9cluZYkVs/V9Upk/SVG6RHapLp1NNvd1I2I1uENmEpY2KnWyTHaxd6uqQxL40DIv3c8MV+
	RAk05iPIvMGWZqlbUbWadFPPIJDKA7TndKmcJDdlGRzk7utXZNHgTlWiD8KZmKh+YgQgO0l0s96
	+M7JG3hfh4Zn19o5nU/gTe1aT/okcFk0EMrFTuv1ycjrlB5yx1SOPdkfyd2SLYS/iUdipaJk++d
	ijzf7iKYtRCEENU5Z3vCecFZPZ4hZfVj7u6PmiRV9iNqK9crogDGyQOq0=
X-Received: by 2002:a05:6830:449e:b0:806:ab05:c1dd with SMTP id 46e09a7af769-863f890b916mr961322a34.4.1796351875600;
        Thu, 03 Dec 2026 18:37:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:37:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v4 0/5] net: stmmac: support ethtool rx-all on
 sun8i
Date: Thu, 03 Dec 2026 19:37:43 -0700
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XP22rEIBAG4FcJXteikzgme9X3KL1QM9m15LCNb
 khZ8u6dpgtdCktBlFHn+/UqEs2RkjgUVzHTElOcRi6qp0KEkxuPJGPLtQAFqDWATBc/xMzLWEc
 5r67v5aIlIGIIHTgFSnDveaYurrv7KkbKcqQ1i7efEybeKeRv9nZ3po8LR+dbg3eJZJgGDjoUQ
 Ws0nrwypUMD0DReG1V6aFuLtgrUKt5ocNdPMeVp/ty/s+gd++flPJREZW3dWAvB4MtxcLF/5vh
 dXOBeMY8UYKVqSZWd57m2f5XyVwGlHyklK0o7h1ArQkf3yrZtX3tjbuauAQAA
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>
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

Patch 1 supersedes the standalone sun8i RX checksum-delivery fix [0].
The series also serializes changes to the register shared by RX DMA,
pause thresholds and runt forwarding before adding the rx-all switch.

[0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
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
James Hilliard (5):
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: dwmac-sun8i: serialize RX_CTL1 updates
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h       |  10 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 185 +++++++++++++++------
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   4 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  59 +++++--
 9 files changed, 191 insertions(+), 85 deletions(-)
---
base-commit: c1165beb053a652299b1503b2dd7674ced0b1596
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

