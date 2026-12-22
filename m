Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903966;
	b=mPlIe4Dx8YXtu2lE0pyv1qYOOHyWN4FUO11/1qeTUlTPvOryy0nRQ9VbJKSAhdB/S6Q9
	 hq7fLOJdVcL0IDEoXN6xujN+v92D6yy92ym+pebCy9LkiKX8rFS+ROhL6l0RLrOMkZfku
	 zRd2eF0iGdy+GFyp78CtowMbZFewB3HNNoY+7GeIIrdPK1tCzg36vLCva5Eeov8pDzXBh
	 f8nJr2Szlq+FOR/LQRD1+Qel/oHYpUU3jrFSitu/vGPoKgVNuAhroIeSqPVVFicLPIl05
	 LDNNU80ydCscHbzemViK83K9HwkMdv3HsT3cqO4AXxurA9rvo3ENy+FcgreGuKDtO/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903966;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=9Jh+NE7rfzjsTICl89MyFH/76BCesIllbKzicRumjXg=;
	b=hpCPl4JTyHKSi3Adp72wtjNZtPIEk/eXHGU+jDJjRs7CIEWUtBn8XWSAOLRRbpRWZH5w
	 Cgxd3k6IBCY6pQwqBWSFzZ50YrIaTYS+MemAPkRqtSF1yllTO/0ejKykN1upmkEopYENH
	 wKq815C0U1fAmAIaXM/c1a66bzb2nRu2oBmxsQ5MNoocOo7rYJ91sXMOHYzu2htr+C2Mh
	 6BVsPACLPrpAUMNaxWZDR1P+VD1gevaZgLVvGhA4Jqnh1yRQqDGeJ0RJWKlvbLK3vCiTz
	 SV6Tx+vREELm3K85YluK25/597dB++JUup8JcPSZ2SSnANpmBROQSguKdrqVwGB2I3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="3hs/S4W3";
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5883606A681
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5883606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=3hs/S4W3
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=9Jh+NE7rfzjsTICl89MyFH/76BCesIllbKzicRumjXg=;
	b=3hs/S4W3W0jds33jooJNifhrgAuxyDF+jBq56hKgfFPyDmLk12kppv9gtm0lm/6cDHquynBEU
	rTfvfjZD+mc4Jlxp+AkMhAayhbUR0dAdZf6HT8z8OHHoVNjfT0oEOTCV6kgHD0EVbX5VaFXtCdv
	aJrZha8mXXsKitVUCzosw/M=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jtdGT61V5z1T4Ln;
	Tue, 22 Dec 2026 09:44:33 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id CE2B3203AB;
	Tue, 22 Dec 2026 09:46:01 +0800 (CST)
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
Subject: [PATCH net v2 2/6] ip_tunnel: apply encap after validating changelink
Date: Tue, 22 Dec 2026 10:10:13 +0800
Message-ID: <20261222021017.2722096-3-yuehaibing@huawei.com>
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

ipip_changelink() applies the requested encapsulation before parsing and
validating the new tunnel parameters, and before ip_tunnel_changelink()
checks for conflicting parameters and an unregistering device. If any of
those checks fails, the request is rejected but the live tunnel is left
with the new encapsulation and header length.

Add ip_tunnel_changelink_encap(), which installs the encapsulation only
after all the existing checks passed, and use it from ipip_changelink().

Fixes: 473ab820dd4a ("ipip: Setup and TX path for ipip/UDP foo-over-udp encapsulation")
Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 include/net/ip_tunnels.h |  3 +++
 net/ipv4/ip_tunnel.c     | 27 +++++++++++++++++++++++++--
 net/ipv4/ipip.c          | 12 ++++--------
 3 files changed, 32 insertions(+), 10 deletions(-)

diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 87046ba50d45..d275a744e20d 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -424,6 +424,9 @@ int ip_tunnel_rcv(struct ip_tunnel *tunnel, struct sk_buff *skb,
 		  bool log_ecn_error);
 int ip_tunnel_changelink(struct net_device *dev, struct nlattr *tb[],
 			 struct ip_tunnel_parm_kern *p, __u32 fwmark);
+int ip_tunnel_changelink_encap(struct net_device *dev, struct nlattr *tb[],
+			       struct ip_tunnel_parm_kern *p, __u32 fwmark,
+			       struct ip_tunnel_encap *encap);
 int ip_tunnel_newlink(struct net *net, struct net_device *dev,
 		      struct nlattr *tb[], struct ip_tunnel_parm_kern *p,
 		      __u32 fwmark);
diff --git a/net/ipv4/ip_tunnel.c b/net/ipv4/ip_tunnel.c
index c73a53df07dc..392513786112 100644
--- a/net/ipv4/ip_tunnel.c
+++ b/net/ipv4/ip_tunnel.c
@@ -1306,8 +1306,11 @@ int ip_tunnel_newlink(struct net *net, struct net_device *dev,
 }
 EXPORT_SYMBOL_GPL(ip_tunnel_newlink);
 
-int ip_tunnel_changelink(struct net_device *dev, struct nlattr *tb[],
-			 struct ip_tunnel_parm_kern *p, __u32 fwmark)
+static int __ip_tunnel_changelink(struct net_device *dev,
+				  struct nlattr *tb[],
+				  struct ip_tunnel_parm_kern *p,
+				  __u32 fwmark,
+				  struct ip_tunnel_encap *encap)
 {
 	struct ip_tunnel *tunnel = netdev_priv(dev);
 	struct net *net = tunnel->net;
@@ -1353,14 +1356,34 @@ int ip_tunnel_changelink(struct net_device *dev, struct nlattr *tb[],
 		goto out;
 	}
 
+	if (encap) {
+		err = ip_tunnel_encap_setup(t, encap);
+		if (err < 0)
+			goto out;
+	}
+
 	ip_tunnel_update(itn, t, dev, p, !tb[IFLA_MTU], fwmark);
 out:
 	mutex_unlock(&itn->tunnels_lock);
 
 	return err;
 }
+
+int ip_tunnel_changelink(struct net_device *dev, struct nlattr *tb[],
+			 struct ip_tunnel_parm_kern *p, __u32 fwmark)
+{
+	return __ip_tunnel_changelink(dev, tb, p, fwmark, NULL);
+}
 EXPORT_SYMBOL_GPL(ip_tunnel_changelink);
 
+int ip_tunnel_changelink_encap(struct net_device *dev, struct nlattr *tb[],
+			       struct ip_tunnel_parm_kern *p, __u32 fwmark,
+			       struct ip_tunnel_encap *encap)
+{
+	return __ip_tunnel_changelink(dev, tb, p, fwmark, encap);
+}
+EXPORT_SYMBOL_GPL(ip_tunnel_changelink_encap);
+
 int __ip_tunnel_init(struct net_device *dev)
 {
 	struct ip_tunnel *tunnel = netdev_priv(dev);
diff --git a/net/ipv4/ipip.c b/net/ipv4/ipip.c
index 74af06b1d940..72773ef585ab 100644
--- a/net/ipv4/ipip.c
+++ b/net/ipv4/ipip.c
@@ -503,18 +503,13 @@ static int ipip_changelink(struct net_device *dev, struct nlattr *tb[],
 	struct ip_tunnel *t = netdev_priv(dev);
 	struct ip_tunnel_encap ipencap;
 	struct ip_tunnel_parm_kern p;
-	bool collect_md;
+	bool have_encap, collect_md;
 	__u32 fwmark = t->fwmark;
 
 	if (!rtnl_dev_link_net_capable(dev, t->net))
 		return -EPERM;
 
-	if (ip_tunnel_netlink_encap_parms(data, &ipencap)) {
-		int err = ip_tunnel_encap_setup(t, &ipencap);
-
-		if (err < 0)
-			return err;
-	}
+	have_encap = ip_tunnel_netlink_encap_parms(data, &ipencap);
 
 	ipip_netlink_parms(data, &p, &collect_md, &fwmark);
 	if (collect_md)
@@ -524,7 +519,8 @@ static int ipip_changelink(struct net_device *dev, struct nlattr *tb[],
 	    (!(dev->flags & IFF_POINTOPOINT) && p.iph.daddr))
 		return -EINVAL;
 
-	return ip_tunnel_changelink(dev, tb, &p, fwmark);
+	return ip_tunnel_changelink_encap(dev, tb, &p, fwmark,
+					  have_encap ? &ipencap : NULL);
 }
 
 static size_t ipip_get_size(const struct net_device *dev)
-- 
2.43.0

