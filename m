Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679657;
	b=C2Br/ncUrWR4c7UZWcb5Z6LE4OI6uulJW6gVbF5i0LApaNe2Bc/QwJjFWRMfN3DdWtVL
	 +fLMY1wEyPw0UQM4jVKMQgPqwm/zyIyRI/Z7GT8o8ZyjXM2a2T7KOAz1GD7Ew7qbxjmzS
	 3Vb+5ikS0acmIGfvjOTzf1Zxp9aRfadim8Qc+ti1Wx7fPLxrkiNRQB08zcrg9UWvop7jh
	 VgCOgV3sliN0kwWpYLkj0ZpAcbB5mT2t2T9wS2Z7uvIZ8eKQgslEJKpNMB3tUgutypS3I
	 PqzQS4CTJM8+5tapz/AqggOY6msOGBjqxs7pv5YIeZ22e37aY4FIV21fsWh9mSx3t+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N/d71MbiMMJRt1Uf94R3JT4HBWbA/riQ8MiL4jkfo8Y=;
	b=w0daBxj1APY7O6XCgXjTVY9ZzKw/NZZBa0pIrl/J54MYwKcT3sSXYfXPE4ydAxxP7Rlc
	 cIOxDIyZk7xLJZkNRPe/Cr01GCF72sylfoi5EqEDqkyIbek2GuWTfk7WR+fqW/ubQRVgF
	 sXJJj0nrwKtYVxBJMLEdqzWlcGG8v1Ocg1qUqCF/plX6AEfHWwtcg0xS53Z4HLRYaSiFJ
	 62ANuL9f/AUVpnMB+88GbIx9B1igDqVQFtAv8fVi3f1rPPqG72GIDzIUsKPiWtcE7SuIn
	 EWe8WVcS4lyMWQELmkJzGqzwbmoQ/JLs6PnWboPIiuHin8oe1ic3oazN2V2kGVJkqCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aL7SLW2f;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2380C606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2380C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aL7SLW2f
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5235be7be9so396204266b.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 03:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679655; x=1798284455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/d71MbiMMJRt1Uf94R3JT4HBWbA/riQ8MiL4jkfo8Y=;
        b=aL7SLW2fokv+NiNdQCWovTFAUebGdZMZ88jmQ53SF0dY4ZFUOmlnWXZdh8YJJEidlr
         VJPmGNGOByCmK/u9Wj+MoA0qa+wuWf/aq6CNEkr9KtRpqYMVUIom1T4VXfRMIN88ATz8
         oSmh5KCGzkVe5EHus1SCDEdsLZjpbdnXpC00aygGP+amhWSZCDm4uO7UZEM+65NNNuYo
         DGm+pArG+rtriZF/xi9ox52ySOC/l2nCP4AJXsalEDLGnFVjqIZv179QtsydcFhECzHO
         ZAByo13XTmS8r0BmRG0r4gCFHaiwuGMeDLCSWwL9/yCFRFEvGfu2hib7gUKhkq+oIwOq
         qgdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679655; x=1798284455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/d71MbiMMJRt1Uf94R3JT4HBWbA/riQ8MiL4jkfo8Y=;
        b=zmUH9efEWlNMW2DZL/r4lOUopkYK7IEsKmsE+jNpvzUyngHHO1JJLyLJLYnp8UgKQn
         dBIABVDnV4H1D8IiVwsTOxaKAWcIyV25V3R3uY3VV1G2JNEqtNfCRsC1EiVpwxGbKx0g
         tjYOynqLMAj5Z+zEgirZZss0S1Bkd1U/XJOwjrCMntMYwYhaRg1ahWerUzQaDjKvg6x/
         Kyfe9IJsPvvfLHVFO2Dll+0J+X0jZFv5xAM87D4ysmZ9gdtFfbvuERbed7I61yB0vVI5
         henE1w4a5bIcKVcjmc7Brdu9Mo/3mjYoT4aRKNc+OYZwviYkMJDvAW5PBhYPZmEC2hHd
         1kLA==
X-Forwarded-Encrypted: i=1; AL+hErF1eBvOeDv0Vx6TeUXLZb8vpQhTD9Y9SusH53dcb2JrRaW+c5h+Lhbm2uUodCssPCrah9Mcjbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1j4KXwEvUbWK2gIwxXF5lrMOLBkiWpO5YuLm1exCgPB747Kd6
	MS2tBwIZpr57Nlun5DvwVHbXrG0s4HNC23OWDwKdQDrOP7MpvL2O0hgCatz4JaX90KH491ZS9jo
	5+6UJcr0X
X-Gm-Gg: AZFdTZem84s+M2CiEB+VlSL+A/73bmLBO/eBmaqa/Zoc3mDo9RFQFVUfH4+JWtv3Fht
	AX68Xkf3coHQ02zdK0U5ga7yr2LqUtPAqPT0XhdA8+X6PaJ06fczMxIhBkm8FzfmSnsFJ9Y+sxB
	y05AYXVXdJP0hw2FgqfgYcm/UszmNWkdYCUlc7DfRQWQ0HJri5k6Hu/d57Pne/021L5S9p2YebJ
	NnxS1HuZEy6qTER/QDMd57i8AgdCcqUuKJMUpWvxr91BGEm5Amaoj3X4fJ1MnqR/rqE8fbXuwHY
	ZwyAiNNMkeqK3caCUgYkXlNdwGLDGk500g2WGcpoBt6l8Ztt2QKTMuuzOGmcQ9nobzpMZNvcbcb
	1MzjetGmL43n4BBQ9Niv2o0Ls8CvRRIZiSUkB8pg9BZ1K1uxNfWF1lJEYj0OjD8IPmw44cpT7OL
	D4JcHN0NFbTr3+nDl+fcoCqdYhx6cDIdNtk+lKn3jubxq0E02f8TZmENaVmJTNyY7AseV8Iqtzr
	2c+n6OiRLID19RlNOa60Qa5r27HaEtYJz0Xux96A0WWhca0Ln3xVdubd9wuPKwNj6GV7iv8d0r0
	4Qdr4v5Cp0IkMg8Bz/0eURc84LnCcCQU+TIpK9i/Txr/CmoB4v3JGc/eTKByRoof+wakJdEdE2j
	x81QwnxYMOT6RyLJhxsnR09r9uNQXgnEXOxuas13vmdOpycLLSosTGpO0WDLUnyxbwvmq9W48dQ
	bhYAuTo6e0xK2gQqlgzsCuuhIARth1H6ubJEkf0JSBQ3cC1jfuA0HLneMLV0D+YyCwZNn3FM5sM
	L98D6hL9T1UIdvsigHVMUM0GQ0zVvLLoIhlz2qtUnqu9gL2PdO4MjLrv7O+CGSbxIWdsO2P7ZKc
	NfKBL5rggqghl+xS2yn7qd+lX2dnkkla4Q==
X-Received: by 2002:a17:906:f51e:b0:c55:8a32:26ec with SMTP id a640c23a62f3a-c599c7a8415mr69618866b.49.1797679655559;
        Sat, 19 Dec 2026 03:27:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de47sm33560566b.70.2026.12.19.03.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:27:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Eric Woudstra <ericwouds@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Gleb Pesin <dormancygrace@gmail.com>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v12 2/3] netfilter: flowtable: tear down direct xmit flows when the fdb entry moves
Date: Sat, 19 Dec 2026 12:27:29 +0100
Message-ID: <20261219112730.2589380-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219112730.2589380-1-julius@bairaktaris.de>
References: <20261219112730.2589380-1-julius@bairaktaris.de>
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

From: Pablo Neira Ayuso <pablo@netfilter.org>

A direct xmit flow that reaches a bridge port keeps sending to that port
when the host moves to another port of the bridge, and packets from the
other side keep the flow from timing out.

The gc now checks the fdb entry after nf_flow_dst_check_gc(), through
nf_br_utils_hook, and tears the flow down when the entry points to
another port. An entry that aged out does not tear it down, because
offloaded packets do not refresh it. The check runs on every gc pass,
not only once out.stale has expired: that period paces the neighbour
probes, while a roaming host has to leave the old port at the next pass.

One possibility to address this issue is to subscribe to
SWITCHDEV_FDB_DEL_TO_DEVICE event notifications, however, this requires
iterating over the whole flowtable whenever a fdb entry is removed.

The bridge port is found from out.ifidx through the vlan devices that
the forward path has below the port. The flow keeps the vid the forward
path looked the fdb entry up in: a vlan that leaves the port untagged
is in neither encap stack. The vids and the bits for a second bridge
take the four bytes after out.stale, so struct flow_offload_tuple stays
128 bytes and struct flow_offload 312 bytes on x86_64.

The flow is also torn down when the port no longer forwards in that
vid, where the bridge would no longer deliver either: the port left the
forwarding state, the vlan left the port, or vlan filtering was turned
on or off.

With two bridges on the path (a third does not fit in the
NET_DEVICE_PATH_STACK_MAX entries of a forward path), the gc goes up from
the inner bridge through the vlan devices between them to
the port of the outer one and checks its entry as well. This is a vlan
device of one bridge that is a port of another: br1.100 is a port of
br0, which has the router address, and the host moves from a port of
br1 to a port of br0. Only br0's entry changes; br1's still points to
the old port until it ages out.

Neigh xmit flows need no fdb check: a forward path that crosses a bridge
always makes the flow direct xmit, and a failed walk is not offloaded.

Reported-by: Eric Woudstra <ericwouds@gmail.com>
Link: https://lore.kernel.org/netfilter-devel/20250925182623.114045-1-ericwouds@gmail.com/
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
[julius@bairaktaris.de: find the bridge port below the vlan devices of the
 path, keep the vid of the fdb lookup, keep a flow whose entry aged out,
 check that the port forwards the vid, check both bridges of a stacked
 path, follow struct net_bridge_dst, build br_nf_utils.o only with the
 flowtable, call nf_flow_dst_check_gc()]
Link: https://lore.kernel.org/netfilter-devel/20261014210256.1573072-1-pablo@netfilter.org/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 include/linux/netfilter.h             |  7 +++
 include/net/netfilter/nf_flow_table.h | 21 ++++++++-
 net/bridge/Makefile                   |  2 +
 net/bridge/br.c                       |  2 +
 net/bridge/br_nf_utils.c              | 35 ++++++++++++++
 net/bridge/br_private.h               | 13 +++++
 net/netfilter/core.c                  |  3 ++
 net/netfilter/nf_flow_table_core.c    | 68 ++++++++++++++++++++++++++-
 net/netfilter/nf_flow_table_path.c    | 27 ++++++++++-
 9 files changed, 173 insertions(+), 5 deletions(-)
 create mode 100644 net/bridge/br_nf_utils.c

diff --git a/include/linux/netfilter.h b/include/linux/netfilter.h
index e99afc1414cd3..be85d8f68b452 100644
--- a/include/linux/netfilter.h
+++ b/include/linux/netfilter.h
@@ -67,6 +67,13 @@ static inline void nf_inet_addr_mask(const union nf_inet_addr *a1,
 #endif
 }
 
+struct nf_br_utils {
+	bool (*fdb_valid_dst)(const struct net_device *dev,
+			      const unsigned char *addr, u16 vid);
+};
+
+extern const struct nf_br_utils __rcu *nf_br_utils_hook;
+
 int netfilter_init(void);
 
 struct sk_buff;
diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 40b0558c227ef..20a0ce748afb7 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -121,6 +121,19 @@ struct flow_offload_tunnel {
 	u8	encap_proto;
 };
 
+/* The vid of the fdb lookup and, with two bridges on the path, the vid of the
+ * outer one and how to reach its port from the inner bridge.
+ */
+struct flow_offload_br {
+	u32				vid:12,
+					outer_vid:12,
+					outer:1,
+					link_vlans:2,
+					link_untag:1,
+					link_8021ad:1,
+					inner_tag:1;
+};
+
 struct flow_offload_tuple {
 	union {
 		struct in_addr		src_v4;
@@ -153,6 +166,8 @@ struct flow_offload_tuple {
 					xmit_type:3,
 					encap_num:2,
 					needs_gso_segment:1,
+					bridge_path:1,
+					port_vlans:2,
 					tun_num:2,
 					in_vlan_ingress:2;
 	u16				mtu;
@@ -165,6 +180,7 @@ struct flow_offload_tuple {
 			u8		h_source[ETH_ALEN];
 			u8		h_dest[ETH_ALEN];
 			u32		stale;
+			struct flow_offload_br br;
 		} out;
 		struct {
 			u32		iifidx;
@@ -232,7 +248,10 @@ struct nf_flow_route {
 			u32			hw_ifindex;
 			u8			h_source[ETH_ALEN];
 			u8			h_dest[ETH_ALEN];
-			u8			needs_gso_segment:1;
+			struct flow_offload_br	br;
+			u8			needs_gso_segment:1,
+						bridge_path:1,
+						port_vlans:2;
 		} out;
 		enum flow_offload_xmit_type	xmit_type;
 	} tuple[FLOW_OFFLOAD_DIR_MAX];
diff --git a/net/bridge/Makefile b/net/bridge/Makefile
index 1203dc19e15c9..fc53c332246de 100644
--- a/net/bridge/Makefile
+++ b/net/bridge/Makefile
@@ -14,6 +14,8 @@ bridge-$(CONFIG_SYSFS) += br_sysfs_if.o br_sysfs_br.o
 
 bridge-$(subst m,y,$(CONFIG_BRIDGE_NETFILTER)) += br_nf_core.o
 
+bridge-$(subst m,y,$(CONFIG_NF_FLOW_TABLE)) += br_nf_utils.o
+
 br_netfilter-y := br_netfilter_hooks.o
 br_netfilter-$(subst m,y,$(CONFIG_IPV6)) += br_netfilter_ipv6.o
 obj-$(CONFIG_BRIDGE_NETFILTER) += br_netfilter.o
diff --git a/net/bridge/br.c b/net/bridge/br.c
index 76feb286acab0..65416673adcf6 100644
--- a/net/bridge/br.c
+++ b/net/bridge/br.c
@@ -458,6 +458,7 @@ static int __init br_init(void)
 		goto err_out6;
 
 	brioctl_set(br_ioctl_stub);
+	br_nf_utils_init();
 
 #if IS_MODULE(CONFIG_BRIDGE_NETFILTER)
 	pr_info("bridge: filtering via arp/ip/ip6tables is no longer available "
@@ -486,6 +487,7 @@ static int __init br_init(void)
 
 static void __exit br_deinit(void)
 {
+	br_nf_utils_fini();
 	stp_proto_unregister(&br_stp_proto);
 	br_netlink_fini();
 	unregister_switchdev_blocking_notifier(&br_switchdev_blocking_notifier);
diff --git a/net/bridge/br_nf_utils.c b/net/bridge/br_nf_utils.c
new file mode 100644
index 0000000000000..c9a7c94d301c8
--- /dev/null
+++ b/net/bridge/br_nf_utils.c
@@ -0,0 +1,35 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/netdevice.h>
+#include <linux/netfilter.h>
+
+#include "br_private.h"
+
+static bool nf_br_fdb_valid_dst(const struct net_device *dev,
+				const unsigned char *addr, u16 vid)
+{
+	const struct net_bridge_fdb_entry *f;
+	const struct net_bridge_port *p;
+
+	p = br_port_get_check_rcu(dev);
+	if (!p || !br_port_forwards(p, vid))
+		return false;
+
+	/* Offloaded packets do not refresh the entry, it can age out. */
+	f = br_fdb_find_rcu(p->br, addr, vid);
+
+	return !f || br_fdb_dst_port(f) == p;
+}
+
+static const struct nf_br_utils nf_br_utils = {
+	.fdb_valid_dst	= nf_br_fdb_valid_dst,
+};
+
+void br_nf_utils_init(void)
+{
+	rcu_assign_pointer(nf_br_utils_hook, &nf_br_utils);
+}
+
+void br_nf_utils_fini(void)
+{
+	RCU_INIT_POINTER(nf_br_utils_hook, NULL);
+}
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 6e184fdf0f552..1fc3c44c4bdf7 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -2169,6 +2169,19 @@ struct nf_br_ops {
 };
 extern const struct nf_br_ops __rcu *nf_br_ops;
 
+#if IS_ENABLED(CONFIG_NF_FLOW_TABLE)
+void br_nf_utils_init(void);
+void br_nf_utils_fini(void);
+#else
+static inline void br_nf_utils_init(void)
+{
+}
+
+static inline void br_nf_utils_fini(void)
+{
+}
+#endif
+
 /* br_netfilter.c */
 #if IS_ENABLED(CONFIG_BRIDGE_NETFILTER)
 int br_nf_core_init(void);
diff --git a/net/netfilter/core.c b/net/netfilter/core.c
index 44c856c1e621c..92e9852c80c0c 100644
--- a/net/netfilter/core.c
+++ b/net/netfilter/core.c
@@ -814,6 +814,9 @@ static struct pernet_operations netfilter_net_ops = {
 	.exit = netfilter_net_exit,
 };
 
+const struct nf_br_utils __rcu *nf_br_utils_hook;
+EXPORT_SYMBOL_GPL(nf_br_utils_hook);
+
 int __init netfilter_init(void)
 {
 	int ret;
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 20ab0b7b1c316..576919c60d526 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -6,6 +6,7 @@
 #include <linux/rhashtable.h>
 #include <linux/netdevice.h>
 #include <linux/etherdevice.h>
+#include <linux/if_vlan.h>
 #include <net/ip.h>
 #include <net/ip6_route.h>
 #include <net/ip_tunnels.h>
@@ -143,6 +144,9 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 		memcpy(flow_tuple->out.h_source, route->tuple[dir].out.h_source,
 		       ETH_ALEN);
 		flow_tuple->out.ifidx = route->tuple[dir].out.ifindex;
+		flow_tuple->bridge_path = route->tuple[dir].out.bridge_path;
+		flow_tuple->out.br = route->tuple[dir].out.br;
+		flow_tuple->port_vlans = route->tuple[dir].out.port_vlans;
 		break;
 	case FLOW_OFFLOAD_XMIT_NEIGH:
 		memcpy(flow_tuple->out.h_dest,
@@ -684,6 +688,64 @@ static inline bool nf_flow_dst_check_gc(struct flow_offload *flow, int dir)
 	return false;
 }
 
+static bool nf_flow_dst_valid(struct nf_flowtable *flow_table,
+			      struct flow_offload *flow, int dir)
+{
+	struct flow_offload_tuple *other = &flow->tuplehash[!dir].tuple;
+	struct flow_offload_tuple *tuple = &flow->tuplehash[dir].tuple;
+	struct net *net = read_pnet(&flow_table->net);
+	const struct flow_offload_br *br = &tuple->out.br;
+	const struct nf_br_utils *br_utils;
+	struct net_device *dev;
+	bool valid = true;
+	__be16 proto;
+	int i, n;
+
+	if (!nf_flow_dst_check_gc(flow, dir))
+		return false;
+
+	if (!tuple->bridge_path)
+		return true;
+
+	rcu_read_lock();
+	br_utils = rcu_dereference(nf_br_utils_hook);
+	if (!br_utils)
+		goto out;
+
+	dev = dev_get_by_index_rcu(net, tuple->out.ifidx);
+	for (i = 0; dev && i < tuple->port_vlans; i++)
+		dev = __vlan_find_dev_deep_rcu(dev, other->encap[i].proto,
+					       other->encap[i].id);
+
+	valid = dev && br_utils->fdb_valid_dst(dev, tuple->out.h_dest,
+					       br->vid);
+	if (!valid || !br->outer)
+		goto out;
+
+	/* Up from the inner bridge through the vlan devices to the port of
+	 * the outer one. A link vlan the inner bridge untags is not in the
+	 * encap stack, its vid is the inner bridge vid.
+	 */
+	dev = netdev_master_upper_dev_get_rcu(dev);
+	if (dev && br->link_untag) {
+		proto = br->link_8021ad ? htons(ETH_P_8021AD) :
+					  htons(ETH_P_8021Q);
+		dev = __vlan_find_dev_deep_rcu(dev, proto, br->vid);
+	}
+	i += br->inner_tag;
+	n = i + br->link_vlans - br->link_untag;
+	for (; dev && i < n; i++)
+		dev = __vlan_find_dev_deep_rcu(dev, other->encap[i].proto,
+					       other->encap[i].id);
+
+	valid = dev && br_utils->fdb_valid_dst(dev, tuple->out.h_dest,
+					       br->outer_vid);
+out:
+	rcu_read_unlock();
+
+	return valid;
+}
+
 static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 				    struct flow_offload *flow, void *data)
 {
@@ -696,8 +758,10 @@ static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 	if (!teardown) {
 		if (nf_flow_has_expired(flow) ||
 		    nf_ct_is_dying(flow->ct) ||
-		    !nf_flow_dst_check_gc(flow, FLOW_OFFLOAD_DIR_ORIGINAL) ||
-		    !nf_flow_dst_check_gc(flow, FLOW_OFFLOAD_DIR_REPLY) ||
+		    !nf_flow_dst_valid(flow_table, flow,
+				       FLOW_OFFLOAD_DIR_ORIGINAL) ||
+		    !nf_flow_dst_valid(flow_table, flow,
+				       FLOW_OFFLOAD_DIR_REPLY) ||
 		    nf_flow_custom_gc(flow_table, flow)) {
 			flow_offload_teardown(flow);
 			teardown = true;
diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index be120f026f90a..9da522bce2087 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -104,7 +104,10 @@ struct nft_forward_info {
 	u8 ingress_vlans;
 	u8 h_source[ETH_ALEN];
 	u8 h_dest[ETH_ALEN];
-	bool needs_gso_segment;
+	struct flow_offload_br br;
+	u8 needs_gso_segment:1,
+	   bridge_path:1,
+	   port_vlans:2;
 	enum flow_offload_xmit_type xmit_type;
 };
 
@@ -115,8 +118,9 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 			     struct nft_forward_info *info,
 			     unsigned char *ha, struct nft_flowtable *ft)
 {
+	struct flow_offload_br *br = &info->br;
 	const struct net_device_path *path;
-	int i;
+	int i, n;
 
 	memcpy(info->h_dest, ha, ETH_ALEN);
 
@@ -163,6 +167,8 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				info->encap[info->num_encaps].proto =
 					path->encap.proto;
 				info->num_encaps++;
+				if (info->bridge_path)
+					info->port_vlans++;
 			}
 			if (path->type == DEV_PATH_PPPOE) {
 				memcpy(info->h_dest, path->encap.h_dest, ETH_ALEN);
@@ -174,6 +180,7 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 			if (is_zero_ether_addr(info->h_source))
 				memcpy(info->h_source, path->dev->dev_addr, ETH_ALEN);
 
+			n = info->num_encaps;
 			switch (path->bridge.vlan_mode) {
 			case DEV_PATH_BR_VLAN_UNTAG_HW:
 				if (info->num_encaps == 0)
@@ -198,6 +205,19 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 			case DEV_PATH_BR_VLAN_KEEP:
 				break;
 			}
+			if (info->bridge_path) {
+				br->outer = 1;
+				br->outer_vid = br->vid;
+				br->link_vlans = info->port_vlans;
+				br->link_untag = path->bridge.vlan_mode ==
+						 DEV_PATH_BR_VLAN_UNTAG;
+				br->link_8021ad = path->bridge.vlan_proto ==
+						  htons(ETH_P_8021AD);
+				br->inner_tag = info->num_encaps > n;
+			}
+			info->bridge_path = 1;
+			br->vid = path->bridge.vlan_id;
+			info->port_vlans = 0;
 			info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
 			break;
 		default:
@@ -283,6 +303,9 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 	if (info.xmit_type == FLOW_OFFLOAD_XMIT_DIRECT) {
 		memcpy(route->tuple[dir].out.h_source, info.h_source, ETH_ALEN);
 		memcpy(route->tuple[dir].out.h_dest, info.h_dest, ETH_ALEN);
+		route->tuple[dir].out.bridge_path = info.bridge_path;
+		route->tuple[dir].out.br = info.br;
+		route->tuple[dir].out.port_vlans = info.port_vlans;
 		route->tuple[dir].xmit_type = info.xmit_type;
 	} else if (info.xmit_type == FLOW_OFFLOAD_XMIT_NEIGH) {
 		memcpy(route->tuple[dir].out.h_dest, info.h_dest, ETH_ALEN);
-- 
2.53.0

