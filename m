Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682495;
	b=EbF0Ix4KIYtEnYz2yT7jX1ccvouPE/0JmTAWpgDPcwcnOezeTgXMO699wAZsXEJc3QZ/
	 UHQYANO+sj2peRzaNpG0oEVhe/BK5i7k39PuULPBBB2SstZkszAbF87w2zXPtxbh0zxNU
	 OGwbbOTFALRIiNVhQbam1Mw/H4XkCtgUHI/9BKjVbIO5yvU4FqihrluoUjLxhO16ZIiC8
	 2dba2zrwYR0erBSIaCjQnJjRRVqdQdI1CexVVcXNH/Nr3/r83cdLIwjDiMJI1Y3jWH5qS
	 ewr3V5APXtrLNT3+02PNT1ormbQQeu/7da1i6GZhfpHv3PHd9Eh/jlKHEdG9NBQQHvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wkJnohW4QlTmqldt4esO0ziVchwRpnlPZuhfULLb3x4=;
	b=peHiRJIp9icgjPygE1SQUHvtZ/SzJrt/6KK8lmzdmP1meH+/GGlKJZ8giJXxAtY+GgZY
	 v/g66nBRXYLRnUipcpXy34Dbrwz6XfknUcJYiGkK8kea7+1IFU9LVx6xFU4K3rpiCotmo
	 iYwufOYHBugpl/0Um9TLu172e63H2UJXAg4dXoV3DxhPBvI+wZrjGtFtgOaVXxBEeK1Ny
	 rw6namqoh2Hgk/FUNRd+FvcnghiL5MSq/lPRwIMYxz9tdVVbzS22o5EDJeeWMf8HpuU60
	 Ak712QXPiew1d+dH/dE0ZzeJQdt3qe0Lu9Z0XrGdTPUdFy1NMGtcj2JOOo3UwFpQLdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9uRjFC4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F85A606A686
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9uRjFC4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4C01F000DD;
	Thu, 31 Dec 2026 02:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682495;
	bh=wkJnohW4QlTmqldt4esO0ziVchwRpnlPZuhfULLb3x4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P9uRjFC4zAq8CiBCWA+tu/bXMNk6/m9cYp6AEndHKInBpv3OLjP02JtJezvdhEnX5
	 fSnuPBuQkiLyWgDT7AGFQUpSYC183eNvENpbPUzhTJkOTUC0melXPYZ8iXhzL2z8W0
	 YQwxeYtrsIoH5/ugRPaSC154PHsihnM9NdCK8G6yBSv1I5ehKEcZ0s8HVodY0vos7n
	 MLkaEaPubT4zAar1NE5enCnmFdjv590neP5fjEudjBRS302FnsVCbMG4lbXK0xe9uE
	 rwrTXEN1nQOXV5gtrqncNmr9pZSRUdC8L0HbOjkxOEn9Q9CIvtsJvt1U8BodXw9AZ8
	 ggOcT2HnsvpdQ==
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
Subject: [PATCH net v3 2/2] qlcnic: don't sleep under RCU in qlcnic_restore_indev_addr()
Date: Wed, 30 Dec 2026 21:01:30 -0500
Message-ID: <20261231020130.320460-3-sashal@kernel.org>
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

qlcnic_restore_indev_addr() holds rcu_read_lock() while it programs the
IPv4 addresses of the VLAN devices. Only SR-IOV VFs advertise
NETIF_F_HW_VLAN_CTAG_FILTER, so only they have bits set in adapter->vlans
and run this loop. Programming an address on a VF takes a mutex and waits
for the PF to reply, so the task sleeps inside an RCU read-side critical
section, for example on "ip link set <vf> down" with an addressed VLAN on
top.

On all adapters, firmware recovery and resume also walk the address list
of the main device after qlcnic_up() has dropped RTNL. An address that is
deleted at that moment can be freed while it is still in use.

Make qlcnic_restore_indev_addr() require RTNL, which also keeps the VLAN
devices and their addresses in place, and use RCU for the VLAN device
lookup only. On the paths that do not hold RTNL, bring the device up and
restore its addresses in one RTNL section, and do neither if the interface
was closed meanwhile.

The sleep was found with slockdep, a static lock-order checker, the
unprotected walk by code review. Both were reproduced in an x86_64 VM on a
modified kernel: a test harness added to the driver registers a stand-in
SR-IOV VF without QLogic hardware. The "ip link set" case above triggers
the might_sleep() and lockdep reports, with no delay added. The harness
makes the address commands abort before they wait for a PF, so in the
address deletion tests it sleeps for 2 seconds after each one that the
restore sends. Deleting an address of the main device during
qlcnic_sriov_vf_attach() then triggers a KASAN use-after-free report. With
the fix neither is seen, and deleting an address of the main or the VLAN
device is clean in all five changed callers. Tested only with stand-in VFs
on modified kernels, not on QLogic hardware or with selftests.

Fixes: af19b49152bd ("qlcnic: Qlogic ethernet driver for CNA devices")
Fixes: 91b7282b613d ("qlcnic: Support VLAN id config.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v3: No change.
v2: Hold RTNL for the address walks, cover the main device too.
v2: https://lore.kernel.org/all/20261224125259.3896312-3-sashal@kernel.org/

 drivers/net/ethernet/qlogic/qlcnic/qlcnic.h   |  2 ++
 .../ethernet/qlogic/qlcnic/qlcnic_83xx_init.c |  9 ++----
 .../net/ethernet/qlogic/qlcnic/qlcnic_hw.c    |  7 ++---
 .../net/ethernet/qlogic/qlcnic/qlcnic_main.c  | 31 +++++++++++++------
 .../qlogic/qlcnic/qlcnic_sriov_common.c       | 13 +++-----
 5 files changed, 33 insertions(+), 29 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic.h b/drivers/net/ethernet/qlogic/qlcnic/qlcnic.h
index 9728d583b8919..ac2c6a5f59cd2 100644
--- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic.h
+++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic.h
@@ -1681,6 +1681,8 @@ void qlcnic_set_eswitch_port_features(struct qlcnic_adapter *,
 int qlcnic_setup_tss_rss_intr(struct qlcnic_adapter  *);
 void qlcnic_down(struct qlcnic_adapter *, struct net_device *);
 int qlcnic_up(struct qlcnic_adapter *, struct net_device *);
+int qlcnic_up_and_restore_addr(struct qlcnic_adapter *adapter,
+			       struct net_device *netdev);
 void __qlcnic_down(struct qlcnic_adapter *, struct net_device *);
 void qlcnic_detach(struct qlcnic_adapter *);
 void qlcnic_teardown_intr(struct qlcnic_adapter *);
diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_83xx_init.c b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_83xx_init.c
index ff337a917243b..918aae48c85f2 100644
--- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_83xx_init.c
+++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_83xx_init.c
@@ -429,12 +429,9 @@ static void qlcnic_83xx_idc_attach_driver(struct qlcnic_adapter *adapter)
 {
 	struct net_device *netdev = adapter->netdev;
 
-	if (netif_running(netdev)) {
-		if (qlcnic_up(adapter, netdev))
-			goto done;
-		qlcnic_restore_indev_addr(netdev, NETDEV_UP);
-	}
-done:
+	if (netif_running(netdev))
+		qlcnic_up_and_restore_addr(adapter, netdev);
+
 	netif_device_attach(netdev);
 }
 
diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c
index e58176badc1f2..8ececcdd5ab94 100644
--- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c
+++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c
@@ -1673,11 +1673,8 @@ int qlcnic_82xx_resume(struct qlcnic_adapter *adapter)
 		return err;
 	}
 
-	if (netif_running(netdev)) {
-		err = qlcnic_up(adapter, netdev);
-		if (!err)
-			qlcnic_restore_indev_addr(netdev, NETDEV_UP);
-	}
+	if (netif_running(netdev))
+		err = qlcnic_up_and_restore_addr(adapter, netdev);
 
 	netif_device_attach(netdev);
 	qlcnic_schedule_work(adapter, qlcnic_fw_poll_work, FW_POLL_DELAY);
diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
index 60b15c4e56165..2a898da380795 100644
--- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
+++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
@@ -1902,6 +1902,22 @@ int qlcnic_up(struct qlcnic_adapter *adapter, struct net_device *netdev)
 	return err;
 }
 
+int qlcnic_up_and_restore_addr(struct qlcnic_adapter *adapter,
+			       struct net_device *netdev)
+{
+	int err = 0;
+
+	rtnl_lock();
+	if (netif_running(netdev)) {
+		err = __qlcnic_up(adapter, netdev);
+		if (!err)
+			qlcnic_restore_indev_addr(netdev, NETDEV_UP);
+	}
+	rtnl_unlock();
+
+	return err;
+}
+
 void __qlcnic_down(struct qlcnic_adapter *adapter, struct net_device *netdev)
 {
 	int ring;
@@ -3616,14 +3632,9 @@ qlcnic_attach_work(struct work_struct *work)
 attach:
 	qlcnic_dcb_get_info(adapter->dcb);
 
-	if (netif_running(netdev)) {
-		if (qlcnic_up(adapter, netdev))
-			goto done;
-
-		qlcnic_restore_indev_addr(netdev, NETDEV_UP);
-	}
+	if (netif_running(netdev))
+		qlcnic_up_and_restore_addr(adapter, netdev);
 
-done:
 	netif_device_attach(netdev);
 	adapter->fw_fail_cnt = 0;
 	adapter->flags &= ~QLCNIC_FW_HANG;
@@ -3995,16 +4006,18 @@ void qlcnic_restore_indev_addr(struct net_device *netdev, unsigned long event)
 	struct net_device *dev;
 	u16 vid;
 
+	ASSERT_RTNL();
+
 	qlcnic_config_indev_addr(adapter, netdev, event);
 
-	rcu_read_lock();
 	for_each_set_bit(vid, adapter->vlans, VLAN_N_VID) {
+		rcu_read_lock();
 		dev = __vlan_find_dev_deep_rcu(netdev, htons(ETH_P_8021Q), vid);
+		rcu_read_unlock();
 		if (!dev)
 			continue;
 		qlcnic_config_indev_addr(adapter, dev, event);
 	}
-	rcu_read_unlock();
 }
 
 static int qlcnic_netdev_event(struct notifier_block *this,
diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_sriov_common.c b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_sriov_common.c
index 72d0258cff00e..b556ce29ba147 100644
--- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_sriov_common.c
+++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_sriov_common.c
@@ -1707,10 +1707,8 @@ static void qlcnic_sriov_vf_attach(struct qlcnic_adapter *adapter)
 {
 	struct net_device *netdev = adapter->netdev;
 
-	if (netif_running(netdev)) {
-		if (!qlcnic_up(adapter, netdev))
-			qlcnic_restore_indev_addr(netdev, NETDEV_UP);
-	}
+	if (netif_running(netdev))
+		qlcnic_up_and_restore_addr(adapter, netdev);
 
 	netif_device_attach(netdev);
 }
@@ -2146,11 +2144,8 @@ static int qlcnic_sriov_vf_resume(struct qlcnic_adapter *adapter)
 
 	err = qlcnic_sriov_channel_cfg_cmd(adapter, QLCNIC_BC_CMD_CHANNEL_INIT);
 	if (!err) {
-		if (netif_running(netdev)) {
-			err = qlcnic_up(adapter, netdev);
-			if (!err)
-				qlcnic_restore_indev_addr(netdev, NETDEV_UP);
-		}
+		if (netif_running(netdev))
+			err = qlcnic_up_and_restore_addr(adapter, netdev);
 	}
 
 	netif_device_attach(netdev);
-- 
2.53.0

