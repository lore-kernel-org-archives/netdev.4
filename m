Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361478;
	b=MYIagi2/3WJhvTgANewfRVZX4ax3h1bKK048rOPvsdRnB6ijvJCpvKghV2CgzuQbhkvT
	 fqMrmUnscLxy41nCqefcF6QdbnN+ulVv729FvzGni5pUZ84iE7NY3E/MAsbaQwHPYgyq4
	 Rz/2Q5yUI9Du33iFJa7vIdw6kM6cCDNlO8uWooGmaLqzucIzrFR8eXtKVpByJQtj4W/nn
	 FHfmjotxp69kKWjp9vy+CIJkjY2QepBFN59iSmtkaIMUjxYdfHz+EF1sV7comfgV9CC25
	 WUOScw6tDdZVHFT8qKCBRQrmzIaYUS0pmVMwYi8JZSgXkaS9WrcMzuko2RHva65qDPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1xX7kQCtUkrN+9T0sPFLiyKMkeo6ZU9EGPvJ5YOB/Sc=;
	b=jRmNbEy5V5eMEQ2SM7yEaWSgCwx5DUSwkFDjPMmn2eHSsAuxLvKInFNiHCUcpvdrF3HJ
	 O24xsxQ9o4X7ao7vhOrZ1YZqCdq24oJ8W7ZcZxnYIziPXg6MFVVp15Y6NfzKQcPytZoXm
	 DsttR+AjfGNytxcGeVEb1EVMKwwW9gFeqe/TkwF14lGY5IBXZ33t411VW0StzvyZ58G5L
	 wrhReUGq9Y+0GasOeBXqkywqoYjLctjG8MWSpjnbCQo/t4Sz31htR4lgEwdeXBCcpeNbC
	 gVJd/F3CVsM4C1MSIDsEF5JcbNa8rpxjZmTx/NVCht8uhZsaUa1ENSubVRJU5UGJDjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kULkqB25;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186CA606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 186CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kULkqB25
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-847ac7ccd85so1059511a34.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361477; x=1797966277; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1xX7kQCtUkrN+9T0sPFLiyKMkeo6ZU9EGPvJ5YOB/Sc=;
        b=kULkqB25BOvZNGrie2/IqkjNoc2M7P/3BwbhoUULogFZBNl4r/GXZUBD56YZOFypVH
         0IwFLJyZRU4VfVEG4d3C2SkDeenkvD1FlWJI4y0fYkAXjWK2qmu3oikWxwWDilOwf3c6
         YX3OnADzOVeoy8UYlapFvSulJmIWVNdtXNp5qksmlIjZIAyN++ywOwlp9eyNs5gHYbIa
         4l7QWdugqeCB1Yw+I/DuiqTfASErkcec5tAjAQH8zxJT6yXtl7Qv3O4MEvv60ddDCqNw
         jNisPBJP07u7ytYjigzcECYSFPmepuEKE2kdHaauqiOY293baGKKne3tKW8PqQ/GMh/3
         oSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361477; x=1797966277;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1xX7kQCtUkrN+9T0sPFLiyKMkeo6ZU9EGPvJ5YOB/Sc=;
        b=Ye0npedTxbkum2JdgNNO3uVmlpXq8jtFp6motA49Cgi1pxlJUPc6MFbEurCBAJjmgj
         Liv+2inWJRtee70TSxTzN61fJXFZrHijsaEl2X05YIPGUOFhnxTqpa1GSmZjiZlVsLtC
         z6gZI3OwxIPwNShxGxV1ewbHVoZTaPJVNkt73fAYH2toK+PaDqBEtm0iaEZhl8loX6DY
         4H7Xa2cFlCTGgVgiYRkBlu9VJousWBdagC2TsIzDcGbyDA1cciqS2WDKhJILJJhYVLbA
         F1SPb85JBM0my7m0FEX2lrx8wNtv0zHpE6g7KHdcUF4W3p35yGTd84X/BLL1MCLQx3L7
         5F/g==
X-Gm-Message-State: AB4q+uGMOMxLH7KIQvb9OK06M3wxJ89NbkMIqansdVDbHXIOQL/d4cj3
	zkXFxfDhGiNd6UgYw1IXOwe7nyvzHiUA7hNx7Ni8IKMUT4Qo53hSzoW5
X-Gm-Gg: AZFdTZfFeXWcjxlISBJpj0u4ryDvjKa+yWTY829EyRpD3EuwHmLaw5emLwf0bau9U3w
	iitTrPIJbGeGqbpdtNX/MFnA3XceTz3361LE1YnZTbQGTvhwWvOvbM0YnEyPdspo9eEs77vr4lU
	XBgVqp0P1Ng0iJbKfOa8pWG2bmr4aL2O+yQZYDyJXeBvlGvojVgtzF/QBdW0rs5uVAWoGBS4zsQ
	dxp8T65s12pXOI/M7B4jEJAZlMn/EnZoqjC3gk6LitYJbHg5/IKYNxPH6Eh5Joxvy5t3KuikNaa
	g7D/dg60pFa6XAy9nosfRvSNQEd6DLXm+UFrUDwRNBIA6fp2yeo+NyGD9Q1/avWhB1iV8YT3FqE
	QBTHpDh8QdtxQyleAi/EvPWQNlZx+TPbHL4VMZv5BvelgVSCik0ZQ0QP1rmB+BiQEOu0AZzic2A
	PK0SmEv0kAhVsxuQ3ufN2r+9id9+GIgCucOeYx9KgLmQzOBvLho5WlDzp9gUwMJVLKfiN5ncZd0
	Bd4KaD+kMo3ymuXf2jcqfh85hAMumSmov9eb+XdnmwKUmiALI8cKOm58uMSKhEKsiQyvvgInUxc
	Hdmuv32QXZKXNSSsfYF745ybARp/beJVF0mskKYRTVEt2cA++o4JlfT8LfygZpMmyOJeYPx+eWu
	dw2NoNFj4j1lrXGS+30l/CtPeIyxKQJ+AoQCiGYGbfoMBBjSxbEf5Hyev2iugwsgVSTc23QgS/T
	xBMy9UpVXddTRTGwABvYNhsSn9+MGewz6f6iux2E4NjQMAEEq47puVv4M7p1LI2ajT1gVNZf3oi
	SMR
X-Received: by 2002:a05:6830:910:b0:834:b015:ae9e with SMTP id 46e09a7af769-866196e3ec5mr251954a34.12.1797361476905;
        Tue, 15 Dec 2026 11:04:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v6 0/7] net: stmmac: support ethtool rx-all on
 sun8i
Date: Tue, 15 Dec 2026 12:04:28 -0700
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XP22rEIBAG4FcJXteik8TDXvU9Si/UjLuWHLZJN
 qQsefdO04WmgVAQZRjn+/XOBuwTDuyU3VmPUxpS11KhnjIWLq49I08V1QwEKCkB+HDzTRrpaE3
 i/ezqmk+Sg1IqhAhOgGA0e+0xpnl1X1mLI29xHtnbT4eIdwzjN/u42+PHjaLHx4B3A/LQNRR0y
 oyPGH0wTpXKqhhMQPDoS2+N9CH30YM1TvtVv6Rh7PrP9TuTXLF/Xk5LcCW0NlZrCKV6OTcu1c8
 Uv4oTbJXySAFSigpFHj3tRu+V/FcBIY+UnBQhnVNgBCqHe6XYKvmRUpDiIoDDQIbM90q5VfSRU
 pIC0oRoKmvtX2VZli8u1stsOgIAAA==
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

---
James Hilliard (7):
      net: stmmac: check RX ring space before accounting descriptor errors
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: pass the MAC context to set_mac()
      net: stmmac: dwmac-sun8i: serialize receive control updates
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h       |  14 ++-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 136 ++++++++++++++++++---
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c   |   3 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c    |   3 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   7 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  10 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  96 +++++++++------
 11 files changed, 205 insertions(+), 78 deletions(-)
---
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

