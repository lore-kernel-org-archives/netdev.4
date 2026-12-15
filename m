Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325872;
	b=eRj0SxJ06gOvqLppMWdJGXyOjokPhP4bYuTl44GJsr+nSoKq8YDeZ/cj0bHQsv5DaCvq
	 /egohplb6l9HRK5Jg3pGoV+ujr9a5Cn8RWLUnItbYOCjpzXZQx3vm00qpOjTf+ofpD/TV
	 wTVAr7UX/9xRnw5irQnRIKErJdctbp8J1GD4gPIgAzFkqegWuxEaEeB9IS9ls/TnyrqbR
	 mfNxV7PwdG9m9T4so0NiwOLS+y0ARZxmHyn7CVeuQpPrl2yzwVQfKhRPlHxJgF+3FvkB3
	 EKUpdcyalAtMr1uYIFJptuVP8jF9NP5Q8V5Sgy/Af0zNRJitaaLdQUkaKKabXcT4Kbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325872;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=jgbIlYO3XVtmINM0jbgt8ELFSkrCyrl6h262oMvODco=;
	b=ZsAQO6g4/Jebvp5N0d015Xb/TrFSkdd2AdjuzCf2ii6n/SkhZV0PcFFuHQlvb3q7f1eP
	 eIzsmDY/cvRNIfAtpP25XufXf7gDcNblaJunfh13wFiQV3+2219tynsULjwECyhea51ik
	 FN637fxN5/eG6vyEBJwz2eS8YK12kwgd20h0xKYd6KPI9H1JfMtkxIWpsckbkvyLKOu4n
	 XXF9kaFGCVP+DP9uoJugSlo9hr7pUKWJoaYSAnWAn6JmlMXbrI+SVoYlIx1al0/8MGfQx
	 BGOEAfeC+OEoCypOVfqeL/PbqI/jeFTqCKZjsoKR/a6LaBVHPs9cPUzcU8M51kKXZ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=rYylz+vD;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFD6606A326
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFD6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=rYylz+vD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797325871; x=1828861871;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=Yf2GIn0lApuIZwtzUPpDn2vmYDigqD5ysuoafq1EBiE=;
  b=rYylz+vDMyxZ90doyIpIqbN+rKZ8EvFp6ABXWUn+OmNNSU6i/jWDim+9
   rnW4DHPU2dhUrlbUgjLSOp/Z6JWaLnKCjxENIvD/RhboT7w7DwksqX3kl
   BoUINeg1quvBb0h4M9SZFwbtgSnh7SGr+/Lzq9zpL1qqrR2cn5ich+o8u
   acVY17hkhsOu7UNrgttHwH2UGjUBQkT1ZRL0R/jcz9bSAaLFe+1MVSrsz
   p8z/1tmCxa0XM9I5XgXOrOW4WuPfOGnX1DCSKwIbXQdiEheZRAthfNOhe
   vXBuMc9nmrqyVo6WRm4r1OnLJIO8isDYH+8L+9i+wfzCPe9eZlnpE1RAn
   A==;
X-CSE-ConnectionGUID: RjRb2UGGRDecWSwEJ8/9/A==
X-CSE-MsgGUID: tc0CRiHVQ0Sc7S3ip37DEA==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="68129989"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 02:11:10 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 02:11:10 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 02:11:07 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Tue, 15 Dec 2026 10:10:09 +0100
Subject: [PATCH net-next v3 08/10] net: sparx5: track IPv4 and IPv6 FIB
 entries
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261215-sparx5-l3-fib-tracking-v3-8-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Horatiu Vultur
	<horatiu.vultur@microchip.com>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev

Register a FIB notifier and keep a software copy of the routes the
hardware may later offload. Each route is tracked as a FIB entry, keyed
by prefix, prefix length and table, holding a reference to the kernel
fib_info, or for IPv6 to every sibling fib6_info of a multipath route.

Every route from the main and local tables is tracked, of any type and
whatever its egress device, including routes through a nexthop object.
The hardware has one flat LPM table, so a prefix without a rule of its
own is decided by whichever shorter rule covers it. Tracking every route
lets each prefix get a rule, and a route the switch cannot forward is
trapped to the CPU, as mlxsw and prestera do. IPv6 multicast and
link-local prefixes are ignored. IPv6 source-specific routes are ignored
as well, since the key has no source prefix and such a route would
collide with the plain route for the same destination.

FIB events arrive in atomic context, so they are deferred to the ordered
router workqueue, holding the fib_info for as long as the work is
queued. IPv6 appends and partial deletes are merged into the tracked
sibling list.

No LPM rule is programmed yet. With routing enabled and no rule for a
prefix, the lookup misses and the frame is redirected to the CPU on
CPU_UC_FAIL_QU, so the kernel keeps routing every frame in software.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
Changes in v3:
- Fix the tb_id comment.

Changes in v2:
- List the IPv6 multicast, link-local and source-specific exclusions
  in the header comment.
- Say in the APPEND comment that one event can carry several appended
  IPv6 nexthops.
---
 .../net/ethernet/microchip/sparx5/sparx5_main.h    |   3 +
 .../net/ethernet/microchip/sparx5/sparx5_router.c  | 704 ++++++++++++++++++++-
 2 files changed, 705 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_main.h b/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
index 357fe0d46178..2826202b5c31 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
@@ -582,12 +582,15 @@ void sparx5_rr_bridge_vlan_clear(struct sparx5 *sparx5,
 
 struct sparx5_router {
 	struct sparx5 *sparx5;
+	struct notifier_block fib_nb;
 	struct notifier_block inetaddr_nb;
 	struct notifier_block inetaddr_valid_nb;
 	struct notifier_block netdevice_nb;
 	struct notifier_block inet6addr_nb;
 	struct notifier_block inet6addr_valid_nb;
+	struct rhashtable fib_ht;
 
+	struct list_head fib_list; /* All fib entries, for teardown */
 	struct mutex lock; /* Global router lock for all shared data. */
 
 	struct workqueue_struct *sparx5_router_owq;
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
index 068bf8c71b78..06c6ff7830dd 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
@@ -10,8 +10,12 @@
 #include <linux/inet.h>
 #include <linux/inetdevice.h>
 #include <linux/list.h>
+#include <linux/rhashtable.h>
 #include <net/addrconf.h>
+#include <net/fib_notifier.h>
+#include <net/ip6_fib.h>
 #include <net/ipv6.h>
+#include <net/nexthop.h>
 
 #include "sparx5_main.h"
 #include "sparx5_port.h"
@@ -21,10 +25,41 @@
  * 1) Router legs, which correspond to IP interfaces. They can have multiple IPs
  *    attached and are associated with a VLAN, and are identified in hardware
  *    by their VMID.
+ *
+ * 2) Fib entries, which correspond to entries in the routing table.
+ *    > ip route add 6.6.0.0/16 nexthop via 1.0.10.10
+ *    creates a fib entry for 6.6.0.0/16. Every route in the main and
+ *    local tables gets a fib entry, except IPv6 multicast, link-local
+ *    and source-specific routes.
  */
 
 #define SPARX5_RLEG_USE_GLOBAL_BASE_MAC	2
 
+struct sparx5_rr_fib6_entry_info {
+	struct fib6_info **rt_arr;
+	unsigned int nrt6;
+};
+
+enum sparx5_rr_l3_version {
+	SPARX5_IPV4 = 0,
+	SPARX5_IPV6,
+};
+
+struct sparx5_rr_fib_info {
+	union {
+		struct fib_entry_notifier_info fen4_info;
+		struct sparx5_rr_fib6_entry_info fe6_info;
+	};
+	enum sparx5_rr_l3_version version;
+};
+
+struct sparx5_fib_event_work {
+	struct work_struct work;
+	struct sparx5_rr_fib_info fi;
+	struct sparx5 *sparx5;
+	unsigned long event;
+};
+
 struct sparx5_rr_router_leg {
 	struct net_device *dev;
 	netdevice_tracker dev_tracker;
@@ -36,6 +71,27 @@ struct sparx5_rr_router_leg {
 	bool vlan_present;
 };
 
+struct sparx5_iaddr {
+	union {
+		__be32 ipv4;
+		struct in6_addr ipv6;
+	};
+	enum sparx5_rr_l3_version version;
+};
+
+struct sparx5_rr_fib_key {
+	struct sparx5_iaddr addr;
+	u32 prefix_len;
+	u32 tb_id; /* Routing table id */
+};
+
+struct sparx5_rr_fib_entry {
+	struct sparx5_rr_fib_key key;
+	struct rhash_head ht_node; /* Router member */
+	struct list_head fib_node; /* Router member, all fib entries */
+	struct sparx5_rr_fib_info fi;
+};
+
 static void sparx5_rr_schedule_work(struct sparx5 *sparx5,
 				    struct work_struct *work)
 {
@@ -48,6 +104,96 @@ void sparx5_rr_legs_reconcile_schedule(struct sparx5 *sparx5)
 		sparx5_rr_schedule_work(sparx5, &sparx5->router->legs_work);
 }
 
+static void sparx5_rr_fib_info_init(struct sparx5_rr_fib_info *fi,
+				    enum sparx5_rr_l3_version version)
+{
+	fi->version = version;
+
+	switch (version) {
+	case SPARX5_IPV4:
+		fi->fen4_info.fi = NULL;
+		return;
+	case SPARX5_IPV6:
+		fi->fe6_info.nrt6 = 0;
+		fi->fe6_info.rt_arr = NULL;
+		return;
+	}
+}
+
+static int sparx5_rr_fib_info_nhs(struct sparx5_rr_fib_info *fi)
+{
+	switch (fi->version) {
+	case SPARX5_IPV4:
+		return fib_info_num_path(fi->fen4_info.fi);
+	case SPARX5_IPV6:
+		return fi->fe6_info.nrt6;
+	default:
+		WARN_ON(1);
+		return 0;
+	}
+}
+
+static u32 sparx5_rr_fib_info_tb_id(struct sparx5_rr_fib_info *fi)
+{
+	switch (fi->version) {
+	case SPARX5_IPV4:
+		return fi->fen4_info.tb_id;
+	case SPARX5_IPV6:
+		return fi->fe6_info.rt_arr[0]->fib6_table->tb6_id;
+	default:
+		WARN_ON(1);
+		return RT_TABLE_UNSPEC;
+	}
+}
+
+static bool sparx5_rr_fib_info_should_ignore(struct sparx5_rr_fib_info *fi)
+{
+	struct fib6_info *rt;
+
+	if (fi->version != SPARX5_IPV6)
+		return false;
+
+	rt = fi->fe6_info.rt_arr[0];
+
+	return rt->fib6_src.plen ||
+	       ipv6_addr_type(&rt->fib6_dst.addr) &
+		       (IPV6_ADDR_MULTICAST | IPV6_ADDR_LINKLOCAL);
+}
+
+#if IS_ENABLED(CONFIG_IPV6)
+static void sparx5_rr_rt6_release(struct fib6_info *rt)
+{
+	fib6_info_release(rt);
+}
+#else
+static void sparx5_rr_rt6_release(struct fib6_info *rt)
+{
+}
+#endif
+
+static void sparx5_rr_fib6_info_put(struct sparx5_rr_fib6_entry_info *fi)
+{
+	for (int i = 0; i < fi->nrt6; i++)
+		sparx5_rr_rt6_release(fi->rt_arr[i]);
+
+	kfree(fi->rt_arr);
+	fi->nrt6 = 0;
+	fi->rt_arr = NULL;
+}
+
+static void sparx5_rr_fib_info_put(struct sparx5_rr_fib_info *fi)
+{
+	if (fi->version == SPARX5_IPV4) {
+		if (fi->fen4_info.fi) {
+			fib_info_put(fi->fen4_info.fi);
+			fi->fen4_info.fi = NULL;
+		}
+		return;
+	}
+
+	sparx5_rr_fib6_info_put(&fi->fe6_info);
+}
+
 static void sparx5_rr_split_mac(const unsigned char *mac, u32 split,
 				u32 *msb, u32 *lsb)
 {
@@ -77,6 +223,54 @@ static void sparx5_vmid_free(struct sparx5 *sparx5, u16 vmid)
 	clear_bit(vmid, sparx5->router->vmid_mask);
 }
 
+static const struct rhashtable_params sparx5_rr_fib_entry_ht_params = {
+	.key_offset = offsetof(struct sparx5_rr_fib_entry, key),
+	.head_offset = offsetof(struct sparx5_rr_fib_entry, ht_node),
+	.key_len = sizeof(struct sparx5_rr_fib_key),
+	.automatic_shrinking = true,
+};
+
+static void sparx5_rr_to_fib4_key(u32 dst, int dst_len, u32 tb_id,
+				  struct sparx5_rr_fib_key *key)
+{
+	memset(key, 0, sizeof(*key));
+	key->addr.version = SPARX5_IPV4;
+	key->addr.ipv4 = cpu_to_be32(dst);
+	key->prefix_len = dst_len;
+	key->tb_id = tb_id;
+}
+
+static void sparx5_rr_to_fib6_key(struct in6_addr *addr, int prefix_len,
+				  u32 tb_id, struct sparx5_rr_fib_key *key)
+{
+	memset(key, 0, sizeof(*key));
+	key->addr.version = SPARX5_IPV6;
+	memcpy(&key->addr.ipv6, addr, sizeof(*addr));
+	key->prefix_len = prefix_len;
+	key->tb_id = tb_id;
+}
+
+static void sparx5_rr_fib_info_to_fib_key(struct sparx5_rr_fib_info *fi,
+					  struct sparx5_rr_fib_key *key)
+{
+	struct fib_entry_notifier_info *fen_info;
+	struct fib6_info *rt;
+
+	switch (fi->version) {
+	case SPARX5_IPV4:
+		fen_info = &fi->fen4_info;
+		sparx5_rr_to_fib4_key(fen_info->dst, fen_info->dst_len,
+				      fen_info->tb_id, key);
+		return;
+	case SPARX5_IPV6:
+		rt = fi->fe6_info.rt_arr[0];
+
+		sparx5_rr_to_fib6_key(&rt->fib6_dst.addr, rt->fib6_dst.plen,
+				      rt->fib6_table->tb6_id, key);
+		return;
+	}
+}
+
 static struct sparx5_rr_router_leg *
 sparx5_rr_leg_find_by_dev(struct sparx5 *sparx5, struct net_device *dev)
 {
@@ -116,6 +310,142 @@ static bool sparx5_rr_bridge_has_legs(struct sparx5 *sparx5,
 	return false;
 }
 
+static struct sparx5_rr_fib_entry *
+sparx5_rr_fib_entry_lookup(struct sparx5 *sparx5, struct sparx5_rr_fib_key *key)
+{
+	return rhashtable_lookup_fast(&sparx5->router->fib_ht, key,
+				      sparx5_rr_fib_entry_ht_params);
+}
+
+static int sparx5_rr_fib_entry_insert(struct sparx5 *sparx5,
+				      struct sparx5_rr_fib_entry *fib_entry)
+{
+	return rhashtable_insert_fast(&sparx5->router->fib_ht,
+				      &fib_entry->ht_node,
+				      sparx5_rr_fib_entry_ht_params);
+}
+
+static void sparx5_rr_fib_entry_remove(struct sparx5 *sparx5,
+				       struct sparx5_rr_fib_entry *fib_entry)
+{
+	rhashtable_remove_fast(&sparx5->router->fib_ht, &fib_entry->ht_node,
+			       sparx5_rr_fib_entry_ht_params);
+}
+
+static void
+sparx5_rr_fib_entry_fib4_info_set(struct sparx5_rr_fib_entry *fib_entry,
+				  struct fib_entry_notifier_info *fen4_info)
+{
+	fib_info_hold(fen4_info->fi);
+	memcpy(&fib_entry->fi.fen4_info, fen4_info, sizeof(*fen4_info));
+}
+
+static int
+sparx5_rr_fib_entry_fib6_info_add(struct sparx5_rr_fib_entry *fib_entry,
+				  struct sparx5_rr_fib6_entry_info *fib6_info)
+{
+	struct sparx5_rr_fib6_entry_info *f6i = &fib_entry->fi.fe6_info;
+	unsigned int old_nrt6, new_nrt6;
+	struct fib6_info **rt_arr;
+
+	old_nrt6 = f6i->nrt6;
+	new_nrt6 = old_nrt6 + fib6_info->nrt6;
+
+	rt_arr = kzalloc_objs(struct fib6_info *, new_nrt6);
+	if (!rt_arr)
+		return -ENOMEM;
+
+	for (int i = 0; i < old_nrt6; i++)
+		rt_arr[i] = f6i->rt_arr[i];
+
+	for (int i = 0; i < fib6_info->nrt6; i++) {
+		struct fib6_info *rt = fib6_info->rt_arr[i];
+
+		rt_arr[old_nrt6 + i] = rt;
+		fib6_info_hold(rt);
+	}
+
+	kfree(f6i->rt_arr);
+	f6i->rt_arr = rt_arr;
+	f6i->nrt6 = new_nrt6;
+
+	return 0;
+}
+
+static int
+sparx5_rr_fib_entry_fib_info_add(struct sparx5_rr_fib_entry *fib_entry,
+				 struct sparx5_rr_fib_info *fi)
+{
+	switch (fi->version) {
+	case SPARX5_IPV4:
+		/* IPv4 has no appends, so this is a replace. */
+		sparx5_rr_fib_entry_fib4_info_set(fib_entry, &fi->fen4_info);
+		return 0;
+	case SPARX5_IPV6:
+		return sparx5_rr_fib_entry_fib6_info_add(fib_entry,
+							 &fi->fe6_info);
+	default:
+		WARN_ON(1);
+		return 0;
+	}
+}
+
+static struct sparx5_rr_fib_entry *
+sparx5_rr_fib_entry_create(struct sparx5 *sparx5, struct sparx5_rr_fib_key *key,
+			   struct sparx5_rr_fib_info *fi)
+{
+	struct sparx5_rr_fib_entry *fib_entry;
+	int err;
+
+	fib_entry = kzalloc_obj(*fib_entry);
+	if (!fib_entry)
+		return ERR_PTR(-ENOMEM);
+
+	memcpy(&fib_entry->key, key, sizeof(*key));
+	sparx5_rr_fib_info_init(&fib_entry->fi, fi->version);
+
+	err = sparx5_rr_fib_entry_fib_info_add(fib_entry, fi);
+	if (err)
+		goto err_fib_info_set;
+
+	err = sparx5_rr_fib_entry_insert(sparx5, fib_entry);
+	if (err)
+		goto err_fib_entry_insert;
+
+	list_add(&fib_entry->fib_node, &sparx5->router->fib_list);
+
+	return fib_entry;
+
+err_fib_entry_insert:
+	sparx5_rr_fib_info_put(&fib_entry->fi);
+err_fib_info_set:
+	kfree(fib_entry);
+
+	return ERR_PTR(err);
+}
+
+static void sparx5_rr_fib_entry_destroy(struct sparx5 *sparx5,
+					struct sparx5_rr_fib_entry *fib_entry)
+{
+	list_del(&fib_entry->fib_node);
+	sparx5_rr_fib_entry_remove(sparx5, fib_entry);
+	sparx5_rr_fib_info_put(&fib_entry->fi);
+	kfree(fib_entry);
+}
+
+/* Point a tracked entry at the route replacing its existing one. */
+static void
+sparx5_rr_fib_entry_fi_replace(struct sparx5_rr_fib_entry *fib_entry,
+			       struct sparx5_rr_fib_info *fi)
+{
+	struct sparx5_rr_fib_info old_fi = fib_entry->fi;
+
+	fib_entry->fi = *fi;
+	sparx5_rr_fib_info_init(fi, fi->version);
+
+	sparx5_rr_fib_info_put(&old_fi);
+}
+
 static void sparx5_rr_leg_base_mac_set(struct sparx5 *sparx5,
 				       const unsigned char *mac)
 {
@@ -332,6 +662,21 @@ sparx5_rr_router_leg_create(struct sparx5 *sparx5, struct net_device *dev,
 	return leg;
 }
 
+static void sparx5_rr_fib4_del(struct sparx5 *sparx5,
+			       struct sparx5_rr_fib_info *fi)
+{
+	struct sparx5_rr_fib_entry *fib_entry;
+	struct sparx5_rr_fib_key key;
+
+	sparx5_rr_fib_info_to_fib_key(fi, &key);
+
+	fib_entry = sparx5_rr_fib_entry_lookup(sparx5, &key);
+	if (!fib_entry)
+		return;
+
+	sparx5_rr_fib_entry_destroy(sparx5, fib_entry);
+}
+
 /* The immediate lower device, unlike vlan_dev_real_dev() which walks
  * past any intermediate vlan device.
  */
@@ -396,6 +741,252 @@ static bool sparx5_rr_dev_real_is_vlan_aware(struct sparx5 *sparx5,
 	return vlan_dev_vlan_proto(dev) == htons(br_proto);
 }
 
+static bool sparx5_rr_fib_info_should_track(struct sparx5_rr_fib_info *fi)
+{
+	u32 tb_id = sparx5_rr_fib_info_tb_id(fi);
+
+	return tb_id == RT_TABLE_MAIN || tb_id == RT_TABLE_LOCAL;
+}
+
+static int sparx5_rr_fib_replace(struct sparx5 *sparx5,
+				 struct sparx5_rr_fib_info *fi)
+{
+	struct sparx5_rr_fib_entry *fib_entry;
+	struct sparx5_rr_fib_key key;
+
+	if (sparx5_rr_fib_info_should_ignore(fi))
+		return 0;
+
+	if (!sparx5_rr_fib_info_should_track(fi))
+		return 0;
+
+	sparx5_rr_fib_info_to_fib_key(fi, &key);
+
+	fib_entry = sparx5_rr_fib_entry_lookup(sparx5, &key);
+	if (!fib_entry) {
+		/* Holds refs to kernel fib_info */
+		fib_entry = sparx5_rr_fib_entry_create(sparx5, &key, fi);
+		return PTR_ERR_OR_ZERO(fib_entry);
+	}
+
+	sparx5_rr_fib_entry_fi_replace(fib_entry, fi);
+
+	return 0;
+}
+
+static void sparx5_rr_fib4_event_work(struct work_struct *work)
+{
+	struct sparx5_fib_event_work *fib_work =
+		container_of(work, struct sparx5_fib_event_work, work);
+	struct sparx5 *sparx5 = fib_work->sparx5;
+	int err;
+
+	mutex_lock(&sparx5->router->lock);
+
+	switch (fib_work->event) {
+	case FIB_EVENT_ENTRY_REPLACE:
+		err = sparx5_rr_fib_replace(sparx5, &fib_work->fi);
+		if (err)
+			dev_warn(sparx5->dev, "FIB replace failed, ip=%pI4h\n",
+				 &fib_work->fi.fen4_info.dst);
+
+		break;
+	case FIB_EVENT_ENTRY_DEL:
+		sparx5_rr_fib4_del(sparx5, &fib_work->fi);
+		break;
+	default:
+		/* FIB_EVENT_ENTRY_APPEND only occurs for IPv6. */
+		WARN_ON_ONCE(1); /* BUG */
+		break;
+	}
+
+	/* Release fib_info hold for workqueue. */
+	sparx5_rr_fib_info_put(&fib_work->fi);
+	mutex_unlock(&sparx5->router->lock);
+	kfree(fib_work);
+}
+
+static int sparx5_rr_fib6_append(struct sparx5 *sparx5,
+				 struct sparx5_rr_fib_info *fi)
+{
+	struct sparx5_rr_fib_entry *fib_entry;
+	struct sparx5_rr_fib_key key;
+	int err;
+
+	if (sparx5_rr_fib_info_should_ignore(fi))
+		return 0;
+
+	sparx5_rr_fib_info_to_fib_key(fi, &key);
+
+	fib_entry = sparx5_rr_fib_entry_lookup(sparx5, &key);
+	if (!fib_entry)
+		return 0;
+
+	err = sparx5_rr_fib_entry_fib_info_add(fib_entry, fi);
+	if (err)
+		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);
+
+	return err;
+}
+
+static bool sparx5_rr_fib6_rt_exists(struct sparx5_rr_fib6_entry_info *f6i,
+				     struct fib6_info *rt)
+{
+	for (int i = 0; i < f6i->nrt6; i++)
+		if (f6i->rt_arr[i] == rt)
+			return true;
+
+	return false;
+}
+
+/* How many of the siblings this entry tracks in a fib6 event. */
+static unsigned int
+sparx5_rr_fib6_tracked_in_event(struct sparx5_rr_fib_entry *fib_entry,
+				struct sparx5_rr_fib6_entry_info *f6i)
+{
+	struct sparx5_rr_fib6_entry_info *tracked = &fib_entry->fi.fe6_info;
+	unsigned int count = 0;
+
+	for (int i = 0; i < tracked->nrt6; i++)
+		if (sparx5_rr_fib6_rt_exists(f6i, tracked->rt_arr[i]))
+			count++;
+
+	return count;
+}
+
+static void sparx5_rr_fib6_nexthop_prune(struct sparx5_rr_fib_entry *fib_entry,
+					 struct sparx5_rr_fib6_entry_info *f6i)
+{
+	struct sparx5_rr_fib6_entry_info *tracked = &fib_entry->fi.fe6_info;
+	unsigned int j = 0;
+
+	for (unsigned int i = 0; i < tracked->nrt6; i++) {
+		struct fib6_info *rt = tracked->rt_arr[i];
+
+		if (sparx5_rr_fib6_rt_exists(f6i, rt)) {
+			sparx5_rr_rt6_release(rt);
+			continue;
+		}
+
+		tracked->rt_arr[j++] = rt;
+	}
+
+	tracked->nrt6 = j;
+}
+
+static int sparx5_rr_fib6_del(struct sparx5 *sparx5,
+			      struct sparx5_rr_fib_info *fi)
+{
+	struct sparx5_rr_fib_entry *fib_entry;
+	struct sparx5_rr_fib_key key;
+	unsigned int deleted;
+
+	sparx5_rr_fib_info_to_fib_key(fi, &key);
+
+	fib_entry = sparx5_rr_fib_entry_lookup(sparx5, &key);
+	if (!fib_entry)
+		return 0;
+
+	deleted = sparx5_rr_fib6_tracked_in_event(fib_entry, &fi->fe6_info);
+
+	if (!deleted)
+		return 0;
+
+	/* Full delete: every sibling the entry tracks is going away. */
+	if (deleted == sparx5_rr_fib_info_nhs(&fib_entry->fi)) {
+		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);
+		return 0;
+	}
+
+	/* Partial delete. Remove fi nexthops from fib_entry. */
+	sparx5_rr_fib6_nexthop_prune(fib_entry, &fi->fe6_info);
+
+	return 0;
+}
+
+static void sparx5_rr_fib6_event_work(struct work_struct *work)
+{
+	struct sparx5_fib_event_work *fib_work =
+		container_of(work, struct sparx5_fib_event_work, work);
+	struct sparx5_rr_fib_info *fi = &fib_work->fi;
+	struct sparx5 *sparx5 = fib_work->sparx5;
+	int err;
+
+	mutex_lock(&sparx5->router->lock);
+
+	switch (fib_work->event) {
+	case FIB_EVENT_ENTRY_REPLACE:
+		err = sparx5_rr_fib_replace(sparx5, fi);
+		if (err)
+			dev_warn(sparx5->dev, "FIB 6 replace failed.\n");
+
+		break;
+
+	case FIB_EVENT_ENTRY_APPEND:
+		/* IPv6 appends nexthops to an existing route, so fi only
+		 * holds the new ones and is merged with the entry.
+		 */
+		err = sparx5_rr_fib6_append(sparx5, fi);
+		if (err)
+			dev_warn(sparx5->dev, "FIB 6 append failed.\n");
+
+		break;
+
+	case FIB_EVENT_ENTRY_DEL:
+		err = sparx5_rr_fib6_del(sparx5, fi);
+		if (err)
+			dev_warn(sparx5->dev, "FIB 6 delete failed.\n");
+
+		break;
+
+	default:
+		WARN_ON_ONCE(1); /* BUG */
+		break;
+	}
+
+	/* Release fib6_info holds for workqueue. */
+	sparx5_rr_fib_info_put(fi);
+	mutex_unlock(&sparx5->router->lock);
+	kfree(fib_work);
+}
+
+static int sparx5_rr_fib6_work_init(struct sparx5_fib_event_work *fib_work,
+				    struct fib6_entry_notifier_info *fen6_info)
+{
+	struct sparx5_rr_fib6_entry_info *fib6_info = &fib_work->fi.fe6_info;
+	struct fib6_info *rt = fen6_info->rt;
+	struct fib6_info **rt_arr;
+	struct fib6_info *iter;
+	unsigned int nrt6;
+	int i = 0;
+
+	nrt6 = fen6_info->nsiblings + 1;
+
+	rt_arr = kzalloc_objs(struct fib6_info *, nrt6, GFP_ATOMIC);
+	if (!rt_arr)
+		return -ENOMEM;
+
+	fib6_info->rt_arr = rt_arr;
+	fib6_info->nrt6 = nrt6;
+
+	rt_arr[0] = rt;
+	fib6_info_hold(rt);
+
+	if (!fen6_info->nsiblings)
+		return 0;
+
+	list_for_each_entry(iter, &rt->fib6_siblings, fib6_siblings) {
+		if (i == fen6_info->nsiblings)
+			break;
+
+		rt_arr[i + 1] = iter;
+		fib6_info_hold(iter);
+		i++;
+	}
+
+	return 0;
+}
+
 static bool sparx5_rr_dev_addr_list_empty_rcu(struct net_device *dev)
 {
 	struct inet6_dev *inet6_dev;
@@ -487,6 +1078,72 @@ static int sparx5_rr_inetaddr_event_handle(struct sparx5 *sparx5,
 	return NOTIFY_DONE;
 }
 
+/* Handle fib events. Called in atomic context, with rcu_read_lock(). */
+static int sparx5_rr_fib_event(struct notifier_block *nb, unsigned long event,
+			       void *ptr)
+{
+	struct fib6_entry_notifier_info *fen6_info;
+	struct fib_entry_notifier_info *fen_info;
+	struct sparx5_fib_event_work *fib_work;
+	struct fib_notifier_info *info = ptr;
+	struct sparx5_router *router;
+	int err;
+
+	if (info->family != AF_INET && info->family != AF_INET6)
+		return NOTIFY_DONE;
+
+	if (event != FIB_EVENT_ENTRY_REPLACE &&
+	    event != FIB_EVENT_ENTRY_DEL &&
+	    event != FIB_EVENT_ENTRY_APPEND)
+		return NOTIFY_DONE;
+
+	router = container_of(nb, struct sparx5_router, fib_nb);
+
+	fib_work = kzalloc_obj(*fib_work, GFP_ATOMIC);
+	if (!fib_work)
+		return NOTIFY_BAD;
+
+	fib_work->sparx5 = router->sparx5;
+	fib_work->event = event;
+
+	switch (info->family) {
+	case AF_INET:
+		INIT_WORK(&fib_work->work, sparx5_rr_fib4_event_work);
+
+		fen_info = container_of(info, struct fib_entry_notifier_info,
+					info);
+		fib_work->fi.fen4_info = *fen_info;
+		fib_work->fi.fen4_info.info.extack = NULL;
+		fib_work->fi.version = SPARX5_IPV4;
+
+		/* Hold fib_info while item is queued */
+		fib_info_hold(fib_work->fi.fen4_info.fi);
+
+		sparx5_rr_schedule_work(router->sparx5, &fib_work->work);
+		break;
+	case AF_INET6:
+		INIT_WORK(&fib_work->work, sparx5_rr_fib6_event_work);
+
+		/* Hold the route and all its siblings while queued. */
+		fen6_info = container_of(info, struct fib6_entry_notifier_info,
+					 info);
+		err = sparx5_rr_fib6_work_init(fib_work, fen6_info);
+		if (err)
+			goto err_free_work;
+
+		fib_work->fi.version = SPARX5_IPV6;
+
+		sparx5_rr_schedule_work(router->sparx5, &fib_work->work);
+		break;
+	}
+
+	return NOTIFY_DONE;
+
+err_free_work:
+	kfree(fib_work);
+	return NOTIFY_BAD;
+}
+
 /* Called with RTNL. */
 static int sparx5_rr_inet6addr_valid_event(struct notifier_block *nb,
 					   unsigned long event, void *ptr)
@@ -758,6 +1415,29 @@ void sparx5_rr_port_fwd_update(struct sparx5 *sparx5)
 	}
 }
 
+static void sparx5_rr_fib_flush(struct sparx5 *sparx5)
+{
+	struct sparx5_rr_fib_entry *fib_entry, *tmp;
+
+	list_for_each_entry_safe(fib_entry, tmp, &sparx5->router->fib_list,
+				 fib_node)
+		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);
+}
+
+/* Called when the initial fib dump has to be retried. */
+static void sparx5_rr_router_fib_dump_flush(struct notifier_block *nb)
+{
+	struct sparx5_router *router = container_of(nb, struct sparx5_router,
+						    fib_nb);
+
+	/* Drain queued fib work first, so it cannot race the flush. */
+	flush_workqueue(router->sparx5_router_owq);
+
+	mutex_lock(&router->lock);
+	sparx5_rr_fib_flush(router->sparx5);
+	mutex_unlock(&router->lock);
+}
+
 /* Restore the reset values programmed by sparx5_rr_router_init(). */
 static void sparx5_rr_router_hw_deinit(struct sparx5 *sparx5)
 {
@@ -810,11 +1490,16 @@ int sparx5_rr_router_init(struct sparx5 *sparx5)
 	r->sparx5 = sparx5;
 
 	INIT_LIST_HEAD(&r->leg_list);
+	INIT_LIST_HEAD(&r->fib_list);
+
+	err = rhashtable_init(&r->fib_ht, &sparx5_rr_fib_entry_ht_params);
+	if (err)
+		goto err_free_router;
 
 	r->sparx5_router_owq = alloc_ordered_workqueue("sparx5_router_owq", 0);
 	if (!r->sparx5_router_owq) {
 		err = -ENOMEM;
-		goto err_free_router;
+		goto err_fib_ht_destroy;
 	}
 	INIT_WORK(&r->legs_work, sparx5_rr_legs_work);
 
@@ -846,10 +1531,16 @@ int sparx5_rr_router_init(struct sparx5 *sparx5)
 		 ANA_ACL_VCAP_S2_MISC_CTRL_ACL_RT_SEL, sparx5,
 		 ANA_ACL_VCAP_S2_MISC_CTRL);
 
+	r->fib_nb.notifier_call = sparx5_rr_fib_event;
+	err = register_fib_notifier(&init_net, &r->fib_nb,
+				    sparx5_rr_router_fib_dump_flush, NULL);
+	if (err)
+		goto err_router_hw_deinit;
+
 	r->inetaddr_nb.notifier_call = sparx5_rr_inetaddr_event;
 	err = register_inetaddr_notifier(&r->inetaddr_nb);
 	if (err)
-		goto err_router_hw_deinit;
+		goto err_unreg_fib_notifier;
 
 	r->inetaddr_valid_nb.notifier_call = sparx5_rr_inetaddr_valid_event;
 	err = register_inetaddr_validator_notifier(&r->inetaddr_valid_nb);
@@ -881,9 +1572,14 @@ int sparx5_rr_router_init(struct sparx5 *sparx5)
 	unregister_inetaddr_validator_notifier(&r->inetaddr_valid_nb);
 err_unreg_inet_notifier:
 	unregister_inetaddr_notifier(&r->inetaddr_nb);
+err_unreg_fib_notifier:
+	unregister_fib_notifier(&init_net, &r->fib_nb);
 err_router_hw_deinit:
 	sparx5_rr_router_hw_deinit(sparx5);
 	destroy_workqueue(r->sparx5_router_owq);
+	sparx5_rr_fib_flush(sparx5);
+err_fib_ht_destroy:
+	rhashtable_destroy(&r->fib_ht);
 err_free_router:
 	sparx5->router = NULL;
 	mutex_destroy(&r->lock);
@@ -904,10 +1600,13 @@ void sparx5_rr_router_deinit(struct sparx5 *sparx5)
 	unregister_netdevice_notifier(&router->netdevice_nb);
 	unregister_inetaddr_validator_notifier(&router->inetaddr_valid_nb);
 	unregister_inetaddr_notifier(&router->inetaddr_nb);
+	unregister_fib_notifier(&init_net, &router->fib_nb);
 	disable_work_sync(&router->legs_work);
+	flush_workqueue(router->sparx5_router_owq);
 
 	rtnl_lock();
 	mutex_lock(&router->lock);
+	sparx5_rr_fib_flush(sparx5);
 	sparx5_rr_router_legs_flush(sparx5);
 	sparx5_rr_router_hw_deinit(sparx5);
 	sparx5->router = NULL;
@@ -915,6 +1614,7 @@ void sparx5_rr_router_deinit(struct sparx5 *sparx5)
 	rtnl_unlock();
 
 	destroy_workqueue(router->sparx5_router_owq);
+	rhashtable_destroy(&router->fib_ht);
 	mutex_destroy(&router->lock);
 	kfree(router);
 }

-- 
2.52.0

