Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882985;
	b=UK48VM37qd7r+1L+Q3gwiekrtHybqNhNFhHxME6nfkiYXecacaZdNsa9384TSIvv3vcb
	 VUyC309wY/hX0Jq0IOduIBWGvUDGkrg+D0RLtKAbYGji2fufy5Dnnyz87I4XAEwHyAuEB
	 JKR+hjfZeJ1/pQDC6ToRq83oRCyQZWpo2H+InJyeYSBQyjouLgb5S9DgPEdsY9tFwl6jc
	 DfVHkRNaFr8a6smqeauGKUfa5LBlnzt84P1ysqCvpPgYrdv4CCvUAFspcD/IyirDKA3h3
	 Heagyfdo+EQeq7F/WhB2LjCtZrarX3Tu8/aH/b0alRmDNXtPP3pTP4PchyqKjrFHoYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rA7gLoTodcqrRWGoVzBlxomnubwxFfeLRFJEelvV8dQ=;
	b=CW9wvzA//wLoPm70+/29G1dKgtMzWeVGkp2A3NiBAWV6IZ24QrqrtmH59JLuARcaZp5l
	 4I8qZk7H7LVZuAPF1Z4jTc22dA62YpDWCHpjd0IvKR0VgKNpFBGQgvG6AfUTrol1nHY0V
	 Ysc+L3ZDnXps49kKWn1XXi2KlW8SV+s9D7UhN5pp6uI6s2xwzbuVl0RXvaOMIiQ0484yr
	 wHfrySFHx5CXNDbtefzPzyOa12FUMBt2BRfYt5P7UH1j26XfYN5MhW5Kk+ZAWo75UzG5i
	 B2kuT4dzAraUg/mo6nAQN5eWd3uSfFfnOQZnSkSFL1rZDpPNADQDUFRp+VMP+E/iDog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSrAaWdm;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083FF606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083FF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSrAaWdm
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so863972a91.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 22:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882983; x=1797487783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rA7gLoTodcqrRWGoVzBlxomnubwxFfeLRFJEelvV8dQ=;
        b=WSrAaWdmoul1SsQWHgRfz8vLEvlh4Sgv8HEcil4ilR3GTv0aqzJg232YSe4+LC7xCl
         Lk5hGmgPlf9WZiBEHR/Op2/8B/7skkX3S//w4RAQKftVuyfIoz4a7ZckcQGWEce+2fNB
         AXfyIJBeeKh/C0g7tdeUgvgBPju41nIszMP39deLiOJ0xF8hir6ha7BPrHSV3tgNMMqP
         LF39aXpruvvVhiqC9C0dexWlRF5ygLjAq/6VrnIJ/AZX4ibfUQeehfwBkyRmQoKTwsnF
         vGlDJNQhogfAOvb0SFHig9piVS3lDSczzZwpebaklN1vzmrVsKcZr5XT3liZihOKeYYW
         k+pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882983; x=1797487783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rA7gLoTodcqrRWGoVzBlxomnubwxFfeLRFJEelvV8dQ=;
        b=0gXyAamgERX4vpjDrnvrabPKNleBgw/MjdA39Da0FpoG+jVbZbkSwdGsdKb0218Itu
         juwwDNoYIPr+OORWfe6JX6QFjtkrrLBv9Uxgv87WnpF6HYezckEdBMA+kCS0amehfRWD
         uooUNdb54f5yS+SrOzIuPi7KOaRQtfHHB/C051j+rDz3pz8jWqs/Hq7DZxxM32LdPx1o
         ZuFZl5NBlQpmAcc/X4fgJufHJp7BwR3tGNf+MIgt/Fq9/15GDI7ugdq8QnwVLWztuUC6
         tckEHhRfQcHYjSE18bgmelgTXPyNunNjoLQTr5Y2+ueJXJHq2XBwxGwta050qTCk0pU6
         Ilhw==
X-Forwarded-Encrypted: i=1; AL+hErG27b+vc7LnPiVkLabXGJZxUc9yJEbAcP18gRL3w5XDWeRTt32TeWmxexWXqsSWnhZa0zXk2p4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFsyouWicJQ+iFANBdavqcfQhisOtPW6FbUD/8puAlyaPUSnnC
	Jo+ZmLqFizCbKiw9J9aqG/PWGf1RnOe9FGxK6V7KNvfq/WfDcry2P/tVEkqfiA==
X-Gm-Gg: AZFdTZf7dwIrFqOMM8c4SJxjvLCaxrxeFTCV1bsCF4P6K8BNg6+vt2xyZPJlb1/kM+a
	sbhNOiZPYtHBqrL0AjW7PLy2ibZZIRt83iw8tOuCEoIZHe3OQCFxzBsdAHEBpi0l3npydXhq0Hn
	pYdrfMfJxEBztvt7KHfNsqiIFcibvTLB0VzeMFM49/mp8DCWkqo6iK47BX+WFZjNjRJY4KrCnPw
	+uhthmWnvhN9ljCHbWylpcySrEhSdiaGPYCBtIuVy3M4X4SF15d2PBU5ZxxU7NywBilmFkT5FJX
	BZdaVRqnFSi3jAkCOt2BSVxIUfvQftD09ApVmcGzrqiv8KJ1jCo+YrmyWTCMozfhWZ7Ylj3VJer
	kPFISgYypk//c9VhNJdA9AcCEqaIYy85yQ5oLjGsAFucdC1barOJJD/BVifE1fSHnh5EjZgtuWh
	ahyZVxNSHARbAG5WXRc7EDv5LgDFIBR+uzAPtRHHW7h9hj9Zjta3CD0P0cpDnMRFGTt2wgmArcW
	Dj1telE1qDP6r+Dg1ytVIJrBD8N+uNTeisSakNbqu+0qf4zB0VjHHoYWGAN9mRRRbC+r8P7a4kx
	XuAXwS3VJ4q+dEpFm4dMYyO/ErU/FnYCoWQqgXrvchAW8k9/7VZIF1ELnRpmq/LvseLO//6GBNz
	8CQz4LO4gTvc7JpqUUikUn6zeomxgVwpLsJ6Zka/4yizbstM=
X-Received: by 2002:a17:90a:757:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b86f35a66emr3937844a91.14.1796882983217;
        Wed, 09 Dec 2026 22:09:43 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm3035705b3a.0.2026.12.09.22.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:42 -0800 (PST)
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
Subject: [PATCH net v3 0/3] net: fec: ptp: guard disabled PTP clock with tmreg_lock and preserve reload_period
Date: Thu, 10 Dec 2026 14:09:33 +0800
Message-Id: <20261210060936.3482778-1-shunsheng1218@gmail.com>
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

This series fixes missing fep->ptp_clk_on guards in the FEC PTP driver,
disarms FEC_TCSR before gating clk_ptp to prevent level-triggered PPS
IRQ storms and soft-reset state mismatches, and preserves an active
PEROUT reload_period when a competing PPS request is rejected.

How these issues were discovered:
- The missing clock-off guards in fec_ptp_adjfine(), fec_ptp_enable_pps(),
  and fec_ptp_pps_disable(), as well as the reload_period overwrite, were
  found by source-code inspection with AI-assisted analysis.
- Wei Fang pointed out the same clock-off issue in fec_pps_interrupt()
  and fec_ptp_pps_perout() during v1 review, and confirmed during v2
  review that clearing FEC_TCSR before gating clk_ptp is preferred over
  managing PPS IRQ enable/disable depth.
- Sashiko AI reviews pointed out the level-triggered PPS IRQ storm case,
  the delayed perout_timer race across clock-off, and disabling PPS while
  the PTP clock is gated.

Overview:
- Patch 1/3 replaces fep->ptp_clk_mutex with fep->tmreg_lock so atomic
  paths (hardirq and hrtimer) can synchronize against PTP clock gating
  while keeping clk_prepare_enable()/clk_disable_unprepare() outside the
  spinlock.
- Patch 2/3 adds fec_ptp_clock_off() to W1C-clear TF and disarm
  TIE/TMODE/TDRE in FEC_TCSR before clearing fep->perout_enable and
  fep->ptp_clk_on and canceling any pending fep->perout_timer outside
  fep->tmreg_lock (preserving fep->pps_enable for fec_ptp_restore_state()
  on reopen/resume while keeping PEROUT software state consistent with
  the disarmed hardware channel since PEROUT is not restored across
  close/reopen), starts fep->perout_timer under fep->tmreg_lock in
  fec_ptp_enable(), clears fep->ptp_clock in fec_ptp_stop() so
  fec_probe() error unwind after clk_ipg disable never touches MMIO, and
  checks fep->ptp_clk_on across fec_ptp_adjfine(), fec_ptp_enable_pps()
  (honoring disable while clock-off by clearing saved software state
  without MMIO), fec_ptp_pps_perout(), fec_ptp_pps_disable(), and
  fec_pps_interrupt().
- Patch 3/3 moves the fep->reload_period update inside
  fec_ptp_enable_pps() after the clock-on and perout_enable checks.

Stable backport note:
Patch 2/3 depends on the tmreg_lock conversion in patch 1/3.  Stable
backports must include patch 1/3 before patch 2/3.

Scope boundary:
Clearing fep->ptp_clock in fec_ptp_stop() only prevents probe error
unwind after clk_ipg disable from touching MMIO; PHC teardown
synchronization between fec_pps_interrupt() and ptp_clock_unregister()
in fec_ptp_stop() and PTP-core sysfs/ioctl pincfg_mux serialization
remain out of scope for this series.

Changes in v3:
- Patch 1/3: Use the existing unlock label in fec_ptp_enable() per Wei
  Fang's review; set fep->ptp_clk_on = true only after all clocks in
  fec_enet_clk_enable(ndev, true) succeed, and gate clk_ptp before
  clk_enet_out/clk_ref/clk_2x_txclk on disable.
- Patch 2/3:
  * Add fec_ptp_clock_off() to clear FEC_TCSR (W1C TF plus
    TIE/TMODE/TDRE clear + readback flush), clear fep->perout_enable and
    fep->ptp_clk_on under tmreg_lock, and cancel fep->perout_timer
    outside tmreg_lock before gating clk_ptp (preserving fep->pps_enable
    for restore on reopen/resume), and clear fep->ptp_clock in
    fec_ptp_stop() for probe error unwind safety.
  * Start fep->perout_timer under fep->tmreg_lock in fec_ptp_enable() so
    a delayed PEROUT timer cannot be armed after clock-off cancels it,
    and check !fep->ptp_clk_on || !fep->perout_enable in
    fec_ptp_pps_perout().
  * Allow PPS disable while the PTP clock is gated in
    fec_ptp_enable_pps() by clearing fep->pps_enable and
    fep->ptp_saved_state.pps_enable without accessing MMIO (returning 0),
    while continuing to return -EOPNOTSUPP for PPS enable.
  * Remove the duplicate pre-cancel check in fec_ptp_pps_disable() and
    always return 0 (checking fep->perout_enable and fep->ptp_clk_on
    under tmreg_lock) per Wei Fang's review.
  * Switch fec_pps_interrupt() to spin_lock()/spin_unlock() with a
    single unlock label per Wei Fang's review.
- Patch 3/3: Unchanged from v2.
- Link to v2: https://lore.kernel.org/all/20261207114906.2893788-1-shunsheng1218@gmail.com/
- Link to v1: https://lore.kernel.org/all/20261207070110.2593457-1-shunsheng1218@gmail.com/

Testing:
Each patch was compile-tested with W=1 on x86_64 and arm64 (0 warnings)
and the series applies cleanly to netdev/net and netdev/net-next.
The QEMU tests (x86_64, KASAN + PROVE_LOCKING) link the FEC PTP
implementation (fec_ptp.c) against simulated MMIO, W1C FEC_TCSR,
clock-gating, dual-FEC shared clk_ptp, and persistent level-triggered
IRQ models across S1-S22 (including direct/deferred PEROUT close/reopen,
hrtimer_start under tmreg_lock lockdep full-cycle verification, PPS
disable while clock-off, probe unwind with clk_ipg off, suspend/resume,
and concurrent stress): all S1-S22 pass with 0 illegal MMIO, 0 storm
IRQs, 0 leaked timers, and 0 KASAN/lockdep/WARN diagnostics.  The full
FEC MAC clock-management path in fec_main.c has been source-reviewed and
compile-tested, but not exercised on physical i.MX hardware.

Assisted by AI (Claude/Gemini); all code and test results were reviewed
by the author.

Yaohan Li (3):
  net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
  net: fec: ptp: guard PTP register accesses when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec.h      |   2 +-
 drivers/net/ethernet/freescale/fec_main.c |  29 ++---
 drivers/net/ethernet/freescale/fec_ptp.c  | 146 +++++++++++++++-------
 3 files changed, 111 insertions(+), 66 deletions(-)

-- 
2.34.1

