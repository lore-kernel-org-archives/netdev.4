Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974858;
	b=xNt0TCIzTcsWEz+ufMD7cBmyXte+UqThPeullwnQWqKy43Ec3kob9H/aYbrN0MoAwUk3
	 OQhyQRDncsINz/ZlE+2S/SHzibm7FMfu75/X8IsMZfBnvGYKvHM/FZAJtGJ0KkOUBhvQZ
	 6qUv+iyoG24AWaT09OrEwc7r+NbzX8S+8V7uuCB4x5kDCnVacsNeIMGnszyq4n9jQU8JK
	 6iawP2tcMuO8wzjj/DKFnJiPc1agwH05QL53z2SjzVIi1jVvHS/Fcl3g/fQSHMvc1239g
	 hvi5FUasNGY2I2IAL+2D2zFOouNRNRQ3cLKyNxPHpWg/7/awktCsF53VbSx1NfAszkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4/TWFBwde96/qrfSG9Ush2t6WNHxSoPuuVbTLITKNPg=;
	b=L3oTSq9+HDhgt2IHivju1m3JBEayzmqCsP+AsUWXuS81r8mYarKh0tsmgr2Vod3l7CNJ
	 l36c/jXVD0oI+ZprrmcPNMCLMMSQtUkNCBA6DWASFTwuRkXUZbn9xx+tgdHR8RkVA3DD1
	 R2yPPP+HVRDZqitqRhioiYZFsePxSTsMB52SoNDqvhbWfRHSw9ud6VJgnjC+H/IL8Vp9Y
	 HaQTns2E1OBA6DUCcUt8YMppkhc7i0XfsZWwQJjRYYXmNNrthmNbWSXg1SoS11fuzC7j3
	 62qsnwyJoOdK3xK3V2028SYHAnzcUFZ62Mnseg+arNgi+rQwyTHXEHokSGqPw5RtnJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyFqe+1N;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85978606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85978606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyFqe+1N
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so288669f8f.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974856; x=1797579656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4/TWFBwde96/qrfSG9Ush2t6WNHxSoPuuVbTLITKNPg=;
        b=kyFqe+1N24GwjsrxakM2WyJvAKbvtD5H5dRbpdza7DS+/4kva7EAheD6If0ZX/LN7/
         j0vc2XVkelnaugOPFU6deM47lIaJXUfU4ersJgDb1sPO2HeVYmsi+DPDnJf2bssnZIVo
         uGaqUhpRsc8w6HTE6m9nF3AvTer7J9FBfN7V7vnf+gpTmxIurmbA7UMEfMcLXqcCzR7R
         cc07yGBDzvEbi99notIOdtsKUdNWtfX6NpnbrDjHozcrDbqjN+JRH7PiP9FsZMUOgX14
         pEwNVGzEXqfR93yVFixDkFHastrNGiRMaZXZYFqPpLpDsRqVvdBBIOuVAAxr92Ci87sd
         bKbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974856; x=1797579656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4/TWFBwde96/qrfSG9Ush2t6WNHxSoPuuVbTLITKNPg=;
        b=2Y6VYVRPCqLFiyXx8J4AVSeS++Kupv1vrvlARwT5EzkXury0QDaGN8LdtYtsKppQ/b
         TZJ6oS9N5yfzIONQ7PFiLoO3tXgViWYLOi8p/cUk8uZ5mRkgm7Vb5gXHG6ZIMs5d245h
         PNt8KfSgv2LMGsFfpZbFWcfC26/IId9NsE3Kect2zssyNSUi1lLEujf0ARe0IyXoALI4
         2RIK7UC9AZEeZsl4NyrchmiWs6OPbbojzWg+31c/w1qS9BEwRw92Fd5kx9++xMML5iXu
         fK0lql3C3xehq0jJm5+igKz/1DygRuGw2Rg9MCNyvN9e0y3DD2xgXG/D26cL4ZK7sAlj
         +hLQ==
X-Gm-Message-State: AB4q+uHE+d+VzlOchenRkuyxZh7iHvq66cskL0DaAzZHftMo2OPuHA7E
	SGPsmVXd5xO65ruuAe+CgNIYwSYJlaB5jkxxYBYjJ9J0edTeBx7ykidEGeBvsryhp6s=
X-Gm-Gg: AZFdTZcd5QTk3vHBKkqaHDnVL/MdtkPJCfmh50OPq9zHtqhrY1ggNOYl5diE8pWzdpR
	UFp9qwkyukqCPAwaPgvEITjVCY5pODrb8j7lhYgpKpHhLxRcDUj0ADS5w27k04QuRAz1EhAbdRw
	LDiFSp/xJ92JOKSx///UZ+GkRH2bPGJU12iAsL/XKqlA5Z6ap8sVlf+FNymRDjjf2zAyzT61Fsu
	Pi3aQ7AqcYHwg9UG4sZDBRRP2S1jsYCQVwsLlleCUIdhnH5LVLCdl/a69GuCxv6mjtDHZXZsyIe
	bicEjMlKnRZZZajp2UYBEh6CliV5yiquADb0k9OFmPDxt0jNlSz0motvzg507EgvC8Jsgtv40Ro
	5GFQ9Kx23oOGZwhec4IgvyEsseqtHFyhvYRbrBt4Vn8VIII2EJRuPHtJ3SdOvdfQD5SH/WrTF2L
	z8oVKXCLzEvpYDndRhMK3SG+znGuqA50KaZCRQRiNKmmp/zToa15UreHwzZ2Cj12WaW6ZGkZddP
	qX2ctL/AV13cG5NBPT+yXSSlvlUkfEpUcAp6WgWyqp0yPTXvVns2ho9uMvS5cOR0Y9TWtu5Ieua
	4TbWUv50nYy1WTnjlDgHK/G5sjSAh1j4thSnHdy/wU+yu6wBAI9iP9lpLKE=
X-Received: by 2002:a05:6000:4518:b0:4a7:790c:4a56 with SMTP id ffacd0b85a97d-4e33f6ef4d3mr1486030f8f.33.1796974856296;
        Thu, 10 Dec 2026 23:40:56 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it ([151.40.37.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm3678172f8f.11.2026.12.10.23.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:40:55 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: netdev@vger.kernel.org
Cc: Sowmini Varadhan <sowmini.varadhan@oracle.com>,
	Michele Dionisio <michele.dionisio@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC net-next 2/4] net: arp: add sysctl to broadcast replies for link-local addresses
Date: Fri, 11 Dec 2026 08:40:44 +0100
Message-ID: <20261211074049.10123-3-michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211074049.10123-1-michele.dionisio@gmail.com>
References: <20261211074049.10123-1-michele.dionisio@gmail.com>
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

RFC 3927 section 2.5 requires that all ARP packets, replies as well as
requests, that carry a link-local sender IP address are sent using
link-layer broadcast instead of link-layer unicast.  This lets every
host on the link see the claim on the address, which is needed to detect
conflicts after a partition of the link has healed.

Linux broadcasts the ARP requests it sends to resolve a neighbour, but
it always sends the ARP reply for one of its own addresses unicast to
the requester.  (The unicast probes sent to revalidate an existing
neighbour entry are not changed by this patch either.)

Broadcasting every reply would generate unnecessary traffic on networks
that do not use IPv4LL, so add a new per-interface sysctl,
arp_link_answer_broadcast, default 0, to keep the existing behaviour
unless explicitly enabled.  When it is set (conf/all or conf/<iface>,
OR semantics like arp_filter), the reply to an ARP request is sent to
the link-layer broadcast address if the address being answered for is
configured on the receiving interface with scope link.  Addresses of
any other scope are not affected, so the additional traffic is limited
to the addresses that IPv4LL daemons (systemd-networkd, avahi-autoipd,
...) configure with scope link in 169.254.0.0/16.  Proxy ARP replies
are not affected.

The scope is used instead of the 169.254.0.0/16 prefix
(ipv4_is_linklocal_169()) because the prefix alone does not tell an
address claimed by IPv4LL from a static address that happens to be in
that range.  The scope is also what arp_ignore=3 already uses to decide
whether to answer, so no new per-address state is required and no
userspace tool needs to change.

Both the reply to a normal request and the reply to an RFC 5227 style
probe (sender IP 0) use the same helper.

Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
---
 Documentation/networking/ip-sysctl.rst | 20 ++++++++++
 include/linux/inetdevice.h             |  2 +
 include/uapi/linux/ip.h                |  1 +
 net/ipv4/arp.c                         | 53 +++++++++++++++++++++++---
 net/ipv4/devinet.c                     |  4 ++
 5 files changed, 74 insertions(+), 6 deletions(-)

diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
index 0c48c29fbeeb7..0518276972e53 100644
--- a/Documentation/networking/ip-sysctl.rst
+++ b/Documentation/networking/ip-sysctl.rst
@@ -2189,6 +2189,26 @@ arp_ignore - INTEGER
 	The max value from conf/{all,interface}/arp_ignore is used
 	when ARP request is received on the {interface}
 
+arp_link_answer_broadcast - BOOLEAN
+	RFC 3927 section 2.5 requires ARP packets carrying a link-local
+	(169.254.0.0/16) sender address to be sent as link-layer broadcast,
+	including ARP replies.  By default Linux answers ARP requests with a
+	unicast reply addressed to the requester.
+
+	 ==  ==========================================================
+	  0  (default): reply unicast to the requester
+	  1  Send the ARP reply as link-layer broadcast when the address
+	     being answered for is configured on the receiving interface
+	     with scope link (as set by IPv4LL daemons for
+	     169.254.0.0/16).  Replies for addresses with any other
+	     scope are not affected.
+	 ==  ==========================================================
+
+	Proxy ARP replies are not affected.
+
+	conf/{all,interface}/arp_link_answer_broadcast is used (logical OR)
+	when an ARP request is received on {interface}.
+
 arp_notify - BOOLEAN
 	Define mode for notification of address and device changes.
 
diff --git a/include/linux/inetdevice.h b/include/linux/inetdevice.h
index 6032eea2539a6..381ef174cc5de 100644
--- a/include/linux/inetdevice.h
+++ b/include/linux/inetdevice.h
@@ -139,6 +139,8 @@ static inline void ipv4_devconf_setall(struct in_device *in_dev)
 #define IN_DEV_ARP_NOTIFY(in_dev)	IN_DEV_MAXCONF((in_dev), ARP_NOTIFY)
 #define IN_DEV_ARP_EVICT_NOCARRIER(in_dev) IN_DEV_ANDCONF((in_dev), \
 							  ARP_EVICT_NOCARRIER)
+#define IN_DEV_ARP_LINK_ANSWER_BROADCAST(in_dev) \
+	IN_DEV_ORCONF((in_dev), ARP_LINK_ANSWER_BROADCAST)
 
 struct in_ifaddr {
 	struct hlist_node	addr_lst;
diff --git a/include/uapi/linux/ip.h b/include/uapi/linux/ip.h
index 5bd7ce934d746..4ca9878ca7eda 100644
--- a/include/uapi/linux/ip.h
+++ b/include/uapi/linux/ip.h
@@ -189,6 +189,7 @@ enum
 	IPV4_DEVCONF_DROP_GRATUITOUS_ARP,
 	IPV4_DEVCONF_BC_FORWARDING,
 	IPV4_DEVCONF_ARP_EVICT_NOCARRIER,
+	IPV4_DEVCONF_ARP_LINK_ANSWER_BROADCAST,
 	__IPV4_DEVCONF_MAX
 };
 
diff --git a/net/ipv4/arp.c b/net/ipv4/arp.c
index 26f6c2b3b7f3e..61f694a151dc4 100644
--- a/net/ipv4/arp.c
+++ b/net/ipv4/arp.c
@@ -714,6 +714,50 @@ static bool arp_bcast_reply_for_dev(const struct net_device *dev,
 	       !memcmp(tha, dev->dev_addr, dev->addr_len);
 }
 
+/*
+ * Whether the ARP reply for one of our own addresses must be sent as
+ * link-layer broadcast: arp_link_answer_broadcast is enabled and the
+ * address being answered for is configured on this device with scope
+ * link, which is how IPv4LL daemons configure 169.254/16.
+ */
+static bool arp_link_answer_broadcast(const struct net_device *dev,
+				      const struct in_device *in_dev,
+				      __be32 tip)
+{
+	const struct in_ifaddr *ifa;
+
+	if (!IN_DEV_ARP_LINK_ANSWER_BROADCAST(in_dev) ||
+	    !(dev->flags & IFF_BROADCAST))
+		return false;
+
+	in_dev_for_each_ifa_rcu(ifa, in_dev) {
+		if (ifa->ifa_local == tip)
+			return ifa->ifa_scope == RT_SCOPE_LINK;
+	}
+
+	return false;
+}
+
+/*
+ * Send the ARP reply for one of our own addresses.  RFC 3927 section 2.5
+ * requires ARP replies carrying a link-local sender address to be sent as
+ * link-layer broadcast.  Linux historically replies unicast to the
+ * requester; keep that unless arp_link_answer_broadcast() says otherwise.
+ */
+static void arp_send_reply(struct net_device *dev,
+			   const struct in_device *in_dev,
+			   __be32 sip, __be32 tip, const unsigned char *sha,
+			   struct dst_entry *reply_dst)
+{
+	const unsigned char *dest_hw = sha;
+
+	if (arp_link_answer_broadcast(dev, in_dev, tip))
+		dest_hw = dev->broadcast;
+
+	arp_send_dst(ARPOP_REPLY, ETH_P_ARP, sip, dev, tip, dest_hw,
+		     dev->dev_addr, sha, reply_dst);
+}
+
 /*
  *	Process an arp request.
  */
@@ -851,8 +895,7 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 		if (arp->ar_op == htons(ARPOP_REQUEST) &&
 		    inet_addr_type_dev_table(net, dev, tip) == RTN_LOCAL &&
 		    !arp_ignore(in_dev, sip, tip))
-			arp_send_dst(ARPOP_REPLY, ETH_P_ARP, sip, dev, tip,
-				     sha, dev->dev_addr, sha, reply_dst);
+			arp_send_reply(dev, in_dev, sip, tip, sha, reply_dst);
 		goto out_consume_skb;
 	}
 
@@ -871,10 +914,8 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 			if (!dont_send) {
 				n = neigh_event_ns(tbl, sha, &sip, dev);
 				if (n) {
-					arp_send_dst(ARPOP_REPLY, ETH_P_ARP,
-						     sip, dev, tip, sha,
-						     dev->dev_addr, sha,
-						     reply_dst);
+					arp_send_reply(dev, in_dev, sip, tip,
+						       sha, reply_dst);
 					neigh_release(n);
 				}
 			}
diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
index 1e9d988849c9e..ebed0b5de8f8e 100644
--- a/net/ipv4/devinet.c
+++ b/net/ipv4/devinet.c
@@ -2089,6 +2089,8 @@ static const struct nla_policy inet_devconf_policy[IPV4_DEVCONF_MAX + 1] = {
 		NLA_POLICY_RANGE(NLA_U32, 0, 1),
 	[IPV4_DEVCONF_DROP_GRATUITOUS_ARP] = NLA_POLICY_RANGE(NLA_U32, 0, 1),
 	[IPV4_DEVCONF_ARP_EVICT_NOCARRIER] = NLA_POLICY_RANGE(NLA_U32, 0, 1),
+	[IPV4_DEVCONF_ARP_LINK_ANSWER_BROADCAST] =
+		NLA_POLICY_RANGE(NLA_U32, 0, 1),
 };
 
 static int inet_validate_link_af(const struct net_device *dev,
@@ -2690,6 +2692,8 @@ static struct devinet_sysctl_table {
 		DEVINET_SYSCTL_RW_ENTRY(ARP_NOTIFY, "arp_notify"),
 		DEVINET_SYSCTL_RW_ENTRY(ARP_EVICT_NOCARRIER,
 					"arp_evict_nocarrier"),
+		DEVINET_SYSCTL_RW_ENTRY(ARP_LINK_ANSWER_BROADCAST,
+					"arp_link_answer_broadcast"),
 		DEVINET_SYSCTL_RW_ENTRY(PROXY_ARP_PVLAN, "proxy_arp_pvlan"),
 		DEVINET_SYSCTL_RW_ENTRY(FORCE_IGMP_VERSION,
 					"force_igmp_version"),
