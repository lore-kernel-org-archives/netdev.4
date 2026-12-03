Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304618;
	b=vfzCxQUmUDAYpJIYE+qEQQpor8yIYx61TZ4FfNknlZhPNgevU46YKrokIe1IV2NgInwB
	 LmlxmtS+E1uF6UZVBfKe6Z5/38X5gbxyzRZPw824lrv0mLl05ZV/fM0dyKcVxJ5A6kBRF
	 bmwsJul0BvkEvbQNdh4oaD3OJzohVsczOTaRzqDBUWYb5MeTP8JZPK7dkgFma39ra7GSv
	 G8m8dqGAZgllWg3rA1lhmGoYJBlyycmHgCwZeSuaZQmx9SFT9Y6mGzJnwFNsDcdSTbji/
	 iuJ/ODupdMlWVxL+ljemR1oyWTaBMQo20l9uv9cRG/6AsclqXB7ynTlLkE7HI958TDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304618;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=sbDxeEIx8sQ0du47FCiK88EBVQ/9aLnq9snSsRnbJhQ=;
	b=X2Eby65dTgo2VwPe+4zK4XmARE8pll87eENHflw+oYeFya02TJdBB7XVPPUDMQatme11
	 HgiqEWdAXYLD1gBMqHDkJKsfC7BWoNc+GhQM3ySJFmJ+QkJmuXxjeoB3CG0NRb0BCqIg/
	 FhoheAwpnWq0Qarq4FTjAOjEK6z9c2E558Ts6BCJol+aM55GbAp39Ox9N02sm64E4sMAJ
	 HL9ObRQCvaljAlzyG18e6868ucCCq00FCo6ffrc6OH/K3fy5znfH2T22rR4GG4Pet5ZD4
	 g18QOG2jeW8Dq1VzM8aQQUnDXh44AgU1O2M5jPqiiNCQrAaFDPSO4x4PTI/EC3QKZ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jGQxMU9M;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E7C606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 13:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E7C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jGQxMU9M
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=sbDxeEIx8sQ0du47FCiK88EBVQ/9aLnq9snSsRnbJhQ=;
	b=jGQxMU9Mj4f3LwceunDJOq6GZcmPpcbw5qUgvT5aZNzYwScKuC+nLykw+GNUw7IMp2pY12pWT
	Be0ECSmhAcS1pa9Oq1u2thbSbQDMaBcZilZJrLgwmW0G1HTBMRQzLo8m/yNw1KPmEftjPdW3vgu
	60E9iJVm8thXJvUhKFRjaso=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jgFpr4tcMzmVXX;
	Thu,  3 Dec 2026 21:29:40 +0800 (CST)
Received: from kwepemo500016.china.huawei.com (unknown [7.202.195.154])
	by mail.maildlp.com (Postfix) with ESMTPS id 855DF40563;
	Thu,  3 Dec 2026 21:30:09 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo500016.china.huawei.com (7.202.195.154) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Thu, 3 Dec 2026 21:30:08 +0800
From: gaoxingwang <gaoxingwang1@huawei.com>
To: <netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>
CC: <kuniyu@google.com>, <liuhangbin@kylinos.cn>, <dskr99@gmail.com>,
	<maciej.fijalkowski@intel.com>, <maheshb@google.com>,
	<zhusicong@h-partners.com>, <huyizhen2@huawei.com>
Subject: [PATCH net] net: ipvlan: fix vid leak when lowerdev loses filter feature
Date: Thu, 3 Dec 2026 17:19:13 +0800
Message-ID: <20261203091913.265684-1-gaoxingwang1@huawei.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemo500016.china.huawei.com (7.202.195.154)

I have found a memleak in ipvlan, here is the detail.

ipvlan forwards ndo_vlan_rx_add_vid/ndo_vlan_rx_kill_vid to its lower
device via vlan_vid_add()/vlan_vid_del(), which takes a reference of
the vid on the lower device.

The kill path is guarded by vlan_hw_filter_capable() in
vlan_kill_rx_filter_info(): when the device no longer advertises
NETIF_F_HW_VLAN_CTAG_FILTER, ndo_vlan_rx_kill_vid is skipped. The
filter feature is inherited from the lower device, so turning off the
rx-vlan-filter of the lower device (e.g. via ethtool) also clears it
on the ipvlan device and breaks the add/kill pairing: when the ipvlan
device is later unregistered, the references it took on the lower
device are never released, and the vlan_info/vlan_vid_info objects
leak once the lower device is unregistered as well.

Reproducer (kmemleak, e.g. on bond0 which exposes rx-vlan-filter in
its hw_features):

    ip link add bond0 type bond && ip link set bond0 up
    ip link add ipv0 link bond0 type ipvlan mode l2
    ip link set ipv0 up
    ethtool -K bond0 rx-vlan-filter off
    ip link del ipv0
    ip link del bond0
    echo scan > /sys/kernel/debug/kmemleak
    
BUG: memory leak
unreferenced object 0xffff0000d148e000 (size 256):
  comm "syz.2.759", pid 4740, jiffies 4295212514 (age 1787.924s)
  hex dump (first 32 bytes):
    00 00 fc b7 00 00 ff ff 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace:
    create_object usr/src/kernels/mm/kmemleak.c:766 [inline]
    kmemleak_alloc+0xb4/0xd0 usr/src/kernels/mm/kmemleak.c:1038
    kmemleak_alloc_recursive usr/src/kernels/include/linux/kmemleak.h:42 [inline]
    slab_post_alloc_hook usr/src/kernels/mm/slab.h:774 [inline]
    slab_alloc_node usr/src/kernels/mm/slub.c:3543 [inline]
    __kmem_cache_alloc_node+0x340/0x470 usr/src/kernels/mm/slub.c:3582
    kmalloc_trace+0x44/0x100 usr/src/kernels/mm/slab_common.c:1050
    kmalloc usr/src/kernels/include/linux/slab.h:609 [inline]
    kzalloc usr/src/kernels/include/linux/slab.h:730 [inline]
    vlan_info_alloc usr/src/kernels/net/8021q/vlan_core.c:153 [inline]
    vlan_vid_add+0x1a0/0x438 usr/src/kernels/net/8021q/vlan_core.c:329
    ipvlan_vlan_rx_add_vid+0x44/0x60 usr/src/kernels/drivers/net/ipvlan/ipvlan_main.c:422
    vlan_add_rx_filter_info.part.0+0x78/0xa8 usr/src/kernels/net/8021q/vlan_core.c:211
    vlan_add_rx_filter_info usr/src/kernels/net/8021q/vlan_core.c:171 [inline]
    __vlan_vid_add usr/src/kernels/net/8021q/vlan_core.c:306 [inline]
    vlan_vid_add+0x344/0x438 usr/src/kernels/net/8021q/vlan_core.c:336
    vlan_vid0_add usr/src/kernels/net/8021q/vlan.c:372 [inline]
    vlan_device_event+0x544/0x1110 usr/src/kernels/net/8021q/vlan.c:413
    notifier_call_chain+0xd0/0x1e0 usr/src/kernels/kernel/notifier.c:93
    raw_notifier_call_chain+0x44/0x60 usr/src/kernels/kernel/notifier.c:461
    call_netdevice_notifiers_info+0xa0/0x160 usr/src/kernels/net/core/dev.c:2040
    call_netdevice_notifiers_extack usr/src/kernels/net/core/dev.c:2078 [inline]
    call_netdevice_notifiers usr/src/kernels/net/core/dev.c:2092 [inline]
    __dev_notify_flags+0x10c/0x210 usr/src/kernels/net/core/dev.c:8872
    rtnl_configure_link+0x130/0x180 usr/src/kernels/net/core/rtnetlink.c:3379
    rtnl_newlink_create+0x268/0x660 usr/src/kernels/net/core/rtnetlink.c:3566
    __rtnl_newlink+0x99c/0x9f0 usr/src/kernels/net/core/rtnetlink.c:3778
    rtnl_newlink+0x6c/0xa8 usr/src/kernels/net/core/rtnetlink.c:3791

BUG: memory leak
unreferenced object 0xffff0000d40e3280 (size 32):
  comm "syz.2.759", pid 4740, jiffies 4295212514 (age 1787.924s)
  hex dump (first 32 bytes):
    a0 e0 48 d1 00 00 ff ff a0 e0 48 d1 00 00 ff ff  ..H.......H.....
    81 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace:
    create_object usr/src/kernels/mm/kmemleak.c:766 [inline]
    kmemleak_alloc+0xb4/0xd0 usr/src/kernels/mm/kmemleak.c:1038
    kmemleak_alloc_recursive usr/src/kernels/include/linux/kmemleak.h:42 [inline]
    slab_post_alloc_hook usr/src/kernels/mm/slab.h:774 [inline]
    slab_alloc_node usr/src/kernels/mm/slub.c:3543 [inline]
    __kmem_cache_alloc_node+0x340/0x470 usr/src/kernels/mm/slub.c:3582
    kmalloc_trace+0x44/0x100 usr/src/kernels/mm/slab_common.c:1050
    kmalloc usr/src/kernels/include/linux/slab.h:609 [inline]
    kzalloc usr/src/kernels/include/linux/slab.h:730 [inline]
    vlan_vid_info_alloc usr/src/kernels/net/8021q/vlan_core.c:196 [inline]
    __vlan_vid_add usr/src/kernels/net/8021q/vlan_core.c:302 [inline]
    vlan_vid_add+0x20c/0x438 usr/src/kernels/net/8021q/vlan_core.c:336
    ipvlan_vlan_rx_add_vid+0x44/0x60 usr/src/kernels/drivers/net/ipvlan/ipvlan_main.c:422
    vlan_add_rx_filter_info.part.0+0x78/0xa8 usr/src/kernels/net/8021q/vlan_core.c:211
    vlan_add_rx_filter_info usr/src/kernels/net/8021q/vlan_core.c:171 [inline]
    __vlan_vid_add usr/src/kernels/net/8021q/vlan_core.c:306 [inline]
    vlan_vid_add+0x344/0x438 usr/src/kernels/net/8021q/vlan_core.c:336
    vlan_vid0_add usr/src/kernels/net/8021q/vlan.c:372 [inline]
    vlan_device_event+0x544/0x1110 usr/src/kernels/net/8021q/vlan.c:413
    notifier_call_chain+0xd0/0x1e0 usr/src/kernels/kernel/notifier.c:93
    raw_notifier_call_chain+0x44/0x60 usr/src/kernels/kernel/notifier.c:461
    call_netdevice_notifiers_info+0xa0/0x160 usr/src/kernels/net/core/dev.c:2040
    call_netdevice_notifiers_extack usr/src/kernels/net/core/dev.c:2078 [inline]
    call_netdevice_notifiers usr/src/kernels/net/core/dev.c:2092 [inline]
    __dev_notify_flags+0x10c/0x210 usr/src/kernels/net/core/dev.c:8872
    rtnl_configure_link+0x130/0x180 usr/src/kernels/net/core/rtnetlink.c:3379
    rtnl_newlink_create+0x268/0x660 usr/src/kernels/net/core/rtnetlink.c:3566
    __rtnl_newlink+0x99c/0x9f0 usr/src/kernels/net/core/rtnetlink.c:3778
    rtnl_newlink+0x6c/0xa8 usr/src/kernels/net/core/rtnetlink.c:3791

Fix this in the NETDEV_FEAT_CHANGE handler: when a filter feature bit
is about to be cleared, drop the vid references the ipvlan device
holds on the lower device for that protocol while the bit is still
set (otherwise vlan_kill_rx_filter_info() skips them too), and push
them back if the filtering capability returns.  This is the same
per-protocol handling that vlan_drop_rx_ctag/stag_filter_info() and
vlan_get_rx_ctag/stag_filter_info() give a device whose own features
change, so reuse those helpers.
 
macvlan is not affected: it propagates the feature changes with
netdev_update_features(), so the vid references on the lower device
are dropped and re-added automatically by
vlan_drop_rx_{ctag,stag}_filter_info()/vlan_get_rx_{ctag,stag}_filter_info()
in __netdev_update_features(). ipvlan assigns dev->features directly
and bypasses that cleanup.
 
Fixes: 2ad7bf363841 ("ipvlan: Initial check-in of the IPVLAN driver.")
Closes: https://lore.kernel.org/netdev/6a4cb6ca.57639fcc.86d58.000b.GAE@google.com/
Signed-off-by: zhusicong <zhusicong@h-partners.com>
---
 drivers/net/ipvlan/ipvlan_main.c | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)
 
--- a/drivers/net/ipvlan/ipvlan_main.c
+++ b/drivers/net/ipvlan/ipvlan_main.c
@@ -869,10 +869,42 @@
 
 	case NETDEV_FEAT_CHANGE:
 		list_for_each_entry(ipvlan, &port->ipvlans, pnode) {
-			ipvlan->dev->features = dev->features & IPVLAN_FEATURES;
+			netdev_features_t old_features = ipvlan->dev->features;
+			netdev_features_t new_features =
+				dev->features & IPVLAN_FEATURES;
+			int err = 0;
+
+			/* IPVLAN_FEATURES includes the vlan filter bits.
+			 * When the physical device loses one of them, the
+			 * vid references this device holds on it must be
+			 * dropped while the bit is still set, otherwise
+			 * vlan_kill_rx_filter_info() skips them and they
+			 * are never released. Push them back when the
+			 * filtering capability returns.
+			 */
+			if (old_features & ~new_features &
+			    NETIF_F_HW_VLAN_CTAG_FILTER)
+				vlan_drop_rx_ctag_filter_info(ipvlan->dev);
+			if (old_features & ~new_features &
+			    NETIF_F_HW_VLAN_STAG_FILTER)
+				vlan_drop_rx_stag_filter_info(ipvlan->dev);
+
+			ipvlan->dev->features = new_features;
 			netif_inherit_tso_max(ipvlan->dev, dev);
 			ipvlan->dev->needed_headroom = dev->needed_headroom;
 			ipvlan->dev->needed_tailroom = dev->needed_tailroom;
+
+			if (new_features & ~old_features &
+			    NETIF_F_HW_VLAN_CTAG_FILTER)
+				err |= vlan_get_rx_ctag_filter_info(ipvlan->dev);
+			if (new_features & ~old_features &
+			    NETIF_F_HW_VLAN_STAG_FILTER)
+				err |= vlan_get_rx_stag_filter_info(ipvlan->dev);
+			if (err)
+				netdev_err(ipvlan->dev,
+					   "failed to sync vlan ids to %s\n",
+					   dev->name);
+
 			netdev_features_change(ipvlan->dev);
 		}
 		break;
-- 
2.43.0

