Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717365;
	b=oPL7VQ/sy6OyNKgvIiU4HL90au7nkC5eruDZ75jIx5J7XLNFOFiZ8pANTaopbiAm/BfL
	 tNBYPacaNY0de/CJ8g5MwMvt53I57hv74KlJikCwyzPzmWuV40n8CIyCMQHD48uaq2M5V
	 LPNDeFTzUEmyqpsLkH4Zi3ULVhey1A+Bu2XTD5pmLmgmXsJjebmb7FDGxEdp5lZw5BX49
	 opQltP6DXKJpHhqlSeLBkGeLnnBMBbdmuPdvKajZpIk6SqFClzmk4uVMke9pEwE0dbkBL
	 K0XEcogKtZzQXT2RHV58hRIEPU1NiD5mA5S6o/5UF4zZ23YNMd0W5GsxWeTAvEr0t+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=roFPwFa8fAGP0oK5X+s/fUZR3lWDbbfztDvSkyNCjh4=;
	b=gQSw8zXr9CXlN4UEGCEqsdblLiLC0NAiSmTDwzx0RPyzDBT8RU/XRGOTpmn20WzkH/4M
	 v4gbNXd5I58hrQcFXfVYHNF/Apvuiv6sJ7+6SInlIGCa2kcj1zmU+mYLz1VzFGRMv9Cmc
	 1Wm9gdOllRgT5R9p5XGfDDRiTB40uWZhzjaGJudvFDdOo/JZ0Q2MhlckpRtSg1d00fd6C
	 UUn3dTPOI+A5tbeuuRl0+bWNIsmF6gc3NjTzf7Pdy+M8gVmSZmXH4aBFXZMrL8uWUYv58
	 eqamn5pMBiy5v/tJQlH5YKjxMvhx6LSbMrYVvKHC/LvcONEIX4/44dPpUkG0qcxZ9sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b="Inmqp/gs";
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C90606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 08:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Inmqp/gs
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 5A85E3FA8F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 08:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796717362;
	bh=roFPwFa8fAGP0oK5X+s/fUZR3lWDbbfztDvSkyNCjh4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=Inmqp/gsqoxkxy9OpiiCi3xZwsxri9iEK2oiv+CJ6N1v1rLDIAZSgnKvT6cVnYner
	 6VDKVh/b1COkRWx1ygRhnmLao0fRtvayqBHVdxPSuOIkNhGm1jQ1vozM3FsYfx6P/F
	 quawFVPZpv7HM424CkQJShUonfNjNMiWZlUOD3jsNurTJnzDblOomg9FobW2aL5R5D
	 Efo+N4yqXj1MpxOOnqy9jlRmelEweg7YLQCKqRfWeZQtjgspGE6PrFV1hQmDe6nJnx
	 Z3egX098kvAjaTbBaHaAdGvsp73gZgeCObWg5qTXMttRtFpmTl2x3BgUzlqLei/71L
	 EY6h0QWM2z/KzD7qJ1ca9dFnzlTCtM0a6jRsTw4r8hesk89HgNR9i8LQYUTsKkgvJg
	 V074sNbnL8u0v0mwDW+6ayFjkjIFsNLSg9sNqyXs+xNOiviwDm+WzKRzyyNCxVe7cw
	 jBvnOvKDUOCBQvQG/Cs0O331VguoleJD+yJjRObdKbmplaOJkE+eq/dGn6JtEdlYBB
	 RS9cvEvbfbjdPIf6hUlRgkbWyCnGLYZzrA7qm2ixq5YvVLor+NmEMyN6eRVcCqXwSm
	 PzS+Plfp8L7cWCLDslEQaz5bz/yQr5Z6kOWP5aHI4c1KplqYHnmi+JWO2Q6sLu17kQ
	 25dR4S6HugQ2kvkcEQS3ka/w=
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso3879983a91.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 00:09:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717361; x=1797322161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=roFPwFa8fAGP0oK5X+s/fUZR3lWDbbfztDvSkyNCjh4=;
        b=L93rc+im7ejdMUoNwE3FlYSctFCo8BEeWl8HCMSvjOYooCTrZXRaGaEchUm4qFNJlA
         tpdTUf7Ut4oM9Brg3l1ALMG3+7DawiaTpEAtqWsovxii/YfR78/AOd/xs0DhVyLe6uLz
         qal/Ob3DMPrER5LJmoTVhkdmS7aiT4IXkddYMNgOMymMZuWj4ts6oV2JnzVViP+M8VEr
         1KZgX4XMReVa75Zi0zIV4Vxrt18HtdrVTX7xWemfNalWUe9OAFgHLfOiNUteivL+gqKB
         OlInCdWsaMKGBm//jcB95WQFf2grWV906LYWCIaOuTR6dzyO6Z8nn6Fk1bmRucF7ugDk
         uKng==
X-Forwarded-Encrypted: i=1; AL+hErFTKt8ID1ukxfcY6o+3hiMuFGVgYgkxSX6JUO5iB/h+dysvafgRmM2harg8ODopIbMH7AvdRak=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKx1VMdbBKQd+Pu0o5/dLdJhEwDYv2z87cO3lKv1AgfgZ2fu97
	dVy5me5CMyriCsgyGc277zFZ/X9Aw9I33rZeNWeV0EGEqNtmfo70wSmxmGXwq+xWLrUnihGqluy
	w1oHh2y3J8441XtFww6F3Oi4ybixBcngpy7TbEv+tQDXtZEjYskc5e/ifIfocikC2IusVLfVaAQ
	==
X-Gm-Gg: AZFdTZdjO1ExfNH6YCb2MkoDFyBtXghYpRMi156MqIFIqFpX5bmheDqm+Rrn/tk+9hG
	NtfKohqyx3XnJET+T7Q+JtmUNIol2C1khDlEEapOmYLHLO2UUX3vkLggjZyMR0P/5W06essDyQa
	jsRWuoq3HLX/BG+3nzeB/C49KFvbJmqGGX/wPD55BsLYSWuL9hYJ9PsQOaCECBC/NzZEBj6uVn7
	E2MsHecoWr5QKTKUUuqvwZ420Q/zxoD6vw7dsaBGmxI/w9kwhJCOrej/GOfkcC0at9Rtk24sMhT
	0dpID1QUgX/c/F8Z7BRKokYrsdgJFZl2M5Jjq0zGWCld+/HB4lNNFcxvfV4LAGoObiDAM2U9Zj3
	IaQNO6qAm64rGF5F4eyYnkFROsmxqZN/p2mqKRDcipUP4A+KFSjCZvWpjVenXAieu8rUm9vpaaG
	UH14Aov+wcxzBG6Nzrhwbg3d5brj8Da522jzFoF8r6e113sBHiavdfvRAnu4AhffUUbDBGKRv5r
	JUWDrqH67w7uvyG8kOM45w8yosN/m5fe2aoYfvzeK4OvLiP3j88OTynd1nOmRkSjg/Kg7z0eojT
	TTrGG6lWy9Rqyw==
X-Received: by 2002:a17:90b:570d:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b5e067f4c3mr11550872a91.28.1796717360395;
        Tue, 08 Dec 2026 00:09:20 -0800 (PST)
X-Received: by 2002:a17:90b:570d:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b5e067f4c3mr11550843a91.28.1796717359879;
        Tue, 08 Dec 2026 00:09:19 -0800 (PST)
Received: from u-ThinkPad-X1-Extreme-Gen-4i ([103.155.100.6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd61220sm3128623a91.17.2026.12.08.00.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:09:19 -0800 (PST)
From: Aaron Ma <aaron.ma@canonical.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Henry Tieman <henry.w.tieman@intel.com>,
	Qi Zhang <qi.z.zhang@intel.com>,
	Beilei Xing <beilei.xing@intel.com>,
	Yahui Cao <yahui.cao@intel.com>,
	Jeff Guo <jia.guo@intel.com>,
	Simei Su <simei.su@intel.com>,
	intel-wired-lan@lists.osuosl.org
Subject: [PATCH net v4 1/2] ice: restore DDP state during PFR recovery
Date: Tue,  8 Dec 2026 16:09:07 +0800
Message-ID: <20261208080908.109246-1-aaron.ma@canonical.com>
X-Mailer: git-send-email 2.55.0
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

During system suspend and resume, affected adapters can lose firmware
DDP, Double VLAN Mode (DVM) recipe, and offloaded UDP tunnel state. On
PF reset (PFR), ice_rebuild() only repopulates software tables via
ice_fill_blk_tbls(), leaving firmware state unrecovered, while bonded
interfaces promote resume PFR to CORER and drop offloaded UDP tunnel
ports. Concurrent rebuilds across PFs of the same adapter also race on
package and recipe updates. This was reproduced during suspend/resume
testing on Intel E810-XXV-2 (8086:159b) and E835-CC (8086:124a)
adapters.

Serialize PF configuration clearing, package reload, and UDP tunnel
replay per adapter with adapter->rebuild_lock in ice_rebuild(), running
ice_clear_pf_cfg() before package reload across all reset types. Skip
rescanning package hints in ice_init_pkg() when reloading the cached
segment. On PFR, reload the cached package, verify DVM state, and
restore default DVM recipes under hw->tnl_lock and the firmware change
lock when the package remained loaded, skipping firmware writes for
recipes that already match; if package reload fails, DVM mode is no
longer enabled, or recipe restoration fails, fail the PFR rebuild so
the PF marks ICE_NEEDS_RESTART rather than running with inconsistent
firmware state. After a successful PFR or non-PFR package reload, clear
cached tunnel ports and call udp_tunnel_nic_reset_ntf() under
rtnl_lock() once netdev registration is verified.

Also clear vsi->netdev under rtnl_lock() before freeing the netdev,
verify netdev registration under rtnl_lock() in ice_ena_vsi(),
netif_device_attach(), and ice_update_pf_netdev_link() during rebuild,
and stop the service task before probe error unwind, driver removal, and
devlink reinit tear down hardware tables, package state, or the shared
adapter.

Fixes: 462acf6aca85 ("ice: Enable DDP package download")
Fixes: 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit paths")
Signed-off-by: Aaron Ma <aaron.ma@canonical.com>
---
v3 -> v4:
- Replay UDP tunnel ports on both PFR and non-PFR package reloads, moving
  tunnel port zeroing out of ice_init_pkg() into ice_rebuild() under
  rtnl_lock() after verifying netdev registration.
- Acquire hw->tnl_lock and the firmware change lock around
  ice_dvm_update_dflt_recipes() on retained-package PFR, and remove the
  ineffective Set Port Params retry branch.
- Call ice_log_pkg_init() on ICE_DDP_PKG_LOAD_ERROR during PFR before
  failing rebuild.
- Clear vsi->netdev under rtnl_lock() in ice_decfg_netdev(), verify
  netdev registration under rtnl_lock() in ice_ena_vsi(),
  netif_device_attach(), and ice_update_pf_netdev_link(), and stop the
  service task in ice_deinit(), probe unwind, and devlink reinit.
- Update ice_init_pkg(), ice_update_recipe_lkup_idx(), and
  ice_service_task_stop() kernel-doc, add Fixes: 8a37f9e2ff40, and
  document the non-PFR and failure-handling changes in the commit message.

v2 -> v3:
- Scope rebuild_lock around ice_clear_pf_cfg(), DDP reload, and PFR UDP
  tunnel replay inside ice_rebuild(), clearing PF config first.
- Defer ice_adapter_put() until after ice_deinit_dev() in ice_probe() and
  ice_remove() instead of stopping the service task early.
- Preserve cached package hints on reload, clear cached tunnel ports under
  hw->tnl_lock, and replay UDP tunnel ports via udp_tunnel_nic_reset_ntf()
  under rtnl_lock().
- Restore DVM port parameters and default recipes when needed, skipping
  firmware writes for matching recipes, and avoid Safe Mode log on PFR
  failure.
- Drop Przemek's Reviewed-by due to substantial changes.

v1 -> v2:
- Stop service task early in ice_remove() to prevent use-after-free on
  pf->adapter if rebuild is in flight.
 .../net/ethernet/intel/ice/devlink/devlink.c  |   3 +
 drivers/net/ethernet/intel/ice/ice.h          |   1 +
 drivers/net/ethernet/intel/ice/ice_adapter.c  |   2 +
 drivers/net/ethernet/intel/ice/ice_adapter.h  |   4 +
 drivers/net/ethernet/intel/ice/ice_ddp.c      |  14 +--
 drivers/net/ethernet/intel/ice/ice_lib.c      |  16 +--
 drivers/net/ethernet/intel/ice/ice_main.c     | 102 +++++++++++++++---
 drivers/net/ethernet/intel/ice/ice_switch.c   |  21 +++-
 .../net/ethernet/intel/ice/ice_vlan_mode.c    |   2 +-
 .../net/ethernet/intel/ice/ice_vlan_mode.h    |   1 +
 10 files changed, 133 insertions(+), 33 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 9eafe7d577326..31e65c3c63a13 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -455,6 +455,8 @@ ice_devlink_reload_empr_start(struct ice_pf *pf,
 static void ice_devlink_reinit_down(struct ice_pf *pf)
 {
 	/* No need to take devl_lock, it's already taken by devlink API */
+	set_bit(ICE_DOWN, pf->state);
+	ice_service_task_stop(pf);
 	ice_unload(pf);
 	rtnl_lock();
 	ice_vsi_decfg(ice_get_main_vsi(pf));
@@ -1282,6 +1284,7 @@ static int ice_devlink_reinit_up(struct ice_pf *pf)
 unroll_pf_init:
 	ice_deinit_pf(pf);
 unroll_dev_init:
+	ice_service_task_stop(pf);
 	need_dev_deinit = true;
 unroll_hw_init:
 	ice_deinit_hw(&pf->hw);
diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 432da05c48c08..543edda74c124 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -1059,6 +1059,7 @@ int ice_open_internal(struct net_device *netdev);
 int ice_stop(struct net_device *netdev);
 void ice_service_task_schedule(struct ice_pf *pf);
 void ice_start_service_task(struct ice_pf *pf);
+int ice_service_task_stop(struct ice_pf *pf);
 int ice_load(struct ice_pf *pf);
 void ice_unload(struct ice_pf *pf);
 void ice_adv_lnk_speed_maps_init(void);
diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.c b/drivers/net/ethernet/intel/ice/ice_adapter.c
index aa2d8addae5be..9a7565a54c0fe 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.c
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.c
@@ -73,6 +73,7 @@ static struct ice_adapter *ice_adapter_new(struct pci_dev *pdev)
 	for (int i = 0; i < ARRAY_SIZE(adapter->cpi_phy_lock); i++)
 		mutex_init(&adapter->cpi_phy_lock[i]);
 	mutex_init(&adapter->cgu_synce_lock);
+	mutex_init(&adapter->rebuild_lock);
 	refcount_set(&adapter->refcount, 1);
 
 	spin_lock_init(&adapter->ports.lock);
@@ -87,6 +88,7 @@ static void ice_adapter_free(struct ice_adapter *adapter)
 	for (int i = 0; i < ARRAY_SIZE(adapter->cpi_phy_lock); i++)
 		mutex_destroy(&adapter->cpi_phy_lock[i]);
 	mutex_destroy(&adapter->cgu_synce_lock);
+	mutex_destroy(&adapter->rebuild_lock);
 
 	cleanup_srcu_struct(&adapter->ports.srcu);
 
diff --git a/drivers/net/ethernet/intel/ice/ice_adapter.h b/drivers/net/ethernet/intel/ice/ice_adapter.h
index fd5585005d91b..18120432e1fd9 100644
--- a/drivers/net/ethernet/intel/ice/ice_adapter.h
+++ b/drivers/net/ethernet/intel/ice/ice_adapter.h
@@ -43,6 +43,8 @@ struct ice_port_list {
  *               Index 0 = PHY0, index 1 = PHY1. Used on E825C devices.
  * @cgu_synce_lock: Mutex serializing changes of the CGU registers R10 and R11,
  *                  which all PFs reach. Used on E825C devices.
+ * @rebuild_lock: Mutex serializing package and recipe rebuilds across PFs of
+ *                the same adapter
  * @ctrl_pf: Control PF of the adapter
  * @ports: Ports list
  * @index: 64-bit index cached for collision detection on 32bit systems
@@ -57,6 +59,8 @@ struct ice_adapter {
 	struct mutex cpi_phy_lock[ICE_E825_MAX_PHYS];
 	/* Serialize changes of the SyncE CGU registers (E825C only) */
 	struct mutex cgu_synce_lock;
+	/* Serialize package and recipe rebuilds across PFs */
+	struct mutex rebuild_lock;
 
 	struct ice_pf *ctrl_pf;
 	struct ice_port_list ports;
diff --git a/drivers/net/ethernet/intel/ice/ice_ddp.c b/drivers/net/ethernet/intel/ice/ice_ddp.c
index d50c555851fbd..bf2c1eee8b332 100644
--- a/drivers/net/ethernet/intel/ice/ice_ddp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ddp.c
@@ -2183,10 +2183,11 @@ static void ice_fill_hw_ptype(struct ice_hw *hw)
  * required to do packet processing. First, the function extracts package
  * information such as version. Then it finds the ice configuration segment
  * within the package; this function then saves a copy of the segment pointer
- * within the supplied package buffer. Next, the function will cache any hints
- * from the package, followed by downloading the package itself. Note, that if
- * a previous PF driver has already downloaded the package successfully, then
- * the current driver will not have to download the package again.
+ * within the supplied package buffer. Next, if the package segment has not
+ * been initialized yet, the function will cache any hints from the package,
+ * followed by downloading the package itself. Note, that if a previous PF
+ * driver has already downloaded the package successfully, then the current
+ * driver will not have to download the package again.
  *
  * The local package contents will be used to query default behavior and to
  * update specific sections of the HW's version of the package (e.g. to update
@@ -2233,8 +2234,9 @@ enum ice_ddp_state ice_init_pkg(struct ice_hw *hw, u8 *buf, u32 len)
 	if (state)
 		return state;
 
-	/* initialize package hints and then download package */
-	ice_init_pkg_hints(hw, seg);
+	/* initialize package hints on first load and then download package */
+	if (hw->seg != seg)
+		ice_init_pkg_hints(hw, seg);
 	state = ice_download_pkg(hw, pkg, seg);
 	if (state == ICE_DDP_PKG_ALREADY_LOADED) {
 		ice_debug(hw, ICE_DBG_INIT,
diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ethernet/intel/ice/ice_lib.c
index 977cd8dd6e31b..e8c81fd15a29f 100644
--- a/drivers/net/ethernet/intel/ice/ice_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_lib.c
@@ -2815,17 +2815,17 @@ int ice_ena_vsi(struct ice_vsi *vsi, bool locked)
 
 	clear_bit(ICE_VSI_NEEDS_RESTART, vsi->state);
 
-	if (vsi->netdev && (vsi->type == ICE_VSI_PF ||
-			    vsi->type == ICE_VSI_SF)) {
-		if (netif_running(vsi->netdev)) {
-			if (!locked)
-				rtnl_lock();
+	if (vsi->type == ICE_VSI_PF || vsi->type == ICE_VSI_SF) {
+		if (!locked)
+			rtnl_lock();
 
+		if (vsi->netdev &&
+		    vsi->netdev->reg_state == NETREG_REGISTERED &&
+		    netif_running(vsi->netdev))
 			err = ice_open_internal(vsi->netdev);
 
-			if (!locked)
-				rtnl_unlock();
-		}
+		if (!locked)
+			rtnl_unlock();
 	} else if (vsi->type == ICE_VSI_CTRL) {
 		err = ice_vsi_open_ctrl(vsi);
 	}
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 47c6798c97e8f..92b0a9fdb615d 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -1689,10 +1689,10 @@ static void ice_service_task_complete(struct ice_pf *pf)
  * ice_service_task_stop - stop service task and cancel works
  * @pf: board private structure
  *
- * Return 0 if the ICE_SERVICE_DIS bit was not already set,
+ * Return: 0 if the ICE_SERVICE_DIS bit was not already set,
  * 1 otherwise.
  */
-static int ice_service_task_stop(struct ice_pf *pf)
+int ice_service_task_stop(struct ice_pf *pf)
 {
 	int ret;
 
@@ -4294,6 +4294,56 @@ ice_load_pkg(const struct firmware *firmware, struct ice_pf *pf)
 	set_bit(ICE_FLAG_ADV_FEATURES, pf->flags);
 }
 
+static int ice_reload_pkg_pfr(struct ice_pf *pf)
+{
+	struct device *dev = ice_pf_to_dev(pf);
+	struct ice_hw *hw = &pf->hw;
+	enum ice_ddp_state state;
+	bool dvm;
+	int err;
+
+	dvm = ice_is_dvm_ena(hw);
+	state = ice_init_pkg(hw, hw->pkg_copy, hw->pkg_size);
+	if (!ice_is_init_pkg_successful(state)) {
+		if (state == ICE_DDP_PKG_LOAD_ERROR)
+			ice_log_pkg_init(hw, state);
+		else
+			dev_err(dev, "failed to reload DDP package during PFR: %d\n",
+				state);
+		return -EIO;
+	}
+	ice_log_pkg_init(hw, state);
+
+	if (dvm && !ice_is_dvm_ena(hw)) {
+		dev_err(dev, "failed to restore DVM mode during PFR\n");
+		return -EIO;
+	}
+
+	/* PFR can lose DVM recipes after system suspend when the
+	 * package itself remained loaded in firmware.
+	 */
+	if (state != ICE_DDP_PKG_SUCCESS && ice_is_dvm_ena(hw)) {
+		mutex_lock(&hw->tnl_lock);
+		err = ice_acquire_change_lock(hw, ICE_RES_WRITE);
+		if (err) {
+			mutex_unlock(&hw->tnl_lock);
+			dev_err(dev, "failed to acquire change lock for DVM recipes: %d\n",
+				err);
+			return err;
+		}
+		err = ice_dvm_update_dflt_recipes(hw);
+		ice_release_change_lock(hw);
+		mutex_unlock(&hw->tnl_lock);
+		if (err) {
+			dev_err(dev, "failed to restore default DVM recipes: %d\n",
+				err);
+			return err;
+		}
+	}
+
+	return 0;
+}
+
 /**
  * ice_verify_cacheline_size - verify driver's assumption of 64 Byte cache lines
  * @pf: pointer to the PF structure
@@ -4663,9 +4713,14 @@ static int ice_cfg_netdev(struct ice_vsi *vsi)
 
 static void ice_decfg_netdev(struct ice_vsi *vsi)
 {
+	struct net_device *netdev;
+
+	rtnl_lock();
 	clear_bit(ICE_VSI_NETDEV_ALLOCD, vsi->state);
-	free_netdev(vsi->netdev);
+	netdev = vsi->netdev;
 	vsi->netdev = NULL;
+	rtnl_unlock();
+	free_netdev(netdev);
 }
 
 void ice_init_dev_hw(struct ice_pf *pf)
@@ -5022,6 +5077,7 @@ static void ice_deinit(struct ice_pf *pf)
 {
 	set_bit(ICE_SERVICE_DIS, pf->state);
 	set_bit(ICE_DOWN, pf->state);
+	ice_service_task_stop(pf);
 
 	ice_deinit_pf_sw(pf);
 	ice_dealloc_vsis(pf);
@@ -5288,6 +5344,7 @@ ice_probe(struct pci_dev *pdev, const struct pci_device_id __always_unused *ent)
 	devl_unlock(priv_to_devlink(pf));
 	ice_deinit(pf);
 unroll_dev_init:
+	ice_service_task_stop(pf);
 	need_dev_deinit = true;
 unroll_adapter:
 	ice_adapter_put(pdev);
@@ -7628,7 +7685,8 @@ static void ice_update_pf_netdev_link(struct ice_pf *pf)
 	ice_for_each_vsi(pf, i) {
 		struct ice_vsi *vsi = pf->vsi[i];
 
-		if (!vsi || vsi->type != ICE_VSI_PF)
+		if (!vsi || vsi->type != ICE_VSI_PF || !vsi->netdev ||
+		    vsi->netdev->reg_state != NETREG_REGISTERED)
 			return;
 
 		ice_get_link_status(pf->vsi[i]->port_info, &link_up);
@@ -7682,21 +7740,37 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 		goto err_init_ctrlq;
 	}
 
+	mutex_lock(&pf->adapter->rebuild_lock);
+	err = ice_clear_pf_cfg(hw);
+	if (err)
+		dev_err(dev, "clear PF configuration failed %d\n", err);
+
 	/* if DDP was previously loaded successfully */
-	if (!ice_is_safe_mode(pf)) {
-		/* reload the SW DB of filter tables */
+	if (!err && !ice_is_safe_mode(pf)) {
 		if (reset_type == ICE_RESET_PFR)
-			ice_fill_blk_tbls(hw);
+			err = ice_reload_pkg_pfr(pf);
 		else
 			/* Reload DDP Package after CORER/GLOBR reset */
 			ice_load_pkg(NULL, pf);
-	}
 
-	err = ice_clear_pf_cfg(hw);
-	if (err) {
-		dev_err(dev, "clear PF configuration failed %d\n", err);
-		goto err_init_ctrlq;
+		if (!err && !ice_is_safe_mode(pf)) {
+			rtnl_lock();
+			if (vsi && vsi->netdev &&
+			    vsi->netdev->reg_state == NETREG_REGISTERED) {
+				u16 i;
+
+				mutex_lock(&hw->tnl_lock);
+				for (i = 0; i < hw->tnl.count; i++)
+					hw->tnl.tbl[i].port = 0;
+				mutex_unlock(&hw->tnl_lock);
+				udp_tunnel_nic_reset_ntf(vsi->netdev);
+			}
+			rtnl_unlock();
+		}
 	}
+	mutex_unlock(&pf->adapter->rebuild_lock);
+	if (err)
+		goto err_init_ctrlq;
 
 	ice_clear_pxe_mode(hw);
 
@@ -7797,10 +7871,12 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 		ice_rebuild_arfs(pf);
 	}
 
-	if (vsi && vsi->netdev)
+	rtnl_lock();
+	if (vsi && vsi->netdev && vsi->netdev->reg_state == NETREG_REGISTERED)
 		netif_device_attach(vsi->netdev);
 
 	ice_update_pf_netdev_link(pf);
+	rtnl_unlock();
 
 	/* tell the firmware we are up */
 	err = ice_send_version(pf);
diff --git a/drivers/net/ethernet/intel/ice/ice_switch.c b/drivers/net/ethernet/intel/ice/ice_switch.c
index d873eda9af826..78e5c198afeab 100644
--- a/drivers/net/ethernet/intel/ice/ice_switch.c
+++ b/drivers/net/ethernet/intel/ice/ice_switch.c
@@ -2056,9 +2056,9 @@ ice_aq_get_recipe(struct ice_hw *hw,
  * updating a single recipe based on the lkup_idx at a time.
  *
  * This is done as a read-modify-write operation. First, get the current recipe
- * contents based on the recipe's ID. Then modify the field vector index and
- * mask if it's valid at the lkup_idx. Finally, use the add recipe AQ to update
- * the pre-existing recipe with the modifications.
+ * contents based on the recipe's ID. If the field vector index and mask at the
+ * lkup_idx already match, return without rewriting firmware. Otherwise modify
+ * them and use the add recipe AQ to update the pre-existing recipe.
  */
 int
 ice_update_recipe_lkup_idx(struct ice_hw *hw,
@@ -2066,6 +2066,7 @@ ice_update_recipe_lkup_idx(struct ice_hw *hw,
 {
 	struct ice_aqc_recipe_data_elem *rcp_list;
 	u16 num_recps = ICE_MAX_NUM_RECIPES;
+	u8 lkup_val;
 	int status;
 
 	rcp_list = kzalloc_objs(*rcp_list, num_recps);
@@ -2078,9 +2079,19 @@ ice_update_recipe_lkup_idx(struct ice_hw *hw,
 	if (status) {
 		ice_debug(hw, ICE_DBG_SW, "Failed to get recipe %d, status %d\n",
 			  params->rid, status);
-		goto error_out;
+		goto out;
 	}
 
+	lkup_val = params->fv_idx;
+	if (params->ignore_valid)
+		lkup_val |= ICE_AQ_RECIPE_LKUP_IGNORE;
+
+	if (rcp_list->content.lkup_indx[params->lkup_idx] == lkup_val &&
+	    (!params->mask_valid ||
+	     rcp_list->content.mask[params->lkup_idx] ==
+	     cpu_to_le16(params->mask)))
+		goto out;
+
 	/* only modify existing recipe's lkup_idx and mask if valid, while
 	 * leaving all other fields the same, then update the recipe firmware
 	 */
@@ -2100,7 +2111,7 @@ ice_update_recipe_lkup_idx(struct ice_hw *hw,
 			  params->mask, params->mask_valid ? "true" : "false",
 			  status);
 
-error_out:
+out:
 	kfree(rcp_list);
 	return status;
 }
diff --git a/drivers/net/ethernet/intel/ice/ice_vlan_mode.c b/drivers/net/ethernet/intel/ice/ice_vlan_mode.c
index 92c6f83a7efec..69dce2997845c 100644
--- a/drivers/net/ethernet/intel/ice/ice_vlan_mode.c
+++ b/drivers/net/ethernet/intel/ice/ice_vlan_mode.c
@@ -240,7 +240,7 @@ static struct ice_update_recipe_lkup_idx_params ice_dvm_dflt_recipes[] = {
  * ice_dvm_update_dflt_recipes - update default switch recipes in DVM
  * @hw: hardware structure used to update the recipes
  */
-static int ice_dvm_update_dflt_recipes(struct ice_hw *hw)
+int ice_dvm_update_dflt_recipes(struct ice_hw *hw)
 {
 	unsigned long i;
 
diff --git a/drivers/net/ethernet/intel/ice/ice_vlan_mode.h b/drivers/net/ethernet/intel/ice/ice_vlan_mode.h
index a0fb743d08e20..5dc705435f56a 100644
--- a/drivers/net/ethernet/intel/ice/ice_vlan_mode.h
+++ b/drivers/net/ethernet/intel/ice/ice_vlan_mode.h
@@ -8,6 +8,7 @@ struct ice_hw;
 
 bool ice_is_dvm_ena(struct ice_hw *hw);
 int ice_set_vlan_mode(struct ice_hw *hw);
+int ice_dvm_update_dflt_recipes(struct ice_hw *hw);
 void ice_post_pkg_dwnld_vlan_mode_cfg(struct ice_hw *hw);
 
 #endif /* _ICE_VLAN_MODE_H */
-- 
2.55.0

