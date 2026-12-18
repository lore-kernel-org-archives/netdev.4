Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612480;
	b=T9l2ZqHbormRu14uFh8yfamZrxSfZbV+W62CnTcCXEKql0vWanizhZesE6v5cmR0cv2V
	 bVO40wccMzinVZTF1JjdFBypeDw22ehk1b/12pZMpJmrLaPzEdoI4bZ5OpacyiTeBkMhU
	 QJZCkQxFyddWsHjLjXGRj2M3AfEpyscyy6eR1C/JTIDtO6powbG6jhvAhlPo9Xbmiy7j3
	 neSk4y3DTdeYBTBA1INHF9tYVD79Ix4dMZfpxFEqetSGPA04EvVJ+X9szzqwEjOfdy3Jz
	 qkBtR1BVoQyN9/gvh4fkXyR2QTJOoFyjkhJc5jZ96dZ8N3nZlw/GNex9jX2pys2dfpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SI+w9E0h8sARKkim6PzHzFC8gYa/nj/MABTQ7XMjzIU=;
	b=fwzHblPJbpZSQbfo57U132WjRAXM9jxA3Qae3WsHOOXLYlW8/NHl9tIsCt+e3x80LBkv
	 q71B9MM/rYR3o0RfvIk3/hQ/i2vB9aqwQRoN6TiLGMkPVnbCDlPQWZM1bjp2U5cB46qko
	 W8sshRwsCnLUUG4SaUwXLqB5MxwcNDdxrxIIVjnOlfKRr0xl5XY3SrgyBAqUgfFoj35ds
	 XZY4Iagk/CImclkLOBn573czn+3/A5o91/a1cryAD5MPNKgWRYyhkDgWEQeOfMdoYH5al
	 USgAYDdhZZyVISEVaOR5C/p2jqVk3P4EGN7NH38+cj4asZhBx7dEKZ5ph2fvxSyAvcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfU+vrcb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339A4606A698
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfU+vrcb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFBF51F000DD;
	Fri, 18 Dec 2026 16:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612479;
	bh=SI+w9E0h8sARKkim6PzHzFC8gYa/nj/MABTQ7XMjzIU=;
	h=From:To:Cc:Subject:Date;
	b=CfU+vrcbYeUr0LiGD1iuSRoIH5pOP+UiXQoC3eobAmKa1inFKQEGw2aPWTACe3yQG
	 rwVCgV2TWfk94PtOvbhcz7ByOlv6SgFtBaxe8GAVKDllr8asVI87efWh5ZQ8w/M6Xk
	 viYEuusHTRlYGoZmvwBvicqm67yT+8dCO399EyeEEQb7h79g93Hecmgjir/e99TgSj
	 ddrnrVneKcd2eS9Fp0tSrGLJuEnZEN3IwU+3yiGEminYyre/H+zbp2EAD6TIrESP6+
	 7hW0jaYaR1vTYUgGMCHFGsyGcF8/Ok4YU2z3sq4tINKkYScD4Zsg8DbpeBDX2Zf/vs
	 9l8VJ20aYfNrg==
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
Subject: [PATCH net] qlcnic: don't sleep under RCU in qlcnic_restore_indev_addr()
Date: Fri, 18 Dec 2026 11:47:57 -0500
Message-ID: <20261218164757.3544212-1-sashal@kernel.org>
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

qlcnic_restore_indev_addr() holds rcu_read_lock() while it configures
the IPv4 addresses of the VLAN devices. On an SR-IOV VF this ends up in
qlcnic_sriov_send_bc_cmd(), which takes a mutex and waits for the PF to
reply, so the task sleeps inside an RCU read-side critical section, for
example on "ip link set <vf> down" with an addressed VLAN on top.

Only hold the RCU read lock for the VLAN device lookup, and keep a
reference on the device while its addresses are configured.

Found with slockdep, a static lock-order checker. The might_sleep()
and lockdep reports were reproduced in an x86_64 VM on a modified
kernel: a test harness added to the driver registers a stand-in SR-IOV
VF without QLogic hardware, and the "ip link set" case above triggers
them. The fix was tested only with that harness, not on QLogic
hardware or with selftests.

Fixes: 91b7282b613d ("qlcnic: Support VLAN id config.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
index 23ae76ca81dbe..b455459226d08 100644
--- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
+++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
@@ -4082,19 +4082,22 @@ qlcnic_config_indev_addr(struct qlcnic_adapter *adapter,
 void qlcnic_restore_indev_addr(struct net_device *netdev, unsigned long event)
 {
 	struct qlcnic_adapter *adapter = netdev_priv(netdev);
+	netdevice_tracker tracker;
 	struct net_device *dev;
 	u16 vid;
 
 	qlcnic_config_indev_addr(adapter, netdev, event);
 
-	rcu_read_lock();
 	for_each_set_bit(vid, adapter->vlans, VLAN_N_VID) {
+		rcu_read_lock();
 		dev = __vlan_find_dev_deep_rcu(netdev, htons(ETH_P_8021Q), vid);
+		netdev_hold(dev, &tracker, GFP_ATOMIC);
+		rcu_read_unlock();
 		if (!dev)
 			continue;
 		qlcnic_config_indev_addr(adapter, dev, event);
+		netdev_put(dev, &tracker);
 	}
-	rcu_read_unlock();
 }
 
 static int qlcnic_netdev_event(struct notifier_block *this,
-- 
2.53.0

