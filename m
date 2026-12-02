Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185940;
	b=32ypGZjY93nIeFXEKisIixkrctzJsVsdkIc3SltENRPcTpf9SuXkWa68ljQU931HILM+
	 aa04DmKhyAbugmAYTmYntzUEE1XAAVvZg5Qfb/hek5iTWBnnN8DVCzWyx4w+2bHki5xS7
	 unfiESXmlNBc8DCjHtlK5DXclCR8mvs8i4mbo//tbb9pTxK76tHu+iYrBEHVPWobZZ7rS
	 ly97N+tqmzdOQCurEDKvQzsSbpCeNix8A23mu5WSQAIeZH+ZdvZ1Zt0HLQE4YYIpfeSk4
	 n6RloYM7Bw7mBoNdKVqedXBpRdS8N4Fe2g/zGkDsG9xnUXiGOgUUzKtfP/VexfMBSkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fbTC0W/sT9uJOupkBQJxZV+XiZ2dL+NX85EJNWq4Ra4=;
	b=iIgCBecAwQBiZxxh0E+t4KNla1Vodv1fzzjObmddlZ2/vFwdE+QsLWVMW5Sq54u+yP1t
	 qT0S2ocrpOr1WxyFMEKbYKB0fmrIkaYFEZhRSBFjYz0YiUj2J7xQmsTDlhhGdhpNKtb8h
	 SYOmlwXmz53W3z0de/BMFlUklI3OvzP8gbBXSngSfwRN0gpyXXbE95ws2q5iFYUCA1FND
	 0hbpWMzKFNsmQCkCZSFQTuO8NpWd8SucRbkwXXqN+9UeJ5fSXbi5p/368etqZCzCwOuM/
	 Ui27zaztxhgmJJ4uT+xcDVYF0xi3XFv1bGnbZI8av8qNT+F37WWaQNRgKZxVIn9urMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=TU22Q88P;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB6B60A2600
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 04:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB6B60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=TU22Q88P
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so17532566eec.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 20:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185939; x=1796790739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fbTC0W/sT9uJOupkBQJxZV+XiZ2dL+NX85EJNWq4Ra4=;
        b=TU22Q88P+QhfaOXbqzHpIpEIG+8CScr9OznXs6T/7Fj72uN8bsjMNf3AIHEbzviNrV
         D48jeud3lNpkZy0ByYnz2wb/V+LxMEjFLRrijG5lXuuA/ISrCGqQXvHAXfdHddiRWbpN
         xRvOjQrvFa11CCN/3QTOd7v3TtUze+/9RAOrugWeozA8pyVQFAkivK8lvhWgCTICMLIt
         0RDfIEmTiLLnr9ZSNDoQ2iL96xax5bL1BkWZTUptKKLB+0TqZl6A9ysV17gekGAwC0uO
         loU6Jly6XTG2qvXC5ywnMowsBXABhE0e9+IDcVTArFCF8GKyMUuvv7QqOsPFK8dyWxNI
         hWGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185939; x=1796790739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fbTC0W/sT9uJOupkBQJxZV+XiZ2dL+NX85EJNWq4Ra4=;
        b=O9zxxyIckTHybAbdyZQltZ1yZ4Dfq1BYxchsp43wyo3nEha34bihydwwz3IYjuPc+z
         dCcOra0phNwH3CQ8tAsK5AYPOvhsMpJRHGU1/4ogcROxi+f5n+FPa8RWoKKXBAnTnE3+
         /63kThUjtyO5vqkZ3T3DvZsMsj9u+FmM5K6EGdOfLwjgtvK+j9BuUQMdQZZUKS1650jP
         wzbGUVDd8REd5G/xvL67NS6cucgaffGF+rU6WPtuc2LqVe07xoLnVoJNfwP+jDG9z0mf
         g5Sjvw/eas0I6uo79Mh8xfW4fAoL1yLu4okEl7Fn6o4B+IulJK80QZXdFKpl1VKBaI+f
         CEBA==
X-Forwarded-Encrypted: i=1; AL+hErFx53vcxwCu3lbpxFyhJPPWl+H4pxeKSFbKi2I+308dLamUM1+aqsg3Ud9ANpHzwU3EAs4GBxM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RDJqK0K0/h/kdh/2i9jy21jMx7ZsifEeuAwjPQcJh9M6Ws4yM
	cRbfuUMozMIO1QufKotY33i0vCu4DXl81hWxpIV2tNQ3Vty1wwXHs2FdkMzse1s4KXM=
X-Gm-Gg: AZFdTZd/SIuSsn3VaZsMtXPcYomr+dwMUzxK/XvcY2IjhuhLdTdgE+Y+Pvp5o3pcNpx
	Ejd9zhA4hMY5sw1x40O6c53mgVDWhgKnzexxJF725Oby4ROOIs+g4dP2x+2m0amdOBAAzprx7/t
	LGNsZeAbjeqYBIi2yR3t+YzDaa3LEn0Rl4Pwh/Ba5FdNjnFm7cHnSviDEOwM/swDVVftmQaa49h
	KF/LNcU5sT4q29UBYhTbXdr99u87Biwv3i3Xnl7Ci/4v9UL8YC349BRnFnYie8UU1SlkKbAn2UM
	O/XvMLkJJBx4mOuUJeb7EToWCoQIZE9QhGCVwXkwbNgvnTXchmDSh8L0WO5xZJLy51EwXltBn/i
	EIxmGc2Vr1Wcr7HHvlY8xQMn68UbeFUkI86BdFXtMXlfAJZJvdzi2zYwMh2UYCzlkpeP9/Gm3Qp
	/6SHg2MsP1gSm+npBIpEFrumvs/kNMz2HmFl1gjCtYUy4542RcxPpDwdRUCGSJlDWyL4IneEIqn
	rGuF4yPbl1gPrm9EsBug8xR/FlzAvs3d5ZpX/5EMZjPCgqYJQr/8wWerah9FIlL2B1e6x1wBPvj
	fI+I2AbbTMpNlKdMarAns+RlvcU0zH1/PTSB5I1SjVQwaYH9UByJtE965dm5Ca8f9H8Vs4p6bKN
	77FZeJqJ1gg9LdAXH0j9ApTssDH4=
X-Received: by 2002:a05:7300:881a:b0:385:8aea:11bf with SMTP id 5a478bee46e88-3858aea13eamr44589628eec.41.1796185938626;
        Tue, 01 Dec 2026 20:32:18 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:17 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v6 09/12] amt: add netlink attributes for an IPv6 outer transport
Date: Wed,  2 Dec 2026 04:31:57 +0000
Message-ID: <20261202043200.286260-10-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202043200.286260-1-omar@blockcast.net>
References: <20261202043200.286260-1-omar@blockcast.net>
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

Every path of the relay and the gateway can now run over an IPv6 outer
transport, but nothing can create such a device. Add the attributes that
do:

 - IFLA_AMT_LOCAL_IP6, the local IPv6 address. It selects IPv6 as the
   outer transport and excludes IFLA_AMT_LOCAL_IP.
 - IFLA_AMT_DISCOVERY_IP6, the address a gateway sends its Relay
   Discovery to, in the family of its local address, as both ends use
   one outer transport.
 - IFLA_AMT_REMOTE_IP6, the relay address the gateway learned. Like
   IFLA_AMT_REMOTE_IP it is only reported; the policy rejects it on
   input.

amt_fill_info() reports the addresses of the device's outer family.
IFLA_AMT_LOCAL_IP6 is refused with -EAFNOSUPPORT without CONFIG_IPV6,
rather than creating an IPv4 device with no local address. An IPv6 local
or discovery address is refused when unspecified, loopback, multicast or
IPv4-mapped, the last because the V6ONLY socket could never send from or
to it.

IFLA_AMT_LOCAL_IP and IFLA_AMT_DISCOVERY_IP cannot carry 16 bytes: net
requires exactly four ("amt: require an exact IPv4-sized
IFLA_AMT_{LOCAL,DISCOVERY}_IP"), so the IPv6 addresses get attributes of
their own, as in vxlan and geneve. A kernel that does not know them
ignores them and fails for lack of a local address, so userspace can
tell. They are appended to the enum, so existing values do not change;
strict_start_type makes the policy validate them and later attributes
strictly, with an exact 16-byte length.

A relay has always ignored IFLA_AMT_DISCOVERY_IP, so an IPv4 relay still
accepts it. An IPv6 relay has no existing users and rejects a discovery
address of either family, and an IPv4 relay rejects
IFLA_AMT_DISCOVERY_IP6.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c        | 157 ++++++++++++++++++++++++++++++---------
 include/uapi/linux/amt.h |  13 ++++
 2 files changed, 134 insertions(+), 36 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index c2126c7ba..14c544d80 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -3925,6 +3925,7 @@ static void amt_link_setup(struct net_device *dev)
 }
 
 static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
+	[IFLA_AMT_UNSPEC]	= { .strict_start_type = IFLA_AMT_LOCAL_IP6 },
 	[IFLA_AMT_MODE]		= { .type = NLA_U32 },
 	[IFLA_AMT_RELAY_PORT]	= { .type = NLA_U16 },
 	[IFLA_AMT_GATEWAY_PORT]	= { .type = NLA_U16 },
@@ -3933,6 +3934,10 @@ static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
 	[IFLA_AMT_REMOTE_IP]	= { .len = sizeof_field(struct iphdr, daddr) },
 	[IFLA_AMT_DISCOVERY_IP]	= NLA_POLICY_EXACT_LEN(sizeof(__be32)),
 	[IFLA_AMT_MAX_TUNNELS]	= { .type = NLA_U32 },
+	[IFLA_AMT_LOCAL_IP6]	= NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
+	[IFLA_AMT_DISCOVERY_IP6] =
+		NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
+	[IFLA_AMT_REMOTE_IP6]	= { .type = NLA_REJECT },
 };
 
 static int amt_validate(struct nlattr *tb[], struct nlattr *data[],
@@ -3959,16 +3964,49 @@ static int amt_validate(struct nlattr *tb[], struct nlattr *data[],
 		return -EINVAL;
 	}
 
-	if (!data[IFLA_AMT_LOCAL_IP]) {
-		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_AMT_DISCOVERY_IP],
-				    "Local attribute is required");
+	if (!data[IFLA_AMT_LOCAL_IP] && !data[IFLA_AMT_LOCAL_IP6]) {
+		NL_SET_ERR_MSG_MOD(extack, "Local attribute is required");
 		return -EINVAL;
 	}
 
-	if (!data[IFLA_AMT_DISCOVERY_IP] &&
-	    nla_get_u32(data[IFLA_AMT_MODE]) == AMT_MODE_GATEWAY) {
-		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_AMT_LOCAL_IP],
-				    "Discovery attribute is required");
+	if (data[IFLA_AMT_LOCAL_IP] && data[IFLA_AMT_LOCAL_IP6]) {
+		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_AMT_LOCAL_IP6],
+				    "Local IPv4 and IPv6 are mutually exclusive");
+		return -EINVAL;
+	}
+
+	if (data[IFLA_AMT_LOCAL_IP6] && !IS_ENABLED(CONFIG_IPV6)) {
+		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_AMT_LOCAL_IP6],
+				    "IPv6 support is disabled");
+		return -EAFNOSUPPORT;
+	}
+
+	if (nla_get_u32(data[IFLA_AMT_MODE]) != AMT_MODE_GATEWAY) {
+		struct nlattr *disc = data[IFLA_AMT_DISCOVERY_IP6];
+
+		/* An IPv4 relay has always ignored IFLA_AMT_DISCOVERY_IP; an
+		 * IPv6 one has no such users and rejects both families.
+		 */
+		if (!disc && data[IFLA_AMT_LOCAL_IP6])
+			disc = data[IFLA_AMT_DISCOVERY_IP];
+		if (disc) {
+			NL_SET_ERR_MSG_ATTR(extack, disc,
+					    "Discovery is only valid in gateway mode");
+			return -EINVAL;
+		}
+		return 0;
+	}
+
+	if (data[IFLA_AMT_LOCAL_IP6] ? !data[IFLA_AMT_DISCOVERY_IP6] :
+				       !data[IFLA_AMT_DISCOVERY_IP]) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Discovery attribute of the local family is required");
+		return -EINVAL;
+	}
+
+	if (data[IFLA_AMT_DISCOVERY_IP] && data[IFLA_AMT_DISCOVERY_IP6]) {
+		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_AMT_DISCOVERY_IP6],
+				    "Discovery IPv4 and IPv6 are mutually exclusive");
 		return -EINVAL;
 	}
 
@@ -4019,13 +4057,25 @@ static int amt_newlink(struct net_device *dev,
 		goto err;
 	}
 
-	amt->local_ip = nla_get_in_addr(data[IFLA_AMT_LOCAL_IP]);
-	if (ipv4_is_loopback(amt->local_ip) ||
-	    ipv4_is_zeronet(amt->local_ip) ||
-	    ipv4_is_multicast(amt->local_ip)) {
-		NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_LOCAL_IP],
-				    "Invalid Local address");
-		goto err;
+	if (data[IFLA_AMT_LOCAL_IP6]) {
+		amt->local_ipv6 = nla_get_in6_addr(data[IFLA_AMT_LOCAL_IP6]);
+		if (ipv6_addr_loopback(&amt->local_ipv6) ||
+		    ipv6_addr_any(&amt->local_ipv6) ||
+		    ipv6_addr_is_multicast(&amt->local_ipv6) ||
+		    ipv6_addr_v4mapped(&amt->local_ipv6)) {
+			NL_SET_ERR_MSG_ATTR(extack, data[IFLA_AMT_LOCAL_IP6],
+					    "Invalid Local IPv6 address");
+			goto err;
+		}
+	} else {
+		amt->local_ip = nla_get_in_addr(data[IFLA_AMT_LOCAL_IP]);
+		if (ipv4_is_loopback(amt->local_ip) ||
+		    ipv4_is_zeronet(amt->local_ip) ||
+		    ipv4_is_multicast(amt->local_ip)) {
+			NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_LOCAL_IP],
+					    "Invalid Local address");
+			goto err;
+		}
 	}
 
 	amt->relay_port = nla_get_be16_default(data[IFLA_AMT_RELAY_PORT],
@@ -4048,24 +4098,35 @@ static int amt_newlink(struct net_device *dev,
 		dev->max_mtu = dev->mtu;
 		dev->min_mtu = ETH_MIN_MTU + amt_hlen(amt);
 	} else {
-		if (!data[IFLA_AMT_DISCOVERY_IP]) {
-			NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_DISCOVERY_IP],
-					    "discovery must be set in gateway mode");
-			goto err;
-		}
 		if (!amt->gw_port) {
 			NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_DISCOVERY_IP],
 					    "gateway port must not be 0");
 			goto err;
 		}
-		WRITE_ONCE(amt->remote_ip, 0);
-		amt->discovery_ip = nla_get_in_addr(data[IFLA_AMT_DISCOVERY_IP]);
-		if (ipv4_is_loopback(amt->discovery_ip) ||
-		    ipv4_is_zeronet(amt->discovery_ip) ||
-		    ipv4_is_multicast(amt->discovery_ip)) {
-			NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_DISCOVERY_IP],
-					    "discovery must be unicast");
-			goto err;
+		if (data[IFLA_AMT_DISCOVERY_IP6]) {
+			struct nlattr *attr = data[IFLA_AMT_DISCOVERY_IP6];
+
+			amt->discovery_ipv6 = nla_get_in6_addr(attr);
+			if (ipv6_addr_loopback(&amt->discovery_ipv6) ||
+			    ipv6_addr_any(&amt->discovery_ipv6) ||
+			    ipv6_addr_is_multicast(&amt->discovery_ipv6) ||
+			    ipv6_addr_v4mapped(&amt->discovery_ipv6)) {
+				NL_SET_ERR_MSG_ATTR(extack, attr,
+						    "discovery must be unicast");
+				goto err;
+			}
+		} else {
+			WRITE_ONCE(amt->remote_ip, 0);
+			amt->discovery_ip =
+				nla_get_in_addr(data[IFLA_AMT_DISCOVERY_IP]);
+			if (ipv4_is_loopback(amt->discovery_ip) ||
+			    ipv4_is_zeronet(amt->discovery_ip) ||
+			    ipv4_is_multicast(amt->discovery_ip)) {
+				NL_SET_ERR_MSG_ATTR(extack,
+						    tb[IFLA_AMT_DISCOVERY_IP],
+						    "discovery must be unicast");
+				goto err;
+			}
 		}
 
 		dev->needed_headroom = amt->stream_dev->needed_headroom +
@@ -4119,7 +4180,25 @@ static size_t amt_get_size(const struct net_device *dev)
 	       nla_total_size(sizeof(__u32)) + /* IFLA_MAX_TUNNELS */
 	       nla_total_size(sizeof(__be32)) + /* IFLA_AMT_DISCOVERY_IP */
 	       nla_total_size(sizeof(__be32)) + /* IFLA_AMT_REMOTE_IP */
-	       nla_total_size(sizeof(__be32)); /* IFLA_AMT_LOCAL_IP */
+	       nla_total_size(sizeof(__be32)) + /* IFLA_AMT_LOCAL_IP */
+	       /* {LOCAL,DISCOVERY,REMOTE}_IP6: sized for both families. */
+	       3 * nla_total_size(sizeof(struct in6_addr));
+}
+
+static int amt_fill_addr6(struct sk_buff *skb, const struct amt_dev *amt)
+{
+	struct in6_addr remote6;
+
+	if (nla_put_in6_addr(skb, IFLA_AMT_LOCAL_IP6, &amt->local_ipv6))
+		return -EMSGSIZE;
+	if (amt->mode == AMT_MODE_GATEWAY &&
+	    nla_put_in6_addr(skb, IFLA_AMT_DISCOVERY_IP6, &amt->discovery_ipv6))
+		return -EMSGSIZE;
+	amt_get_remote_ipv6(amt, &remote6);
+	if (!ipv6_addr_any(&remote6) &&
+	    nla_put_in6_addr(skb, IFLA_AMT_REMOTE_IP6, &remote6))
+		return -EMSGSIZE;
+	return 0;
 }
 
 static int amt_fill_info(struct sk_buff *skb, const struct net_device *dev)
@@ -4136,15 +4215,21 @@ static int amt_fill_info(struct sk_buff *skb, const struct net_device *dev)
 		goto nla_put_failure;
 	if (nla_put_u32(skb, IFLA_AMT_LINK, amt->stream_dev->ifindex))
 		goto nla_put_failure;
-	if (nla_put_in_addr(skb, IFLA_AMT_LOCAL_IP, amt->local_ip))
-		goto nla_put_failure;
-	if (nla_put_in_addr(skb, IFLA_AMT_DISCOVERY_IP, amt->discovery_ip))
-		goto nla_put_failure;
-
-	remote_ip = READ_ONCE(amt->remote_ip);
-	if (remote_ip)
-		if (nla_put_in_addr(skb, IFLA_AMT_REMOTE_IP, remote_ip))
+	if (amt_v6(amt)) {
+		if (amt_fill_addr6(skb, amt))
 			goto nla_put_failure;
+	} else {
+		if (nla_put_in_addr(skb, IFLA_AMT_LOCAL_IP, amt->local_ip))
+			goto nla_put_failure;
+		if (nla_put_in_addr(skb, IFLA_AMT_DISCOVERY_IP,
+				    amt->discovery_ip))
+			goto nla_put_failure;
+
+		remote_ip = READ_ONCE(amt->remote_ip);
+		if (remote_ip)
+			if (nla_put_in_addr(skb, IFLA_AMT_REMOTE_IP, remote_ip))
+				goto nla_put_failure;
+	}
 	if (nla_put_u32(skb, IFLA_AMT_MAX_TUNNELS, amt->max_tunnels))
 		goto nla_put_failure;
 
diff --git a/include/uapi/linux/amt.h b/include/uapi/linux/amt.h
index 2dccff417..5290ece75 100644
--- a/include/uapi/linux/amt.h
+++ b/include/uapi/linux/amt.h
@@ -54,6 +54,19 @@ enum {
 	IFLA_AMT_DISCOVERY_IP,
 	/* This attribute specify number of maximum tunnel. */
 	IFLA_AMT_MAX_TUNNELS,
+	/* This attribute specifies the local IPv6 address. It selects IPv6
+	 * as the outer transport and excludes IFLA_AMT_LOCAL_IP.
+	 */
+	IFLA_AMT_LOCAL_IP6,
+	/* This attribute specifies the IPv6 address of the relay a gateway
+	 * sends its Discovery to. It is the IPv6 form of
+	 * IFLA_AMT_DISCOVERY_IP and needs IFLA_AMT_LOCAL_IP6.
+	 */
+	IFLA_AMT_DISCOVERY_IP6,
+	/* This attribute reports the IPv6 relay address a gateway learned
+	 * from the Relay Advertisement. It is read-only.
+	 */
+	IFLA_AMT_REMOTE_IP6,
 	__IFLA_AMT_MAX,
 };
 
