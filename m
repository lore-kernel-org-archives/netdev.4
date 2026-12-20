Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735549;
	b=fR1ocU+Qcx3nYHbA8k3tiBP5NrrCdjSeLgOYR6c8sxYT1w+V767qIdMMF/BlIDblajfU
	 kt3GZsf/niu6Q9NqS7EWiDRQPOKImHS5kiVYTSP03uvxxzWVt8cxIhMxfBXuM3v3au5Xz
	 79aY61g0r3ydRUdOlhpwWBmXmUKp5qaFZf/X5EcA/O3ENkPa6As2sjY2bB3PSy5rcYcaz
	 6ad5cHJbHfAJyX4wrBJ7yJtg3KSN5ksYYo0ZaCvUxr8IpWW2xEGQUcPsxyEt45Kpo8smi
	 Kd2EmdzD83Q0hR6mK7SkQ0H8TNv6o5VozJj3S9fOFumuqYRIDhqy2lfGHyGnLrI0JuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=XC5wUgbo/NyERJj7MnM2B07BBokP4HxAnHzZrPkOllE=;
	b=YOjPrEM4KEmURgxzYRMNv18LCCZSuuxyTDYc51MPfws1lcZV2Ls8fxy3QU/X35qy8iP4
	 5Tc6XllMzMe/+6WJ7WsEjQVnDxWEj2IxP42r65TWWtGx1co7Jf66nrvx1uhhKhT/Nfnsd
	 6LNFTLxFKiESQvK+NZZSoZUPoNHZCGvYqujKAIiVuZahPDF/N4i6rQYdhMhGtL1l1w8ZO
	 lqkqwb1BStI+HsWxAMNV13dUBFCc6SrJm4McomJb3150tdYKjrnqbmN3VYD+isx8G6yBc
	 Xj6CDdV0Ud3dk3lV8yJHcE86l+sWpIYNRQVwI0kEqBoJFsiDJD10pJOMoTUCgOT1uVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DU/agLkF";
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBB1606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDBB1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DU/agLkF
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8479f46ecd8so1411041a34.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735548; x=1798340348; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XC5wUgbo/NyERJj7MnM2B07BBokP4HxAnHzZrPkOllE=;
        b=DU/agLkF1SOvgPFNJSFhC/OiN+0fcxWyGPU+v5Sm7XXYO3gD0TmEDnJBrwFHMzA6r8
         4Ta+0BgsX+/0eh4RRbV2TqwSFk5bvdK/fVsoBFiFfRA/MSUykzMtyC5ITB2Sht5l7ebb
         SHpkYw3PVTEkkuFKAgT5fC+5rvph7BDWwRzFFSouoWGBq0cPS/Dcxy2jv8qUaZjWmX2y
         usuKe9iYOglRs82htJER5ccBa1M3LKQNbCYzuvCB8TRC9T2M4R/cclsl5bIAE+LUTLd1
         AdzntnNxnU1RO9lNnHxOryxWZzJJhyYDx3xL4yGnamKa4orpUkMx3AfM9k9+TJ3dMTpH
         KXXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735548; x=1798340348;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XC5wUgbo/NyERJj7MnM2B07BBokP4HxAnHzZrPkOllE=;
        b=d89WfPBbPdnN9a/3j0lmZBmKj1O8uMMIHt2SkWYYecrWHdnkIhJSui/dqiYI2H0Sgi
         1JAvEnNyv2rrPWsalNXUfaPQIZJ1aDsXiv05zk9Is0likwIvCK17DHPbvP9RSVEDlRr8
         94jwVU/ep29xwIBriccx/RJRXQ81Zb+a0u40fsGvXYa+eeKr2zheLYjtA12wJXY7HQgy
         uUMBnryISBFln3CpDzDdaxhM9lYO93yJsRIbGxGCDKbhCtKnMjBlX0P3TXuu2zC5Y6BI
         40IzIHw57oas/M6RlKXossEga2fUbTIanz7CeC6OWb0rMNMUvNdkCpnxzDYjHew5og7R
         KVBA==
X-Gm-Message-State: AB4q+uHt4On5jtp0zwVqMMNGnQETkE1ycrzMMmX1LT7Brp4qQRztRNYb
	rPwQNF/ZMwLzgamQ6if5q3XqX0C5dI3ruATIN73gHXmZchsUps2qEu+5
X-Gm-Gg: AZFdTZdh7RsRMGJRn1oZLJWsvrx/j4Luwn2Han1OkoMP4PfVPTxQLMRoe90QhQnMWly
	OqCwalfMao2OQyfFx/09efCXcm1IHS0gUNmVJhRxkjA37lJhhsqTBgRZpa839kT7kUc9pF4vC9z
	w2dbJoXVgxxURYa/8VdE4fNIrF7ZyOf+JdVdVKGcte9C8tRIVjFLjv372Mm4hYZHr7COFzCQ8Ck
	7zRpmxJ3op2enOIn2qKb6UG78xA4WX75OIXraLnC21bXVigl/z9Sp0MLWhofTFg+eW87jgUyTUH
	hBiVlvpUEeb91JnGg1yc48yAlA4D0fNKD6TRWscYFiGRTGHJqMw5zH1mO9UY7bQiF+FME5E4rEo
	+LLuA2NxIStk3o+WoDDZXc+/Fzztr36sUHTUiu0ElftbK5VkgExd1p5SZNAcmiOyCb70cNgLIz/
	UQEXY5WGMLImAaCFJs1y7VlykLlxz7H8radY3foEaRwAHbfIJDPWM2mEIyixPnmY0lVtKcq556h
	inOp2jHoOOFpfWD9thugWwKqt/yE9Rd22OB6fhZKE60W/GWwAw9ZFc7367JIsm9cJGYGJ65YmgA
	mLHi9LXhPWWI7jbsGJIU7Jejr0acw4kNBV/C1z3VIqLGRi+ANf5NheInJ6BOhraMTjI0YZ3PWew
	YAG8umquFcArwV5qPGPtIbEXDuvX2sVqbkNS2ZnnnGk4zTqDjiD0LVEMZfeiql1KIu+/DrPnxMa
	N4fUtTbuKXRWktozSVl8lv6F+Tzna+J5BCODtnmd+WC1PrRUAn0yO9qLKJSbRqNHzvpoOCcjrxc
	RQ=
X-Received: by 2002:a05:6830:411c:b0:829:8a9b:de79 with SMTP id 46e09a7af769-8664e5350fcmr2138806a34.4.1797735547660;
        Sat, 19 Dec 2026 18:59:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v7 0/7] net: stmmac: support ethtool rx-all on
 sun8i
Date: Sat, 19 Dec 2026 19:58:55 -0700
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XQ3WrDIBQH8FcpXs+hJ/GrV3uPsYujObaONumSN
 HSUvvvOssJCRxiIctDz+6tXMVBfaBDbzVX0NJWhdC0X7mkj0h7bHcnScC1AgdUaQA7neCwjL60
 vsr/g4SAnLcFam1IGVKAE9556yuUyu6+ipVG2dBnF288OE++Uxm/2franjzNHj/eGiAPJ1B05a
 LvxPgXjfLRgKGQXQLuIsULKOqG1wTWmUT77Wd+XYez6z/k5k56xf27OQ0mrnPPBOUjGvuyOWA7
 PHD+LEywVs6YAK3VDqsqRZ+8elepXAaXXlIoVpREteEUW6VGpl0q1ptSsYAZASmzo6lExS8WtK
 YYV0D5l34QQ/ip2oejVf7GsOF9no7LSOcWlcrvdvgBT36X+gAIAAA==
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
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

On H616 the PHY can count a bad-FCS frame even when it does not appear
in a packet capture. Enabling rx-all lets a capture see the complete
errored frames the MAC can forward. On this hardware, a 64-byte frame
with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
forwarding enabled. Both lengths include the FCS.

Patch 1 prevents both receive paths from counting an error again when
a poll leaves a descriptor for the next poll. Patch 2 relies on this
to count a split frame once, even when its last descriptor is deferred.
It supersedes the standalone sun8i RX checksum-delivery fix [0]. All
seven patches apply directly to net-next.

The checksum drops were observed on H616. The race between phylink
and XDP reconfiguration was identified by inspecting the driver and
checked with forced callback interleavings on the host. I have not
observed that race on the board.

[0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v7:
- Document why address-filter status on accepted frames is not a
  receive-error drop condition.
- Rebase onto current net-next after asynchronous RX-mode filtering was
  added, retaining its updated set_filter() callback signature.
- Put the sun8i RX status override in the existing MAC operations table
  rather than as a standalone mac_device_info callback.
- Count a runt once even if the MAC reports an unexplained error
  summary without setting the length-error bit.
- Narrow the reg_lock comment to the registers it actually protects.
- Link to v6: https://patch.msgid.link/20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com

Changes in v6:
- Check RX ring space before decoding the descriptor in both receive
  paths so a deferred descriptor cannot update error counters twice.
- Preserve the error counters from the last descriptor of a split
  frame while counting the length error once.
- Rebase onto net-next after the RX FIFO pause thresholds moved to
  DMA setup. Rely on RTNL for rx-all and RX queue reconfiguration.
  Keep the per-MAC lock for RX_CTL0, which phylink still updates.
- Link to v5: https://patch.msgid.link/20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com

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

Standalone checksum-delivery revision notes:

Changes in v3:
- Explain how both RX paths select their decoder and why the default
  is installed after descriptor selection.
- Clarify that moving the checker enable preserves its behavior.
- Document the checksum-status requirements for stable backports.
- Link to v2: https://patch.msgid.link/20261122-submit-sun8i-rx-features-v1-v2-1-24a2564f6edf@gmail.com

Changes in v2:
- Submit the checksum-delivery fix alone for net, following Maxime's
  review. The RXALL feature will be submitted separately for net-next.
- Link to v1: https://patch.msgid.link/20261120-submit-sun8i-rx-features-v1-v1-0-5058fecba6b3@gmail.com

---
James Hilliard (7):
      net: stmmac: check RX ring space before accounting descriptor errors
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: pass the MAC context to set_mac()
      net: stmmac: dwmac-sun8i: serialize receive control updates
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h       |  12 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 145 ++++++++++++++++++---
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c   |   3 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c    |   3 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   7 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  10 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 101 ++++++++------
 11 files changed, 219 insertions(+), 76 deletions(-)
---
base-commit: 88c9578b625e9f79217bab3aef1ca6697d5d08f8
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

