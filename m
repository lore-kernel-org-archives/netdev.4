Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310838;
	b=OerYQBZDCKyHgsME8MI58cxwhUzXDrJDyTatZStIV3jGFo1p0JbK6G4VB/AvfWD6R69q
	 ADmpBM6ziOOjfSQnKneNVWv4KW2k6Gm5D1BthoVelOHIAo+cLf7udR4fiHcf6545OmhyI
	 YzXUdXy7QtFrcPnxZav0TxOOcku+lSmIgDn2uVWpgf1yz1O7JCLK34Qdto2NgbXX/q0Bv
	 5TNl65yX+N4Qw5p6xEovw5EpqV04madZ9w9kRZOVACG/HkHkV8UEv5xKgB6V8WwGORiVE
	 zQ30wCHM6mqiY9segxo078f6h9zUPZY03BdfX9FmCyNC/HBpXXCvrJGJ9WPeXzo+Srw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mnD0rX1XbDDpFzro87Ft8elBx0jTnVAPGCxOI017Ktw=;
	b=KPaUbxZMB+b/N07Wyc9t53QoFaxX5tYaN/EQe70/ZGlWPV70ZZmGJBxn69R+/zp5c+Xr
	 UUj+gqoGRaz0KMu6CQjeIhXBTGhvukWOpeUHNpWI0JyC+TEUZkmaW8vM65z3vSrtNYwBo
	 0CQO3y8CVBpq1XOPdPJruWyjT7YjCWPWwCaYo9vAQO1Osn1Ynf8LG9rUyJUhYXerkj1CA
	 7xKFGiuQyS9i6g2LPM0CN7ChvflLkFOjBCEaRdcnPIDyGCbvWBLidIt2PMUO/1YK+WgDF
	 +fJ1qO8kVimR4ItPdBi8mOFrcbUZhfgqd9Oci1LDPWhFQDWbekegHFnhWylEapfO4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzY9ws8f;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A808606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A808606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzY9ws8f
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so125764a91.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797310837; x=1797915637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnD0rX1XbDDpFzro87Ft8elBx0jTnVAPGCxOI017Ktw=;
        b=GzY9ws8fJXJf9AXVrw5kM63aD7ozkrRzfOJXU/8MKxH1WXM8On1PVLnLcsqJwPhYdW
         q3SxkhMiIyIp/IQqH6kMUop2pfuRsn3avXEqCjjJ8lF9b7AfbG6BeNkhOuMnENqIgwm/
         97ATaifMlDzILIpNpejZM5aQlHaiZOKtBLJeV3PV2qmou+QH4Z/qgY9GIrd0alXov9Ye
         YBU8hIqq5a3KSLUeDzzdMz/J6U+iLiHGEbclzKV4lMAHKTzLxXAgCqEyV2hhb2C+cVnK
         N6p0MjtnP5rAD6xzkwgCoVwdeSedqxyFhJKc0PEXvIn6pjsSUEF1JEU5m3ZpV6sxAJD/
         Ae5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310837; x=1797915637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnD0rX1XbDDpFzro87Ft8elBx0jTnVAPGCxOI017Ktw=;
        b=MjlMYhBfXAYdBruDNW3XP+277xEC+mxdhbXwuLruOmuuSObPt7Eh3qWb2KNdD5Xj6l
         apvaN366wlYyPxNGby+Xz4Dqv4XLXcuO22gkb8rouPzlxNPZC7/430XsOBXQd385CH0g
         T+1qb5I1S404QQEclQZVkojD0cj870ilf/rJ3P7bKinqxzLS6MWn7NGAackisqJeP7o7
         O9qGDC4H8WycG2Bkxk9/Cg5/GUit9TnRRi/1iN5/PjuD8fC6n1Vu3W6b//qxFNAME4kO
         oKveRIfZS4n4gjFaYpO2E1vFyLxWj7dRTBrpO6N+kmehGF7DxyZnfeMOT94Mi6HEKaBM
         Kz5A==
X-Forwarded-Encrypted: i=1; AL+hErGS6EgtPon6mLz0Sb7wmYsQ8qKdnapeJ8WM8gQPCess+IrculNVRiWSK7Kn4ZEKvmHA9r9lWlU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH32Yn27R97V4uGfH/sW7moB25V/TfSXp/0PsRSyuDZorrugUZ3
	d6Lk0ZseFCmu+zgTNuBFPrh9+SWJw/jFxkOe+mgxmcb5FfSQoKjKKF9j
X-Gm-Gg: AZFdTZcUfg8Dsjy7cTT03RpZf8yETEe4c1NDZnfOx05FmbQC7IYCL5Itl4zjK0/tB1n
	De9Lllapz+JWe5MRSoHs7kp8L6yyKnamgLSoTStClFAy6iphkNIqeOt4tHwzV5UxjuBoxpdFaOl
	YW6mBowNwFWdSPcmMTTZPVU4m6sweSBaWAAHLwv1czwOWo4pCwh5YTbE6rH8bQMqiWHvr5F76ZH
	3DQXnj5gbiWS06xQEGmhnFt+h6KtF2CB5PqeU/pcKIi0V/Wxv3XBGL9wyV91lMzlri6X+GgVR4a
	KMesyRoVLvv/e+sLski9naSGjf+/HZz9t6ptajnq9LWuIHJDq5uHLNRQYq2I7YgWKoJXJChADUn
	B7ePsDyxuRhXVnw3w4bdgE+r4euMCcXXlViBAatiz+0uOqvCKKy8HLj2XPae25tjczsAP/hxE6U
	BO2eUFcezaYofEZDrd9WhcXwmMJCgRE27ECDovAVVYgtzftCObmfy7jG1k4FlftzvfDPLczN4R1
	fBvTDic26PGwhGSGjEcjVuoPDwUju7FLQAq6AfsQveusOcr00C7ofAQNe26xhU6pbMANLnn+JPA
	fVUDXtQWovLA9oaRxjpfmM22UU1p59SA8Odhq43VXRrPi+uUXax8UwnAesnT5Eknl5SLB0BsKx9
	i6J9jdM9Og7uvKBe7hSm5UYHVojM1g8BPHwm4uJzOkVsKDqcU+4aU0K2K9Xzbpj2AOU1u
X-Received: by 2002:a17:90b:3b85:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b9313ebbcfmr1074485a91.0.1797310837350;
        Mon, 14 Dec 2026 21:00:37 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm571829b3a.20.2026.12.14.21.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:00:36 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4 0/3] net: fec: ptp: guard disabled PTP clock with tmreg_lock and preserve reload_period
Date: Tue, 15 Dec 2026 13:00:27 +0800
Message-Id: <20261215050030.1809001-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series replaces fep->ptp_clk_mutex with fep->tmreg_lock, guards the
remaining PTP register accesses when clk_ptp is disabled, disarms
FEC_TCSR before gating clk_ptp, and avoids overwriting an active PEROUT
reload_period when a PPS request fails.

The initial clock-off register access and reload_period issues were
found by source inspection with AI-assisted analysis.  During review,
Wei Fang pointed out the atomic IRQ and hrtimer paths and clarified the
i.MX WoL stop-mode and FEC_TCSR hardware behavior, and Sashiko flagged
the shared-clk_ptp level-IRQ, delayed perout_timer, clock-off PPS
disable, and driver-removal PEROUT cleanup cases.

Changes in v4:
- Patch 1/3: Add Cc: stable@vger.kernel.org for the prerequisite
  tmreg_lock conversion (no Fixes: tag).
- Patch 2/3:
  * Keep fec_ptp_clock_off() in fec_enet_clk_enable(ndev, false) with no
    fec_suspend() changes.
  * Keep fep->ptp_clock non-NULL in fec_ptp_stop(), and use
    fep->ptp_present under fep->tmreg_lock to track whether local PTP
    state is initialized for channel use and clock-off/stop cleanup.
  * Follow the existing FEC_TCSR readback convention until TF, TIE, and
    TMODE clear on clock-off and teardown, leaving normal PPS/PEROUT
    disable writes unchanged.
  * Cancel fep->perout_timer and disarm FEC_TCSR after
    ptp_clock_unregister() in fec_ptp_stop(), and note the patch 1/3
    prerequisite in the commit message.
- Patch 3/3: No code changes from v3; update stable metadata.
- Link to v3: https://lore.kernel.org/all/20261210060936.3482778-1-shunsheng1218@gmail.com/
- Link to v2: https://lore.kernel.org/all/20261207114906.2893788-1-shunsheng1218@gmail.com/
- Link to v1: https://lore.kernel.org/all/20261207070110.2593457-1-shunsheng1218@gmail.com/

Notes on scope and testing:
Pre-existing PHC teardown ordering in fec_drv_remove()
(ptp_clock_unregister() vs the devm-managed PPS IRQ and ethtool tsinfo)
and PTP-core pincfg_mux serialization are left out of this series.

Build-tested after each commit on x86_64 and arm64 with W=1.  fec_ptp.c
was tested in QEMU x86_64 (KASAN + PROVE_LOCKING) using a simulated
MMIO, clock-gating, shared-clk_ptp, and level-IRQ harness; fec_main.c
was only compile-tested and reviewed by inspection, and the series has
not been tested on i.MX hardware.

Assisted by AI (Claude/Gemini); reviewed by the author.

Yaohan Li (3):
  net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
  net: fec: ptp: guard PTP register accesses when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec.h      |   4 +-
 drivers/net/ethernet/freescale/fec_main.c |  29 ++--
 drivers/net/ethernet/freescale/fec_ptp.c  | 170 +++++++++++++++-------
 3 files changed, 135 insertions(+), 68 deletions(-)

-- 
2.34.1

