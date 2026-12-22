Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903976;
	b=ZMK1twhEmd6UHl7voVUJlRzoeQRipnNSkcaYG1E6F+ipyLpdniRS+99Jm3GWvTtpWmGj
	 6Mi5gqnfrltU7D8kI8HsI/zMeCHpZYM3S5dSFI2ihUmPv/9kzLVHlfB4/c4IzScZRTG96
	 T/gR9TadOx+fyGpPlAmOJEs7Fc9UTE4eeEk2zmpUA/xj6GjpPtNKc04wBB6Ifpunl9NrA
	 xgwkup16bgVyFn6gKF2JFwKeDrgE9scJloIYRMMr4lhdDU5w3/n6tKHmBp9h2xW4QYeDD
	 Lf4zN5XXUKq6dSGIpgiEUmPNEEVmyDyrWJyfCGYCIrsB5j2M2mG+kSrXOIeObz185Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903976;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=rHQ1/CcPv53XCUlfcZBlUOnBzd0T5ltfvrmaFE91XpE=;
	b=3rx5NaV3a/rKEn3BN1FRyexQY1A0/BWvG07t4YHOtRyOhhdOeZk9V+PBKCuRqa/82m2n
	 uTDjIGD6GabtbAnJ6BiLoZ/93+kZ3DpbraJmRKgO2HPzgCxIINN4N4/i0B+mYa+JyfRI4
	 y8jNx7wdOGfuXev74DGdPpRPKEAlKpOsh3qi+7co1GJ9R9rhTsnKdUKrXxHivhQBHJZQ8
	 0u8TWRpCnx2SMBTe0VzymjiZuTUBXfAlN+7Go/YIoskOoPrfWxjjLJ5KZ2pbuXzE48iAh
	 +idF3FZBx7ncrdIratfq4zfmOzzN6eTDL9IAeJzjuZ8n4XeW6x4rjrUaBpjqqrLorrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=T7vzFEr4;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E10606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E10606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=T7vzFEr4
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=rHQ1/CcPv53XCUlfcZBlUOnBzd0T5ltfvrmaFE91XpE=;
	b=T7vzFEr4OrLsPP+pkqPoC/lqAjyhy2EUwPc2HCBRX61hSX5vSoPulzg+OhVGN4SsatM4Ki4hh
	DId7svxO+pNGclotXJPfVZt9/PwuwspmSuHow0Qy1lIqW50uAcHWzatPpBTHClU+58LakxlAV8W
	0221Nt0rTbLCaregEjnAwHE=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jtdFz3zd4zcb3p;
	Tue, 22 Dec 2026 09:44:07 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 4BF6F4056D;
	Tue, 22 Dec 2026 09:46:02 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 09:46:01 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <dsahern@kernel.org>, <idosch@nvidia.com>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <shuah@kernel.org>,
	<tom@herbertland.com>
CC: <netdev@vger.kernel.org>, <kuniyu@google.com>
Subject: [PATCH net v2 3/6] sit: apply encap after validating changelink
Date: Tue, 22 Dec 2026 10:10:14 +0800
Message-ID: <20261222021017.2722096-4-yuehaibing@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222021017.2722096-1-yuehaibing@huawei.com>
References: <20261222021017.2722096-1-yuehaibing@huawei.com>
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
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk100014.china.huawei.com (7.202.194.62)

ipip6_changelink() applies the requested encapsulation before validating
the new parameters, looking up the tunnel and updating its parameters. If
any of those steps fails, the request is rejected but the live tunnel is
left with the new encapsulation and header length.

Validate the requested encapsulation first, but install it only after
ipip6_tunnel_update() and the 6rd update have succeeded. Recompute the
device MTU after installing the encapsulation when the update changed the
link or fwmark, since the MTU depends on the encapsulation header length.

Fixes: 14909664e4e1 ("sit: Setup and TX path for sit/UDP foo-over-udp encapsulation")
Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 net/ipv6/sit.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/sit.c b/net/ipv6/sit.c
index 3617f2bb4cd2..6e9a26607343 100644
--- a/net/ipv6/sit.c
+++ b/net/ipv6/sit.c
@@ -1761,6 +1761,7 @@ static int ipip6_changelink(struct net_device *dev, struct nlattr *tb[],
 #ifdef CONFIG_IPV6_SIT_6RD
 	struct ip_tunnel_6rd ip6rd;
 #endif
+	bool have_encap, rebind;
 	__u32 fwmark = t->fwmark;
 	int err;
 
@@ -1770,8 +1771,9 @@ static int ipip6_changelink(struct net_device *dev, struct nlattr *tb[],
 	if (dev == sitn->fb_tunnel_dev)
 		return -EINVAL;
 
-	if (ip_tunnel_netlink_encap_parms(data, &ipencap)) {
-		err = ip_tunnel_encap_setup(t, &ipencap);
+	have_encap = ip_tunnel_netlink_encap_parms(data, &ipencap);
+	if (have_encap) {
+		err = ip_encap_hlen(&ipencap);
 		if (err < 0)
 			return err;
 	}
@@ -1790,15 +1792,29 @@ static int ipip6_changelink(struct net_device *dev, struct nlattr *tb[],
 	} else
 		t = netdev_priv(dev);
 
+	rebind = rtnl_dereference(t->sit_parms)->link != p.link ||
+		 t->fwmark != fwmark;
+
 	err = ipip6_tunnel_update(t, &p, fwmark);
 	if (err)
 		return err;
 
 #ifdef CONFIG_IPV6_SIT_6RD
-	if (ipip6_netlink_6rd_parms(data, &ip6rd))
-		return ipip6_tunnel_update_6rd(t, &ip6rd);
+	if (ipip6_netlink_6rd_parms(data, &ip6rd)) {
+		err = ipip6_tunnel_update_6rd(t, &ip6rd);
+		if (err)
+			return err;
+	}
 #endif
 
+	if (have_encap) {
+		err = ip_tunnel_encap_setup(t, &ipencap);
+		if (err < 0)
+			return err;
+		if (rebind)
+			ipip6_tunnel_bind_dev(t->dev);
+	}
+
 	return 0;
 }
 
-- 
2.43.0

