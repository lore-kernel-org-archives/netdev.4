Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318537;
	b=IuGPeDUsjsIvNAuxQJ+qHzwtIdzr6kiHTxLTWyrtVYEktKihtKeAS9OBMm6o8D3f3R2V
	 ARGpyd7Lf0DWz6Zi1SXwdiDxCpcydQZjJTi8qWZzPSPIzpXqGCGJ7PU0sxRtHJJx7p9gJ
	 9hbyo8FEN9HCCQOiYtxkqnpBMjzFiNF3CcTbu8gRI+cfXqMnB2rT4KH9EOPuHZIA+ff8d
	 SgOfF0WSlr5a5x4Afyfk69lRghy6V8qlcbLaP1ww3EulR4CcmdUR/SOhPGMTiwXlnHBCM
	 JTo46Y/hgjwhCwBVyc1TE5cGuZ1NOHCflSIBe+U3x37VDa2snyiNKj1EuylEdfx2o4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318537;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-malware-bazaar;
	bh=5brqET1UDxDD+Ub7bbT5C1fw7SuWUjmDM9ZB4nvYw20=;
	b=SjlLeewbEhy53njlf2hQa3IVN1KXm/JNgpBoYNhoUAK2m8NMyy+db2ibPZXiGlq5630s
	 Xe9YDn4kulAbo8t8HyUYyujDk7BlYaI3xPs0qlZH3F4K0xhnqga+LX07FIRCZL+5DMprn
	 v+eIZu7knOgLb1h6/NaOpAT2sCLMINRNH7k7evSgz6Ejssjo6/Adw64cixOqBF54rqNhC
	 rztH0aFZBs2DQUg8tav6B/3D2v8oTgBaDlwc11LPVIRiRv3AEwX5kV0jy7C7obmQh+d4z
	 FJij0uFL2hzIcPsATvqhDVvaH//+FMeUHNuKSIveMxM9lKBVyp7bowlAGhxlzNXoKXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=WZDXDXI0;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22630606A322;
	Thu,  3 Dec 2026 17:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=WZDXDXI0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=5brqET1UDxDD+Ub7bbT5C1fw7SuWUjmDM9ZB4nvYw20=; t=1796318535; x=1797528135; 
	b=WZDXDXI0IHXszM0jCIyEQ9mGTQAyKZPgBeKhQUwQvK72rrhUbhTmf4g2JMar6hXtEVtC4d9dUyN
	ltt0lpo49oaaOW4cKcGqYCbU3Rdlapx8/QzP45L4ODcFFN75UGZ027qyZqj6qrtQcKoTDyCPiKRCR
	MgCAAbQJQC0Vdg6myy2zSvs5W5jLMRLwo3gQxgx8N8uKgJFjIIfPcgki5vB8XH+yAeJ0N14uhQ0rG
	/Hj1LmfqVNFAnZIOuSeKWDjM6hDjSPBlOLNQLr1ZfNNYufQ8xfnBhKT67A7dGtZbwEgnhT4h6+oCN
	wfxiiL6WX3jpTyjYPiRtlSmtX8e2nPLdzqrg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xZAVZ-0000000CFld-0f6V;
	Thu, 03 Dec 2026 18:22:13 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: netdev@vger.kernel.org
Cc: linux-wireless@vger.kernel.org
Subject: [GIT PULL] wireless-next-2026-12-03
Date: Thu,  3 Dec 2026 09:20:08 -0800
Message-ID: <20261203172208.48957-3-johannes@sipsolutions.net>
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

And for -next also quite a lot of new work, just to flush my
queue for the drivers. As I said, I don't have a lot of time
this and next week.

Please pull and let us know if there's any problem.

Thanks,
johannes



The following changes since commit 24630ff92eff08500ec4772728d4b1fa08c28f47:

  Merge git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net (2026-11-19 10:02:10 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next.git tags/wireless-next-2026-12-03

for you to fetch changes up to 59b2054f5e1d7f845a07df1504977a05a0c34e8a:

  wifi: brcmsmac: embed brcms_bss_cfg in brcms_c_info (2026-12-02 11:14:55 -0800)

----------------------------------------------------------------
Almost only drivers:
 - brcmfmac: more Apple support
 - qtnfmac: remove, we found no supported hw/fw
 - mt76:
   - MLD fixes for 7996 + 7925
   - mt7996 puncturing support
 - mm81x:
   - rate selection improvements
   - new firmware support
 - rtl8xxxu:
   - monitor/injection improvements
 - rtw88:
   - hw restart improvements
 - rtw89
   - dynamic TX power for RTL8922D
   - regulatory improvements
   - injection improvements
 - ath9k: USB improvements
 - ath10k: experimental support for USB QCA9377-7
 - ath12k: support for QCN6432
 - nxpwifi: P2P support

----------------------------------------------------------------
Aamir Ahmed (2):
      wifi: mm81x: validate packet length in mm81x_yaps_read_pkt()
      wifi: mm81x: validate response length in mm81x_cmd_resp_process()

Aaradhana Sahu (10):
      dt-bindings: net: wireless: Add QCN6432
      wifi: ath12k: Refactor PCI operations and MSI config structure
      wifi: ath12k: move multi MSI vector flag to ath12k_dev_flags
      wifi: ath12k: Add hybrid_bus_type in ath12k_hw_params
      wifi: ath12k: add support for unified data-region memory allocation
      wifi: ath12k: move MSI config to pci.c
      wifi: ath12k: Add platform MSI support for CE
      wifi: ath12k: use CMEM write for PPT on hybrid bus devices
      wifi: ath12k: Resolve userPD ID per device
      wifi: ath12k: Add QCN6432 AHB support

Abdurrahman Karadag (1):
      wifi: rtw88: pci: wake the TX queues after restart_hw and interface up

Abhishek Tamboli (1):
      wifi: rtw89: 8852au: Add support for Mercusys MA72XH

Aditya Garg (1):
      wifi: brcmfmac: pcie: Make antenna SKU check optional for Apple boards with BCM4364/3

Ahmet Zeren (5):
      wifi: rtl8xxxu: honour the rate of injected frames on gen1 chips
      wifi: rtl8xxxu: honour the retry count of injected frames on gen1 chips
      wifi: rtl8xxxu: honour the bandwidth of injected frames on gen1 chips
      wifi: rtl8xxxu: don't report frames sent without ACK as acked
      wifi: rtl8xxxu: report real TX status on RTL8188CU/RTL8192CU

Aishwarya R (3):
      wifi: ath12k: store station pointer only in dp_peer
      wifi: ath12k: move is_authorized flag to ath12k_sta
      wifi: ath12k: remove duplicate ucast_ra_only assignment in dp_peer_create

Alastair D'Silva (4):
      wifi: rtw88: sdio: Handle allocation and read errors in rtw_sdio_rxfifo_recv
      wifi: rtw88: sdio: Track running state and cancel TX worker on stop
      wifi: rtw88: sdio: Fix unhandled RX request interrupt storm
      wifi: rtw88: sdio: Split rtw_sdio_rx_isr into 8051 and 3081 variants

Alexey Charkov (1):
      wifi: mt76: mt7921u: Don't reset the USB device on probe

Andre Eikmeyer (3):
      wifi: brcmfmac: use a 200 ms power save timeout by default
      wifi: brcmfmac: turn off TX beamforming on Apple BCM4364
      wifi: brcmfmac: leave the AP 4-way handshake to the host on Apple chips

Andrey Misiurov (1):
      wifi: mac80211: reject zero or oversized fq_quantum in aqm debugfs

Arnd Bergmann (3):
      wifi: ath12k: fix QCOM_RPROC_COMMON dependency
      wifi: ath12k: add GENERIC_MSI_IRQ dependency
      wifi: mm81x: stop using linux/gpio.h

Artemii Mashanov (1):
      wifi: mac80211: initialize result for empty NAN function list

Baochen Qiang (11):
      wifi: ath12k: fix potential OOB access due to unverified hardware link id
      wifi: ath12k: skip hw link id match for devices without hw link id support
      wifi: ath12k: rename ath12k_dp_peer::hw_links to link_id_map
      wifi: ath12k: rename ath12k_dp_link_peer::hw_link_id to drv_link_id
      wifi: ath12k: rename ath12k_skb_rxcb::hw_link_id to drv_link_id
      wifi: ath12k: derive device id without drv_link_id for single device group
      wifi: ath12k: add support for HTT_T2H_MSG_TYPE_PEER_EXTENDED event
      wifi: ath12k: allocate logical link id on host when firmware does not report it
      wifi: ath12k: derive REO RX drv_link_id per device via HAL ops
      wifi: ath12k: derive WBM RX drv_link_id per device via HAL ops
      wifi: ath12k: use link_id_map to resolve RX link id for all devices

Bitterblue Smith (3):
      wifi: rtw88: Pass the physical map to the read_efuse chip op
      wifi: rtw88: 8723b: Read the package type from efuse
      wifi: rtw88: 8723b: Read the chip variant from efuse

Charlie-cy Wu (1):
      wifi: mt76: mt7921: truncate the MTCL config to u8 explicitly

Chengwei Yu (5):
      wifi: mt76: mt7925: add NAN low power event control on suspend/resume
      wifi: mt76: mt7925: implement NAN key management MCU command
      wifi: mt76: mt7925: add per-peer RX IGTK/BIGTK and RX GTK WTBLs
      wifi: mt76: mt7925: implement mt7925_nan_set_key for NAN security
      wifi: mt76: mt7925: install NAN BIP keys standalone in sta_key_tlv

Chin-Yen Lee (2):
      wifi: rtw89: enable low-latency power-save optimization for RTL8852B/RTL8852BT
      wifi: rtw89: avoid premature power save entry for buffered traffic

Ching-Te Ku (1):
      wifi: rtw89: coex: add a notify entry for dynamic MLO RF-path switch

Chunkai Deng (1):
      mailmap: add entry for Chunkai Deng

Cristian Papa (3):
      wifi: mt76: mt76x02: keep A-MSDU subframe buffers at even addresses
      wifi: mt76: mt76x02: sync the group key PN before a restart
      wifi: mt76: mt76x02: keep stations registered during watchdog recovery

David Bauer (3):
      wifi: mt76: mt76x02: only read QoS control for QoS data frames
      wifi: mt76: mt7603: track consecutive failed PSE resets
      wifi: mt76: mt7603: avoid deadlock on failed channel config

Devin Wittmayer (2):
      wifi: rtw89: debug: return the error when a read handler fails
      wifi: mt76: fix NULL dereference reading napi_threaded in debugfs

Eason Lai (2):
      wifi: mt76: flush a partial rx A-MSDU when its station is removed
      wifi: mt76: free a partial rx A-MSDU when the phy is unregistered

Emery Hsin (1):
      wifi: mt76: mt792x: drop redundant MCU restart before firmware download

Enver Ikromov (5):
      wifi: rtw89: avoid NULL vif dereference in rtw89_ops_tx()
      wifi: rtw89: handle negative rate index for injected frames
      wifi: rtw89: restore channel when leaving idle on non-chanctx devices
      wifi: rtw89: avoid reading seq_ctrl on control frames
      wifi: rtw89: honor ASSIGN_SEQ, retries, and NO_ACK for injected frames

Ernest Van Hoecke (1):
      dt-bindings: wireless: ath12k: allow calibration variant for WCN7850

Facundo Karanik (1):
      wifi: mt76: mt7615: skip MT_TXD5_TX_STATUS_HOST for group frames

Felix Fietkau (152):
      wifi: mt76: bypass DPD on a scan channel while a monitor is active
      wifi: mt76: honour the more-data flag when releasing buffered frames
      wifi: mt76: mt76x02: serialise wcid drop mask updates
      wifi: mt76: mt76x02: clear the wcid drop mask for all powersave responses
      wifi: mt76: mt7921: validate CLC event length
      wifi: mt76: mt7921: validate NIC capability TLV payload lengths
      wifi: mt76: mt7925: validate NIC capability TLV lengths
      wifi: mt76: mt7925: free the MCU event when linearising fails
      wifi: mt76: mt7996: validate radar, thermal and WED RRO event lengths
      wifi: mt76: connac: validate the RAM firmware region table
      wifi: mt76: mt7996: validate the RAM firmware region table
      wifi: mt76: mt7925: validate CLC firmware regions and records
      wifi: mt76: connac: validate the ROM patch section table
      wifi: mt76: mt7996: validate the ROM patch section table
      wifi: mt76: mt792x: use mt76_connac2_fw_check()
      wifi: mt76: mt7996: take the link of an 802.3 frame from its station
      wifi: mt76: mt7996: do not update beacons while CSA is active
      wifi: mt76: mt7996: only remove a BMC STA_REC that was added
      wifi: mt76: mt7996: pass the puncturing bitmap to the firmware
      wifi: mt76: abort a scan when the chanctx changes
      wifi: mt76: set the channel again when the chanctx puncturing changes
      wifi: mt76: mt7996: advertise preamble puncturing support
      wifi: mt76: mt7996: keep scan and ROC links out of the MLD group
      wifi: mt76: mt7996: factor the vif link teardown out of remove_interface
      wifi: mt76: mt7996: destroy station links before the MLD group is freed
      wifi: mt76: mt7996: send MLD link operations for an AP MLD only
      wifi: mt76: mt7996: set up a vif link again on another radio
      wifi: mt76: mt7996: describe an MLD peer with the PEER_MLD command
      wifi: mt76: mt7915: honour the valid flag in efuse block reads
      wifi: mt76: mt7996: skip MLD address translation for encap offload frames
      wifi: mt76: mt7921: honour the valid flag in efuse block reads
      wifi: mt76: mt7915: upload the CSA beacon only once
      wifi: mt76: read the chanctx of a link once
      wifi: mt76: restart the beacon monitor of a link that gets a chanctx again
      wifi: mt76: publish the beacon monitor interval after its timestamp
      wifi: mt76: mt7996: keep rx header translation off while a monitor runs
      wifi: mt76: mt7996: apply monitor mode again after a full reset
      wifi: mt76: check the RX PN of an MLD peer once per peer
      wifi: mt76: mt7996: send no MLD_SETUP when station links only go away
      wifi: mt76: mt7996: keep a unicast management frame on its MLO link
      wifi: mt76: connac: bound the scan IEs in mt76_connac_mcu_hw_scan()
      wifi: mt76: mt7925: disable NAN again if the PHY setting update fails
      wifi: mt76: don't pin undrainable PS stations in the tx scheduler
      wifi: mt76: mt7996: return a negative error for a firmware status
      wifi: mt76: mt7996: use the default timeout for STA_REC and BSS_INFO
      wifi: mt76: mt7915: use the default timeout for STA_REC and BSS_INFO
      wifi: mt76: delete only the RX NAPIs that were added
      wifi: mt76: mt7996: report radar on the channel context of its band
      wifi: mt76: mt7996: stop WED before the DMA reset of a full reset
      wifi: mt76: skip the radiotap TLVs in mt76_skb_get_hdr()
      wifi: mt76: find the first A-MSDU subframe behind the radiotap data
      wifi: mt76: mark all but the last subframe of an A-MSDU chain
      wifi: mt76: mt7996: set qos_ctl of a frame that hardware reordered
      wifi: mt76: check the PN of a BA session frame at its release
      wifi: mt76: check the RX PN of CCMP-256, GCMP and GCMP-256 keys
      wifi: mt76: connac: return a negative error for a firmware status
      wifi: mt76: guard the tx_list of every phy with one lock
      wifi: mt76: keep an unpublished wcid off the TX and poll lists
      wifi: mt76: mt7925: do not take iflist_mtx under the mutex
      wifi: mt76: mt7925: take each polled link under sta_poll_lock
      wifi: mt76: mt7615: take each polled station under sta_poll_lock
      wifi: mt76: mt7996: limit the SKU TX power to the current channel
      wifi: mt76: use the link struct of a primary station link other than 0
      wifi: mt76: refuse a scan or ROC on a radio during a channel switch
      wifi: mt76: mt7996: keep RX running on a monitor with fcsfail
      wifi: mt76: look up the BA session of a BlockAckReq on the primary link
      wifi: mt76: free a replayed 802.3 frame with all its subframes
      wifi: mt76: keep one remain-on-channel request per interface
      wifi: mt76: mt7996: install station keys on a link without chanctx
      wifi: mt76: keep mac_work running when a ROC request fails
      wifi: mt76: keep mac_work running when a chanctx switch fails
      wifi: mt76: mt7925: install pairwise keys on station links added later
      wifi: mt76: wait for a ROC completion in progress on cancel
      wifi: mt76: mt7925: keep the MLD record until the last link is removed
      wifi: mt76: mt7996: read a new MIB baseline after the firmware reload
      wifi: mt76: mt7915: read a new MIB baseline after the firmware reload
      wifi: mt76: mt7921: skip the ND offload update of a vif not in the driver
      wifi: mt76: mt7925: skip the ND offload update of a vif not in the driver
      wifi: mt76: take the remaining wcids off the phy tx_list at reset
      wifi: mt76: take the remaining wcids off sta_poll_list at reset
      wifi: mt76: mt7915: take the remaining stations off sta_rc_list at reset
      wifi: mt76: mt7996: list only published links on sta_rc_list
      wifi: mt76: mt7996: take the remaining links off sta_rc_list at reset
      wifi: mt76: mt7915: take the TWT flows of a removed station off twt_list
      wifi: mt76: mt7996: take the TWT flows of a removed station off twt_list
      wifi: mt76: mt7915: drop the TWT agreements at a full reset
      wifi: mt76: mt7996: drop the TWT agreements at a full reset
      wifi: mt76: mt7915: read twt_list under the mutex in twt_stats
      wifi: mt76: mt7996: read twt_list under the mutex in twt_stats
      wifi: mt76: mt7915: publish the global wcid again after a full reset
      wifi: mt76: mt7996: publish the global wcid again after a full reset
      wifi: mt76: mt7925: keep the antenna mask across a firmware reload
      wifi: mt76: mt7925: remove mt7925_mcu_del_dev()
      wifi: mt76: mt7921: keep the antenna mask across a firmware reload
      wifi: mt76: mt792x: flush frames that still wait for the TX worker
      wifi: mt76: mt7925: send the deauth of an MLD station on its AC queue
      wifi: mt76: mt7925: free the vif links when all links go
      wifi: mt76: mt7925: free removed vif links after an RCU grace period
      wifi: mt76: remove a replayed station from the driver before the add
      wifi: mt76: mt7925: run the reset link replay under the wiphy lock
      wifi: mt76: mt7925: take the mutex before the link_info_changed lookup
      wifi: mt76: mt7925: hold the mutex for the link lookup in conf_tx
      wifi: mt76: mt7925: skip a polled link without a station
      wifi: mt76: mt7925: skip a link without a link conf in the MLO PS update
      wifi: mt76: mt7925: restore the beacon filter when monitor mode ends
      wifi: mt76: usb: do not park the TX worker again under MT76_RESET
      wifi: mt76: mt7925: keep the default link in the active links
      wifi: mt76: mt7925: read the monitor state under the mutex for deep sleep
      wifi: mt76: clear roc_link before the ROC link is freed
      wifi: mt76: mt792x: handle all interfaces of a channel context
      wifi: mt76: mt792x: set up the sniffer when a monitor gets its channel
      wifi: mt76: buffer Disassociation frames for stations in power save
      wifi: mt76: mt7921: read the monitor state under the mutex for deep sleep
      wifi: mt76: mt7925: wake the device to unassign a channel context
      wifi: mt76: mt7996: keep the firmware log settings across a reload
      wifi: mt76: mt7915: keep the firmware log settings across a reload
      wifi: mt76: mt7996: name a new secondary link to the firmware first
      wifi: mt76: add a helper to point the TXQs of a station at a wcid
      wifi: mt76: mt7925: move the default link to a remaining link
      wifi: mt76: mt7925: keep the deflink wcid index until station removal
      wifi: mt76: mt792x: look up the TX links under RCU
      wifi: mt76: mt7925: read the links under RCU in the IPv6 notifier
      wifi: mt76: mt7925: abort a ROC on the BSS that requested it
      wifi: mt76: mt7925: take the link conf of a removed link from old[]
      wifi: mt76: mt7925: send the MLO ROC only for a station vif
      wifi: mt76: mt7996: send the Beacon rate table again after a full reset
      wifi: mt76: mt7996: restore the operating channel after an L1 SER
      wifi: mt76: reset the DFS state of a phy at a full reset
      wifi: mt76: mt7996: abort a background CAC at a full reset
      wifi: mt76: mt7915: abort a background CAC at a full reset
      wifi: mt76: mt7996: clear the airtime counts with the WTBL counters
      wifi: mt76: mt7996: drop the host WTBL write of a fixed GI
      wifi: mt76: mt7925: don't reset the USB device on probe
      wifi: mt76: mt7925: undo the BSS of a failed interface add
      wifi: mt76: mt7915: read the PS sync state of mt7986 and mt7981
      wifi: mt76: mt7915: leave the BIP check of a group frame to mac80211
      wifi: mt76: mt7921: leave the BIP check of a group frame to mac80211
      wifi: mt76: mt7925: leave the BIP check of a group frame to mac80211
      wifi: mt76: mt7615: leave the BIP check of a group frame to mac80211
      wifi: mt76: mt7925: use wcid_to_sta() in mt7925_mac_write_txwi_8023()
      wifi: mt76: log the firmware status of a failed MCU command
      wifi: mt76: mt7996: clear the ADM counters only in the airtime poll
      wifi: mt76: mt7915: send mt7981 only the group units its firmware holds
      wifi: mt76: take the DFS state from the off-channel flag
      wifi: mt76: read roc_phy and roc_link once without the mutex
      wifi: mt76: mt7996: add only the active links of a station MLD's peer
      wifi: mt76: mt7996: resume the radar TX stop at an operating channel set
      wifi: mt76: mt7996: divide by the full TWT wake interval
      wifi: mt76: mt7915: divide by the full TWT wake interval
      wifi: mt76: mt7996: send the SRG bitmaps in one block per band
      wifi: mt76: connac: set the band of an RX block ack scoreboard reset
      wifi: mt76: mt7915: reset the CCA statistics of band 1 on mt7916

Gaole Zhang (1):
      wifi: ath12k: Add EHT capabilities to scan probe frame

Guangshuo Li (1):
      wifi: ath12k: Fix potential SRNG configuration leak on init failure

Harshitha Prem (1):
      .mailmap: add entry for Harshitha Prem

Ho Jie Feng (1):
      wifi: rtw88: usb: don't report the aggregation buffer as a frame

Hsiao-Yung Chen (1):
      wifi: rtw89: 8922d: add DTP for thermal protection

Hungyu Lin (5):
      wifi: rtw88: sdio: copy RX status after updating the frequency
      wifi: rtw88: pci: preserve the RX ring DMA address on cleanup
      wifi: rtw88: 8723b: avoid converting RX SNR twice
      wifi: rtw88: 8703b: avoid converting RX SNR twice
      wifi: rtw88: allow key removal when the CAM table is full

Ian Rogers (1):
      wifi: rtlwifi: Fix octal 024 typo in P2P_PS_OFFLOAD H2C command IDs

Jacobs Wu (14):
      wifi: mt76: mt7925: send the common scan IEs and size the request
      wifi: mt76: mt7925: assign the interface WTBL to the NAN management TXQ
      wifi: mt76: mt7925: do not deactivate shared NAN BSS on peer STA removal
      wifi: mt76: gate NAN unicast mgmt by peer availability via STA queues
      wifi: mt76: mt7925: hold NAN mgmt TX to the discovery window
      wifi: mt76: mt7925: double the retry budget for NAN unicast management
      wifi: mt76: mt7925: let TX status of DW-held NAN frames outlive the DW period
      wifi: mt76: mt7925: defer the NAN joined-cluster event out of NAN_START
      wifi: mt76: mt7925: steer NAN handshake frames by committed-bitmap state
      wifi: mt76: mt7925: disable only the RX NAPI instances that exist
      wifi: mt76: mt7925: stop queueing resets once the device is being removed
      wifi: mt76: mt7925: bound the lifetime of NAN unicast management frames
      wifi: mt76: mt7925: always deliver the joined-cluster event through the deferred work
      wifi: mt76: mt792x: allow three channels in the NAN combination

Jared Huang (1):
      wifi: mt76: mt7925: add 5.9G channel list and last batch size for sar update

Jeff Chen (3):
      wifi: nxpwifi: add P2P mode configuration command
      wifi: nxpwifi: add P2P interface combinations and frame handling
      wifi: nxpwifi: enable P2P interface creation and role switching

Jeff Hsu (1):
      wifi: mt76: mt7925: do not reset WPDMA before stopping NAPI on reset

Jeff Johnson (2):
      wifi: ath10k: Add Loic Poulain as maintainer
      wifi: ath12k: use str_enable_disable() in mac.c

Jiale Yao (30):
      wifi: ath11k: Reject short management RX frames
      wifi: mt76: mt7603: validate MCU response length
      wifi: mt76: mt7915: validate MCU response lengths
      wifi: mt76: mt7915: validate MURU statistics response
      wifi: mt76: mt7915: validate EEPROM response length
      wifi: mt76: mt7915: validate free-block response length
      wifi: mt76: mt7915: validate channel MIB response length
      wifi: mt76: mt7915: validate RX rate response length
      wifi: mt76: mt7915: validate WED TX statistics response
      wifi: mt76: mt7915: validate RF register response length
      wifi: mt76: mt7996: clamp VHT/HE beamforming NSS
      wifi: mt76: mt7996: clamp EHT beamforming NSS
      wifi: mt76: mt7921: validate MCU response lengths
      wifi: mt76: mt7921: validate EEPROM response length
      wifi: mt76: mt7921: validate TX power response length
      wifi: mt76: mt7921: validate testmode query response
      wifi: mt76: mt7925: validate MCU response lengths
      wifi: mt76: mt7925: validate register query response
      wifi: mt76: mt7925: validate EEPROM response length
      wifi: mt76: mt7925: validate temperature response length
      wifi: mt76: mt7925: validate TX power response length
      wifi: mt76: mt7925: validate radio status response
      wifi: mt76: mt792x: bound firmware release-info parsing
      wifi: mt76: mt7996: validate MCU response lengths
      wifi: mt76: mt7996: validate EEPROM response lengths
      wifi: mt76: mt7996: validate free-block response length
      wifi: mt76: mt7996: validate channel MIB response length
      wifi: mt76: mt7996: validate temperature response length
      wifi: mt76: mt7996: validate RF register response length
      wifi: mt76: mt7996: stop radios after add failure

Jiaxin Li (1):
      wifi: rtl818x: rtl8180: reject RX frames longer than MAX_RX_SIZE

Jie Gan (1):
      .mailmap: add entries for Jie Gan

Jie Zhang (1):
      mailmap: add entry for Jie Zhang

Johannes Berg (8):
      Merge tag 'nxpwifi-next-2026-11-06' of https://github.com/nxp-upstream/nxpwifi-next
      Merge tag 'ath-next-20261118' of git://git.kernel.org/pub/scm/linux/kernel/git/ath/ath
      MAINTAINERS: mark purelifi pflxlc driver orphan
      Merge tag 'rtw-next-2026-11-23' of https://github.com/pkshih/rtw
      wifi: mac80211: use constant-time comparison for AES-SIV MAC
      Merge tag 'mm81x-next-2026-11-25' of https://github.com/MorseMicro/linux-wireless
      Merge tag 'mt76-next-2026-11-24' of https://github.com/nbd168/wireless
      wifi: qtnfmac: remove the driver

Johnson Tsai (1):
      wifi: rtw89: add firmware-assisted regulatory domain learning

Jose Ignacio Tornos Martinez (1):
      wifi: ath12k: fix wrong register read for RU start index of 80_3 segment

Josef Schlehofer (3):
      wifi: rtw88: 8822b: Relax ETSI EDCCA threshold on 2.4 GHz
      wifi: mt76: allow LEDs with only brightness_set_blocking
      wifi: mt76: mt7925: add LED support for USB adapters

Kalpesh Solanki (4):
      wifi: rtw88: pci: Add DMI quirk for HP Laptop 15s-fr5xxx
      wifi: rtw88: clear RTW_FLAG_RESTARTING on stop and start failure
      wifi: rtw88: skip already reset station in rtw_sta_remove()
      wifi: rtw88: ps: trigger firmware recovery only after consecutive LPS leave failures on PCI

Kang Yang (1):
      mailmap: add entry for Kang Yang

Karthikeyan Periyasamy (1):
      .mailmap: add entries for Karthikeyan Periyasamy

Kim Wooseok (1):
      wifi: rtl8xxxu: isolate the USB register buffer from CPU state

Kordian Chmielewski (1):
      wifi: brcmfmac: msgbuf: count tx status only for the current flowring

Krzysztof Kozlowski (1):
      wifi: ath10k: Drop unused qmi_elem_info arrays

Kuan-Chung Chen (3):
      wifi: rtw89: pci: reclaim TXBD before fully draining
      wifi: rtw89: 8922d: enable dynamic antenna gain
      wifi: rtw89: phy: fix antenna gain unit in debug output

Lachlan Hodges (7):
      wifi: mm81x: don't rewrite MCS0 rate entries to MCS10
      wifi: mm81x: use the default mac80211 TCP pacing shift
      wifi: mm81x: use guard(rcu)() over scoped_guard()
      wifi: mm81x: use the BCF size advertised by the firmware
      wifi: mm81x: support v57 firmware
      wifi: mm81x: drop probe requests received off channel
      MAINTAINERS: wifi: add git tree for mm81x driver

Linus Walleij (1):
      dt-bindings: net: wireless: brcm,bcm4329-fmac: Describe the MAC address

Luka Gejak (3):
      wifi: rtw88: sdio: reject oversized RX packets
      wifi: rtw88: 8723b: don't set channel_invalid in query_phy_status()
      wifi: rtw88: 8723b: always report a single spatial stream

Madhavan Ganesan (2):
      wifi: ath12k: rename m3_mem_region to ath12k_fw_mem_region
      wifi: ath12k: refactor m3 and aux_uc firmware memory handling

Mauricio Faria de Oliveira (1):
      wifi: rtw88: fix skb leak in hw_scan probe request length check

Mehmet Fide (2):
      wifi: rtw88: program the beacon interval
      wifi: rtw88: find an associated station without allocating

Michail Andreas Michalopoulos (2):
      wifi: ath9k: don't read past short WMI command responses
      wifi: ath9k: drop WMI command responses when no command is pending

Michał Mirosław (1):
      wifi: mt76: mt7925: deduplicate MLD support code in mt7925_mac_link_sta_add

Mohammed Afifi (1):
      wifi: rtw88: usb: Download the reserved page synchronously

Nerijus Bendžiūnas (8):
      wifi: ath9k: return an error from a failed multi-register read
      wifi: ath9k_htc: fix the byte count of a full RMW buffer flush
      wifi: ath9k_htc: refuse a command that fills whole USB packets
      wifi: ath9k: stop a failed register read from opening the RX filter
      wifi: ath9k: clear the PHY error filter when a spectral scan is disabled
      wifi: ath9k: count spectral samples in the driver's own RX stats
      wifi: ath9k_htc: pass CRC-tagged spectral samples to the FFT parser
      wifi: ath9k_htc: derive the PHY error filter bits from software state

Nev Young (3):
      wifi: mm81x: mmrc: update evidence only for processed rates
      wifi: mm81x: mmrc: precompute lookaround candidates once per cycle
      wifi: mm81x: mmrc: cap the third retry rate at MCS4

Oleh Shcherba (1):
      wifi: mt76: mt7603: remove dead WEP handling code

P Praneesh (1):
      .mailmap: add entries for P Praneesh

Paulson Raja L (1):
      wifi: ath12k: Extend BA buffer size to 1024 for EHT capable links

Ping-Ke Shih (5):
      wifi: rtlwifi: correct unit of center_freq as KHZ passing to freq_reg_info()
      wifi: rtw89: 8922d: use efuse bias for CCK RX gain
      wifi: rtw89: 8922d: set CFR clip threshold while setting channel
      wifi: rtw89: 8922d: correct thermal trim range to -16~+16 programmed in efuse
      wifi: rtw88: debug: explicitly cast to u8 for %02x format in rtw_debugfs_get_tx_pwr_tbl()

Po-Hao Huang (1):
      wifi: rtw89: Update sequence for MLO link switch

Prashanth K (1):
      .mailmap: add entries for Prashanth K

Rameshkumar Sundaram (1):
      wifi: ath12k: Fix HE BA mode configuration for AP mode

Rosen Penev (10):
      wifi: ath11k: don't select ATH_COMMON
      wifi: ar5523: don't select ATH_COMMON
      wifi: rtw89: acpi: skip _DSM when there is no ACPI companion
      wifi: brcmsmac: embed bandstate arrays instead of separate allocation
      wifi: brcmsmac: embed modulecb array instead of separate allocation
      wifi: brcmsmac: embed macstat_snapshot in brcms_core
      wifi: brcmsmac: embed default_bss in brcms_c_info
      wifi: brcmsmac: embed brcms_protection in brcms_c_info
      wifi: brcmsmac: embed brcms_core in brcms_c_info
      wifi: brcmsmac: embed brcms_bss_cfg in brcms_c_info

Ryan Brue (4):
      wifi: mt76: mt7663s: don't advertise random MAC address scans
      wifi: mt76: mt7615: wait while Bluetooth downloads the MT7663 patch
      wifi: mt76: sdio: use CMD52 to mask and unmask the interrupt
      wifi: mt76: mt7663s: use RX enhance mode

Sam Chapman (2):
      wifi: mm81x: mmrc: don't credit failed frames as successes
      wifi: mm81x: mmrc: widen attempts field to hold firmware retry counts

Sarika Sharma (1):
      .mailmap: add entry for Sarika Sharma

Sebastian Andrzej Siewior (1):
      wifi: wil6210: Replace %pK with %p

Sergey Armodin (1):
      wifi: brcmfmac: pcie: restore FEM control pin mode on Apple BCM43602

Shazad Hussain (1):
      .mailmap: add entries for Shazad Hussain

Shiji Yang (2):
      wifi: mt76: simplify power calculation for mt7603 and mt7615
      wifi: mt76: connac: remove useless tx_power calculation

Shirong Zhao (1):
      wifi: rtw89: read the beacon header from the skb data

Sowmiya Sree Elavalagan (7):
      wifi: ath12k: Add hardware parameter for QCN6432
      wifi: ath12k: Add hardware ring mask for QCN6432
      wifi: ath12k: add hardware registers for QCN6432
      wifi: ath12k: Add hif operation support for QCN6432
      wifi: ath12k: Enable MSI interrupt support for DP interrupt
      wifi: ath12k: store and use MSI data per CE and DP interrupt group for QCN6432
      wifi: ath12k: Derive QMI service instance ID per protection domain

Sumit Kumar (1):
      mailmap: add entry for Sumit Kumar

Tamizh Chelvam Raja (1):
      .mailmap: add entries for Tamizh Chelvam Raja

Thomas Fourier (1):
      wifi: mt76: sdio: Fix possible data race when dequeuing skb

Tomas Paukrt (1):
      wifi: ath10k: add hw_params for Atheros QCA9377-7

Tony-TC Lee (3):
      wifi: mt76: mt7925: zero the whole testmode command buffer
      wifi: mt76: mt7925: report an error for an unknown testmode query id
      wifi: mt76: mt7925: accept testmode replies shorter than the buffer

Uwe Kleine-König (1):
      wifi: ath10k: sdio: Use pm_sleep_ptr instead of #ifdef CONFIG_PM_SLEEP

Vignesh Viswanathan (1):
      .mailmap: Add entry for Vignesh Viswanathan

Vincent Schurink (1):
      wifi: rtw89: set RA init rate level when the station RSSI is known

Wei Zhang (1):
      .mailmap: add entry for Wei Zhang

Wenmeng Liu (1):
      .mailmap: add entries for Wenmeng Liu

Xiangwu Lai (1):
      wifi: mt76: mt7915: fix clock leak in mt798x_wmac_init()

Yin-Ming Li (3):
      wifi: mt76: mt7921: quiesce work before unregistering
      wifi: mt76: mt7921: drain PCIe activity before freeing queues
      wifi: mt76: mt7921: disable SDIO work before bus teardown

Yingying Tang (1):
      .mailmap: add entries for Yingying Tang

Yu Zhang(Yuriy) (1):
      .mailmap: add entry for Yu Zhang(Yuriy)

YuanZhe Liu (3):
      wifi: rtw88: usb: drop RX frames received before the device is started
      wifi: mm81x: kill the bulk URB when the wait is interrupted
      wifi: mm81x: report a failed command urb to the caller

Zhao Li (4):
      wifi: rtw88: usb: stop RX work before unregistering hardware
      wifi: rtw89: update PN state only from correctly decrypted frames
      wifi: mt76: mt7996: check the RX WCID before using its station link
      wifi: mac80211_hwsim: drain address lookup users before radio removal

Ziheng Wei (2):
      wifi: mt76: mt7925: fix mt7925_reverse_frag0_hdr_trans() for MLO
      wifi: mt76: connac: use wcid_to_sta() when dequeuing PM frames

Zong-Zhe Yang (4):
      wifi: rtw89: debug: support to disable regd learn
      wifi: rtw89: introduce bitmap of supported bands to deal with quirks
      wifi: rtw89: get default channel based on supported bands
      wifi: rtw89: fix band assignment in rtw89_core_update_rx_freq_from_ie()

allen.chien (3):
      wifi: mt76: mt7925: skip WoW ctrl for unassociated stations
      wifi: mt76: mt7925: program the fixed rate table via MCU on MT7928
      wifi: mt76: clamp channel power to the s8 range

james-ly huang (8):
      wifi: mt76: mt7925: drop probe frames received on a foreign channel
      wifi: mt76: mt7925: bound the TX lifetime of P2P mgmt frames
      wifi: mt76: mt7925: give every P2P interface a BMC wcid of its own
      wifi: mt76: mt7925: harden the ROC channel-grant handshake
      wifi: mt76: mt7925: describe the real chandef in ROC requests
      wifi: mt76: mt7925: request the channel before programming a GO BSS
      wifi: mt76: mt7925: inject the deauth for an aging-timeout SAP event
      wifi: mt76: mt7925: track BSS absence and drop stale GO probe responses

 .mailmap                                           |   22 +-
 .../bindings/net/wireless/brcm,bcm4329-fmac.yaml   |    8 +
 .../bindings/net/wireless/qcom,ath12k.yaml         |    6 +
 .../bindings/net/wireless/qcom,qcn6432.yaml        |  149 ++
 MAINTAINERS                                        |   12 +-
 drivers/net/wireless/Kconfig                       |    1 -
 drivers/net/wireless/Makefile                      |    1 -
 drivers/net/wireless/ath/ar5523/Kconfig            |    1 -
 drivers/net/wireless/ath/ath.h                     |    2 +-
 drivers/net/wireless/ath/ath10k/core.c             |   42 +
 drivers/net/wireless/ath/ath10k/qmi_wlfw_v01.c     |  929 -------
 drivers/net/wireless/ath/ath10k/qmi_wlfw_v01.h     |  278 --
 drivers/net/wireless/ath/ath10k/sdio.c             |   16 +-
 drivers/net/wireless/ath/ath11k/Kconfig            |    1 -
 drivers/net/wireless/ath/ath11k/wmi.c              |    3 +-
 drivers/net/wireless/ath/ath12k/Kconfig            |    2 +
 drivers/net/wireless/ath/ath12k/Makefile           |    2 +-
 drivers/net/wireless/ath/ath12k/ahb.c              |   54 +-
 drivers/net/wireless/ath/ath12k/ahb.h              |   10 +-
 drivers/net/wireless/ath/ath12k/ce.c               |    7 +-
 drivers/net/wireless/ath/ath12k/ce.h               |    6 +
 drivers/net/wireless/ath/ath12k/core.c             |   11 +-
 drivers/net/wireless/ath/ath12k/core.h             |   35 +-
 drivers/net/wireless/ath/ath12k/dp.c               |   57 +-
 drivers/net/wireless/ath/ath12k/dp.h               |    3 +-
 drivers/net/wireless/ath/ath12k/dp_cmn.h           |    3 +
 drivers/net/wireless/ath/ath12k/dp_htt.c           |   19 +-
 drivers/net/wireless/ath/ath12k/dp_htt.h           |   15 +
 drivers/net/wireless/ath/ath12k/dp_peer.c          |  190 +-
 drivers/net/wireless/ath/ath12k/dp_peer.h          |   43 +-
 drivers/net/wireless/ath/ath12k/dp_rx.c            |   10 +-
 drivers/net/wireless/ath/ath12k/dp_rx.h            |   16 +-
 drivers/net/wireless/ath/ath12k/hal.c              |    6 +-
 drivers/net/wireless/ath/ath12k/hal.h              |    6 +-
 drivers/net/wireless/ath/ath12k/hif.h              |   30 +
 drivers/net/wireless/ath/ath12k/hw.h               |   30 +-
 drivers/net/wireless/ath/ath12k/mac.c              |  173 +-
 drivers/net/wireless/ath/ath12k/mhi.c              |    4 +-
 drivers/net/wireless/ath/ath12k/pci.c              |  111 +-
 drivers/net/wireless/ath/ath12k/pci.h              |   21 +-
 drivers/net/wireless/ath/ath12k/pcic.c             |  435 +++
 drivers/net/wireless/ath/ath12k/pcic.h             |   24 +
 drivers/net/wireless/ath/ath12k/peer.c             |    2 -
 drivers/net/wireless/ath/ath12k/qmi.c              |  249 +-
 drivers/net/wireless/ath/ath12k/qmi.h              |    7 +-
 drivers/net/wireless/ath/ath12k/reg.c              |    4 +
 drivers/net/wireless/ath/ath12k/wifi7/ahb.c        |   45 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c     |    4 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c      |  112 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h      |    8 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c      |   15 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.c        |    7 +
 .../net/wireless/ath/ath12k/wifi7/hal_qcc2072.c    |    8 +-
 .../net/wireless/ath/ath12k/wifi7/hal_qcn9274.c    |  101 +-
 .../net/wireless/ath/ath12k/wifi7/hal_qcn9274.h    |    2 +-
 .../net/wireless/ath/ath12k/wifi7/hal_wcn7850.c    |   17 +-
 .../net/wireless/ath/ath12k/wifi7/hal_wcn7850.h    |    6 +-
 drivers/net/wireless/ath/ath12k/wifi7/hw.c         |  160 +-
 drivers/net/wireless/ath/ath12k/wifi7/pci.c        |   22 +-
 drivers/net/wireless/ath/ath12k/wmi.c              |   50 +
 drivers/net/wireless/ath/ath12k/wmi.h              |   23 +
 drivers/net/wireless/ath/ath9k/ani.c               |    4 +-
 drivers/net/wireless/ath/ath9k/common-spectral.c   |   41 +-
 drivers/net/wireless/ath/ath9k/common-spectral.h   |   10 +-
 drivers/net/wireless/ath/ath9k/debug.c             |    3 +-
 drivers/net/wireless/ath/ath9k/eeprom.c            |   10 +-
 drivers/net/wireless/ath/ath9k/eeprom.h            |    2 +-
 drivers/net/wireless/ath/ath9k/eeprom_4k.c         |    4 +-
 drivers/net/wireless/ath/ath9k/eeprom_9287.c       |    7 +-
 drivers/net/wireless/ath/ath9k/eeprom_def.c        |    5 +-
 drivers/net/wireless/ath/ath9k/hif_usb.c           |    7 +
 drivers/net/wireless/ath/ath9k/htc_drv_debug.c     |    3 +-
 drivers/net/wireless/ath/ath9k/htc_drv_init.c      |    9 +-
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c      |   41 +-
 drivers/net/wireless/ath/ath9k/hw.c                |   46 +
 drivers/net/wireless/ath/ath9k/hw.h                |    2 +
 drivers/net/wireless/ath/ath9k/init.c              |    6 +-
 drivers/net/wireless/ath/ath9k/wmi.c               |   47 +-
 drivers/net/wireless/ath/ath9k/wmi.h               |    2 +-
 drivers/net/wireless/ath/wil6210/debugfs.c         |    2 +-
 .../broadcom/brcm80211/brcmfmac/cfg80211.c         |    4 +
 .../wireless/broadcom/brcm80211/brcmfmac/common.c  |   15 +-
 .../wireless/broadcom/brcm80211/brcmfmac/feature.c |   15 +
 .../wireless/broadcom/brcm80211/brcmfmac/msgbuf.c  |   36 +-
 .../wireless/broadcom/brcm80211/brcmfmac/pcie.c    |   99 +-
 .../wireless/broadcom/brcm80211/brcmsmac/ampdu.c   |    2 +-
 .../wireless/broadcom/brcm80211/brcmsmac/channel.c |   14 +-
 .../wireless/broadcom/brcm80211/brcmsmac/debug.c   |    2 +-
 .../broadcom/brcm80211/brcmsmac/mac80211_if.c      |    4 +-
 .../wireless/broadcom/brcm80211/brcmsmac/main.c    |  229 +-
 .../wireless/broadcom/brcm80211/brcmsmac/main.h    |   83 +-
 .../net/wireless/broadcom/brcm80211/brcmsmac/stf.c |   22 +-
 drivers/net/wireless/mediatek/mt76/agg-rx.c        |   13 +-
 drivers/net/wireless/mediatek/mt76/channel.c       |  144 +-
 drivers/net/wireless/mediatek/mt76/debugfs.c       |    3 +
 drivers/net/wireless/mediatek/mt76/dma.c           |    3 +-
 drivers/net/wireless/mediatek/mt76/mac80211.c      |  350 ++-
 drivers/net/wireless/mediatek/mt76/mt76.h          |  117 +-
 drivers/net/wireless/mediatek/mt76/mt7603/mac.c    |   27 +-
 drivers/net/wireless/mediatek/mt76/mt7603/main.c   |    8 +-
 drivers/net/wireless/mediatek/mt76/mt7603/mcu.c    |    8 +-
 drivers/net/wireless/mediatek/mt76/mt7603/mt7603.h |    1 +
 drivers/net/wireless/mediatek/mt76/mt7615/init.c   |    6 +
 drivers/net/wireless/mediatek/mt76/mt7615/mac.c    |   20 +-
 drivers/net/wireless/mediatek/mt76/mt7615/mcu.c    |   33 +-
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c   |   28 +-
 drivers/net/wireless/mediatek/mt76/mt7615/usb.c    |    2 +-
 .../net/wireless/mediatek/mt76/mt76_connac_mac.c   |    3 +-
 .../net/wireless/mediatek/mt76/mt76_connac_mcu.c   |   94 +-
 .../net/wireless/mediatek/mt76/mt76_connac_mcu.h   |   30 +-
 drivers/net/wireless/mediatek/mt76/mt76x0/pci.c    |    4 +-
 drivers/net/wireless/mediatek/mt76/mt76x0/usb.c    |    3 +-
 drivers/net/wireless/mediatek/mt76/mt76x02.h       |    2 +
 drivers/net/wireless/mediatek/mt76/mt76x02_mac.c   |   22 +-
 drivers/net/wireless/mediatek/mt76/mt76x02_mmio.c  |   27 +-
 drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c  |   25 +-
 drivers/net/wireless/mediatek/mt76/mt76x02_util.c  |   11 +-
 drivers/net/wireless/mediatek/mt76/mt76x2/pci.c    |    3 +-
 .../net/wireless/mediatek/mt76/mt76x2/pci_main.c   |    1 +
 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c    |    3 +-
 .../net/wireless/mediatek/mt76/mt7915/debugfs.c    |   55 +-
 drivers/net/wireless/mediatek/mt76/mt7915/eeprom.c |    2 +-
 drivers/net/wireless/mediatek/mt76/mt7915/eeprom.h |    2 +
 drivers/net/wireless/mediatek/mt76/mt7915/init.c   |   29 +-
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c    |   51 +-
 drivers/net/wireless/mediatek/mt76/mt7915/main.c   |   27 +-
 drivers/net/wireless/mediatek/mt76/mt7915/mcu.c    |  164 +-
 drivers/net/wireless/mediatek/mt76/mt7915/mcu.h    |   10 +
 drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h |    3 +
 drivers/net/wireless/mediatek/mt76/mt7915/soc.c    |    8 +-
 .../net/wireless/mediatek/mt76/mt7921/debugfs.c    |    3 +-
 drivers/net/wireless/mediatek/mt76/mt7921/init.c   |   31 +
 drivers/net/wireless/mediatek/mt76/mt7921/mac.c    |    7 +-
 drivers/net/wireless/mediatek/mt76/mt7921/main.c   |   56 +-
 drivers/net/wireless/mediatek/mt76/mt7921/mcu.c    |  143 +-
 drivers/net/wireless/mediatek/mt76/mt7921/pci.c    |   40 +-
 drivers/net/wireless/mediatek/mt76/mt7921/sdio.c   |   17 +-
 .../net/wireless/mediatek/mt76/mt7921/testmode.c   |    4 +
 drivers/net/wireless/mediatek/mt76/mt7921/usb.c    |    3 -
 drivers/net/wireless/mediatek/mt76/mt7925/Makefile |    2 +-
 .../net/wireless/mediatek/mt76/mt7925/debugfs.c    |    8 +-
 drivers/net/wireless/mediatek/mt76/mt7925/init.c   |   54 +
 drivers/net/wireless/mediatek/mt76/mt7925/mac.c    |  131 +-
 drivers/net/wireless/mediatek/mt76/mt7925/main.c   |  721 +++--
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c    |  485 ++--
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.h    |   13 +-
 drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h |   26 +-
 drivers/net/wireless/mediatek/mt76/mt7925/nan.c    |  604 ++++-
 drivers/net/wireless/mediatek/mt76/mt7925/nan.h    |  118 +
 drivers/net/wireless/mediatek/mt76/mt7925/p2p.c    |  534 ++++
 drivers/net/wireless/mediatek/mt76/mt7925/p2p.h    |   82 +
 drivers/net/wireless/mediatek/mt76/mt7925/pci.c    |   13 +
 .../net/wireless/mediatek/mt76/mt7925/pci_mac.c    |   63 +-
 drivers/net/wireless/mediatek/mt76/mt7925/regs.h   |    8 +
 .../net/wireless/mediatek/mt76/mt7925/testmode.c   |   15 +-
 drivers/net/wireless/mediatek/mt76/mt7925/usb.c    |    4 +-
 drivers/net/wireless/mediatek/mt76/mt792x.h        |  154 +-
 drivers/net/wireless/mediatek/mt76/mt792x_core.c   |  142 +-
 drivers/net/wireless/mediatek/mt76/mt792x_dma.c    |    3 +
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c    |    4 +
 .../net/wireless/mediatek/mt76/mt7996/debugfs.c    |   53 +-
 drivers/net/wireless/mediatek/mt76/mt7996/dma.c    |   25 +-
 drivers/net/wireless/mediatek/mt76/mt7996/init.c   |   35 +-
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c    |  147 +-
 drivers/net/wireless/mediatek/mt76/mt7996/main.c   |  533 ++--
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c    |  415 ++-
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.h    |   63 +-
 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h |   14 +
 drivers/net/wireless/mediatek/mt76/mt7996/regs.h   |    6 +
 drivers/net/wireless/mediatek/mt76/scan.c          |    7 +-
 drivers/net/wireless/mediatek/mt76/sdio.c          |   20 +-
 drivers/net/wireless/mediatek/mt76/sdio_txrx.c     |   28 +-
 drivers/net/wireless/mediatek/mt76/tx.c            |  110 +-
 drivers/net/wireless/mediatek/mt76/usb.c           |    8 +-
 drivers/net/wireless/morsemicro/mm81x/command.c    |   30 +-
 .../net/wireless/morsemicro/mm81x/command_defs.h   |   38 +-
 drivers/net/wireless/morsemicro/mm81x/core.h       |    1 +
 drivers/net/wireless/morsemicro/mm81x/fw.c         |   27 +-
 drivers/net/wireless/morsemicro/mm81x/fw.h         |    3 +-
 drivers/net/wireless/morsemicro/mm81x/hw.c         |    3 +-
 drivers/net/wireless/morsemicro/mm81x/mac.c        |  162 +-
 drivers/net/wireless/morsemicro/mm81x/mmrc.c       |  257 +-
 drivers/net/wireless/morsemicro/mm81x/mmrc.h       |   13 +-
 drivers/net/wireless/morsemicro/mm81x/rc.c         |   14 +-
 drivers/net/wireless/morsemicro/mm81x/skbq.h       |   22 +-
 drivers/net/wireless/morsemicro/mm81x/usb.c        |    5 +-
 drivers/net/wireless/morsemicro/mm81x/yaps.c       |   17 +-
 drivers/net/wireless/nxp/nxpwifi/11n.c             |    3 +-
 drivers/net/wireless/nxp/nxpwifi/11n_rxreorder.c   |    6 +-
 drivers/net/wireless/nxp/nxpwifi/cfg.h             |    3 +
 drivers/net/wireless/nxp/nxpwifi/cfg80211.c        |  294 ++-
 drivers/net/wireless/nxp/nxpwifi/cfp.c             |    3 +-
 drivers/net/wireless/nxp/nxpwifi/cmdevt.c          |   11 +
 drivers/net/wireless/nxp/nxpwifi/cmdevt.h          |    1 +
 drivers/net/wireless/nxp/nxpwifi/fw.h              |   16 +
 drivers/net/wireless/nxp/nxpwifi/init.c            |    1 +
 drivers/net/wireless/nxp/nxpwifi/join.c            |    1 +
 drivers/net/wireless/nxp/nxpwifi/main.c            |    5 +-
 drivers/net/wireless/nxp/nxpwifi/main.h            |    2 +-
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c         |   22 +
 drivers/net/wireless/nxp/nxpwifi/sta_event.c       |    3 +-
 drivers/net/wireless/quantenna/Kconfig             |   17 -
 drivers/net/wireless/quantenna/Makefile            |    7 -
 drivers/net/wireless/quantenna/qtnfmac/Kconfig     |   21 -
 drivers/net/wireless/quantenna/qtnfmac/Makefile    |   30 -
 drivers/net/wireless/quantenna/qtnfmac/bus.h       |  158 --
 drivers/net/wireless/quantenna/qtnfmac/cfg80211.c  | 1298 ---------
 drivers/net/wireless/quantenna/qtnfmac/cfg80211.h  |   18 -
 drivers/net/wireless/quantenna/qtnfmac/commands.c  | 2765 --------------------
 drivers/net/wireless/quantenna/qtnfmac/commands.h  |   82 -
 drivers/net/wireless/quantenna/qtnfmac/core.c      |  933 -------
 drivers/net/wireless/quantenna/qtnfmac/core.h      |  159 --
 drivers/net/wireless/quantenna/qtnfmac/debug.c     |   23 -
 drivers/net/wireless/quantenna/qtnfmac/debug.h     |   37 -
 drivers/net/wireless/quantenna/qtnfmac/event.c     |  797 ------
 drivers/net/wireless/quantenna/qtnfmac/event.h     |   14 -
 drivers/net/wireless/quantenna/qtnfmac/pcie/pcie.c |  493 ----
 .../wireless/quantenna/qtnfmac/pcie/pcie_priv.h    |   90 -
 .../wireless/quantenna/qtnfmac/pcie/pearl_pcie.c   | 1199 ---------
 .../quantenna/qtnfmac/pcie/pearl_pcie_ipc.h        |   82 -
 .../quantenna/qtnfmac/pcie/pearl_pcie_regs.h       |  121 -
 .../wireless/quantenna/qtnfmac/pcie/topaz_pcie.c   | 1234 ---------
 .../quantenna/qtnfmac/pcie/topaz_pcie_ipc.h        |   94 -
 .../quantenna/qtnfmac/pcie/topaz_pcie_regs.h       |   45 -
 drivers/net/wireless/quantenna/qtnfmac/qlink.h     | 1891 -------------
 .../net/wireless/quantenna/qtnfmac/qlink_util.c    |  303 ---
 .../net/wireless/quantenna/qtnfmac/qlink_util.h    |   73 -
 .../net/wireless/quantenna/qtnfmac/qtn_hw_ids.h    |   35 -
 drivers/net/wireless/quantenna/qtnfmac/shm_ipc.c   |  162 --
 drivers/net/wireless/quantenna/qtnfmac/shm_ipc.h   |   65 -
 .../net/wireless/quantenna/qtnfmac/shm_ipc_defs.h  |   33 -
 drivers/net/wireless/quantenna/qtnfmac/switchdev.h |   24 -
 drivers/net/wireless/quantenna/qtnfmac/trans.c     |  213 --
 drivers/net/wireless/quantenna/qtnfmac/trans.h     |   44 -
 drivers/net/wireless/quantenna/qtnfmac/util.c      |  123 -
 drivers/net/wireless/quantenna/qtnfmac/util.h      |   34 -
 drivers/net/wireless/realtek/rtl818x/rtl8180/dev.c |   10 +-
 drivers/net/wireless/realtek/rtl8xxxu/8192c.c      |    1 +
 drivers/net/wireless/realtek/rtl8xxxu/core.c       |  239 +-
 drivers/net/wireless/realtek/rtl8xxxu/regs.h       |    9 +
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h   |    9 +-
 drivers/net/wireless/realtek/rtlwifi/regd.c        |    6 +-
 .../net/wireless/realtek/rtlwifi/rtl8188ee/fw.h    |    2 +-
 .../net/wireless/realtek/rtlwifi/rtl8192ee/fw.h    |    2 +-
 .../net/wireless/realtek/rtlwifi/rtl8821ae/fw.h    |    2 +-
 drivers/net/wireless/realtek/rtw88/debug.c         |    4 +-
 drivers/net/wireless/realtek/rtw88/efuse.c         |    2 +-
 drivers/net/wireless/realtek/rtw88/fw.c            |    1 +
 drivers/net/wireless/realtek/rtw88/mac80211.c      |   32 +-
 drivers/net/wireless/realtek/rtw88/main.c          |   42 +-
 drivers/net/wireless/realtek/rtw88/main.h          |    3 +-
 drivers/net/wireless/realtek/rtw88/pci.c           |   35 +-
 drivers/net/wireless/realtek/rtw88/ps.c            |    9 +
 drivers/net/wireless/realtek/rtw88/ps.h            |    1 +
 drivers/net/wireless/realtek/rtw88/reg.h           |    1 +
 drivers/net/wireless/realtek/rtw88/rtw8703b.c      |    6 +-
 drivers/net/wireless/realtek/rtw88/rtw8723b.c      |   64 +-
 drivers/net/wireless/realtek/rtw88/rtw8723b.h      |   14 +
 drivers/net/wireless/realtek/rtw88/rtw8723x.c      |    2 +-
 drivers/net/wireless/realtek/rtw88/rtw8723x.h      |    7 +-
 drivers/net/wireless/realtek/rtw88/rtw8814a.c      |    2 +-
 drivers/net/wireless/realtek/rtw88/rtw8821c.c      |    2 +-
 drivers/net/wireless/realtek/rtw88/rtw8822b.c      |    8 +-
 drivers/net/wireless/realtek/rtw88/rtw8822b.h      |    2 +
 drivers/net/wireless/realtek/rtw88/rtw8822c.c      |    2 +-
 drivers/net/wireless/realtek/rtw88/rtw88xxa.c      |    2 +-
 drivers/net/wireless/realtek/rtw88/rtw88xxa.h      |    2 +-
 drivers/net/wireless/realtek/rtw88/sdio.c          |  219 +-
 drivers/net/wireless/realtek/rtw88/sdio.h          |    3 +
 drivers/net/wireless/realtek/rtw88/usb.c           |   81 +-
 drivers/net/wireless/realtek/rtw88/usb.h           |    1 +
 drivers/net/wireless/realtek/rtw89/acpi.c          |    9 +-
 drivers/net/wireless/realtek/rtw89/chan.c          |   15 +-
 drivers/net/wireless/realtek/rtw89/chan.h          |    3 +-
 drivers/net/wireless/realtek/rtw89/coex.c          |   62 +
 drivers/net/wireless/realtek/rtw89/coex.h          |   11 +
 drivers/net/wireless/realtek/rtw89/core.c          |  128 +-
 drivers/net/wireless/realtek/rtw89/core.h          |   74 +-
 drivers/net/wireless/realtek/rtw89/debug.c         |   10 +-
 drivers/net/wireless/realtek/rtw89/fw.c            |  117 +-
 drivers/net/wireless/realtek/rtw89/fw.h            |   44 +
 drivers/net/wireless/realtek/rtw89/mac.c           |   74 +-
 drivers/net/wireless/realtek/rtw89/mac.h           |   27 +
 drivers/net/wireless/realtek/rtw89/mac80211.c      |   46 +-
 drivers/net/wireless/realtek/rtw89/mac_be.c        |   49 +-
 drivers/net/wireless/realtek/rtw89/pci.c           |    5 +-
 drivers/net/wireless/realtek/rtw89/pci.h           |    1 +
 drivers/net/wireless/realtek/rtw89/phy.c           |  418 ++-
 drivers/net/wireless/realtek/rtw89/phy.h           |   12 +
 drivers/net/wireless/realtek/rtw89/phy_be.c        |   78 +
 drivers/net/wireless/realtek/rtw89/ps.c            |    3 +-
 drivers/net/wireless/realtek/rtw89/ps.h            |    5 +-
 drivers/net/wireless/realtek/rtw89/reg.h           |   26 +
 drivers/net/wireless/realtek/rtw89/regd.c          |  265 +-
 drivers/net/wireless/realtek/rtw89/rtw8851b.c      |    3 +
 drivers/net/wireless/realtek/rtw89/rtw8852a.c      |    3 +
 drivers/net/wireless/realtek/rtw89/rtw8852au.c     |    2 +
 drivers/net/wireless/realtek/rtw89/rtw8852b.c      |    3 +
 drivers/net/wireless/realtek/rtw89/rtw8852bt.c     |    2 +
 drivers/net/wireless/realtek/rtw89/rtw8852c.c      |    3 +
 drivers/net/wireless/realtek/rtw89/rtw8922a.c      |    3 +
 drivers/net/wireless/realtek/rtw89/rtw8922d.c      |   75 +-
 drivers/net/wireless/realtek/rtw89/ser.c           |    1 +
 drivers/net/wireless/realtek/rtw89/util.h          |    8 +
 drivers/net/wireless/realtek/rtw89/wow.c           |    5 +-
 drivers/net/wireless/virtual/mac80211_hwsim_i.h    |    4 +
 drivers/net/wireless/virtual/mac80211_hwsim_main.c |   47 +-
 net/mac80211/debugfs.c                             |    7 +-
 net/mac80211/fils_aead.c                           |    2 +-
 net/mac80211/util.c                                |    2 +-
 310 files changed, 10361 insertions(+), 16504 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/qcom,qcn6432.yaml
 create mode 100644 drivers/net/wireless/ath/ath12k/pcic.c
 create mode 100644 drivers/net/wireless/ath/ath12k/pcic.h
 create mode 100644 drivers/net/wireless/mediatek/mt76/mt7925/p2p.c
 create mode 100644 drivers/net/wireless/mediatek/mt76/mt7925/p2p.h
 delete mode 100644 drivers/net/wireless/quantenna/Kconfig
 delete mode 100644 drivers/net/wireless/quantenna/Makefile
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/Kconfig
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/Makefile
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/bus.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/cfg80211.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/cfg80211.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/commands.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/commands.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/core.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/core.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/debug.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/debug.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/event.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/event.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/pcie.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/pcie_priv.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/pearl_pcie.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/pearl_pcie_ipc.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/pearl_pcie_regs.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/topaz_pcie.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/topaz_pcie_ipc.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/pcie/topaz_pcie_regs.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/qlink.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/qlink_util.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/qlink_util.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/qtn_hw_ids.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/shm_ipc.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/shm_ipc.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/shm_ipc_defs.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/switchdev.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/trans.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/trans.h
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/util.c
 delete mode 100644 drivers/net/wireless/quantenna/qtnfmac/util.h
