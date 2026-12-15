Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307502;
	b=G0SNXZS9cMkgRSAGElw9d554YLa+JqGNkzHFIVzCv66dLehav43Br/6cZKZG7TyGXssk
	 MsfiO1i4rVrer8uw/tWvH91CWXY5coHUHixWntNlBkQFsI4T7memXvpDI4683s/t7hIOS
	 vmjMlGt5CVi34063AyZYvzTS6Op9pPxbKiy4Pd60B0yfwVdrPkbCl4UbGk7Vtx65ooLlK
	 r5dfCg/9lC1h4mcLFSuNzGkYoKeL8Tc9CxC5U1NET+uzGinMPLjeD9detdqVUtDKxfQJ5
	 f1VJQ6YKlv2uA+leqC+QsANCLT+CfyNE1eBmCT2zWoRl78oAOZDIOHG9pizYybJ+7OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6QpconkseaPz3w6lKelMvbphkaKWMFcLvgQGEpoqDY8=;
	b=iN3RStYfvrEbNdL5MImqv2gUr+d9OoQNV2bfdW79UCoCsKMEKZX5jschKD/3e1j7yz/q
	 mZGsNmOVKIXPg1aTYi1IK8EvxtCgUN5B8RU95fbSR/tRfPfQuNbkPftL4I4N7xvhSDw+o
	 CH1a1v3fBdiZdaSQs1ghuga+dYTXXdAtc07TfeA7NeKY4MB3nmO8kL27mU3/RijVves2F
	 sey1qCpcbCTkJ/DHmb2/jx/mKbUlFTnLQTPioxW+UMGIXO/pGUUgzFqqIYZEI2koMbsEF
	 GPYBvQjrbnjr26uCmnypSvAmyi1v/+oheRiPD2t+6CQGMraB8mXtUY9yYNpohavo7tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwLb98Ux;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43312606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43312606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwLb98Ux
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so571815eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307501; x=1797912301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6QpconkseaPz3w6lKelMvbphkaKWMFcLvgQGEpoqDY8=;
        b=nwLb98UxrB99abG6j+uQkYFkb7kBewTzhpzTwOfUM+CR7SfFohMzngjNyCuRuqtyRW
         QeS0hWTzvqGC1N/wv3UW3kTofyNI7UsDnz+JRs8LEX8x1NNzDQcuDpRj0rPkf2bXsKvR
         YaN3qPzqs/753iJ6YrEs6UZrOOgAQ8+nd/7I1GfSwKdgyhw09csz7NOTINhsnT1sqCzF
         IbRqURh/uwTr60o75qM0PG5gNcWP4i3eMUYxfWwipZAHYKsi5pr9HwqMkSh3CtY9gpCs
         cDo9mnOh8hS7kVgUcuPqNdUTUoFPnhrOMCw+eSjdE7nfcRHQ5MYm4Ozhbs+01y8ww9wG
         KUAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307501; x=1797912301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6QpconkseaPz3w6lKelMvbphkaKWMFcLvgQGEpoqDY8=;
        b=q+pp1bGq50um7E0W1B1Kg25NISWX4NKf/fnuR2KJpJn1+Czbe9BO61kuxhzNKHwlIU
         hvqCnSRxGoz30uScRLBOGJ3hqfywKJO8fgmAorSD82MhjI/0XKHaP2/+uPzAXC3vASLR
         5cZZhJJ5YqKLj/hMqcKOP8kiykeAJMqppUp559uEBV9YyRzjSc160GbA1L5MfFWfHRbb
         LmwBjx/A508gMiqTeTyJdXr2kschgtwJflc+3nfBnt/fCpo9RrY+jIKkb5yU4NT9a5MP
         24Pbz0bGr9aQur19poUjZ/cFl0rb+xhjfmSg2+fUQnA30EIz28s9N6aVQ/+sfhZuo6EN
         s4NQ==
X-Gm-Message-State: AB4q+uExf+1L9XcVL1L05yxcwTxm5hVOOZMW53pdengJs/QUizLt39Z0
	LzZjX03aVbRFCX8KedCr/6q/+CTGTOa0tWNxtnxEIS9kSrd7dlhClBgHauTJZQ==
X-Gm-Gg: AZFdTZc56C33TAxPGgG82cSFi04RLXfDPzgwe5pUHUbcJ97T9Y+urNE9ZQSfyWL+9CG
	lnWqd8Ly9WREMjuJ9nVi1YGJv1+s5qY0C44NgR0fOCQHaqut3JXW59sC3dNTE480Yo0bY4HhAT5
	m68iFUVT7WITEr4HDGRJpTyY5arGmtCVGpntm0DeWMK2RLfJjkTPUgJ3A36dMvjZTQAqGvv1QWU
	HfAsHc3I3KNoHqKnW9R4wjYRraF6zlFFSmddnXI4vyT3RaWSRAgzVVhRs0YfgU/Er6cNv9ZgwId
	LR6EUZGA3JuGJh6xx6SqM8l4GnE7uKxNJWfzS6pB9TM1UGrgHCHndor2OIlTwvdlQqG+BzROt0I
	K6su9vw0BwD/qvapJHJYbD9f87oiHmm/Ybev1lIi3JIkgdpRn0cdkwoSDuLrKMzPI0q/PJHMsNH
	iRcpePia9eSr9suas/4095SNOlmIs4vA0ldMt1lTwKaQq2tN3q3/sDfiDVfmvxWSCq4bCLRKAPc
	y+K9xKk74eCnNZIgGgamekHJa3UJG6RIhSGT+Mt/6yUVUr855xIkMJx9bZ+GrVL0A7OkOhvL+zv
	QFuXa0oHHfnpmCtK1nfDwX+Y1wOycg==
X-Received: by 2002:a05:7300:7315:b0:381:c532:3d88 with SMTP id 5a478bee46e88-389fc95358emr11696492eec.23.1797307501055;
        Mon, 14 Dec 2026 20:05:01 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:00 -0800 (PST)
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
Subject: [PATCH net v7 00/10] net: au1000: Bug fixes
Date: Mon, 14 Dec 2026 20:04:45 -0800
Message-ID: <20261215040455.33732-1-f.fainelli@gmail.com>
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

This series fixes RX descriptor recycling, receive filtering, MDIO error
reporting, TX ring synchronization, MAC/PHY lifecycle ordering, and TX
bounce-buffer bounds in the Au1xxx Ethernet driver. It adds a LAN83C183
resume delay required to recover the MTX-1 MII clocks after PHY power-down.

Discovery and reproduction:

The MTX-1 open/close/open hang was reproduced during live testing. After
closing and reopening eth0, the MAC could run while the LAN83C183 had
stopped its MII clocks or was still recovering. The interface stopped
responding. The PHY resume delay in patch 8 and MAC/PHY sequencing in
patch 9 address this observed failure.

The other driver fixes were identified through source review and
regression analysis of descriptor ownership, MDIO completion, teardown,
filter restoration, and RX restart paths. The TX buffer bounds issue was
identified by code review of the unchecked copy into the fixed-size DMA
buffer. Those paths were not reported by syzbot, and the AF_PACKET
oversized-frame path was not triggered on hardware. Patches 1-7 and 10
have Simon Horman's Reviewed-by tag. Patch 9 changed during review and
has no Reviewed-by tag.

The detailed PM cases in patch 9 were found by Sashiko review and manual
inspection. We confirmed the recursive WoL locking path in a host harness
using a PHY driver with get_wol(). We also forced PHY setup and resume
errors and interface opens between the separately RTNL-locked suspend and
resume callbacks. These are host reproductions, not observed MTX-1 hangs.
The MTX-1 LAN83C183 has no get_wol callback, and the callback interleaving
was not reproduced on hardware. The v6 harness comparison fails the
WoL locking and interleaving cases. The v7 harness passes all 27 cases.

Changes in v7:
- Add phy_init_hw_and_resume() to phylib so partial PHY power-up cleanup
  updates the suspend state under its mutex and calls phy_suspend() after
  unlocking. Preserve the original setup error if cleanup also fails.
- Detach the netdev during the full sleep interval, including when it is
  down. Track whether suspend disabled the IRQ so resume can skip hardware
  restart after an intervening close.
- Add host coverage for the WoL locking path, PHY setup failures, suspend
  callback state changes and recovery. Rebuild and retest on MTX-1.

Changes in v6:
- Clarify patch 5's AI attribution and move its earlier harness results
  below the patch separator. Identify the locked-copy comparison and
  the oversized-frame test's dependency on patch 10.
- Keep an administratively down PHY suspended across system resume in
  patch 9. Restore PHY configuration and power on the next ifup.
- Attempt PHY power-down after failed initialization or resume before
  gating the MAC. Preserve the original error.
- Record the MTX-1 reopen hang and distinguish the hardware tests from
  the PM and alias cases found by inspection and review. Repeat the
  hardware and sanitizer campaigns, including a direct BMCR check.

Changes in v5:
- Add Simon Horman's Reviewed-by to patches 1-8 and 10. Patch 9 has
  changed and does not carry his tag.
- Mark every PHY registered on the MAC's MDIO bus as MAC-managed for
  system sleep, including unattached aliases. Prevent independent bus
  PM from powering down the physical PHY before the MAC stops or
  accessing MDIO after its clock is gated. Manage the attached PHY once
  rather than issuing duplicate power/reset operations through aliases.
- Reinitialize and resume the attached PHY after system sleep even when
  the interface is down, then reset and clock-gate the MAC again. Leave
  the IRQ and PHY state machine stopped for an inactive interface.
- Allow ifdown/ifup recovery after a failed system resume: skip
  phy_stop() for an already halted PHY and restore netdev presence after
  freeing the IRQ. Initialize the PHY on open so the next ifup retries
  both initialization and resume without requiring driver rebind.
- Extend the PM reproducer with alias ordering, lost PHY configuration,
  and initialization/resume error recovery. Rebuild and repeat MTX-1
  boot, Ethernet lifecycle and device-PM regression testing.

Changes in v4:
- Correct the PHY-disconnect commit message: the attachment path uses
  polling, so describe device/module reference leaks and the stale
  netdev attachment instead of surviving PHY interrupts. Document the
  existing repeated-reset hazard after register_netdev() failure.
- Narrow the TX critical sections to descriptor reservation and final
  publication. Copy and pad the packet outside the IRQ-disabled lock.
  Clear TX_T_DONE and advance tx_tail before dropping the lock when
  submission reclaims a completed descriptor, preventing double reclaim
  by a completion interrupt during the unlocked copy.
- Document that the SMSC PHY driver must bind before MAC attachment.
  The tested early-boot configuration uses CONFIG_SMSC_PHY=y; loading
  smsc.ko after genphy has attached does not replace that binding.
- Add the LSI/SEEQ OUI/model comment and document that the LAN83C183 PHY
  ID is shared with the L80227, which receives the same conservative
  resume delay. L80227 hardware remains untested.
- Add MAC-managed system-sleep callbacks. Explicitly stop and quiesce
  MAC RX/TX before stopping the PHY, including PHY states without a
  link-down callback. Restore the PHY before MAC initialization on
  resume. Handle inactive interfaces and keep failed resumes detached
  with the MAC reset; prevent IRQ-disable nesting on a subsequent retry.
- Move the link-down quiesce wait outside the device lock and use a
  sleepable wait with local interrupts restored. Retain existing atomic
  waits in the duplex-change and reset paths.
- Extend validation with TX/PM sanitizer harnesses, simultaneous TX/RX
  traffic, RX-stop descriptor observations, and device suspend/resume
  tests on MTX-1.

Changes in v3:
- Drop the no-platform-data MAC-address patch: in-tree platform devices
  always supply platform data, so this is defensive hardening rather
  than a fix for an in-tree configuration.
- Drop the buffer descriptor free-list insertion patch: the affected
  list is only rebuilt during teardown and is never consumed again.
  The series now contains 10 patches instead of 12.
- Distinguish MDIO write-completion timeouts from pre-write busy
  timeouts in the diagnostic message.
- Clarify that the LAN83C183 recovery-delay patch and the following
  au1000 MAC/PHY sequencing patch are both required to fix MTX-1 reopen.
  Keep the PHY patch first so its delay is available to the MAC fix.
- Remove the unreachable initialization-error branch and PHY rollback
  from au1000_open(). Correct the commit message to distinguish the new
  synchronous PHY resume from the existing initialization-before-
  phy_start() ordering, and reconcile the reset comments.
- Expand the TX bounds-check commit message to cover plain AF_PACKET
  sendmsg(), PACKET_TX_RING, and oversized software-GSO segments.
- Rebuild the kernel and root filesystem and repeat MTX-1 regression
  testing after the review changes.

Changes in v2:
- Rebase onto net.
- Reset the MAC after PHY/MDIO teardown, and avoid MAC control accesses
  when its clock is already disabled.
- Use sleepable polling for MDIO write completion.
- Advance tx_tail when submission reclaims a completed TX descriptor,
  and consume transmitted skbs outside the lock with an IRQ-safe helper.
- Restore receive filtering before enabling RX, with the address-list
  and device locks held to keep the programmed filter consistent.
- Resume the PHY synchronously before MAC initialization, clear cached
  link state on open, and use acknowledged link/duplex state under the
  device lock. Place the LAN83C183 recovery-delay patch before this fix.
- Add a TX length check to prevent overflowing the DMA bounce buffer.

Florian Fainelli (10):
  net: au1000: recycle RX descriptors on allocation failure
  net: au1000: clear all-multicast mode when restoring hash filtering
  net: au1000: disconnect the PHY before freeing the MDIO bus
  net: au1000: report MDIO transaction timeouts
  net: au1000: serialize TX completion with packet submission
  net: au1000: restore receive filtering before enabling RX
  net: au1000: restore RX buffer addresses when restarting the MAC
  net: phy: smsc: wait for LAN83C183 power-down recovery
  net: au1000: keep the MAC stopped until the PHY link is ready
  net: au1000: reject frames larger than the TX bounce buffer

 drivers/net/ethernet/amd/au1000_eth.c | 296 ++++++++++++++++++++------
 drivers/net/ethernet/amd/au1000_eth.h |   4 +
 drivers/net/phy/Kconfig               |   2 +-
 drivers/net/phy/phy_device.c          |  36 ++++
 drivers/net/phy/smsc.c                |  27 +++
 include/linux/phy.h                   |   1 +
 6 files changed, 305 insertions(+), 61 deletions(-)


base-commit: 145480b28ca82e9fae789427cc4569e596515a32
-- 
2.53.0

