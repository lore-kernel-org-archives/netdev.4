Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417648;
	b=gv6+MVMZisDBE9tL74oudTPSzDsHzJ3JvoQSVQb7gF3MR0idyvq6HGVSGLeLul0kq9Zh
	 fJxsTRsGhXyF24hOOHTpi16wf6C3mBVoXY85OPtCsGc6RuP4zuvCU2rVPmdxvOrPlY/9i
	 qbn//ggodcZcaZOhtQk41VXFNaCGsNEge468F1iWePs+mY8jJPc9hO+Rmyf72X88ZOXcp
	 9EdgJtdJyESOFmg97Pyk1U49u8q7N6aSKP+RlFLjZncpxJlCWYhd4mkErf/euUKZipg9U
	 GVYTJ6JkAVTGTExw2+fKVMtQa0EK8V7+IgCjgY0jWBtb7TAs42yKeId5nUrvjgKm0hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417648;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-malware-bazaar;
	bh=MFePRgeiAmhKfkvWUq/pMLk1etDGIxTK3z5Eeef8/UE=;
	b=A6cCyRIlnwA4Fmkuofj11ixm4dgtcvOwb5cEpNdzzPPJ2peGsvetFQ4CF1lR90uRn28i
	 /rMJvrfqbFDSSrBBztgjeQ328OF1k+pTZsQ4uMPYKAlHpxjM48Kto7OFwCNL0aMbaCGsx
	 oe0KPZcBgvLKKPCAQOyuLMtl6vOTlTtz8l7bJFCFTDNWH0SDyF8+oxrIR/lC5dn+AdV4B
	 pz0FTOC9g5IzwPKVQtSTNEsOndUjOYhSyuaEVndUZDt7GsImFLrbnhRGZmYyfuKklrgI7
	 0aOUwu9rTum0w7+J9S0/rACphK7mb0P1SShhz30KxSTEiYeNxuYVklqHXr2nViekMTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=OgIpqIsS;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338CA606A31F;
	Wed, 16 Dec 2026 10:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=OgIpqIsS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=MFePRgeiAmhKfkvWUq/pMLk1etDGIxTK3z5Eeef8/UE=; t=1797417646; x=1798627246; 
	b=OgIpqIsSDU6gk/GV1DOK6PZK6XSBqr0tWnCP/p4HyU5x+Lwm0wq4LPAi6qqV0WyKBqIT+86bjiC
	f9PvNeLtpu0eTiaewcxV0F8rQ/2qD+P/9cguNdS1T5OPqnpI94IgGZCVgClNufHk5IuFMDKUMcPwV
	0Ipu5O8p6zrnjowVMpILrUGn2SUMJKRuL5UOs4BqNioGTcp+CicSzk0SKDyh2PnnPSNB84QkjAgoA
	q3i/u1q6kpmUzmGmMfxd7UIyhFBAj6aPI9Tf1uSy8ogl/CW1nAC5wT114u5kes7zWyugEqRkiBdfo
	WNj/9K1ftJsZuin0OG21uxWh9pQxSeNEft8Q==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdmR3-00000001lIy-1P09;
	Wed, 16 Dec 2026 11:40:37 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: netdev@vger.kernel.org
Cc: linux-wireless@vger.kernel.org
Subject: [GIT PULL] wireless-next-2026-12-16
Date: Wed, 16 Dec 2026 11:39:40 +0100
Message-ID: <20261216104033.94618-5-johannes@sipsolutions.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-malware-bazaar: not-scanned

Hi,

Couple more driver things I got and am just passing
through, I didn't really have time for any reviews
of stack patches (and nobody else cared, so I don't
feel bad about it).

Please pull and let us know if there's any problem.

Thanks,
johannes



The following changes since commit 9cecd5856d2c3dae5f6b1b0b45fabdbf4ed256e2:

  Merge git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net (2026-12-11 11:19:31 +0100)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next.git tags/wireless-next-2026-12-16

for you to fetch changes up to 7aee823b8369b8cbe799ce9bc5787c0b0c0d9f0e:

  Merge tag 'nxpwifi-next-20261216' of https://github.com/nxp-upstream/nxpwifi-next (2026-12-16 09:00:36 +0100)

----------------------------------------------------------------
Almost only driver changes:
 - ath9k/brcmfmac/iwlwifi: couple of fixes
 - rtw:
   - some AP mode improvements
   - injection improvement
   - prevent RX drop in RTL8922A/D
 - mm81x: build fix for CONFIG_INIT_STACK_ALL_PATTERN
 - nxpwifi: couple of debugfs test modes

----------------------------------------------------------------
Ahmet Zeren (2):
      wifi: rtl8xxxu: limit max_rate_tries to what mac80211 can pass
      wifi: rtl8xxxu: limit the retry count in the TX report

Aishwarya R (1):
      wifi: ath12k: add hash table for peer lookup in struct ath12k_dp_hw

Aloka Dixit (1):
      wifi: mac80211: allow EMA beacon retrieval without MBSSID elements

Andre Eikmeyer (1):
      wifi: brcmfmac: keep ARP and ND offload off on Apple BCM4355 and BCM4364

Antonio Martínez Ramírez (1):
      wifi: rtlwifi: rtl8192ce: report no signal for frames without PHY status

Artem Dinaburg (1):
      wifi: rtw89: usb: cancel TX URBs on probe failure

Augusto Carneiro (1):
      wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx

Birk Skyum (1):
      wifi: ath12k: don't count a vdev restart as a started vdev

Bitterblue Smith (2):
      wifi: rtw88: usb: Avoid crash with dynamically added device ID
      wifi: rtw88: Iterate stas non-atomically in rtw_wow_fw_media_status()

Chad Aldreda (1):
      wifi: brcmfmac: fix join parameter length in IBSS join

Chaitanya Tata (1):
      wifi: ath10k: disconnect stations on every firmware restart

Chih-Kang Chang (2):
      wifi: rtw89: support TX of BIP-CMAC-128 management frames
      wifi: rtw89: recover from RFK overflow on RTL8852B/RTL8852BT

Chin-Yen Lee (1):
      wifi: rtw89: protect TXQ scheduling with RCU

Christopher Griffin (1):
      wifi: ath11k: read a station's TX rate and durations under base_lock

Dario Binacchi (1):
      wifi: brcmfmac: fix use-after-free of the watchdog task_struct

Dominik Engelhardt (1):
      wifi: ath9k: let mac80211 handle filtered non-aggregated frames

Emmanuel Grumbach (2):
      wifi: iwlwifi: mvm: fix beacon notif size check for old TX API
      wifi: iwlwifi: mvm: fix the HE GI/LTF reported by a v1 firmware

Enver Ikromov (2):
      wifi: rtw89: fix retry limit and NO_ACK status for injected frames
      wifi: rtw89: pci: fix NO_ACK TX status reporting

Eric Huang (1):
      wifi: rtw89: 8922d: write path diff registers per PHY

Faisal Hassan (1):
      mailmap: add entry for Faisal Hassan

Gaston Guevara (1):
      wifi: ath9k: don't check CSA completion on station interfaces

Goran Sustek (2):
      wifi: ath12k: report size 0 for unsupported target memory types
      wifi: ath12k: skip unknown direct buffer ring module IDs

Guangshuo Li (2):
      wifi: ath11k: Fix potential SRNG configuration leak on init failure
      wifi: brcmfmac: Fix potential use-after-free on monitor registration failure

Ho Jie Feng (13):
      wifi: rtlwifi: rc: start no BA session for QoS null frames
      wifi: rtlwifi: rtl8192d: report no signal for frames without PHY status
      wifi: rtlwifi: usb: unify the RX code path
      wifi: rtlwifi: usb: move the radiotap headroom size to usb.h
      wifi: rtlwifi: rtl8192du: enable USB RX aggregation
      wifi: rtw88: 8812a, 8814a: enable STBC for HT transmissions
      wifi: rtw88: skip the dynamic CSI rate without a cfg_csi_rate op
      wifi: rtw88: correctly expose beamformee capabilities
      wifi: rtw88: 88xxa: receive VHT SU beamformed transmissions
      wifi: rtw88: prepare frequency-offset correction for more chips
      wifi: rtw88: 88xxa: correct carrier-frequency offset
      wifi: rtw88: 8812a, 8821a: respect peer A-MPDU size limits
      wifi: rtl8xxxu: Advertise RX STBC

Hongcheng Zhang (1):
      wifi: ath11k: add usecase firmware entry for QCA2066 hw2.1

Jeff Chen (3):
      wifi: nxpwifi: add RF test mode support
      wifi: nxpwifi: add RF test mode TX commands
      wifi: nxpwifi: add RF test mode HE trigger based TX commands

Jeff Johnson (2):
      wifi: ath12k: Use bare functions for ath12k_hw_params::wmi_init
      wifi: ath12k: remove gfp parameter from internal dbring APIs

Johannes Berg (8):
      Merge tag 'ath9k-pending/2026-12-07' of https://git.kernel.org/pub/scm/linux/kernel/git/toke/ath9k-pending
      Merge tag 'iwlwifi-fixes-2026-12-08' of https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/iwlwifi-next
      Merge tag 'rtw-2026-12-09' of https://github.com/pkshih/rtw
      Merge tag 'rtw-next-2026-12-10' of https://github.com/pkshih/rtw
      Merge tag 'ath-next-20261214' of git://git.kernel.org/pub/scm/linux/kernel/git/ath/ath
      Merge tag 'mm81x-next-2026-12-15' of https://github.com/MorseMicro/linux-wireless
      MAINTAINERS: random drivers are "Odd Fixes"
      Merge tag 'nxpwifi-next-20261216' of https://github.com/nxp-upstream/nxpwifi-next

Josef Schlehofer (6):
      wifi: rtw89: debug: fix diag_mac crash
      wifi: rtw89: regd: avoid freeing devm-allocated 6 GHz band
      wifi: rtw89: fix 6 GHz peer rate lookup
      wifi: rtw89: advertise HE 6 GHz antenna pattern consistency
      wifi: rtw89: share HE and EHT capabilities with P2P interfaces
      wifi: rtw89: allow AP mode on 6 GHz

Julian Braha (1):
      wifi: rtlwifi: remove dead halbtc8822bwifionly.c and header

Karthikeyan Periyasamy (1):
      wifi: ath12k: Avoid using dev inside the HAL object

Lachlan Hodges (1):
      wifi: mm81x: zero initialise mmrc rate tables

Lucas Zampieri (1):
      wifi: rtw89: usb: shorten the RX aggregation hold on RTL8852CU over USB 3

Luka Gejak (1):
      wifi: rtw88: fix coexistence setup for 5 GHz authentication

Madhavan Ganesan (15):
      wifi: ath12k: refactor PCI window selection to per-device layout
      wifi: ath12k: add extended QMI WLAN cfg for CE and service pipes
      wifi: ath12k: add QMI support for extended firmware binary download
      wifi: ath12k: add Wi-Fi 8 directory and base module scaffolding
      wifi: ath12k: add initial Wi-Fi 8 hw params and init helper for QCN9575
      wifi: ath12k: add Wi-Fi 8 HAL register table and hal init hook for QCN9575
      wifi: ath12k: add Wi-Fi 8 HAL ops and descriptor definitions for QCN9575
      wifi: ath12k: add unified firmware image support for QCN9575
      wifi: ath12k: add Wi-Fi 8 MHI config for QCN9575
      wifi: ath12k: add Wi-Fi 8 CE config and service pipe map for QCN9575
      wifi: ath12k: add Wi-Fi 8 WMI init for QCN9575
      wifi: ath12k: add Wi-Fi 8 hw ops for QCN9575
      wifi: ath12k: add and hook Wi-Fi 8 mac80211 ops skeleton for QCN9575
      wifi: ath12k: add Wi-Fi 8 PCI driver scaffolding for QCN9575
      wifi: ath12k: Refactor NSS handling to support firmware-advertised capabilities

Maoyi Xie (8):
      wifi: rtw88: usb: reject oversized RX packets
      wifi: rtw89: pci: reject oversized RX packets
      wifi: rtw89: pci: validate hardware index of BD ring
      wifi: rtw89: fw: check C2H event length
      wifi: rtw89: phy: check cur_idx of TAS power report
      wifi: rtlwifi: pci: reject oversized RX packets
      wifi: brcmfmac: fwsignal: bound the AMPDU reorder indices
      wifi: brcmfmac: fwsignal: bound the MACDESC_ADD interface index

Martin Roessler (1):
      wifi: rtw88: restore channel when leaving idle in monitor mode

Mehmet Fide (13):
      wifi: ath9k_htc: clear csa_vif when a switch is aborted
      wifi: ath9k_htc: count a frame as queued before it is sent
      wifi: ath9k_htc: do not fetch the beacon of a finished countdown
      wifi: ath9k_htc: free an unsent frame with ieee80211_free_txskb()
      wifi: rtw88: free the reserved pages of an interface on firmware recovery
      wifi: rtw88: report the frames purged from the TX report queue
      wifi: rtw88: do not drop stations when collecting them for an iteration
      wifi: rtw88: reset the stations outside of RCU on firmware recovery
      wifi: rtw88: download the beacon the reserved page was built with
      wifi: rtw88: support channel switch in AP mode
      wifi: rtw88: time the countdown downloads from the TBTT
      wifi: rtl8xxxu: keep the A-MPDU session state per station
      wifi: rtl8xxxu: append the FCS to received frames

Mikołaj Pisula (1):
      wifi: ath9k_htc: fix use-after-free of tx cleanup timer after failed start

Nagarajan Maran (1):
      wifi: ath12k: move arsta grouping from rhashtable to per-radio hashtable

Nicolas Schier (1):
      wifi: rtw89: 8922au: Add support for FRITZ!WLAN Stick 6700

Nihal Kumar Gupta (1):
      .mailmap: add entries for Nihal Kumar Gupta

Orel Fichman (1):
      wifi: ath10k: reset TXBF before taking the vdev down on disassoc

Ping-Ke Shih (2):
      MAINTAINERS: add a generic entry for Realtek WiFi drivers
      wifi: rtw89: correct reported RX freq to prevent dropping by mac80211

Prasad Kumpatla (1):
      .mailmap: update email address for Prasad Kumpatla

Raj Kumar Bhagat (1):
      .mailmap: add entries for Raj Kumar Bhagat

Ramya Gnanasekar (6):
      wifi: ath12k: Refactor peer handling for Wi-Fi 8
      wifi: ath12k: Introduce ml_ready flag for ML peer ID registration tracking
      wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
      wifi: ath12k: Authorize AP self peer and use correct peer auth mode
      wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
      wifi: ath12k: Add dp peer assoc arch ops and mac integration

Rosen Penev (1):
      wifi: ath9k: don't re-request the LED GPIO in ath9k_stop()

Shitalkumar Gandhi (1):
      wifi: wcn36xx: validate HAL message length in rx callback

Shuo Qin (1):
      wifi: rtw88: Unregister all hardware state when PCI IRQ setup fails

Sriram R (3):
      wifi: ath12k: update peer index translation and ML peer ID allocation
      wifi: ath12k: Add peer create confirmation event support
      wifi: ath12k: Add CUMAC device configuration command support

Tanuj Sharma (1):
      wifi: rtlwifi: fix P2P NoA bounds check using truncated length

Vitor Soares (1):
      wifi: ath12k: report TX status for broadcast and multicast frames

Wanhui Fu (2):
      wifi: rtlwifi: usb: Fix a memory leak on URB submission failure
      wifi: rtw88: Free the H2C skb if PCI TX fails

Yadu M G (1):
      mailmap: add entry for Yadu M G

Zeshan Ahmed Nobin (1):
      wifi: rtw88: 8822c: validate bw and nrx read from registers

Zong-Zhe Yang (1):
      wifi: rtw89: leave PS mode before switching chanctx

 .mailmap                                           |   5 +
 MAINTAINERS                                        |  13 +-
 drivers/net/wireless/ath/ath10k/core.c             |  17 -
 drivers/net/wireless/ath/ath10k/hw.h               |   2 -
 drivers/net/wireless/ath/ath10k/mac.c              |  25 +-
 drivers/net/wireless/ath/ath11k/core.c             |   1 +
 drivers/net/wireless/ath/ath11k/hal.c              |   6 +-
 drivers/net/wireless/ath/ath11k/mac.c              |  33 +-
 drivers/net/wireless/ath/ath12k/Makefile           |   1 +
 drivers/net/wireless/ath/ath12k/ahb.h              |   6 +
 drivers/net/wireless/ath/ath12k/cmn_defs.h         |   2 +
 drivers/net/wireless/ath/ath12k/core.c             |  83 ++-
 drivers/net/wireless/ath/ath12k/core.h             |  36 +-
 drivers/net/wireless/ath/ath12k/dbring.c           |  16 +-
 drivers/net/wireless/ath/ath12k/dp.h               |  92 +++
 drivers/net/wireless/ath/ath12k/dp_cmn.h           |  20 +-
 drivers/net/wireless/ath/ath12k/dp_peer.c          | 210 +++---
 drivers/net/wireless/ath/ath12k/dp_peer.h          |  46 +-
 drivers/net/wireless/ath/ath12k/fw.c               |   8 +
 drivers/net/wireless/ath/ath12k/fw.h               |   1 +
 drivers/net/wireless/ath/ath12k/hal.c              |  14 +-
 drivers/net/wireless/ath/ath12k/hal.h              |  11 +-
 drivers/net/wireless/ath/ath12k/htc.c              |  18 +-
 drivers/net/wireless/ath/ath12k/htc.h              |   8 +
 drivers/net/wireless/ath/ath12k/hw.h               |   6 +
 drivers/net/wireless/ath/ath12k/mac.c              | 454 +++++++++----
 drivers/net/wireless/ath/ath12k/mhi.c              |   4 +-
 drivers/net/wireless/ath/ath12k/pci.c              |  46 +-
 drivers/net/wireless/ath/ath12k/pci.h              |  11 +-
 drivers/net/wireless/ath/ath12k/pcic.c             |  27 +-
 drivers/net/wireless/ath/ath12k/peer.c             | 233 ++++---
 drivers/net/wireless/ath/ath12k/peer.h             |  13 +-
 drivers/net/wireless/ath/ath12k/qmi.c              | 485 +++++++++++++-
 drivers/net/wireless/ath/ath12k/qmi.h              |  73 ++-
 drivers/net/wireless/ath/ath12k/wifi7/Makefile     |   3 +-
 drivers/net/wireless/ath/ath12k/wifi7/ahb.c        |   6 +
 drivers/net/wireless/ath/ath12k/wifi7/dp.c         |   4 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c    |  98 +++
 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h    |  18 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c      |  23 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.c        |   7 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.h        |   9 -
 drivers/net/wireless/ath/ath12k/wifi7/hw.c         |  37 +-
 drivers/net/wireless/ath/ath12k/wifi7/pci.c        |   4 +
 drivers/net/wireless/ath/ath12k/wifi7/pci.h        |   8 +
 drivers/net/wireless/ath/ath12k/wifi8/Makefile     |  10 +
 drivers/net/wireless/ath/ath12k/wifi8/ce.c         | 404 ++++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/ce.h         |  13 +
 drivers/net/wireless/ath/ath12k/wifi8/core.c       |  31 +
 drivers/net/wireless/ath/ath12k/wifi8/hal.c        | 435 +++++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/hal.h        | 171 +++++
 drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h   |  88 +++
 .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.c    | 124 ++++
 .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.h    |  15 +
 drivers/net/wireless/ath/ath12k/wifi8/hw.c         | 250 ++++++++
 drivers/net/wireless/ath/ath12k/wifi8/hw.h         |  14 +
 drivers/net/wireless/ath/ath12k/wifi8/mhi.c        |  70 ++
 drivers/net/wireless/ath/ath12k/wifi8/mhi.h        |  10 +
 drivers/net/wireless/ath/ath12k/wifi8/pci.c        | 105 +++
 drivers/net/wireless/ath/ath12k/wifi8/pci.h        |  11 +
 drivers/net/wireless/ath/ath12k/wifi8/wmi.c        |  57 ++
 drivers/net/wireless/ath/ath12k/wifi8/wmi.h        |  13 +
 drivers/net/wireless/ath/ath12k/wmi.c              | 586 ++++++++++++++---
 drivers/net/wireless/ath/ath12k/wmi.h              | 157 +++++
 drivers/net/wireless/ath/ath9k/beacon.c            |   4 +
 drivers/net/wireless/ath/ath9k/gpio.c              |   2 -
 drivers/net/wireless/ath/ath9k/htc.h               |   3 +-
 drivers/net/wireless/ath/ath9k/htc_drv_beacon.c    |  36 +-
 drivers/net/wireless/ath/ath9k/htc_drv_main.c      |  26 +-
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c      |   9 +-
 drivers/net/wireless/ath/ath9k/init.c              |   5 +
 drivers/net/wireless/ath/ath9k/main.c              |   4 +-
 drivers/net/wireless/ath/ath9k/xmit.c              |   6 +-
 drivers/net/wireless/ath/wcn36xx/smd.c             |   5 +
 .../broadcom/brcm80211/brcmfmac/cfg80211.c         |   4 +-
 .../wireless/broadcom/brcm80211/brcmfmac/core.c    |  27 +
 .../wireless/broadcom/brcm80211/brcmfmac/core.h    |   2 +
 .../broadcom/brcm80211/brcmfmac/fwsignal.c         |  26 +-
 .../wireless/broadcom/brcm80211/brcmfmac/sdio.c    |  12 +-
 drivers/net/wireless/intel/iwlwifi/fw/api/tx.h     |  11 +-
 drivers/net/wireless/intel/iwlwifi/mvm/mac-ctxt.c  |  11 +-
 drivers/net/wireless/intel/iwlwifi/mvm/utils.c     |   4 +-
 drivers/net/wireless/morsemicro/mm81x/rc.c         |   4 +-
 drivers/net/wireless/nxp/nxpwifi/cfg.h             | 148 +++++
 drivers/net/wireless/nxp/nxpwifi/debugfs.c         | 711 +++++++++++++++++++++
 drivers/net/wireless/nxp/nxpwifi/fw.h              | 113 ++++
 drivers/net/wireless/nxp/nxpwifi/init.c            |   1 +
 drivers/net/wireless/nxp/nxpwifi/main.h            |   3 +
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c         | 210 ++++++
 drivers/net/wireless/realtek/rtl8xxxu/core.c       |  39 +-
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h   |   3 +-
 .../rtlwifi/btcoexist/halbtc8822bwifionly.c        |  44 --
 .../rtlwifi/btcoexist/halbtc8822bwifionly.h        |  14 -
 drivers/net/wireless/realtek/rtlwifi/pci.c         |  18 +-
 drivers/net/wireless/realtek/rtlwifi/ps.c          |   8 +-
 drivers/net/wireless/realtek/rtlwifi/rc.c          |   2 +-
 .../net/wireless/realtek/rtlwifi/rtl8192ce/trx.c   |   2 +
 .../net/wireless/realtek/rtlwifi/rtl8192d/reg.h    |   4 +
 .../wireless/realtek/rtlwifi/rtl8192d/trx_common.c |   2 +
 .../net/wireless/realtek/rtlwifi/rtl8192du/hw.c    |  18 +-
 .../net/wireless/realtek/rtlwifi/rtl8192du/sw.c    |   2 +-
 .../net/wireless/realtek/rtlwifi/rtl8192du/trx.c   |  45 ++
 .../net/wireless/realtek/rtlwifi/rtl8192du/trx.h   |   4 +
 drivers/net/wireless/realtek/rtlwifi/usb.c         |  62 +-
 drivers/net/wireless/realtek/rtlwifi/usb.h         |   1 +
 drivers/net/wireless/realtek/rtw88/bf.h            |   7 +
 drivers/net/wireless/realtek/rtw88/fw.c            | 184 +++++-
 drivers/net/wireless/realtek/rtw88/fw.h            |   5 +
 drivers/net/wireless/realtek/rtw88/mac80211.c      |  82 ++-
 drivers/net/wireless/realtek/rtw88/main.c          |  33 +-
 drivers/net/wireless/realtek/rtw88/main.h          |  10 +
 drivers/net/wireless/realtek/rtw88/pci.c           |  13 +-
 drivers/net/wireless/realtek/rtw88/phy.c           | 109 +++-
 drivers/net/wireless/realtek/rtw88/phy.h           |   8 +
 drivers/net/wireless/realtek/rtw88/reg.h           |   3 +
 drivers/net/wireless/realtek/rtw88/rtw8723du.c     |  10 +-
 drivers/net/wireless/realtek/rtw88/rtw8812a.c      |  16 +-
 drivers/net/wireless/realtek/rtw88/rtw8812au.c     | 140 ++--
 drivers/net/wireless/realtek/rtw88/rtw8814a.c      |  75 ++-
 drivers/net/wireless/realtek/rtw88/rtw8814au.c     |  50 +-
 drivers/net/wireless/realtek/rtw88/rtw8821a.c      |  15 +-
 drivers/net/wireless/realtek/rtw88/rtw8821au.c     | 106 +--
 drivers/net/wireless/realtek/rtw88/rtw8821cu.c     |  51 +-
 drivers/net/wireless/realtek/rtw88/rtw8822bu.c     | 144 ++---
 drivers/net/wireless/realtek/rtw88/rtw8822c.c      | 103 +--
 drivers/net/wireless/realtek/rtw88/rtw8822c.h      |   3 -
 drivers/net/wireless/realtek/rtw88/rtw8822cu.c     |  25 +-
 drivers/net/wireless/realtek/rtw88/rtw88xxa.c      | 120 +++-
 drivers/net/wireless/realtek/rtw88/rtw88xxa.h      |   3 +
 drivers/net/wireless/realtek/rtw88/tx.c            |  25 +-
 drivers/net/wireless/realtek/rtw88/tx.h            |   1 +
 drivers/net/wireless/realtek/rtw88/usb.c           |  11 +-
 drivers/net/wireless/realtek/rtw88/usb.h           |   2 +-
 drivers/net/wireless/realtek/rtw88/util.c          |  23 +-
 drivers/net/wireless/realtek/rtw88/wow.c           |   2 +-
 drivers/net/wireless/realtek/rtw89/cam.c           |   3 +
 drivers/net/wireless/realtek/rtw89/core.c          |  63 +-
 drivers/net/wireless/realtek/rtw89/core.h          |  16 +
 drivers/net/wireless/realtek/rtw89/debug.c         |   4 +-
 drivers/net/wireless/realtek/rtw89/fw.c            |   3 +
 drivers/net/wireless/realtek/rtw89/mac.c           |   3 +
 drivers/net/wireless/realtek/rtw89/mac.h           |  11 +-
 drivers/net/wireless/realtek/rtw89/mac80211.c      |  31 +-
 drivers/net/wireless/realtek/rtw89/pci.c           |  32 +-
 drivers/net/wireless/realtek/rtw89/phy.c           |   6 +
 drivers/net/wireless/realtek/rtw89/regd.c          |  75 ++-
 drivers/net/wireless/realtek/rtw89/rtw8851b.c      |   2 +
 drivers/net/wireless/realtek/rtw89/rtw8852a.c      |   2 +
 drivers/net/wireless/realtek/rtw89/rtw8852b.c      |   2 +
 drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.c  |   4 +-
 drivers/net/wireless/realtek/rtw89/rtw8852b_rfk.h  |   1 +
 drivers/net/wireless/realtek/rtw89/rtw8852bt.c     |   2 +
 drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.c |   4 +-
 drivers/net/wireless/realtek/rtw89/rtw8852bt_rfk.h |   1 +
 drivers/net/wireless/realtek/rtw89/rtw8852c.c      |   2 +
 drivers/net/wireless/realtek/rtw89/rtw8922a.c      |  16 +-
 drivers/net/wireless/realtek/rtw89/rtw8922au.c     |   2 +
 drivers/net/wireless/realtek/rtw89/rtw8922d.c      |  44 +-
 drivers/net/wireless/realtek/rtw89/usb.c           |  14 +-
 include/net/mac80211.h                             |   3 +-
 net/mac80211/tx.c                                  |  28 +-
 161 files changed, 6852 insertions(+), 1363 deletions(-)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/Makefile
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/ce.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/ce.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/core.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hw.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hw.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/mhi.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/mhi.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/pci.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/pci.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/wmi.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/wmi.h
 delete mode 100644 drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.c
 delete mode 100644 drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.h
