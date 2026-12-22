Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903964;
	b=m5iBFo0t+htAKWwfq8wRrvop9FkygtvnzGMAU72EEU5ifQDNLo7tEvIv68wcXvNxxZnX
	 PzQr43YzAZ+h+VFaprjsZF4PkijJvilLRynKLp47OQh/kj4Hjo8yemC457kXABF6g/KMU
	 eeZQiloiKdEzDl3Pg/TFAd1OjH9m4xgQv1JLXwbHBDQqo8xVlsucALYornmx0PWFwQTVe
	 b/T2baHUoO7SeDVDG4jAJWSC1PO/utHRMVaj2vHuPIerk5xqlIdEDrPs0+rKHooBWs1CW
	 LfZ7+dDoQjTXpR19oWpmdMpXxf1hh8P+00RfCfdczolo6rCHlZogmt6u8vzl4o1Q60Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903964;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=u0YncRo/vZXdVfmrcPw3MMa2RgxVR/K7wXACj7Uojac=;
	b=zBT0y+UA/xQbvvDFnlMIrdaTnnx1BqR2AyfdRKI4OghMmqgrbKllwEzfitt/M20DCZMQ
	 j45iXUtRnW2jvDm/mseZdi8pibns1KVh0VBmXiXijQour2QfKxr4no9UaLhlpG5Laj29y
	 PsWZ3WsWYnbABT5Kuw7yo0/p6k+BPvA09k41jfy8d2cI6040xRcqohb//QPhy78rM7Wiq
	 5vyczJLK8p9WBRv2GQJLE9AqrkptXh0HczYopDNI5cV73TPh6VlfRBJ53HLFZmAruMQPr
	 ALy/vUfvpBxA6uwhIySM6uRykvGFOZLCMczsPJq4QFmJcxhn8J4PVzVMT+LLtkKXiog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ARaknU3r;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908C3606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ARaknU3r
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=u0YncRo/vZXdVfmrcPw3MMa2RgxVR/K7wXACj7Uojac=;
	b=ARaknU3rZWZt/3GmBXjXOJyBe1fjwqJz8MnVDFIM/O6YkQ9WnWyQ5xVouhEQQyJVGfPX2/6r6
	SflkLY+WLyTCPaJ34NdNlU5fVXBwuyV6oHUBh4MCZiw5GDPG/yDUwuVBezAsh8RYfrFypqjVIOc
	62uvRF+EXHGh2uP5qATtHLQ=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jtdGJ6PkPzRj2K;
	Tue, 22 Dec 2026 09:44:24 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 5A58740561;
	Tue, 22 Dec 2026 09:46:01 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 09:46:00 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <dsahern@kernel.org>, <idosch@nvidia.com>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <shuah@kernel.org>,
	<tom@herbertland.com>
CC: <netdev@vger.kernel.org>, <kuniyu@google.com>
Subject: [PATCH net v2 1/6] ip6_tunnel: apply encap after validating changelink
Date: Tue, 22 Dec 2026 10:10:12 +0800
Message-ID: <20261222021017.2722096-2-yuehaibing@huawei.com>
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

ip6_tnl_encap_setup() clears the tunnel's struct ip_tunnel_encap before
calling ip6_encap_hlen(). The latter fails for an unsupported or not yet
registered encapsulation type, so the request reports an error to user
space, but the live tunnel is left with its encapsulation cleared while
encap_hlen and hlen still describe the old encapsulation.  The memset()
also allowed concurrent readers to transiently observe a zeroed encap.

In addition, ip6_tnl_changelink() parses and applies the requested
encapsulation before validating the new tunnel parameters (rejecting
collect_md and conflicting parameters).  If that later validation fails,
the live tunnel keeps the new encapsulation and hlen without
ip6_tnl_update() re-running link_config(), so the MTU and headroom are
left inconsistent with the encapsulation.

Validate the requested encapsulation before touching the tunnel state,
drop the memset() (all four encap fields are overwritten immediately
below), and mark the stores with WRITE_ONCE() as IPv4's
ip_tunnel_encap_setup() does.  Move the encap update in
ip6_tnl_changelink() after the parameter validation so that a failed
changelink leaves the tunnel unchanged.

Fixes: 058214a4d1df ("ip6_tun: Add infrastructure for doing encapsulation")
Fixes: b3a27b519b22 ("ip6_tunnel: Add support for fou/gue encapsulation")
Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 net/ipv6/ip6_tunnel.c | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index d743904425f8..8fbc0e7ef8e0 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -1839,19 +1839,16 @@ int ip6_tnl_encap_setup(struct ip6_tnl *t,
 {
 	int hlen;
 
-	memset(&t->encap, 0, sizeof(t->encap));
-
 	hlen = ip6_encap_hlen(ipencap);
 	if (hlen < 0)
 		return hlen;
 
-	t->encap.type = ipencap->type;
-	t->encap.sport = ipencap->sport;
-	t->encap.dport = ipencap->dport;
-	t->encap.flags = ipencap->flags;
-
-	t->encap_hlen = hlen;
-	t->hlen = t->encap_hlen + t->tun_hlen;
+	WRITE_ONCE(t->encap.type, ipencap->type);
+	WRITE_ONCE(t->encap.sport, ipencap->sport);
+	WRITE_ONCE(t->encap.dport, ipencap->dport);
+	WRITE_ONCE(t->encap.flags, ipencap->flags);
+	WRITE_ONCE(t->encap_hlen, hlen);
+	WRITE_ONCE(t->hlen, hlen + t->tun_hlen);
 
 	return 0;
 }
@@ -2165,12 +2162,6 @@ static int ip6_tnl_changelink(struct net_device *dev, struct nlattr *tb[],
 		return 0;
 	}
 
-	if (ip_tunnel_netlink_encap_parms(data, &ipencap)) {
-		int err = ip6_tnl_encap_setup(t, &ipencap);
-
-		if (err < 0)
-			return err;
-	}
 	ip6_tnl_netlink_parms(data, &p);
 	if (p.collect_md)
 		return -EINVAL;
@@ -2182,6 +2173,13 @@ static int ip6_tnl_changelink(struct net_device *dev, struct nlattr *tb[],
 	} else
 		t = netdev_priv(dev);
 
+	if (ip_tunnel_netlink_encap_parms(data, &ipencap)) {
+		int err = ip6_tnl_encap_setup(t, &ipencap);
+
+		if (err < 0)
+			return err;
+	}
+
 	ip6_tnl_update(t, &p);
 	return 0;
 }
-- 
2.43.0

