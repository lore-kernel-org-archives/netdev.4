Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798455607;
	b=qedJCB3asPN9udtmmc/doy6u36YG6Zjr4OGqObNi7ZXPe4XgxmkImJD3N08ZXd1b8Yxl
	 TK4bdcCkmT36d+actUP2/LgSaiqP8ubRQokcgC20pQtxCtSgwzHLRlTdKjKDTZZ1FApCp
	 +Zstn/126y9YVRFl0032SBIxIMbjFT/4x/wzr+eHmww5q99q1H7g2QAVxKF1+NGstTiLw
	 oqt7bC3d/IyU/ToHQrENTbzF6SaYi0RKODPp0o3YTIIR/bEcTzOdms1cgf0SDDu+CQQ2g
	 gFixsCxyJzasIMEucXnOTTHA6PHrvGszuhDiENUoCNHEfbD1mgafByzuJRVlQqLPVgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455607;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D2cRtnHidyCYF4adnHHYbFMV9lV/XcJ7IjHt3sFI8CI=;
	b=vbr0po7yG8kY7cMkkVaTIFu02nBrZUJlbU2rrNSsc5dG+qJ3SBMOtXUv2gWTpcol0krV
	 o162+x6056yWp/DFULslRmnIlHXmRZjdk3nhAW/pEG0DOP9kD3bGZyQusqCo9+G+m4QuV
	 4d21iOBmjZ4QB+m2XuWDPUB/kiE9a5OrQwUy8Anf5kejrPdN9MtkmxZJMr6ufTKnLx96B
	 jZ+xyNQYh6kHXbdfXpsrsRSebVF7t0uHTkw6zBkRQShW7EnFqeZ9v8MeA5Gyu0roS37HZ
	 YDX7Hiixw+fvn5NQt068X+pqx4HGJOlssXM3U5vnqQ9nzs/b9UnHOCpSxnhj9jjF2nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k50M3HLD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67204606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k50M3HLD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798455607;
	b=C0C7ZFUZ2G3yeZwieS6SvjLoRvVIYs78nZeLzZxplhdZIEMNZAyX5KzxLSKhBlMCDfmu
	 Wb887XkQhlcypRmO+Fl2xWQf412UUDSO9CjYTZtwEMHycI4iXmH3XU1aleqvnsav3Vq+w
	 WA0QUVvx1j1n2cLTeJOIFSIzluPD+Tayz2jPD/lwkaHEeWTNWo1SOmSISYOBEH84K5hhx
	 sRfMLtSzBFx1YrupL6MFMftyJbx69QCuNrhlPCZ+3qgQHCdXg2kr+Q+Gz5ocyb2aeGB4Q
	 IMaRNMZkn3LhHoQpOljjOE5u/+ZeW8TSdQXAOa28KZqUSCe7ON7Q5qhwkdMZZsalhGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798455607;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D2cRtnHidyCYF4adnHHYbFMV9lV/XcJ7IjHt3sFI8CI=;
	b=kY3u3VkneJ9V2D4no0eISLca/JhcdtKH6VBXTkx1NUnnb0PwOx8Njh/tBGOVzWtM1C2e
	 jf3Bqkjg7RKRK0LmZBJCy222eqfB+sH7X8b4a72ESvPml4D3IGjkjR+ud7Lq8yOnFJBnj
	 RWvdNhN8cLbwd0wjMsg0wUfIXy1923DSU5NH6Td5d8XOUwNvtfETKwCLij6jo5OscsFyI
	 L/O7AahEYn53+AuXrfdMuRmXKZcUF5cDt72tRrnNxDQQWgZYUwxX9v2mW1DX5LJ3hHjoK
	 HGV4WCow4TJBgPJ/TjCm8qsKVxCXQVj+DS+Xh0PzXMaVncaBS9j19Giy20jaRYa01AQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 362C31F000D9;
	Mon, 28 Dec 2026 11:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455606;
	bh=D2cRtnHidyCYF4adnHHYbFMV9lV/XcJ7IjHt3sFI8CI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=k50M3HLDDg4IDdkm1+NCp3AI4PCIb4117dl6pLb+3BnkvcTmEj2t9QRXaUsgfE0O9
	 zzpEAmlqmX37d9qocAAfoymzhnUqic1E56vWyX9vp2bvQeDBha/j/xsAKBUFU+E7pS
	 5J+cZOeMfU6Gjp10MrC62xuh1W5xrzy5flWInrCjPzuSlrV7KxsH3XIFwAZwxuAkJ0
	 l0f7CA9kPUyXoGSeace0+MbLYyEFPn2XttDhkwBQ8Klg+JzqomMXNhxJRagSLyMnCx
	 Ywg6Y07ad0OUZv66DSuwgvkPNDO3g5atk2VBVhVWvCHq0TjYSH1e9ZGC2RH3f+2OZY
	 BweTPYi2w7C3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A499158317;
	Mon, 28 Dec 2026 11:00:05 +0000 (UTC)
From: ehb beh via B4 Relay <devnull+github.couchlock.de@kernel.org>
Date: Mon, 28 Dec 2026 12:00:05 +0100
Subject: [PATCH net] net: dsa: keep hw-tc-offload on while a port has rules
 in hardware
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-offload-off-v1-1-034ee45b9919@couchlock.de>
X-B4-Tracking: v=1; b=H4sIADRBMmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3fy0tJz8xBQQrQsSSTRONDM0TzNXAuooKEpNy6wAmxatlJdaohQ
 LESwuTcpKTS4BmaNUWwsAoi+JOXQAAAA=
X-Change-ID: 20261228-offload-off-6122a3a617f7
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Russell King <linux@armlinux.org.uk>, Jiri Pirko <jiri@resnulli.us>
Cc: netdev@vger.kernel.org, ehb beh <github@couchlock.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798455604; l=7412;
 i=github@couchlock.de; s=20261228; h=from:subject:message-id;
 bh=JsOiQv9xMAEe9FPt9yryCdiongwSonlYYLRaoQ73dFk=;
 b=x9K+bmXzNqRSwfpw2e/kvHgMVSweiPpQDUL+QnT8zhXuJYtZqnamtYDtnzIbqo5/0oBhJHOmd
 8Z6+/Nl0CEsDaf9ijarXYT919m8iBcEDQP0OJDzCGfQVkoRoAOBk2hn
X-Developer-Key: i=github@couchlock.de; a=ed25519;
 pk=WhcGlZXwrzHFs3vCOV8oM73KgaJpg2VlYLcJf3S+2MA=
X-Endpoint-Received: by B4 Relay for github@couchlock.de/20261228 with
 auth_id=2026
X-Original-From: ehb beh <github@couchlock.de>
Reply-To: github@couchlock.de
Content-Transfer-Encoding: 7bit

From: ehb beh <github@couchlock.de>

With "ethtool -K <port> hw-tc-offload off" the tc block callback turns
down every command. That is right for a new rule. But a rule that was
offloaded before stays in the hardware when it is deleted, or replaced by
one without skip_sw: tc forgets it, the driver never hears of it, and the
switch goes on dropping, redirecting or mirroring frames until it is reset.
After

  tc qdisc add dev lan1 clsact
  tc filter add dev lan1 ingress protocol ip flower skip_sw \
          dst_ip 203.0.113.215 action drop
  ethtool -K lan1 hw-tc-offload off
  tc filter del dev lan1 ingress

frames to that address are still dropped, and nothing in tc shows why. A
rule of an nft chain with "flags offload" cannot be deleted at all then.

Refuse to turn the feature off while the port has rules in hardware, as
mlxsw, mlx5, i40e and others do. The rules have to be deleted first; the
kernel log says so. DSA knows the matchall rules of a port already. Store
the cookies of the flower rules as well, in an xarray, as that has its own
lock and nft calls in without the rtnl lock.

To let the deletion through instead is not enough: "nft replace rule"
deletes the old rule, has the new one refused, and cannot put the old one
back, which ends in the WARN_ON_ONCE() of nft_flow_rule_offload_abort().

Tested on a D-Link DGS-1210-10P (RTL8380M) with the 6.18 kernel of OpenWrt
and its DSA driver, which is not in the tree: without this patch none of 5
frames to that address arrives after the rule has been deleted. With it
ethtool reports that the feature stays on, and after the deletion all 5
arrive. Tested on net in User Mode Linux with flower, mirred and police
from tc and with an nft chain. dsa_loop was given tc callbacks for that,
which log each call: without this patch the driver is not told about the
deletion, with it the feature stays on and the driver is told. Not tested
on hardware with a driver from the tree. No selftests were run.

An AI coding assistant (Claude Code with Claude Opus 5.6) was used for
this work: it found the bug by reading the code, wrote the change, the
tests and the first version of this changelog, and ran the tests, also on
my switch. An AI model (Gemini Neon) found the nft case in review of an
earlier version. I reviewed the change, the results and this text.

Fixes: 44ae12a768b7 ("net: sched: move the can_offload check from binding phase to rule insertion phase")
Signed-off-by: ehb beh <github@couchlock.de>
---
nfp had the same bug, fixed in the same way in d692403e5cf8 ("nfp: forbid
disabling hw-tc-offload on representors while offload active"): "All
netdevs which can accept TC offloads must implement .ndo_set_features()."

Things to know. The first two are the same with the other drivers that
refuse:
- The request stays in wanted_features. ethtool over netlink does nothing
  when the same one comes again, so after the rules are gone the feature
  has to be turned on and then off. Until then a change of another feature
  of the port fails as well.
- nft adds a rule without the rtnl lock. One that is added at the very
  moment the feature is turned off can still end up in the hardware with
  the feature off.
- Offloaded qdiscs (TBF, ETS, RED) check the feature in the same way and
  are not covered here.

checkpatch.pl --strict without findings, x86_64 allmodconfig and
allyesconfig of net/dsa with W=1 without warnings.

Test script for the switch:
https://github.com/ehb/openwrt-realtek-agent/blob/main/tests/tc-offload-off.sh
Cases 3 and 4a fail without the patch.
---
 net/dsa/user.c | 38 +++++++++++++++++++++++++++++++++++++-
 net/dsa/user.h |  4 ++++
 2 files changed, 41 insertions(+), 1 deletion(-)

diff --git a/net/dsa/user.c b/net/dsa/user.c
index d4c855271e9c..9a2156313b93 100644
--- a/net/dsa/user.c
+++ b/net/dsa/user.c
@@ -1593,13 +1593,24 @@ static int dsa_user_add_cls_flower(struct net_device *dev,
 				   bool ingress)
 {
 	struct dsa_port *dp = dsa_user_to_port(dev);
+	struct dsa_user_priv *p = netdev_priv(dev);
 	struct dsa_switch *ds = dp->ds;
 	int port = dp->index;
+	int err;
 
 	if (!ds->ops->cls_flower_add)
 		return -EOPNOTSUPP;
 
-	return ds->ops->cls_flower_add(ds, port, cls, ingress);
+	err = xa_err(xa_store(&p->flower_rules[ingress], cls->cookie,
+			      xa_mk_value(0), GFP_KERNEL));
+	if (err)
+		return err;
+
+	err = ds->ops->cls_flower_add(ds, port, cls, ingress);
+	if (err)
+		xa_erase(&p->flower_rules[ingress], cls->cookie);
+
+	return err;
 }
 
 static int dsa_user_del_cls_flower(struct net_device *dev,
@@ -1607,12 +1618,15 @@ static int dsa_user_del_cls_flower(struct net_device *dev,
 				   bool ingress)
 {
 	struct dsa_port *dp = dsa_user_to_port(dev);
+	struct dsa_user_priv *p = netdev_priv(dev);
 	struct dsa_switch *ds = dp->ds;
 	int port = dp->index;
 
 	if (!ds->ops->cls_flower_del)
 		return -EOPNOTSUPP;
 
+	xa_erase(&p->flower_rules[ingress], cls->cookie);
+
 	return ds->ops->cls_flower_del(ds, port, cls, ingress);
 }
 
@@ -1676,6 +1690,23 @@ static int dsa_user_setup_tc_block_cb_eg(enum tc_setup_type type,
 	return dsa_user_setup_tc_block_cb(type, type_data, cb_priv, false);
 }
 
+static int dsa_user_set_features(struct net_device *dev,
+				 netdev_features_t features)
+{
+	struct dsa_user_priv *p = netdev_priv(dev);
+
+	if (!(dev->features & ~features & NETIF_F_HW_TC))
+		return 0;
+
+	if (list_empty(&p->mall_tc_list) && xa_empty(&p->flower_rules[0]) &&
+	    xa_empty(&p->flower_rules[1]))
+		return 0;
+
+	netdev_err(dev, "Active offloaded tc filters, can't turn hw_tc_offload off\n");
+
+	return -EBUSY;
+}
+
 static LIST_HEAD(dsa_user_block_cb_list);
 
 static int dsa_user_setup_tc_block(struct net_device *dev,
@@ -2598,6 +2629,7 @@ static const struct net_device_ops dsa_user_netdev_ops = {
 	.ndo_netpoll_cleanup	= dsa_user_netpoll_cleanup,
 	.ndo_poll_controller	= dsa_user_poll_controller,
 #endif
+	.ndo_set_features	= dsa_user_set_features,
 	.ndo_setup_tc		= dsa_user_setup_tc,
 	.ndo_get_stats64	= dsa_user_get_stats64,
 	.ndo_vlan_rx_add_vid	= dsa_user_vlan_rx_add_vid,
@@ -2813,6 +2845,8 @@ int dsa_user_create(struct dsa_port *port)
 
 	p->dp = port;
 	INIT_LIST_HEAD(&p->mall_tc_list);
+	xa_init(&p->flower_rules[0]);
+	xa_init(&p->flower_rules[1]);
 	port->user = user_dev;
 	dsa_user_setup_tagger(user_dev);
 
@@ -2889,6 +2923,8 @@ void dsa_user_destroy(struct net_device *user_dev)
 
 	dsa_port_phylink_destroy(dp);
 	gro_cells_destroy(&p->gcells);
+	xa_destroy(&p->flower_rules[0]);
+	xa_destroy(&p->flower_rules[1]);
 	free_netdev(user_dev);
 }
 
diff --git a/net/dsa/user.h b/net/dsa/user.h
index 016884bead3c..3ac2e8a671b6 100644
--- a/net/dsa/user.h
+++ b/net/dsa/user.h
@@ -8,6 +8,7 @@
 #include <linux/list.h>
 #include <linux/netpoll.h>
 #include <linux/types.h>
+#include <linux/xarray.h>
 #include <net/dsa.h>
 #include <net/gro_cells.h>
 
@@ -33,6 +34,9 @@ struct dsa_user_priv {
 
 	/* TC context */
 	struct list_head	mall_tc_list;
+
+	/* Cookies of the flower rules in hardware, egress and ingress */
+	struct xarray		flower_rules[2];
 };
 
 void dsa_user_mii_bus_init(struct dsa_switch *ds);

---
base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
change-id: 20261228-offload-off-6122a3a617f7

Best regards,
--  
ehb beh <github@couchlock.de>


