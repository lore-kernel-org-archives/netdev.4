Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903967;
	b=mdwqDYr/rekGFPZcwOhVt5yJXQ7udQ9Ggrpt70DqHhxCkLOuG+INCV8AHURPlbEtZSwf
	 nKtkKk+8s2Pq9W43FfnWnEi1k/gxLGcVN0ziz1UaBkChB9KwEocc9e+zCvBKcijk5BTpI
	 Kech+Y7Fq6ZSAUB6fIQiSo+IiUYPuBCAkF/AlwxN/pIhI5n0pmyrs8FyzVfnf/h2BEx8D
	 mhcjsdXwGRnSILLORrva8Y1cKw7kpTQ4FwwaeD65vKc37lYAPqWECQWSGuorzQrfhCN6R
	 DZy9uFAGEZbzFx9FTd+Gd6DEzC37eEgEmQo/OtVOF92V6ezEr++nWzy0yAl/jzHYntg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903967;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=8AbP66iQFkwYyRyXPkS2Y3+ZMe96U9jt47OEcFGPbf8=;
	b=nVXxhEubo1jSK/kqcIDe4BfQu5N9zkk70w2Pw8AZl51/ZB6aQoHNdQJIwREWXNmVgRIs
	 4Q5wpiWZrZJICQKO0UYMv5nQIdlwZ/Y+HJlRP9hny0UC8iFPiHBdqKvo3qd1DDRkJYKeG
	 FqOVBmwuaJfPgRS268osto2p7HCUZoEkGSZalkWQF2cKxMPNffnTESQkSuZzEQPNNK/Ns
	 hUCBk4k9YEvUPn7L+RPgMZ2siNtdtopwjCGXBmjT9GiczW9l98vDWlLNRkkMcUf5J17NX
	 WFwMZa3on4qlvSGBGA74omLVARcCiupfVSsOi13Ur4lX/wGGSdByL6vZ//Xn2JfmU3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="0/sYPIST";
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5800606A680
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5800606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0/sYPIST
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=8AbP66iQFkwYyRyXPkS2Y3+ZMe96U9jt47OEcFGPbf8=;
	b=0/sYPIST4fotqS7MAcqBOE9in0WBExtdjNdT5ozXiCFI/nIsmXqLP9kgZ7HNOxnNm+gar4QAb
	UaZuVINk6LptXZOm1ClxGS+wxB4v0TP13JQpH0/bP/3kyr8NKrSrRYeS72cctX2U9iy2yKq9FFl
	i/nt8OFeBlv9AD1T5GHWj+c=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jtdGV5NWyz1T4LW;
	Tue, 22 Dec 2026 09:44:34 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id BA2C64058E;
	Tue, 22 Dec 2026 09:46:02 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 09:46:02 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <dsahern@kernel.org>, <idosch@nvidia.com>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <shuah@kernel.org>,
	<tom@herbertland.com>
CC: <netdev@vger.kernel.org>, <kuniyu@google.com>
Subject: [PATCH net v2 4/6] ip_gre: apply encap after validating changelink
Date: Tue, 22 Dec 2026 10:10:15 +0800
Message-ID: <20261222021017.2722096-5-yuehaibing@huawei.com>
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

ipgre_changelink() and erspan_changelink() install the requested
encapsulation before parsing the new parameters and before
ip_tunnel_changelink() checks for conflicting parameters and an
unregistering device. If any of those steps fails, the request is
rejected but the live device is left with the new encapsulation and
header length.

Parse and validate the encapsulation first, and pass it to
ip_tunnel_changelink_encap() so it is installed only after all the
existing checks passed.

Fixes: 4565e9919cda ("gre: Setup and TX path for gre/UDP foo-over-udp encapsulation")
Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 net/ipv4/ip_gre.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index dd2e84302d44..ea1da35828f7 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -1522,7 +1522,9 @@ static int ipgre_changelink(struct net_device *dev, struct nlattr *tb[],
 			    struct netlink_ext_ack *extack)
 {
 	struct ip_tunnel *t = netdev_priv(dev);
+	struct ip_tunnel_encap ipencap;
 	struct ip_tunnel_parm_kern p;
+	bool have_encap;
 	__u32 fwmark = t->fwmark;
 	int err;
 
@@ -1535,15 +1537,19 @@ static int ipgre_changelink(struct net_device *dev, struct nlattr *tb[],
 		return -EOPNOTSUPP;
 	}
 
-	err = ipgre_newlink_encap_setup(dev, data);
-	if (err)
-		return err;
+	have_encap = ipgre_netlink_encap_parms(data, &ipencap);
+	if (have_encap) {
+		err = ip_encap_hlen(&ipencap);
+		if (err < 0)
+			return err;
+	}
 
 	err = ipgre_netlink_parms(dev, data, tb, &p, &fwmark);
 	if (err < 0)
 		return err;
 
-	err = ip_tunnel_changelink(dev, tb, &p, fwmark);
+	err = ip_tunnel_changelink_encap(dev, tb, &p, fwmark,
+					 have_encap ? &ipencap : NULL);
 	if (err < 0)
 		return err;
 
@@ -1560,7 +1566,9 @@ static int erspan_changelink(struct net_device *dev, struct nlattr *tb[],
 			     struct netlink_ext_ack *extack)
 {
 	struct ip_tunnel *t = netdev_priv(dev);
+	struct ip_tunnel_encap ipencap;
 	struct ip_tunnel_parm_kern p;
+	bool have_encap;
 	__u32 fwmark = t->fwmark;
 	int err;
 
@@ -1573,15 +1581,19 @@ static int erspan_changelink(struct net_device *dev, struct nlattr *tb[],
 		return -EOPNOTSUPP;
 	}
 
-	err = ipgre_newlink_encap_setup(dev, data);
-	if (err)
-		return err;
+	have_encap = ipgre_netlink_encap_parms(data, &ipencap);
+	if (have_encap) {
+		err = ip_encap_hlen(&ipencap);
+		if (err < 0)
+			return err;
+	}
 
 	err = erspan_netlink_parms(dev, data, tb, &p, &fwmark);
 	if (err < 0)
 		return err;
 
-	err = ip_tunnel_changelink(dev, tb, &p, fwmark);
+	err = ip_tunnel_changelink_encap(dev, tb, &p, fwmark,
+					 have_encap ? &ipencap : NULL);
 	if (err < 0)
 		return err;
 
-- 
2.43.0

