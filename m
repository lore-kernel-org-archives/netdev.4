Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903966;
	b=k9yPF+2C6B1yXlGI7Vhw2EDAnvUu13WNSdyR0Q02KOfuIT51eGaj/ONYyXBOoxNO5yvJ
	 laU0dSLGFMk7aM59b2wiAOJT1Mvog1Toyw2IGPt2go6vaj2BUzlanOCunOa9knv4Inxzm
	 Ce55Y7p8yqmDOWgwQP0XPmngnBUJZtuzTGgOAjb5mhYegmh0ckqUEsSIubUvakTuWMP6d
	 bwOQN1oyxorFyBNqj91krT+XecyCWzvnL4sGDwWuN+eLMlhCvggn7jiEB+EXFkPA5ovul
	 ct0ZIGEGLRRzgfu1sVh7WdkLDicDSistiB0muwIa25hv1bPPbfcyTzT92SyB3y9M1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903966;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=eOmQnbbYZam7Wo7FCdVBWb+Li2kDojTiuM/WfxBf/do=;
	b=jABzGJhWvqhv/bLGtZ5sh7CPuKMCzulRUolUG1Tj4fJ0WvdwAa4y8wSo72Gy/VSQTH7T
	 sqdnJcFwFy1DcNRRluED/b7i9en2kDbHnXDyZ4afTBcckCmpWFPnDWUUo/+t82Ao8lwYR
	 hJbERJnuy4rK/RBCC5LWeLSzLvy9lpHc82fhJo7l6eC05o+IdnraLSucSsTm0KlronNU3
	 aPuQLo2PCNIojTnmgznphbjpxYKE7XBeiy5vOU5CSYuZ7g3cz5MgQKNdM9rpEMiN/c2H+
	 Hgsj/SRDjNnufvGoerWhrAn7UY1UJ7VCoPhPw6Ev3JeKsVUySJ3PrBGPNL/jOdim9Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZeU84sDF;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0679A606A683
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0679A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZeU84sDF
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=eOmQnbbYZam7Wo7FCdVBWb+Li2kDojTiuM/WfxBf/do=;
	b=ZeU84sDFP5BAa0OU2N5s30+NQzMcy3RFRx1ZCXIVXi6cI51QTb3mOz764/tVtkzFPZvI0s0cb
	eaM0bbkS7LlrgSCfcKwUPzTRzSw//OmFwxlMqF0Uosuqot/shmCWzg8+ZRGR/UhC2EPZq7h2tzi
	DZmc2cV48ZJpbaDQIGA/IHs=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jtdG52Yr7zpTP2;
	Tue, 22 Dec 2026 09:44:13 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 3BD3740575;
	Tue, 22 Dec 2026 09:46:03 +0800 (CST)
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
Subject: [PATCH net v2 5/6] ip6_gre: apply encap after validating changelink
Date: Tue, 22 Dec 2026 10:10:16 +0800
Message-ID: <20261222021017.2722096-6-yuehaibing@huawei.com>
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

ip6gre_changelink_common() installs the requested encapsulation before
parsing the new parameters and before ip6gre_tunnel_find() checks for a
conflicting tunnel and ip6gre_tunnel_unregistering() checks for a device
being unregistered.  ip6_tnl_encap_setup() updates the live tunnel's
encap, encap_hlen and hlen immediately, but if either check then fails,
ip6gre_tnl_change() never runs and link_config() does not recompute the
device MTU, headroom and flowi template.  A failed changelink therefore
leaves the tunnel with a different encapsulation and inconsistent state.

Move the encap update after the parameter validation so that a failed
changelink leaves the tunnel unchanged, as already done for ip6_tunnel,
ipip, sit and IPv4 GRE.

Fixes: 1faf3d9f7c06 ("ip6_gre: Add support for fou/gue encapsulation")
Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 net/ipv6/ip6_gre.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 3ed1adbcff34..218ab48e49b4 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -2061,16 +2061,12 @@ ip6gre_changelink_common(struct net_device *dev, struct nlattr *tb[],
 	struct net *net = nt->net;
 	struct ip6gre_net *ign = net_generic(net, ip6gre_net_id);
 	struct ip_tunnel_encap ipencap;
+	bool has_encap;
 
 	if (dev == ign->fb_tunnel_dev)
 		return ERR_PTR(-EINVAL);
 
-	if (ip6gre_netlink_encap_parms(data, &ipencap)) {
-		int err = ip6_tnl_encap_setup(nt, &ipencap);
-
-		if (err < 0)
-			return ERR_PTR(err);
-	}
+	has_encap = ip6gre_netlink_encap_parms(data, &ipencap);
 
 	ip6gre_netlink_parms(data, p_p);
 
@@ -2086,6 +2082,17 @@ ip6gre_changelink_common(struct net_device *dev, struct nlattr *tb[],
 	if (ip6gre_tunnel_unregistering(t))
 		return ERR_PTR(-ENODEV);
 
+	/* Apply the encapsulation only after the new parameters passed
+	 * validation, so that a failed changelink leaves the tunnel
+	 * unchanged.
+	 */
+	if (has_encap) {
+		int err = ip6_tnl_encap_setup(nt, &ipencap);
+
+		if (err < 0)
+			return ERR_PTR(err);
+	}
+
 	return t;
 }
 
-- 
2.43.0

