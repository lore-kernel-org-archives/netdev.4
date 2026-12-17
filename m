Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521837;
	b=LyNliLXJTbQVlWH6sT+P3pgEhrp7Ur/jd64IRYT8Rtoahc8xm6RBTsZbEho8mcNjmgYX
	 seTiDFrhmGY8nQrubNauI1NoXsbGNBNzpLQMqUmaGZBB1fpAH7Za4A9jFW04LIS4YEQSv
	 hVuE0mbVEnOxxJZGriU59ueTSQOjbMqs6zAO+sajIwnozGV4nR+SalSX8oy8HQG/CwCLu
	 VlHZM4ZpuQFEmU2G1/AIG9+QbINMZstwxspStku36R6X+Rw+g5gUiKK7HIqZCN4s1psMq
	 bt0pj8jU19ghZPHef74533cnSg94GPeeScsjikxVSxxybwVyt+bcRiuDb9iawQNPqCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521837;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2tWkpPEYhMgRZMzRCnIxtLYTQraIXyTE/LxFlRbMsL8=;
	b=kR3NVq7LNBHPdxuyOR3XSHume0z3Y02SBnt6J6vx5l9zlGCoENxlXklUiC4WYksC360a
	 MVUr0FXsRPBYcxKsESumulha6ckbK1oCkJxAQdqrhNDxOGf04+jlSQolZOMl4KF2Z/S04
	 0zwI5TH0W48sTDiSIojBWDB2Ohm4dcHWSnxcSQ06HzFjKU/xzbx99sr4ckvzAp/Shegj8
	 cnPvE0q83DGVNFgkDQTm92xqaFpUkdGshOOEU7i7f5/tW6R6CWZ8jU1X/HEPZPy5ftvBl
	 ZCExnoHYOd6xZhJB73uBa3RdX50EwZElXvR7h+8AAl7cYJ6ZdWj5NqpK7pLeYOzj0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Q0+qZpM8;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1525606A31D;
	Thu, 17 Dec 2026 15:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Q0+qZpM8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=2tWkpPEYhMgRZMzRCnIxtLYTQraIXyTE/LxFlRbMsL8=; t=1797521835; x=1798731435; 
	b=Q0+qZpM8tRjEgovl6usUBIvh4rMqdkJ0hzRpzlvWKlZ0xeQTHSyhL8Z6jr17oSUjZY0rHSX4tT5
	7/9KJ2JrfKizYYpa6y+25tepGi6n3008GJwOAqWyQtB27rOm0cBi6n+ftuhldpT6BK04KGIu+vKCy
	zjMcfJJZp1oDqK47gdLSITcmtglgmEs65c3UX+av8sVy5dLQOwfsPCIvmQeGmHzyV85/Xo8SHjt3B
	KqdvfbaGwSK2EjtOOW4pUm+RQnSLQ93EbnNp6WRtHPVm4JtU4kWCvYo2Ovl8RYfDyBGmAm6qy2oka
	d8K7pexoU1TNfQUS3FuRQWs8DV2xv/qJFN5g==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xeDXW-0000000H8bJ-0fl0;
	Thu, 17 Dec 2026 16:37:06 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: netdev@vger.kernel.org
Cc: linux-wireless@vger.kernel.org
Subject: [GIT PULL] wireless-next-2026-12-17
Date: Thu, 17 Dec 2026 16:35:20 +0100
Message-ID: <20261217153701.218782-3-johannes@sipsolutions.net>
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
Content-Transfer-Encoding: 8bit

Hi,

So I didn't have a pull request from Miri the other day
because there were some minor issues and I neglected to
tell her, that's (mostly) on me. I also threw in a few
maintainer file updates now, a regulatory fix and - for
laughs - a retrocomputing fix for AARP from Ben.

Sorry about the new pull request, I thought I had what
we needed.

Please pull and let us know if there's any problem.

Thanks,
johannes



The following changes since commit efc24ec80017ce5a8566aedcf2bb67d2b5d8c4ea:

  Merge tag 'wireless-next-2026-12-16' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next (2026-12-16 09:43:16 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next.git tags/wireless-next-2026-12-17

for you to fetch changes up to f5a117028015ec3f135673e3c2584df4a1c9a238:

  wifi: mac80211: keep the SNAP header of AARP and IPX on fast-rx (2026-12-17 13:11:28 +0100)

----------------------------------------------------------------
Couple of updates I missed previously:
 - two maintainer file updates
 - mac80211: a retrocomputing fix
 - cfg80211: fix a regulatory validation issue
 - iwlwifi:
   - UHR work
   - context analysis support
   - CIP (control frame protection) support

----------------------------------------------------------------
Benjamin Berg (14):
      wifi: iwlwifi: mld: handle CIP key installation
      wifi: iwlwifi: mld: enable Control Integrity Protocol support
      wifi: iwlwifi: mld: simplify status decoding
      wifi: iwlwifi: mld: remove TSF_OVERLOAD flag usage
      wifi: iwlwifi: pcie: split iwl_pcie_rx_handle_rb
      wifi: iwlwifi: prepare for split RX command buffer handling
      wifi: iwlwifi: pcie: handle split RX buffers
      wifi: iwlwifi: mvm/mld: build fragmented SKBs for split RX packets
      wifi: iwlwifi: tell the firmware to split RX packets across RBs
      wifi: iwlwifi: mvm/mld: use 2K RBs when split RB mode is enabled
      wifi: iwlwifi: mld: keep sniffer configuration over HW restarts
      wifi: iwlwifi: mld: export BSS2 color in usig1 when valid
      wifi: iwlwifi: mld: report UHR user information without data
      wifi: iwlwifi: mld: handle MU-MIMO UHR user info format

Benjamin Herrenschmidt (1):
      wifi: mac80211: keep the SNAP header of AARP and IPX on fast-rx

Emmanuel Grumbach (11):
      wifi: iwlwifi: mld: set cip_defer before association
      wifi: iwlwifi: mld: support CIGTK rekey in D3
      wifi: iwlwifi: stop the firmware completely after the reset handshake
      wifi: iwlwifi: fw: poll the right LMAC when dumping PHY prph
      wifi: iwlwifi: mld: fail change_vif_links if the FW is dead
      wifi: iwlwifi: mvm: clamp offloaded TID before storing it
      wifi: iwlwifi: mvm: validate TID in TX response
      wifi: iwlwifi: validate BAID in per-MPDU RX paths
      wifi: iwlwifi: mvm: clear vif_id_to_mac on AP/IBSS interface removal
      wifi: iwlwifi: mvm: clear vif_id_to_mac on add_interface failure
      wifi: iwlwifi: mvm: validate FW TX queue ids before reclaim

Florian Fainelli (1):
      MAINTAINERS: Take on the BCMA subsystem maintenance

Johannes Berg (24):
      wifi: iwlwifi: mld: request per-STA GTKs for the AP
      wifi: iwlwifi: partially enable context analysis
      wifi: iwlwifi: load external FSEQ if present/needed
      wifi: iwlwifi: mld: enable context analysis
      wifi: iwlwifi: mvm: enable context analysis
      wifi: iwlwifi: dvm: enable context analysis
      wifi: iwlwifi: mei: enable context analysis
      wifi: iwlwifi: enable 2x LDPC TX support
      wifi: iwlwifi: mvm: don't take RTNL for NVM/INIT ucode
      wifi: iwlwifi: mld: don't take RTNL for NVM/INIT ucode
      wifi: iwlwifi: mld: unify SCD command flags check
      wifi: iwlwifi: fw: api: update BAID modify API
      wifi: iwlwifi: fw: api: update key API
      wifi: iwlwifi: pcie: release partial allocation page
      wifi: iwlwifi: mld: use link_sta->link_conf
      wifi: iwlwifi: mld: fix 2 MHz narrow RU checks
      wifi: iwlwifi: mld: use wiphy-locked debugfs for reads
      wifi: iwlwifi: mld: don't buffer wiphy-locked debugfs reads
      wifi: iwlwifi: mld: enable DPS/NPCA only from debugfs
      wifi: iwlwifi: mld: add a stricter fw-link lookup variant
      wifi: iwlwifi: mld: handle EMLSR failures in UHR
      Merge tag 'iwlwifi-next-2026-12-17' of https://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/iwlwifi-next
      MAINTAINERS: remove quantenna qtnfmac entry again
      wifi: cfg80211: fully validate IR relaxation

Miri Korenblit (39):
      wifi: iwlwifi: rename IWL_MAX_CMD_TBS_PER_TFD
      wifi: iwlwifi: mld: dump the FW error logs from dump_error
      wifi: iwlwifi: dbg: rename the time point sync argument
      wifi: iwlwifi: don't send sync host commands from atomic context
      wifi: iwlwifi: mld: PHC: don't read GP2 under the PTP spinlock
      wifi: iwlwifi: mld: take the PTP lock for the monitor timestamp
      wifi: iwlwifi: mld: remove unused variables
      wifi: iwlwifi: let the op_mode send the TXQ allocation command
      wifi: iwlwifi: ctx-info: align structure layout to the FW
      wifi: iwlwifi: give each op mode its own configure_rxq()
      wifi: iwlwifi: dbg: apply the debug config only when the FW isn't running
      wifi: iwlwifi: mld: validate the iwl_wowlan_info_notif
      wifi: iwlwifi: pcie: don't send commands with irq off
      wifi: iwlwifi: validate host commands in the transport layer
      wifi: iwlwifi: move the fragmented PNVM indication to trans conf
      wifi: iwlwifi: rework the PNVM transport APIs
      wifi: iwlwifi: stop supporting cores 102 to 106
      wifi: iwlwifi: mld: stop supporting UCODE_ALIVE_NTFY version 7
      wifi: iwlwifi: mld: stop supporting TX_CMD version 11
      wifi: iwlwifi: mld: stop supporting SCAN_REQ_UMAC version 17
      wifi: iwlwifi: mld: stop supporting BEACON_TEMPLATE_CMD version 14
      wifi: iwlwifi: mld: stop supporting REDUCE_TX_POWER_CMD version 10
      wifi: iwlwifi: mld: stop supporting MAC_PM_POWER_TABLE version 2
      wifi: iwlwifi: mld: stop supporting MCC_UPDATE_CMD response version 8
      wifi: iwlwifi: mld: stop supporting MAC_CONFIG_CMD version 3
      wifi: iwlwifi: mld: stop supporting STA_CONFIG_CMD version 2
      wifi: iwlwifi: mld: stop supporting PER_CHAIN_LIMIT_OFFSET_CMD version 5
      wifi: iwlwifi: mld: stop supporting PER_PLATFORM_ANT_GAIN_CMD version 7
      wifi: iwlwifi: mld: stop supporting RFH_QUEUE_CONFIG_CMD version 2
      wifi: iwlwifi: mld: stop supporting WOWLAN_INFO_NOTIFICATION version 5
      wifi: iwlwifi: mld: stop supporting LARI_CONFIG_CHANGE versions 12 and 13
      wifi: iwlwifi: mld: stop supporting MCC_ALLOWED_AP_TYPE_CMD version 1
      wifi: iwlwifi: mld: stop supporting STATISTICS_OPER_NOTIF version 3
      wifi: iwlwifi: mld: assume RSC_NOTIF is always supported
      wifi: iwlwifi: mld: stop supporting NAN_CFG_CMD version 1
      wifi: iwlwifi: mld: stop supporting NAN_SCHEDULE_CMD version 1
      wifi: iwlwifi: bump core version for BZ/SC/DR to 110
      wifi: iwlwifi: remove stale comment in iwl_tx_tso_segment()
      wifi: iwlwifi: simplify selection of the next fw_index

Pagadala Yesu Anjaneyulu (4):
      wifi: iwlwifi: move UEFI GUID lock status to transport
      wifi: iwlwifi: add PDGC platform config reader
      wifi: iwlwifi: support mandatory external FSEQ images for SCP2 platforms
      wifi: iwlwifi: fw: add Alienware to TAS allow list

Sasha Levin (1):
      wifi: iwlwifi: mld: annotate iwl_mld_rx_with_sta() as called under RCU

Shahar Tzarfati (1):
      wifi: iwlwifi: mld: return standard errno from iwl_mld_tx_mpdu()

 MAINTAINERS                                        |  10 +-
 drivers/net/wireless/intel/iwlwifi/Makefile        |   2 +
 drivers/net/wireless/intel/iwlwifi/cfg/bz.c        |   4 +-
 drivers/net/wireless/intel/iwlwifi/cfg/dr.c        |   4 +-
 drivers/net/wireless/intel/iwlwifi/cfg/sc.c        |   4 +-
 drivers/net/wireless/intel/iwlwifi/dvm/Makefile    |   2 +
 drivers/net/wireless/intel/iwlwifi/dvm/agn.h       |   5 +-
 drivers/net/wireless/intel/iwlwifi/dvm/rx.c        |   6 +
 drivers/net/wireless/intel/iwlwifi/fw/acpi.c       |  43 +-
 drivers/net/wireless/intel/iwlwifi/fw/acpi.h       |  16 +-
 .../wireless/intel/iwlwifi/fw/api/ctxt-info-v2.h   |   8 +-
 .../net/wireless/intel/iwlwifi/fw/api/datapath.h   |  41 +-
 .../net/wireless/intel/iwlwifi/fw/api/mac-cfg.h    |  55 ++-
 drivers/net/wireless/intel/iwlwifi/fw/api/rx.h     |  40 +-
 drivers/net/wireless/intel/iwlwifi/fw/dbg-old.c    |   3 +
 drivers/net/wireless/intel/iwlwifi/fw/dbg.c        |  28 +-
 drivers/net/wireless/intel/iwlwifi/fw/file.h       |  12 +-
 drivers/net/wireless/intel/iwlwifi/fw/img.h        |   5 +
 drivers/net/wireless/intel/iwlwifi/fw/init.c       |  64 ---
 drivers/net/wireless/intel/iwlwifi/fw/notif-wait.c |   7 +-
 drivers/net/wireless/intel/iwlwifi/fw/notif-wait.h |  20 +-
 drivers/net/wireless/intel/iwlwifi/fw/pnvm.c       |  23 +-
 drivers/net/wireless/intel/iwlwifi/fw/regulatory.c |  49 +--
 drivers/net/wireless/intel/iwlwifi/fw/regulatory.h |   5 +-
 drivers/net/wireless/intel/iwlwifi/fw/runtime.h    |   5 -
 drivers/net/wireless/intel/iwlwifi/fw/uefi.c       |  52 ++-
 drivers/net/wireless/intel/iwlwifi/fw/uefi.h       |  22 +-
 drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c   |  36 +-
 drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.h   |   2 +-
 .../wireless/intel/iwlwifi/iwl-devtrace-iwlwifi.h  |   4 +-
 drivers/net/wireless/intel/iwlwifi/iwl-devtrace.c  |  12 +-
 drivers/net/wireless/intel/iwlwifi/iwl-devtrace.h  |  10 +-
 drivers/net/wireless/intel/iwlwifi/iwl-drv.c       | 234 +++++++++-
 drivers/net/wireless/intel/iwlwifi/iwl-nvm-parse.c |  10 +-
 drivers/net/wireless/intel/iwlwifi/iwl-prph.h      |   1 -
 drivers/net/wireless/intel/iwlwifi/iwl-trans.c     | 111 +++--
 drivers/net/wireless/intel/iwlwifi/iwl-trans.h     | 247 ++++++++---
 drivers/net/wireless/intel/iwlwifi/iwl-utils.c     |   8 +-
 drivers/net/wireless/intel/iwlwifi/mei/Makefile    |   2 +
 drivers/net/wireless/intel/iwlwifi/mei/main.c      |   8 +-
 drivers/net/wireless/intel/iwlwifi/mld/Makefile    |   2 +
 drivers/net/wireless/intel/iwlwifi/mld/ap.c        |   4 -
 drivers/net/wireless/intel/iwlwifi/mld/constants.h |   7 -
 drivers/net/wireless/intel/iwlwifi/mld/d3.c        | 480 ++++++++-------------
 drivers/net/wireless/intel/iwlwifi/mld/debugfs.c   |  93 ++--
 drivers/net/wireless/intel/iwlwifi/mld/debugfs.h   | 115 ++---
 drivers/net/wireless/intel/iwlwifi/mld/fw.c        |  71 ++-
 drivers/net/wireless/intel/iwlwifi/mld/iface.c     |  18 +-
 drivers/net/wireless/intel/iwlwifi/mld/key.c       |  67 +--
 drivers/net/wireless/intel/iwlwifi/mld/key.h       |   6 +-
 drivers/net/wireless/intel/iwlwifi/mld/link.c      |  92 +++-
 drivers/net/wireless/intel/iwlwifi/mld/link.h      |  15 +
 drivers/net/wireless/intel/iwlwifi/mld/mac80211.c  | 273 +++++++-----
 drivers/net/wireless/intel/iwlwifi/mld/mcc.c       |  20 -
 drivers/net/wireless/intel/iwlwifi/mld/mld.c       |  46 +-
 drivers/net/wireless/intel/iwlwifi/mld/mld.h       |  90 ++--
 drivers/net/wireless/intel/iwlwifi/mld/mlo.c       |  32 +-
 drivers/net/wireless/intel/iwlwifi/mld/mlo.h       |   5 +-
 drivers/net/wireless/intel/iwlwifi/mld/nan.c       | 112 +----
 drivers/net/wireless/intel/iwlwifi/mld/nan.h       |   2 -
 drivers/net/wireless/intel/iwlwifi/mld/notif.c     |  14 +-
 drivers/net/wireless/intel/iwlwifi/mld/power.c     | 176 +-------
 drivers/net/wireless/intel/iwlwifi/mld/ptp.c       |  10 +-
 .../net/wireless/intel/iwlwifi/mld/regulatory.c    | 194 ++-------
 drivers/net/wireless/intel/iwlwifi/mld/rx.c        | 148 +++++--
 drivers/net/wireless/intel/iwlwifi/mld/scan.c      |  42 +-
 drivers/net/wireless/intel/iwlwifi/mld/sta.c       |  92 ++--
 drivers/net/wireless/intel/iwlwifi/mld/stats.c     |  33 +-
 .../net/wireless/intel/iwlwifi/mld/tests/utils.c   |   1 +
 drivers/net/wireless/intel/iwlwifi/mld/tlc.c       |   9 +-
 drivers/net/wireless/intel/iwlwifi/mld/tx.c        | 100 +++--
 drivers/net/wireless/intel/iwlwifi/mld/tx.h        |   6 +-
 drivers/net/wireless/intel/iwlwifi/mvm/Makefile    |   2 +
 drivers/net/wireless/intel/iwlwifi/mvm/d3.c        |   5 +-
 drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c   |  10 +-
 drivers/net/wireless/intel/iwlwifi/mvm/fw.c        |  59 ++-
 drivers/net/wireless/intel/iwlwifi/mvm/mac80211.c  |  14 +-
 .../net/wireless/intel/iwlwifi/mvm/mld-mac80211.c  |   5 +-
 drivers/net/wireless/intel/iwlwifi/mvm/ops.c       |  52 ++-
 drivers/net/wireless/intel/iwlwifi/mvm/rx.c        |   6 +-
 drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c      |  19 +-
 drivers/net/wireless/intel/iwlwifi/mvm/sta.c       |  88 +++-
 .../net/wireless/intel/iwlwifi/mvm/time-event.c    |   1 +
 drivers/net/wireless/intel/iwlwifi/mvm/tx.c        |  24 +-
 .../net/wireless/intel/iwlwifi/pcie/ctxt-info-v2.c | 226 +++++++---
 drivers/net/wireless/intel/iwlwifi/pcie/internal.h |  42 +-
 .../intel/iwlwifi/pcie/iwl-context-info-v2.h       |  16 +-
 drivers/net/wireless/intel/iwlwifi/pcie/rx.c       | 433 +++++++++++--------
 .../net/wireless/intel/iwlwifi/pcie/trans-gen2.c   |   3 +
 drivers/net/wireless/intel/iwlwifi/pcie/trans.c    |  22 +-
 drivers/net/wireless/intel/iwlwifi/pcie/tx-gen2.c  | 173 ++------
 drivers/net/wireless/intel/iwlwifi/pcie/tx.c       |  69 +--
 drivers/net/wireless/intel/iwlwifi/pcie/utils.h    |   7 +-
 net/mac80211/rx.c                                  |   7 +-
 net/wireless/chan.c                                |  52 ++-
 net/wireless/tests/Makefile                        |   2 +-
 net/wireless/tests/reg.c                           | 276 ++++++++++++
 97 files changed, 3030 insertions(+), 2178 deletions(-)
 create mode 100644 net/wireless/tests/reg.c
