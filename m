Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113465;
	b=qmw972+v1kXGCJiu6ClD8Q/IbYWBhWjJJOm4XWEVu13ORaHP1qhpVVsFAUV4O6LXVXXI
	 2kvr9q/R4mT6F+3SHZfKRjdY5GiT57VubGXatxPUYegBJfNs7VDKmh1Yu5V6LTeQ0Qqos
	 F6QTtOcQsh9xgor0Ko64E9hN3Yg3CmgHR1ewSH9XcvisjXrxZptzZsjbq3P9UWK3zi2IG
	 MNyt23qlnt6fYSrdorizXHf5MOa0qgVOaQfDG2YjXPHwmpCtotiFbTVvnriCse3UjeUcM
	 YTR1m+cOm0m9YM1ke1jj10ukB22MUn5TOH59C6rt4ZLcwXH4Z7UCOrqf4hqzcAf1eeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113465;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=2s4KlUy7kTwwkWYZZeXcz7ait5nlGL8rbzBtBE+cXE8=;
	b=NHOCGdkyl0E4HC37IKuURUjWIFxQfxG36doh7n9ehLQAQ8IUdHpMqtB6yDvBPvINratz
	 c9jix0NIk4BLZ1AgeP9MQYU1H5FyGDS7KCEnf7J2Ntdw9j7cHO/ZVENj3nvSL2NGN1g+T
	 bZTfNMPUrqMuAqnM3QQxRbr8FK9s2qVLwUxRLKXo/4lIxKPfU+51QWYljirCZ9r1aknOi
	 Pq2ON25jtzkqoOf1+GUKxVlBdZTtuPfX3Dg87WPY+ryhtmFm+8+HZTgIzW1gdkf50KMAk
	 xBm5ll1Wq91JCgVwwNgYJu/55EgCsRgJpyM6N3RQ2t4vyx7XAsUvTgDPVf26bn8DXEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=Rn37afR0;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id E8EA2606A325
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EA2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=Rn37afR0
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Dave Ertman
	<david.m.ertman@intel.com>, Daniel Machon <daniel.machon@microchip.com>,
	<intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH net] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Date: Tue, 1 Dec 2026 16:24:02 +0800
Message-ID: <20261201082402.2986-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc10.internal.baidu.com (172.31.3.20) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1796113453;
	bh=2s4KlUy7kTwwkWYZZeXcz7ait5nlGL8rbzBtBE+cXE8=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=Rn37afR0sHjaCAFiDIsLmextH5jQbmGOZOyUCdHZHRljTJcIH+XBeIfC3KjjT4N0b
	 A/4rOQP4XR92BBz6eHvlzbA6fV7/252anH7YRQ34EaFUe8D2Dif2wgDTyK8KNjqdr/
	 Mw7HMWfJceUAPoSUZLMvlD+rowCMFqDMJ7ede1tHRQ7YbPthktXGw2roXlnS3pcMST
	 9KrKUHso/5NF5iBOmQzZxvc5wOX/WzbiWzc5hfBlSBR61/kho8u0FMj1xl1OQGF++8
	 kUe2QSNbA2UnJsc1qQKJ8YaY91FNqN/XVS/Xsoa2v6t9GQEnxKYyRSPn2hYTLd6nwG
	 /n+u1CHPr5tMQ==

From: Li RongQing <lirongqing@baidu.com>

ice_lag_rebuild() only populates ndlist when the local interface is not
the primary interface of the aggregate, yet it unconditionally passes
ndlist to ice_lag_destroy_netdev_list() on exit. When rebuilding on a
primary interface, ndlist.node remains uninitialized, causing the cleanup
path to traverse garbage stack memory and pass invalid pointers to kfree().

Initialize ndlist.node prior to acquiring lag_mutex and checking the
primary interface status so the cleanup path always operates on a valid
list head.

Fixes: 3579aa86fb40 ("ice: update reset path for SRIOV LAG support")
Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 drivers/net/ethernet/intel/ice/ice_lag.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c b/drivers/net/ethernet/intel/ice/ice_lag.c
index 08a17de..18b11ef 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.c
+++ b/drivers/net/ethernet/intel/ice/ice_lag.c
@@ -2706,6 +2706,8 @@ void ice_lag_rebuild(struct ice_pf *pf)
 	if (!pf->lag || !pf->lag->bonded)
 		return;
 
+	INIT_LIST_HEAD(&ndlist.node);
+
 	mutex_lock(&pf->lag_mutex);
 
 	lag = pf->lag;
-- 
2.9.4

