Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=151.80.46.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352314;
	b=tG59TDv6aqAyDW3qSe96735KkY7j5Rey6NfWQXA7Vmi7vd21B1kgCR5Z046mI4XnQwlR
	 HHf8qqm3qN3RUBDpjd/fj/bclvfpsVcAsT8jRHYv9eIgRvEZGYNIRYgx4q/GXJLIP4zMo
	 s43SRXXc7VgME2tLNZh064kL7NSIIUsc7xIN6GjlZOmtw9qkXCejbMxnnV5v3C0RIB6vW
	 rUdT3ROS+IsPtGzGDw0DLh/G29CNethGbiYiRNGDQYxZNECUXd6KspdQWzQoha4wjyqVM
	 Plxhp0MMnfD/uaRDeSV/5vKYXeaDjDqX4VmBcD6D+yQCxgTYjMAEtV9Nl/uzngnlVyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352314;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=g0wIO9BQfxNzGfUE2vrfswSdrpV1dUcih6ZJpkMsmHA=;
	b=YXiOjlNGykHfUNn5iu97NYc1FLqY3NGdRa7r5qzxZSlMSQGPG53dbAZ7DefLzW5m2XqJ
	 qAhpeo03TwCHQvEoGYNOK1zPhn2bOyogcb47Y8htCPElppP6C3wtA1zCnAIVSgms7ub2W
	 GHQMdsW94BVllS3lLWsh/gBTnNy9qE1Hfrizi+uDYE6iECyRovZFxqA6w/p8YjGnvzlNn
	 oDNp6BDgc84A256aFKdrcAtHH8tWkYqwn587Kzwqs170qSJMWgbKjFUBhCjewEyrVe5nI
	 BeqqeHJkVZYJOMjQGxtNkJOddMCN4nAT8fS6zhsGPMOJAM0t2hjY+r/yqIrqygeNQTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nwl.cc;
	spf=pass smtp.mailfrom=nwl.cc;
	dkim=pass header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=BiFHJHQ9;
	arc=none smtp.remote-ip=151.80.46.58
Received: from orbyte.nwl.cc (orbyte.nwl.cc [151.80.46.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658B6606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nwl.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nwl.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=BiFHJHQ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nwl.cc;
	s=mail2022; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=g0wIO9BQfxNzGfUE2vrfswSdrpV1dUcih6ZJpkMsmHA=; b=BiFHJHQ9MmtQs8Ljdm3uV/dnIj
	f+Qu+MW5Dit/0Ky1YXhSLYuN4pJtyEof6Rs9geSoTy+wfjBPP9Tgtsnl1rypqWYkScfE6SWm3FVzC
	3qbQHhOaUUfQWkuDXMxbsUAph2Wa4lvJurC3y0gxTUXpakx5qrbVmQTRxGqy1NbQBthx6nzCTwtGN
	W5lGpnGmIrYcJ9HJzNm4kVA6DqJFpB8NwE6dXfmcqA/lRyfmBqgj5m72PmHWybG/JC4r/QO+dTUIl
	25uvDgB/JUiB7Ev4/+fQ5+CA0MQzaANwdewFQey4mICKdbKnFckWikNNvZx6ho6l2220EtAM7xDbl
	X3VcsZXg==;
Authentication-Results: mail.nwl.cc;
	iprev=pass (localhost) smtp.remote-ip=::1
Received: from localhost ([::1] helo=tia)
	by orbyte.nwl.cc with esmtp (Exim 4.100.2)
	(envelope-from <phil@nwl.cc>)
	id 1xdVRI-00000001JV3-3PxO;
	Tue, 15 Dec 2026 17:31:44 +0100
From: Phil Sutter <phil@nwl.cc>
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
Subject: [net-next PATCH] vlan: netlink: Reject unsupported NIC changes
Date: Tue, 15 Dec 2026 17:31:39 +0100
Message-ID: <20261215163139.3625340-1-phil@nwl.cc>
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

The driver's changelink RTNL callback simply ignored attributes it
wasn't interested in, returning 0 even if no other action happened.

Return EOPNOTSUPP if unhandled attributes are present and their value
differs from the old one.

Signed-off-by: Phil Sutter <phil@nwl.cc>
---
 net/8021q/vlan_netlink.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/net/8021q/vlan_netlink.c b/net/8021q/vlan_netlink.c
index 8c0c33cff453..5dd5081c88d0 100644
--- a/net/8021q/vlan_netlink.c
+++ b/net/8021q/vlan_netlink.c
@@ -101,7 +101,7 @@ static int vlan_validate(struct nlattr *tb[], struct nlattr *data[],
 	return 0;
 }
 
-static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
+static int __vlan_changelink(struct net_device *dev, struct nlattr *tb[],
 			   struct nlattr *data[],
 			   struct netlink_ext_ack *extack)
 {
@@ -135,6 +135,23 @@ static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
 	return 0;
 }
 
+static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
+			   struct nlattr *data[],
+			   struct netlink_ext_ack *extack)
+{
+	struct vlan_dev_priv *vlan = vlan_dev_priv(dev);
+
+	if (data[IFLA_VLAN_ID] &&
+	    nla_get_u16(data[IFLA_VLAN_ID]) != vlan->vlan_id)
+		return -EOPNOTSUPP;
+
+	if (data[IFLA_VLAN_PROTOCOL] &&
+	    nla_get_be16(data[IFLA_VLAN_PROTOCOL]) != vlan->vlan_proto)
+		return -EOPNOTSUPP;
+
+	return __vlan_changelink(dev, tb, data, extack);
+}
+
 static int vlan_newlink(struct net_device *dev,
 			struct rtnl_newlink_params *params,
 			struct netlink_ext_ack *extack)
@@ -188,7 +205,7 @@ static int vlan_newlink(struct net_device *dev,
 	/* Note: If this initial vlan_changelink() fails, we need
 	 * to call vlan_dev_free_egress_priority() to free memory.
 	 */
-	err = vlan_changelink(dev, tb, data, extack);
+	err = __vlan_changelink(dev, tb, data, extack);
 
 	if (!err)
 		err = register_vlan_dev(dev, extack);
-- 
2.56.1

