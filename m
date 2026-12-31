Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682494;
	b=VTyYpzNskc2wU+UZo7IabBLHLJk1Zww/LSet+iAHgFov1RFI8EfQtbTmnu9Zwf5GCLh4
	 4NUvQKpDWtR5OCsW8thPwJvncmx3VGZ/WHq4zcJL8VaFSS+C897/mv9hMu5H2Pzk3wRPe
	 AAvu3C6+b125rmSHmirkGv2SLge1JkJ+nO/geM9+ek/sbG1Lu0a/H751VxB3NIzhvZYSm
	 kN/9R/u0qKuACO+ZFMINJtQ4V3Uh8U0Lkgc+Xd+Ljo/RIzbM32e/J2vGfryvgTZGslLqq
	 xkAA+QE4mDMQBtjyUWPZaj2xKRtjwRYApM/gJYQxTtcvJOwlQUR0aIx/jp1fUWUO9cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zh8mi06keV9APcTlHV3Wmi9ZYCaBUUqoSJ9PU+5VOWA=;
	b=tX0UllkzsScAyZTl+o4CpqwiScaksr0cS/3t031itoggrQKwGwuZa9BU7l/afVHEH52H
	 Z8V+wGlmTkfRtJu7QyYB25YzlCj7uBSTJcmVlvjUuwLASB5RdavxQI0BbxX6WIajfXvF4
	 kVJ5zdiQUVzoaIoEBMyrc8btVhNSCM+jc078mzzxSqyy/l3xgf/h2JJbAz6WBSvQWeoZl
	 x1WOm93hsK770sfCUAXEvg79WwObUzjwca4fN4/p/zQQS0hCvbtro6FyqBm4SewSL4Xwx
	 /JkJYwZX1x+dEsXitg0BOsCfsmqHPPC7ufYyE5Ppd9NPZ8K66Qg4G/X09LhGVxiHGtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZdOO/4BL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A2C606A68A
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdOO/4BL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C07E1F000DB;
	Thu, 31 Dec 2026 02:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682494;
	bh=zh8mi06keV9APcTlHV3Wmi9ZYCaBUUqoSJ9PU+5VOWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZdOO/4BLM9pgd2NI9dfwAve5YAjyd6FC0Z7wm89fN9BZvdPek1+jj/8yV1SaVwW7I
	 xIYkHfL0FbCbJ48pabLvE9OVkjnxKM2iia1KMeKhHLLk9/vYsHjG+rdBVH1+koXMw4
	 CFxRlWxHFZUWaQYBszuYTOoITggt1T6bnlK8mxT3hth7TnFbAO40ejHyeiCRgFv4cy
	 FVQp1gWXkVyOQYwOsXfkHczoDrwVJaEguowYsOITbwGm1KyfKcs00xRgT7zQC4Uzkc
	 EIxTZTWtU+fvMkeyxxR2rU+4OJihQYgXM+j0/yF2S5bzHHL7Md4T5I0esUBqxL4FXK
	 LVNfkmFrK2w5w==
From: Sasha Levin <sashal@kernel.org>
To: Shahed Shaikh <shshaikh@marvell.com>,
	Manish Chopra <manishc@marvell.com>,
	GR-Linux-NIC-Dev@marvell.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v3 1/2] qlcnic: remove PCI error recovery for 82xx adapters
Date: Wed, 30 Dec 2026 21:01:29 -0500
Message-ID: <20261231020130.320460-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231020130.320460-1-sashal@kernel.org>
References: <20261231020130.320460-1-sashal@kernel.org>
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

qlcnic_82xx_io_slot_reset() takes RTNL and calls qlcnic_attach_func(),
which takes it again in qlcnic_up() if the interface is up. So since v4.7
the recovery from a fatal PCI error hangs once the firmware is back, and
so do all other RTNL users. Nobody can be using this, so remove it.

A fatal error now only stops and disables the adapter, also during the
driver's own firmware recovery or "ethtool -p". Keep error_detected() and
slot_reset() for the iSCSI and FCoE functions of the card: the PCI core
gives up on them too if the first is missing or the second fails. Remove
and shutdown don't disable it again. 83xx and 84xx recovery stays as it is.

Found by code review. Tested in an x86_64 VM on a modified kernel: a test
harness runs the 82xx handlers on a stand-in SR-IOV VF, and aer_inject
reports a fatal error. Without this patch, where the harness skips the
interrupt setup and firmware restart, the recovery hangs. With it the VF is
disabled, also in the two cases above, and another function of the device
recovers. Not tested on QLogic hardware or with selftests.

Fixes: 50d65d78897f ("qlcnic: protect qlicnic_attach_func with rtnl_lock")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v3: Remove the recovery instead of fixing the deadlock. This also drops
    the shared "AER resume handler not registered" message, which 82xx
    would now log after every non-fatal error.
v2: New patch.
v2: https://lore.kernel.org/all/20261224125259.3896312-2-sashal@kernel.org/

 .../net/ethernet/qlogic/qlcnic/qlcnic_main.c  | 138 ++++--------------
 1 file changed, 25 insertions(+), 113 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
index 6c48cdaf25c0f..60b15c4e56165 100644
--- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
+++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
@@ -81,7 +81,6 @@ static void qlcnic_82xx_dev_request_reset(struct qlcnic_adapter *, u32);
 static irqreturn_t qlcnic_82xx_clear_legacy_intr(struct qlcnic_adapter *);
 static pci_ers_result_t qlcnic_82xx_io_slot_reset(struct pci_dev *);
 static int qlcnic_82xx_start_firmware(struct qlcnic_adapter *);
-static void qlcnic_82xx_io_resume(struct pci_dev *);
 static void qlcnic_82xx_set_mac_filter_count(struct qlcnic_adapter *);
 static pci_ers_result_t qlcnic_82xx_io_error_detected(struct pci_dev *,
 						      pci_channel_state_t);
@@ -588,7 +587,6 @@ static struct qlcnic_hardware_ops qlcnic_hw_ops = {
 	.read_phys_port_id		= qlcnic_82xx_read_phys_port_id,
 	.io_error_detected		= qlcnic_82xx_io_error_detected,
 	.io_slot_reset			= qlcnic_82xx_io_slot_reset,
-	.io_resume			= qlcnic_82xx_io_resume,
 	.get_beacon_state		= qlcnic_82xx_get_beacon_state,
 	.enable_sds_intr		= qlcnic_82xx_enable_sds_intr,
 	.disable_sds_intr		= qlcnic_82xx_disable_sds_intr,
@@ -2106,6 +2104,10 @@ int qlcnic_diag_alloc_res(struct net_device *netdev, int test)
 	int ring;
 	int ret;
 
+	/* A PCI error has disabled the adapter */
+	if (test_bit(__QLCNIC_AER, &adapter->state))
+		return -EIO;
+
 	netif_device_detach(netdev);
 
 	if (netif_running(netdev))
@@ -2746,7 +2748,8 @@ static void qlcnic_remove(struct pci_dev *pdev)
 	qlcnic_release_firmware(adapter);
 
 	pci_release_regions(pdev);
-	pci_disable_device(pdev);
+	if (pci_is_enabled(pdev))
+		pci_disable_device(pdev);
 
 	if (adapter->qlcnic_wq) {
 		destroy_workqueue(adapter->qlcnic_wq);
@@ -2763,7 +2766,8 @@ static void qlcnic_shutdown(struct pci_dev *pdev)
 	if (__qlcnic_shutdown(pdev))
 		return;
 
-	pci_disable_device(pdev);
+	if (pci_is_enabled(pdev))
+		pci_disable_device(pdev);
 }
 
 static int __maybe_unused qlcnic_suspend(struct device *dev_d)
@@ -3731,89 +3735,6 @@ void qlcnic_fw_poll_work(struct work_struct *work)
 	qlcnic_schedule_work(adapter, qlcnic_fw_poll_work, FW_POLL_DELAY);
 }
 
-static int qlcnic_is_first_func(struct pci_dev *pdev)
-{
-	struct pci_dev *oth_pdev;
-	int val = pdev->devfn;
-
-	while (val-- > 0) {
-		oth_pdev = pci_get_domain_bus_and_slot(pci_domain_nr
-			(pdev->bus), pdev->bus->number,
-			PCI_DEVFN(PCI_SLOT(pdev->devfn), val));
-		if (!oth_pdev)
-			continue;
-
-		if (oth_pdev->current_state != PCI_D3cold) {
-			pci_dev_put(oth_pdev);
-			return 0;
-		}
-		pci_dev_put(oth_pdev);
-	}
-	return 1;
-}
-
-static int qlcnic_attach_func(struct pci_dev *pdev)
-{
-	int err, first_func;
-	struct qlcnic_adapter *adapter = pci_get_drvdata(pdev);
-	struct net_device *netdev = adapter->netdev;
-
-	err = pci_enable_device(pdev);
-	if (err)
-		return err;
-
-	pci_set_master(pdev);
-	pci_restore_state(pdev);
-
-	first_func = qlcnic_is_first_func(pdev);
-
-	if (qlcnic_api_lock(adapter))
-		return -EINVAL;
-
-	if (adapter->ahw->op_mode != QLCNIC_NON_PRIV_FUNC && first_func) {
-		adapter->need_fw_reset = 1;
-		set_bit(__QLCNIC_START_FW, &adapter->state);
-		QLC_SHARED_REG_WR32(adapter, QLCNIC_CRB_DEV_STATE,
-				    QLCNIC_DEV_INITIALIZING);
-		QLCDB(adapter, DRV, "Restarting fw\n");
-	}
-	qlcnic_api_unlock(adapter);
-
-	err = qlcnic_start_firmware(adapter);
-	if (err)
-		return err;
-
-	qlcnic_clr_drv_state(adapter);
-	kfree(adapter->msix_entries);
-	adapter->msix_entries = NULL;
-	err = qlcnic_setup_intr(adapter);
-
-	if (err) {
-		kfree(adapter->msix_entries);
-		netdev_err(netdev, "failed to setup interrupt\n");
-		return err;
-	}
-
-	if (netif_running(netdev)) {
-		err = qlcnic_attach(adapter);
-		if (err) {
-			qlcnic_clr_all_drv_state(adapter, 1);
-			clear_bit(__QLCNIC_AER, &adapter->state);
-			netif_device_attach(netdev);
-			return err;
-		}
-
-		err = qlcnic_up(adapter, netdev);
-		if (err)
-			goto done;
-
-		qlcnic_restore_indev_addr(netdev, NETDEV_UP);
-	}
- done:
-	netif_device_attach(netdev);
-	return err;
-}
-
 static pci_ers_result_t qlcnic_82xx_io_error_detected(struct pci_dev *pdev,
 						      pci_channel_state_t state)
 {
@@ -3826,47 +3747,40 @@ static pci_ers_result_t qlcnic_82xx_io_error_detected(struct pci_dev *pdev,
 	if (state == pci_channel_io_normal)
 		return PCI_ERS_RESULT_RECOVERED;
 
-	set_bit(__QLCNIC_AER, &adapter->state);
-	netif_device_detach(netdev);
+	/* There is no recovery, so the bit is never cleared */
+	if (test_and_set_bit(__QLCNIC_AER, &adapter->state))
+		return PCI_ERS_RESULT_DISCONNECT;
 
+	dev_err(&pdev->dev, "PCI error, disabling the adapter\n");
+
+	/* The work can attach the interface again, so stop it first */
 	cancel_delayed_work_sync(&adapter->fw_work);
 
+	rtnl_lock();
+	netif_device_detach(netdev);
+
 	if (netif_running(netdev))
-		qlcnic_down(adapter, netdev);
+		__qlcnic_down(adapter, netdev);
 
 	qlcnic_detach(adapter);
 	qlcnic_teardown_intr(adapter);
+	rtnl_unlock();
 
 	clear_bit(__QLCNIC_RESETTING, &adapter->state);
 
-	pci_save_state(pdev);
 	pci_disable_device(pdev);
 
-	return PCI_ERS_RESULT_NEED_RESET;
+	return PCI_ERS_RESULT_DISCONNECT;
 }
 
 static pci_ers_result_t qlcnic_82xx_io_slot_reset(struct pci_dev *pdev)
 {
-	pci_ers_result_t res;
-
-	rtnl_lock();
-	res = qlcnic_attach_func(pdev) ? PCI_ERS_RESULT_DISCONNECT :
-					 PCI_ERS_RESULT_RECOVERED;
-	rtnl_unlock();
-
-	return res;
-}
-
-static void qlcnic_82xx_io_resume(struct pci_dev *pdev)
-{
-	u32 state;
-	struct qlcnic_adapter *adapter = pci_get_drvdata(pdev);
+	/* Another function asked for the reset. Make sure that this one is
+	 * stopped, and don't let its vote fail the recovery of the others.
+	 */
+	qlcnic_82xx_io_error_detected(pdev, pci_channel_io_frozen);
 
-	state = QLC_SHARED_REG_RD32(adapter, QLCNIC_CRB_DEV_STATE);
-	if (state == QLCNIC_DEV_READY && test_and_clear_bit(__QLCNIC_AER,
-							    &adapter->state))
-		qlcnic_schedule_work(adapter, qlcnic_fw_poll_work,
-				     FW_POLL_DELAY);
+	return PCI_ERS_RESULT_NONE;
 }
 
 static pci_ers_result_t qlcnic_io_error_detected(struct pci_dev *pdev,
@@ -3903,8 +3817,6 @@ static void qlcnic_io_resume(struct pci_dev *pdev)
 
 	if (hw_ops->io_resume)
 		hw_ops->io_resume(pdev);
-	else
-		dev_err(&pdev->dev, "AER resume handler not registered.\n");
 }
 
 
-- 
2.53.0

