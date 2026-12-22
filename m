Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961535;
	b=afAkeuKS7GwCWDTl3lrjX182wKRngScnkFc6oy7n2sK740HF7am9ui4GazBkHQPUN0l5
	 u184Tb+mTT0mvKpyuGWstVPr8HEgySqfR3KY4bnwdYZLjzgzSqEbHxhnL8PqmZem7CvqM
	 HuFxONwlF1Fsuwk9P77xJrtdNZT71OoCT4B8AhhhyyegC0Itr0hA8l2qIZoq6IqL3nEPi
	 VGTdO4fKL0JBMNEKSF/Ot0xn92Qx4L91llnD0zJGGKB1ZkCYs2Vv4pj6F61Sqq7G2lhej
	 wJ6SXh3t+0GCaGYHZIF37hWUYWnxSz8bSGy5xefmesMVRoo7kDGSOcrWYUmGxPrFxrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zwHOfmNLbYPbkvvGR/Tsgw4/4SiirYAVxwn0X3BeiH8=;
	b=bY2NOon5EV20T0k9VDtAWEU0VzDl2ZGPprNSwea6QtXmr4MsaSDglJL5BkgyXofBQKqN
	 SbjNSdsE1AVQ7DPKv2NujsEZFdRyzrLHmGL5vBjQcT88RKqmZyeotSxTkqCxxWkYO3Pyc
	 AR1gfqcY3jrhKxZr+zozg4plRJf143DADMlUwsnGm4NjmXEhpBYvYej9YX268k/pjw/ok
	 Tc3usx9KPW6qmGlFMy67T8DSyZOhzmPfTNtxwYufvmH8hBpJjTvRyAF8oH5GHdFSV5sTn
	 5LHe5WqYewJiRo+QbkLJeZH4Cy4blei2GRvSSk/66BJi/2g8HxAJxMRMcy72bbjAxFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlUxYxE8;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFA6606A339
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AFA6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlUxYxE8
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so1368861c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:45:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961534; x=1798566334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zwHOfmNLbYPbkvvGR/Tsgw4/4SiirYAVxwn0X3BeiH8=;
        b=JlUxYxE8jE1pPQjyJ9sCClS6hzJ5kRVwviM/CEAO0fVXwMn7XHya4WhAgETjQfVvj1
         4Q7GpT4+zRaC6BBacS7oCtQQdqjy4CbJ50qtKqfgTgSx4QSMlhsX1k6Rc1raj1J0aF0H
         aMg6RG5Ka8otZwNnwR75U2U1W8PrHj0ZaEoUcspToU6tr6nIUE3P38bjj7tpVC5/Kr55
         tlsIQJ3qw7jDnSN7t8z5LZ12XZoOWyIjtb7zhdyP0iyq13ehBTWv9qV6KlK1dggCqPfC
         umVyX+8v/sXaCCLPApK3xRvnLBaJVOXKxKR9LMs93We/QgUTl0lyTkqadyP3jnqiOf4/
         3uYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961534; x=1798566334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zwHOfmNLbYPbkvvGR/Tsgw4/4SiirYAVxwn0X3BeiH8=;
        b=hu+booazu9jyz+bRjQ/hhpmVOQBHtZXe00YezzUQ64ZzS8M+93/u5YwBLcZTggla8H
         9ILapN2UvVlPdfFiJTWhbSgeIdfI+AWaZkTNOu44/7DCCMVk0USySlYNhT4rBlt2vO40
         BO0gTpnvbl4B+8v4cIbG2skKt2WbArcOil9thAZ52ousAWfPuep83tCwaL/g4nGj0BX1
         HBLcSc39bOvW8XIWzUUyiMZN66jAXY4VYmDPeEEB28NZsKZWJMRWoG7LWPW7dU3vgTcK
         0gs5jD/+T7v8RiSpAWVAz6s7n/ObxyoSwUqBihKIZVBBtaMgSq0J+7/ipZP9bL+nkwEe
         yeJg==
X-Gm-Message-State: AB4q+uHv0QTpJDIYB0/kGs7DMpAq7fLRv4w/B8cRZKX4PiqtKhvjAUwz
	hpSFgS9a8nM25Y4At4r0huWT8tcSiwcBDBVD+Fo1w/90wEDr/VuMNMMf0VQm0A==
X-Gm-Gg: AZFdTZeUh3ujYx2Z0esw60wPMcPrQAmqt5kIWh6GMdBsxU62U4Bt6HjycEbzrKWYaqR
	JxbdSEnyK0Z+2u2OBQuyHy4FccCxmor69Ih/lG76JuSW0N7iPJsT5vdjy95Uls3LtC66N4r22Yh
	yx3talkzbMemuGTo7xJIt/q2xlkvfIydYekOliKtY5NIWnJTN4/zLW9PDPMLMbiowBFdNImdw9b
	kY8AEstZAF7+FYmsrXqJElxIz9ShEO3fgxbZiUSBfqF8KVvBW0URM9CECazHisPEN+DwLltOmfG
	YUmfqWT1dU17ulN7/3ABSdXb7PvFHzbJXJ1TcG9TSXxgIpfYl8sp2NkBKOVLh698JRlJPqeMXea
	ZjURkenBoBwNfyN94pPJIrLcLFkqCNi2RW59OI0qu5wWRcbgJMyLmuTfgPPDMj3YgmAnlOdMiCI
	7YeHTfRvd8X+qLO7WcnMjRi3xf0mFk9zFHKi4HNEDgAoLUj3NqozhMMGZ06+zix0sgiMAP8SZxF
	lFfd81W2WmGtP7+bOBJJQ7sLUymWZyaZZrKQASgXhVrj3PFhOLmkTzkVTPs2ZBxAPtfzhmCaxD4
	wbqN2kXyIkynCIdo1VubQmdF8QqxEg==
X-Received: by 2002:a05:701a:cc01:10b0:1b6:2426:d846 with SMTP id a92af1059eb24-1c9b7410682mr2818552c88.17.1797961533476;
        Tue, 22 Dec 2026 09:45:33 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:32 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v8 00/12] net: au1000: Bug fixes
Date: Tue, 22 Dec 2026 09:41:21 -0800
Message-ID: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

During development on a Meshcube MTX-1, I reproduced a hang when
bringing eth0 down and back up. The interface stopped responding.
The MAC could run while the LAN83C183 had stopped supplying MII
clocks or was still recovering from power-down.

Patch 8 provides the PHY recovery delay. Patch 10 uses the helpers
in patch 9 to resume the PHY before MAC initialization and keeps
RX/TX disabled until link-up. Patch 11 handles the same ordering
during system sleep.

The series also fixes RX descriptor handling, receive filtering, PHY
teardown, MDIO error reporting, TX ring synchronization and an
unchecked copy into the Au1xxx TX bounce buffer.

Changes in v8

- Split v7 patch 9 into phylib helpers (9), MAC/PHY ordering on open
  and close (10) and system sleep handling (11). Patch 10 names the
  companion LAN83C183 fix in patch 8.
- Preserve the suspend state left by phy_init_hw() on error. This
  avoids a second driver suspend when initialization fails before
  resume. If the resume callback itself fails, still try to power
  down the PHY after dropping the PHY lock.
- Add phy_suspend_for_pm() so a PHY kept awake for Wake-on-LAN does
  not abort system sleep. Propagate driver errors, including -EBUSY
  from a PHY_ALWAYS_CALL_SUSPEND driver. Existing phy_suspend()
  callers keep their previous behavior.
- Retain Simon Horman's Reviewed-by tags on the unchanged patches
  1-8 and 12. Patch 12 was patch 10 in v7.

Previous posting
https://lore.kernel.org/r/20261215040455.33732-1-f.fainelli@gmail.com/

Discovery and reproduction

Source inspection and regression analysis identified the issues in
patches 1-7. Sashiko AI review also identified teardown and TX locking
issues, the unchecked TX copy in patch 12 and the PHY power management
cases. OpenAI Codex assisted with the review, implementation, test
harnesses, regression testing and patch descriptions.

The reopen hang occurred on hardware. The analogous system sleep hang
was inferred from the PM call paths. The probe registration failure
and oversized AF_PACKET paths were not triggered on the board.

A host harness with simulated PHY callbacks reproduced both v7 failures.
With a suspended PHY, no soft reset and a failing config_init(), the
driver received two suspend calls with no intervening resume. With WoL
enabled, system suspend returned -EBUSY for a down interface and on a
retry after a failed resume.

Testing

- The ASan/UBSan harness passed all 43 PM cases on v8, up from 34 on
  v7. The TX harness passed 432 ring cases plus the busy and oversized
  packet tests.
- Built the MTX-1 kernel with CONFIG_MIPS_AU1X00_ENET=y and
  CONFIG_SMSC_PHY=y. Also built the affected MAC and phylib objects
  with CONFIG_PM disabled. The boot test used a separate Alchemy
  PROM fix outside this series.
- All 11 MTX-1 boot checks passed. The LAN83C183 bound at address 31.
  Exercised 15 down/up cycles, unbind/rebind and device PM with the
  interface up, down and never opened. BMCR_PDOWN stayed set across
  a separate PM cycle with the interface down. These tests used
  pm_test=devices with freeze. Suspend-to-RAM remains untested.
- A 20-second bidirectional iperf3 run recorded five missed RX frames
  and no TX errors. Earlier revisions also showed missed RX frames.

Changes in v7

- Move PHY setup and error recovery into phylib. Drop the PHY lock
  before querying WoL during cleanup and preserve the setup error.
- Detach even a down interface across sleep. Track IRQ ownership so
  a close during sleep cancels the pending restart.
- Exercise WoL locking, failed PHY setup and opens between PM callbacks
  in the host harness.

Changes in v6

- Clarify TX locking and test coverage in patch 5.
- Defer PHY initialization for a down interface until the next open.
  Attempt PHY power-down after setup errors before gating the MAC.
- Document how the MTX-1 hang was found and add a direct BMCR check.

Changes in v5

- Collect Simon Horman's review tags.
- Manage all PHYs on the MAC's bus during sleep to cover unattached
  aliases. Operate on the attached PHY once.
- Restore PHY configuration across sleep and allow recovery through
  ifdown/ifup after a failed resume. Extend the PM tests accordingly.

Changes in v4

- Clarify the PHY reference leaks and repeated reset on probe failure.
- Move TX copying and padding outside the IRQ-disabled section and
  prevent double reclamation while the lock is dropped.
- Document the SMSC driver binding requirement and the PHY ID shared
  with the LSI L80227.
- Manage system sleep from the MAC and wait for link-down quiescence
  with local interrupts enabled. Extend TX and PM regression testing.

Changes in v3

- Drop the defensive no-platform-data MAC address change and the
  teardown-only descriptor free-list fix.
- Distinguish MDIO write completion timeouts from pre-write timeouts.
- Clarify the dependency between the LAN83C183 delay and MAC ordering,
  remove unreachable initialization rollback and fix reset comments.
- Document the plain AF_PACKET send, TX ring and software GSO paths
  to oversized TX frames.

Changes in v2

- Rebase onto net. Reset the MAC after PHY and MDIO teardown and
  avoid accesses to a clock-gated MAC.
- Poll for MDIO write completion. Advance tx_tail on reclamation
  during submission and consume the skb outside the lock.
- Restore filtering under the address and device locks before RX.
- Resume the PHY before MAC initialization and use acknowledged link
  settings. Place the LAN83C183 fix first.
- Reject frames larger than the TX bounce buffer.

Florian Fainelli (12):
  net: au1000: recycle RX descriptors on allocation failure
  net: au1000: clear all-multicast mode when restoring hash filtering
  net: au1000: disconnect the PHY before freeing the MDIO bus
  net: au1000: report MDIO transaction timeouts
  net: au1000: serialize TX completion with packet submission
  net: au1000: restore receive filtering before enabling RX
  net: au1000: restore RX buffer addresses when restarting the MAC
  net: phy: smsc: wait for LAN83C183 power-down recovery
  net: phy: add helpers for MAC-managed PHY power transitions
  net: au1000: keep the MAC stopped until the PHY link is ready
  net: au1000: stop the MAC before PHY suspend during system sleep
  net: au1000: reject frames larger than the TX bounce buffer

 drivers/net/ethernet/amd/au1000_eth.c | 296 ++++++++++++++++++++------
 drivers/net/ethernet/amd/au1000_eth.h |   4 +
 drivers/net/phy/Kconfig               |   2 +-
 drivers/net/phy/phy_device.c          |  64 +++++-
 drivers/net/phy/smsc.c                |  27 +++
 include/linux/phy.h                   |   2 +
 6 files changed, 332 insertions(+), 63 deletions(-)


base-commit: 145480b28ca82e9fae789427cc4569e596515a32
-- 
2.53.0

