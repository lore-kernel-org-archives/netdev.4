Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=151.80.46.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594151;
	b=Ty2dbN/ClmLGjrmmbHTo0t3eoeDYd5dKV0gpuU0klqznwV1AvT5hibJyBx8W/DLk4wPw
	 BNDLEQY7eab2Hq9+MLVrjXsBTOhBWDUXseNlnhMm2dBjF1JYpeH8jc6b+JNeMNuTcsNEu
	 cKV/ley3/3pZAze2eIf2DaflDlvivzbsJqmLitSxBkVKrqinscmkOXYit3dXYigknt+3V
	 4rLsLzkKYZhGOSZSX3BZrN/7yrRoMwCtJhFDbNni693gTAGEoWdRvW/6EbzXH46Blemt1
	 yDvZsCqCbru3vdT/vSJP4Hr5kuGBnEv4iKxdYZdzziVP+2BNX/lm7b4jYwXtUtuhc8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594151;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RKUnexXZqBWUXZbGqXrYxP8shnjUF4IFAvMZXOO9aEU=;
	b=SUyGi6x6LnGLoHRZslnNu6CDbsEAPW/6L47RXX6yvp8Bcr0j1KBcdFBsne4/YciUzKxA
	 wi1bcLr+Yq7ziucRFX75t/trB0vs3eHceNNbvsdS8KqfixzOmuhHdbHTXayyNanId4KG+
	 XsssKhUXaLJ7mZQfogS67rinhhAXo+6rKyblk+hSlZWVvWnhBFQHtB9j+SItvHRcKQ2d1
	 NZakrxFpr5Ev2tDqWqP6hL1+12IemKilSmOhQA7myIs0fVV6E0WXg0EXCqdWXZn1Pxro1
	 derx1TiHkjpGWz7+abufZCCFzND8yKwl+VqMnNMSdzQTLeyT46HAcuy5cyoQ2DDF/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nwl.cc;
	spf=pass smtp.mailfrom=nwl.cc;
	dkim=pass header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b="Ijte/248";
	arc=none smtp.remote-ip=151.80.46.58
Received: from orbyte.nwl.cc (orbyte.nwl.cc [151.80.46.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B16606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nwl.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nwl.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nwl.cc header.i=@nwl.cc header.a=rsa-sha256 header.s=mail2022 header.b=Ijte/248
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nwl.cc;
	s=mail2022; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=RKUnexXZqBWUXZbGqXrYxP8shnjUF4IFAvMZXOO9aEU=; b=Ijte/248aU6vkFMQWKNipvbELt
	7K9oSnjxQfcWbDx2AnbzuREw+WWELmbNsuOQ6nuCBH9a/soMDXdpGXjZ6VRS80b4LCstnRBm5gPLN
	HXGAobje7xTIH4Q2GSsy/LxlojvecJ1x3wBYQLwjGR3v8pRqlrtsMNycwlLM04tIgmJdPbR9vcpb4
	3d0FMfAQZ1gQ/8NK9SDHAUDV/g1yx3ZjL88cTAfW5CnWTH3Z226HQEhSNo0KnpHibrlxOuhZOA1UZ
	CrDrS0T9lq3YY4Si58J9VIQjBxHZfUm4pxmk2zFBLM3IpLV/1ax2vYRfyUUOul5GA7VEmBKgbHiK6
	NA58IC+A==;
Authentication-Results: mail.nwl.cc;
	iprev=pass (localhost) smtp.remote-ip=::1
Received: from localhost ([::1] helo=tia)
	by orbyte.nwl.cc with esmtp (Exim 4.100.2)
	(envelope-from <phil@nwl.cc>)
	id 1xeWLx-000000022tR-2gjY;
	Fri, 18 Dec 2026 12:42:25 +0100
From: Phil Sutter <phil@nwl.cc>
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Hangbin Liu <hangbin.liu@linux.dev>
Subject: [net-next PATCH v2] vlan: netlink: Reject unsupported NIC changes
Date: Fri, 18 Dec 2026 12:42:08 +0100
Message-ID: <20261218114220.4080339-1-phil@nwl.cc>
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

In theory, there are also IFLA_LINK and IFLA_LINK_NETNSID but iproute2
sets the former attribute only when also setting NLM_F_CREATE (i.e.,
with 'link add', not 'link set' commands) and the latter is irrelevant
without the former. So just ignore both of them.

Signed-off-by: Phil Sutter <phil@nwl.cc>
---
Changes since v1:
- Describe the reason in extack [Hangbin]
- Adjust comment to changed function name [Sashiko]
- Clarify why IFLA_LINK et al. are not taken care of [Sashiko]
---
 net/8021q/vlan_netlink.c | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/net/8021q/vlan_netlink.c b/net/8021q/vlan_netlink.c
index 8c0c33cff453..0bd5d23953f1 100644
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
@@ -135,6 +135,28 @@ static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
 	return 0;
 }
 
+static int vlan_changelink(struct net_device *dev, struct nlattr *tb[],
+			   struct nlattr *data[],
+			   struct netlink_ext_ack *extack)
+{
+	struct vlan_dev_priv *vlan = vlan_dev_priv(dev);
+
+	if (data[IFLA_VLAN_ID] &&
+	    nla_get_u16(data[IFLA_VLAN_ID]) != vlan->vlan_id) {
+		NL_SET_ERR_MSG_MOD(extack, "Changing VLAN ID not supported");
+		return -EOPNOTSUPP;
+	}
+
+	if (data[IFLA_VLAN_PROTOCOL] &&
+	    nla_get_be16(data[IFLA_VLAN_PROTOCOL]) != vlan->vlan_proto) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Changing VLAN protocol not supported");
+		return -EOPNOTSUPP;
+	}
+
+	return __vlan_changelink(dev, tb, data, extack);
+}
+
 static int vlan_newlink(struct net_device *dev,
 			struct rtnl_newlink_params *params,
 			struct netlink_ext_ack *extack)
@@ -185,10 +207,10 @@ static int vlan_newlink(struct net_device *dev,
 	else if (dev->mtu > max_mtu)
 		return -EINVAL;
 
-	/* Note: If this initial vlan_changelink() fails, we need
+	/* Note: If this initial __vlan_changelink() fails, we need
 	 * to call vlan_dev_free_egress_priority() to free memory.
 	 */
-	err = vlan_changelink(dev, tb, data, extack);
+	err = __vlan_changelink(dev, tb, data, extack);
 
 	if (!err)
 		err = register_vlan_dev(dev, extack);
-- 
2.56.1

