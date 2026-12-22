Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957483;
	b=QAH4+BLbQy+p5VCP/i3KTIrS+NNLnASsYrisfQvI6D52SsckWV2h4abb26TEMsnPQieI
	 usPd38fhIYx9dz5ePNbrK4DJcgjCVC9GiYGd7NagIOKFFIGiv+YuJ11Q6qNtMwX+cr+Nt
	 bjnS8FcK3KzlOhdBMBjCKgrqIQyCD1YOKF1R8GngLhCEBtMPPBp4Mp+F12vYVgTliOLpq
	 zNsUgFH1q1jtBqPKVHKOw+nWWIXcx7qZFIgc46w/0f379kFxSsgjo0SRrdCKRTZGC0R1j
	 aaz2Q/7rMvNM9+mrhW/0zCzZldwhQrjn0n2NyLK0hNYUTrE5BlwWXIqA1ATVMtOKpgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0AbAjso7xCcFjykHu1zSph1a9EyhQSfmqxfK3xfOYtI=;
	b=kRZL34fQOicR3nsJGkI91ozhk10GZKQBVCIL0to/TXeUbmsU4pxAZiIic/NYm2FkFSEm
	 0wbiQI81UNbQKX1AW5ncFBnP3qXJx3Z/PXmZEqiaPMTF656/vju5aZFiBjlEM0DbUksrM
	 byS59jZn+pZazu8lycmmYJsnMNJFaKtuxIUfEPytZmvsTjAiL28NMlxoo+RtzCsZm8J8i
	 kmqwgTESH+oQKp2hmg5bM0c5l3jxlMpuNKInohW5kjnvz0SPUpijwbgeXKusgf6SZ5RnO
	 Qa/ZwyFnCqtElrLS0ijGFvUuWkxKWtfmPpWnfw+Sn7ZhL6zJf6QAieuKgshJjLY0gag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DVIEFe/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB529606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 16:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVIEFe/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1F31F000DB;
	Tue, 22 Dec 2026 16:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957483;
	bh=0AbAjso7xCcFjykHu1zSph1a9EyhQSfmqxfK3xfOYtI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DVIEFe/YNyLCTonEckg1YNjAjl0UkvrQpNkTo8mIdKNNztIEPNTbmbHoxi/1/bF0P
	 tK8SJi/NPKTQM0kjdc03iL4Oi7gWvTkFFo9sOTao3VIv0dT603me4uiY1bXfjXgBIH
	 wAEAjUgaGfXBAGDveyyxOXH+Ro5MbSKrO0nd/s4DidgVq8jq55b9OpaCJ4Nw7WdsPm
	 3tqRZs8BvnRfpq5JhuQVh0ayA7q7lQK7DOXMete+EuBJt/JayNgvmHowebmu9v1EJs
	 tf/cDkIaU8FYf5R+0nmemdxOxNGiNgxxCOYUNZe185JDt3jLGTa/3HDsa25Lbp3GdJ
	 Sk4gfNuA6P+VA==
From: Jakub Kicinski <kuba@kernel.org>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@google.com,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	willemb@google.com,
	razor@blackwall.org,
	daniel@iogearbox.net,
	sdf.kernel@gmail.com,
	bobbyeshleman@meta.com,
	xuanzhuo@linux.alibaba.com,
	amritha.nambiar@intel.com,
	michael.chan@broadcom.com
Subject: [PATCH net 1/4] netdev: qstats: check netif_device_present()
Date: Tue, 22 Dec 2026 08:37:50 -0800
Message-ID: <20261222163753.84577-2-kuba@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222163753.84577-1-kuba@kernel.org>
References: <20261222163753.84577-1-kuba@kernel.org>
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

Switching the mlx5 eswitch mode re-inits the registered uplink netdev.
Neither rtnl nor the instance lock are held the entire time, so
a user request may hit a half-initialized device. The expectation
appears to be that detaching the netdev blocks any user request.
Check netif_device_present() in qstats.

We've seen the following crash during development when monitoring
system tried to poll qstats while something else was changing eswitch
mode:

  BUG: kernel NULL pointer dereference, address: 0000000000000368
  RIP: 0010:mlx5e_is_uplink_rep+0xc/0x40
  Call Trace:
   mlx5e_get_queue_stats_rx+0x1d/0xb0
   netdev_nl_stats_queue+0x248/0x2c0
   netdev_nl_qstats_get_dump_one+0x2cb/0x360
   netdev_nl_qstats_get_dumpit+0xae/0x220
   genl_dumpit+0x3e/0x60
   netlink_dump+0x24e/0x510
   __netlink_dump_start+0x27d/0x340
   genl_family_rcv_msg_dumpit+0x9c/0xc0
   genl_rcv_msg+0x156/0x200
   netlink_rcv_skb+0x129/0x170
   genl_rcv+0x24/0x40
   netlink_unicast+0x291/0x3c0
   netlink_sendmsg+0x308/0x3a0
   __sys_sendto+0x143/0x1b0

Same crash was reproduced on net-next. Let's block requests to detached
devices like most of rtnl, ethtool etc already do.

A small refactor is needed because we want to make sure the user requests
which ask for a specific ifindex get a -ENODEV, while full dump quietly
skips over such devices.

Tested on CX7 HW.

Fixes: af7b3b4adda5 ("eth: bnxt: support per-queue statistics")
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
---
CC: willemb@google.com
CC: razor@blackwall.org
CC: daniel@iogearbox.net
CC: sdf.kernel@gmail.com
CC: bobbyeshleman@meta.com
CC: xuanzhuo@linux.alibaba.com
CC: amritha.nambiar@intel.com
CC: michael.chan@broadcom.com
---
 net/core/netdev-genl.c | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/net/core/netdev-genl.c b/net/core/netdev-genl.c
index d2ccb1090496..97f9d881f43a 100644
--- a/net/core/netdev-genl.c
+++ b/net/core/netdev-genl.c
@@ -891,14 +891,20 @@ netdev_nl_stats_by_netdev(struct net_device *netdev, struct sk_buff *rsp,
 	return -EMSGSIZE;
 }
 
+static int netdev_nl_qstats_check(struct net_device *netdev)
+{
+	if (!netdev || !netif_device_present(netdev))
+		return -ENODEV;
+	if (!netdev->stat_ops)
+		return -EOPNOTSUPP;
+	return 0;
+}
+
 static int
 netdev_nl_qstats_get_dump_one(struct net_device *netdev, unsigned int scope,
 			      struct sk_buff *skb, const struct genl_info *info,
 			      struct netdev_nl_dump_ctx *ctx)
 {
-	if (!netdev->stat_ops)
-		return 0;
-
 	switch (scope) {
 	case 0:
 		return netdev_nl_stats_by_netdev(netdev, skb, info);
@@ -931,20 +937,15 @@ int netdev_nl_qstats_get_dumpit(struct sk_buff *skb,
 
 	if (ifindex) {
 		netdev = netdev_get_by_index_lock_ops_compat(net, ifindex);
-		if (!netdev) {
+		err = netdev_nl_qstats_check(netdev);
+		if (err)
 			NL_SET_BAD_ATTR(info->extack,
 					info->attrs[NETDEV_A_QSTATS_IFINDEX]);
-			return -ENODEV;
-		}
-		if (netdev->stat_ops) {
+		else
 			err = netdev_nl_qstats_get_dump_one(netdev, scope, skb,
 							    info, ctx);
-		} else {
-			NL_SET_BAD_ATTR(info->extack,
-					info->attrs[NETDEV_A_QSTATS_IFINDEX]);
-			err = -EOPNOTSUPP;
-		}
-		netdev_unlock_ops_compat(netdev);
+		if (netdev)
+			netdev_unlock_ops_compat(netdev);
 		return err;
 	}
 
@@ -955,6 +956,9 @@ int netdev_nl_qstats_get_dumpit(struct sk_buff *skb,
 			ctx->rxq_idx = 0;
 			ctx->txq_idx = 0;
 		}
+		if (netdev_nl_qstats_check(netdev))
+			continue;
+
 		err = netdev_nl_qstats_get_dump_one(netdev, scope, skb,
 						    info, ctx);
 		if (err < 0)
-- 
2.56.1

