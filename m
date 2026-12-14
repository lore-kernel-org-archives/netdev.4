Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291317;
	b=XN0F5M0+TTqX4Zj0t+3pfycmjZuBsEWAn2RdEkQ4SfhncWJ55bhNhhOT3Fjw6WPduNGY
	 bj7/DuVKo4kI5nXncthXSU8tu7t0e6gVEcXiKkBHNB99wugRqHNGZY3g71DWABpprrUNV
	 KJm22kLEQXUbNee4eKdU8M6Eu1rK8gbJlkxP76UY9OH49c91OvUPayYSLA+tyLkvQ7iO6
	 RoFTXFRBGwoXciqEI5AKPVSIfRSQvMYST8Zg7hAA03lZaWQ2Urt8IlokOCTNSGsalOSHJ
	 bk1eDDMzTYjdGoerKmy9441Nl5B4RSltf2h/Xsr+VT3J5Q2Ehch7obOLvR2vtNzL5XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuVh7M56IMUr0ETJcYfkS71lxwfulnJ7QlwMBtPl2vI=;
	b=o7k7ZqgFqpzVxK7k/Xn94jUe1tF0gv77qOZAOZewcTyeha7KzXNZlrzrleKnM22Ctlef
	 46GRYhUYFJ135mLbMzPGibKlPjJk6fUNswuOiApdxklrv75QIiKddLC42BbXJBd64mGBe
	 4aciHGUT/cWwZsfuBRtFUMgWApCwvQDxwbO3brE/Zj8QlOxNO2O7g8SPiqvtoRmIgYr4/
	 bDmGp0c0W0cpHvBXhkLWVQtNx3rtP+YWaensoVY0MdYww3nC7Yro178U/hE2IyfN5IC+D
	 jKVQ0ocaPuIeu8kqtmpNWvZwUyGqdSyChO1hmYheKq1Bnrm/8vEEY0US2/h9dWXlemw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="s4tiDF/P";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E53060A3824
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E53060A3824
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=s4tiDF/P
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2dca7d39so165818eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291316; x=1797896116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuVh7M56IMUr0ETJcYfkS71lxwfulnJ7QlwMBtPl2vI=;
        b=s4tiDF/PJ2bMBMjZVqtP1e0x5JvRQe4Zw8XQnYiK/RvmraZYZd8qdNA3vfVNUSSljq
         l+MdF1gW+NZV6Zx9YKmmRfQnw6kr9nDHyzvvqJMM6O7di31SyZIfrwXsSUUwLIGp14u7
         qhcpfN8WYEr2DdACjhljeq+yhqS+Mog6a6OOeiXCYKdTZpRPF3FcR4ZdSFDgoEOnrYGc
         0555nz+j4Q9rm6aeGA5Ra6NphTYVVrtDgIRey3MLW66OL3IWPd75Tp7sO1DDyM2bLMYf
         50FpTmN1dkE/uamtUjqzpsxtzyjO9Uyn/z8jnSgEa684DVmHgn36jm3N86js6obEkqY+
         CQzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291316; x=1797896116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuVh7M56IMUr0ETJcYfkS71lxwfulnJ7QlwMBtPl2vI=;
        b=ULQCOtLlI5DmIcdNGImUZ/Br+4sVc2bsYVg1EXheMvlEU2CYQ01C19iUv67i5edI4p
         JupDCeM4CA1QZ1Q25jl7PPd3v7m0SKArVOAhQZY1LM//RJI4PLO3eiO+pgnfUuejYP1L
         gb2TjRU2R0lUHYvzXTM2oqeIRI97aEVV3p0YAjWclkvAP3ugeU6Xj0fr17fANi4JWSsF
         aheyj7/Q+rX4tT6L4luX+/utjc1KuSTh5YXDWUn9UnjIRmtctNuf4o5KoDPTARuWzTKV
         v/eY+HoUpWOTEtkRLLMvGTcjGW01sa+7f+R+SRbK+I5Iyq4rn6SRwIoad7xc9tvjho5E
         vxZA==
X-Forwarded-Encrypted: i=1; AL+hErGncPeHdbhu6G6pBaZgGlk5URC5zIsK5NYpcKHOMDTjVM+yryjeHFjtK75g9Qi12Q1MPubvsQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRzBx7szllkMIv15uPojywcDba2oE9b8mFZGOFWGQW/kWp4/Zl
	qqQ6M3IpokbglXpVJt7LmjP0qdHbfBgqdqCzcO7AYGBkdIY1hIDE746kq6bjGL2xEcs=
X-Gm-Gg: AZFdTZeHssu3sxkXKvVvROaNheLfL72ktwRtd1exzX2Czs5z+y+EIKab+njHr3kMhVj
	gb5AfXLr+LhU9SvN1VEiRExN9zjECgHtBwq9TwHA52bnyVZDnw6wd4dySCL2qjX86FgJyqiJHbi
	96jtL8IDUn92padr+aX9xu61ZeIn0gB8OUUrCp0aJjcfDYl4Zg3A5QNWaN5IraHyMAm90ihEy3h
	SF7g6F+FwyVHViPJ7PPnPlL/Qaib7Ksm4QR5jviAb0zTybCd5wQE3A3SKTBsqlyoMZTJhiNZCjk
	4t5AE+HJVIDvt+VTfUAS5WDIOdJrV4+wdiUBRypjlXOi/pAgHimKcrPJo+54ixMpD5GOuy1yCCP
	DHsiPX/yfRQpH6zSQ5DgJ6AjCZgBUHTpiC1lRe+s5Ij1bRI13+NLC6qSyrMRoDSHBZka4FW+Vvd
	iMPSBKkLXUITpY24+IEKooCNejU9RGJCiDCBxHdR5EbFgaU7tiFOpwk8lTU5bZxNcrRCnE1aHuo
	mHzZ8fY8qoKg3s086jR/6RrYd7Vvf6A0zjcPpXwH4/xZQ1QrX6YbDlJpFRkvNecUB/97nIm94f6
	wGzJvlyJ+DK5zekbu3l3utNWy5E+ISJcfwKoX0Vq6awFCXMSrf/s5CmoaVTS1gjSAg8tlvhfnTD
	pOtIddKsdazOOln/WeP7JjqyAMkM=
X-Received: by 2002:a05:693c:3b07:b0:381:d92e:ecab with SMTP id 5a478bee46e88-389fc9305b5mr10581493eec.11.1797291315719;
        Mon, 14 Dec 2026 15:35:15 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:14 -0800 (PST)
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
Subject: [PATCH net-next v7 09/12] amt: add netlink attributes for an IPv6 outer transport
Date: Mon, 14 Dec 2026 23:34:51 +0000
Message-ID: <20261214233455.666983-10-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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
index 69e0be4e1..c13814a60 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -4014,6 +4014,7 @@ static void amt_link_setup(struct net_device *dev)
 }
 
 static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
+	[IFLA_AMT_UNSPEC]	= { .strict_start_type = IFLA_AMT_LOCAL_IP6 },
 	[IFLA_AMT_MODE]		= { .type = NLA_U32 },
 	[IFLA_AMT_RELAY_PORT]	= { .type = NLA_U16 },
 	[IFLA_AMT_GATEWAY_PORT]	= { .type = NLA_U16 },
@@ -4022,6 +4023,10 @@ static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
 	[IFLA_AMT_REMOTE_IP]	= { .len = sizeof_field(struct iphdr, daddr) },
 	[IFLA_AMT_DISCOVERY_IP]	= NLA_POLICY_EXACT_LEN(sizeof(__be32)),
 	[IFLA_AMT_MAX_TUNNELS]	= { .type = NLA_U32 },
+	[IFLA_AMT_LOCAL_IP6]	= NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
+	[IFLA_AMT_DISCOVERY_IP6] =
+		NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
+	[IFLA_AMT_REMOTE_IP6]	= { .type = NLA_REJECT },
 };
 
 static int amt_validate(struct nlattr *tb[], struct nlattr *data[],
@@ -4048,16 +4053,49 @@ static int amt_validate(struct nlattr *tb[], struct nlattr *data[],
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
 
@@ -4108,13 +4146,25 @@ static int amt_newlink(struct net_device *dev,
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
@@ -4137,24 +4187,35 @@ static int amt_newlink(struct net_device *dev,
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
@@ -4208,7 +4269,25 @@ static size_t amt_get_size(const struct net_device *dev)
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
@@ -4225,15 +4304,21 @@ static int amt_fill_info(struct sk_buff *skb, const struct net_device *dev)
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
 
