Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809017;
	b=diIiwSNbU5uWRL5PegcOIRpw3iGREhodNcJ+Ss8BZ5lQcv/HEEx6hS53PbFt6bJPmIT+
	 FT5IpZti8IUy/wuk3Wivg8AmlxNRnZ/nkqTtIRMmvcrwHPml/NrvUbfRi/0deKSnz2ccN
	 W+L3XObkzMbY90t2zd5mN29jsVKj+JLECjQUUuKBdMQdAOIovhb1mPSOJZDEk7XM6JjgQ
	 FIaDcACdulUFMPW7mhpsUEo0ug8G3ESz8daq+8yFO3zEO1uqW7cRCa49Ghym4+aoG0Tyy
	 YP1QE8iad7tFTpTi+hkdM8MdgyAir2EMYd2w1VNMLQBiw+lznvpn00yFfSxBNcBGneA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809017;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=TLgciLK1rKbX10cJIHeaaqEWepwdAL5cGLvqQ00PVbU=;
	b=O58Rf1E3h6xcZ8n5+atmBGi4mA/J6JWfnUbpZkiUWse+0PPbsxGyj9xyntvADX8RKhY9
	 V4+TUnNDhfR4LVRQfNpG8OEhn3zourw5Sm4bowwVpPi1nfVaG/NF+V/1xqZc9Wkb9GP4J
	 Xds1aZYuS3TNW8E2aecX5gJTILTb5X19+SKoT2Xo5nUMZDjMIMZDM5cDsFLheP0PMEA2w
	 GUitVwcwf1hdp4Lk74p4Uh5t9dOHbtPWWEYV6UoWt68e9xaJPbhJ/ypyFuyF1c828Fi2k
	 ZrGhy0M9yTYfABpfsrpE9/h4O5VK/YlAXUroS75WcxQY7KaUns/Ja5nK0m6sy60fXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IW95kIPY;
	arc=none smtp.remote-ip=91.218.175.250
Received: from mta0.migadu.com (out-250.mta0.migadu.com [91.218.175.250])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816A8606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816A8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IW95kIPY
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gSa/K+Qr/Z6J/VPnb4cgBfwfsZ24Ykhyi0MKRsMdmXU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796809014; v=1; x=1797413814;
 b=IW95kIPYi+E/hw+5xf3bSDlOUZWjCKyNipuW2/7T9cqk8LH0UA0W822pSjJtkkkZWsgDTIUP
 SSeUOos37Dx4xeigN4QTIVV2UdvKXNz9oHPagnOSWwONSfmcbjnBbThIKqBLaohe1xKoUwsQ5Wq
 zkmcSFvbycviKuD8jh6/j3K4=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 33e01891c48aca16;
	Wed, 09 Dec 2026 09:36:54 +0000
X-Mizu-Trace-ID: 33e01891c48aca16
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Wed, 09 Dec 2026 17:36:00 +0800
Subject: [PATCH net-next RFC 1/2] seg6: add seg6 oam support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-seg6_oam-v1-1-90b99b311215@kylinos.cn>
References: <20261209-seg6_oam-v1-0-90b99b311215@kylinos.cn>
In-Reply-To: <20261209-seg6_oam-v1-0-90b99b311215@kylinos.cn>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>, 
 Ido Schimmel <idosch@nvidia.com>, Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Andrea Mayer <andrea@common-net.org>, Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

Add seg6 oam support based on rfc9259, when enabled, Kernel will send the
packet along with a timestamp via psample netlink message.

Mirroring copies every matched packet, which can be expensive, so the
punted packets are rate limited by a per-interface token bucket
(seg6_oam_rate / seg6_oam_burst, default 1000 packets per second),
as required by RFC 9259 section 2.1.1.

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 Documentation/networking/seg6-sysctl.rst | 30 ++++++++++++
 include/linux/ipv6.h                     |  3 ++
 include/net/if_inet6.h                   |  5 ++
 include/uapi/linux/ipv6.h                |  3 ++
 include/uapi/linux/seg6.h                |  1 +
 net/ipv6/addrconf.c                      | 35 ++++++++++++++
 net/ipv6/seg6_local.c                    | 79 ++++++++++++++++++++++++++++++++
 tools/include/uapi/linux/seg6.h          |  1 +
 8 files changed, 157 insertions(+)

diff --git a/Documentation/networking/seg6-sysctl.rst b/Documentation/networking/seg6-sysctl.rst
index 1b6af4779be1..719664476f10 100644
--- a/Documentation/networking/seg6-sysctl.rst
+++ b/Documentation/networking/seg6-sysctl.rst
@@ -16,6 +16,36 @@ seg6_enabled - BOOL
 	* 0 - disabled (default)
 	* not 0 - enabled
 
+seg6_oam - BOOL
+	Enable or disable SRv6 OAM processing on this ingress interface.
+
+	This setting applies only to packets with a Segment Routing Header
+	(SRH). At a seg6local endpoint, the kernel mirrors packets with the
+	SRH OAM flag set via psample netlink messages that include a timestamp.
+
+	This feature requires CONFIG_PSAMPLE=y and CONFIG_IPV6_SEG6_LWTUNNEL=y.
+
+	* 0 - disabled (default)
+	* not 0 - enabled
+
+seg6_oam_rate - INTEGER
+	Maximum number of packets mirrored to the OAM process per second
+	when seg6_oam is enabled. The mirrored packets are rate limited
+	with a per-interface token bucket, as required by RFC 9259.
+
+	Setting this to 0 disables the rate limit. This is not
+	recommended, as an O-flag flood could then exhaust CPU and memory.
+
+	Default is 1000.
+
+seg6_oam_burst - INTEGER
+	Maximum number of mirrored packets that may accumulate in the
+	rate limiter token bucket. Only effective when seg6_oam_rate is
+	non-zero; with a non-zero rate, a burst of 0 prevents OAM
+	mirroring entirely.
+
+	Default is 1000.
+
 seg6_require_hmac - INTEGER
 	Define HMAC policy for ingress SR-enabled packets on this interface.
 
diff --git a/include/linux/ipv6.h b/include/linux/ipv6.h
index a7421382a916..84f2b3325709 100644
--- a/include/linux/ipv6.h
+++ b/include/linux/ipv6.h
@@ -78,6 +78,9 @@ struct ipv6_devconf {
 	__s32		use_oif_addrs_only;
 	__s32		keep_addr_on_down;
 	__s32		seg6_enabled;
+	__s32		seg6_oam;
+	__s32		seg6_oam_rate;
+	__s32		seg6_oam_burst;
 #ifdef CONFIG_IPV6_SEG6_HMAC
 	__s32		seg6_require_hmac;
 #endif
diff --git a/include/net/if_inet6.h b/include/net/if_inet6.h
index 795fb41b45f5..bcc6c60fb6b1 100644
--- a/include/net/if_inet6.h
+++ b/include/net/if_inet6.h
@@ -209,6 +209,11 @@ struct inet6_dev {
 	struct ipv6_devconf	cnf;
 	struct ipv6_devstat	stats;
 
+	/* Per-device token bucket for OAM mirroring (RFC 9259 rate limit) */
+	spinlock_t		seg6_oam_lock;
+	u64			seg6_oam_credit;
+	u64			seg6_oam_stamp;
+
 	struct timer_list	rs_timer;
 	__s32			rs_interval;	/* in jiffies */
 	__u8			rs_probes;
diff --git a/include/uapi/linux/ipv6.h b/include/uapi/linux/ipv6.h
index d4d3ae774b26..4171610d14af 100644
--- a/include/uapi/linux/ipv6.h
+++ b/include/uapi/linux/ipv6.h
@@ -200,6 +200,9 @@ enum {
 	DEVCONF_ACCEPT_UNTRACKED_NA,
 	DEVCONF_ACCEPT_RA_MIN_LFT,
 	DEVCONF_FORCE_FORWARDING,
+	DEVCONF_SEG6_OAM,
+	DEVCONF_SEG6_OAM_RATE,
+	DEVCONF_SEG6_OAM_BURST,
 	DEVCONF_MAX
 };
 
diff --git a/include/uapi/linux/seg6.h b/include/uapi/linux/seg6.h
index 13bcbc8bba32..a26c7255f44d 100644
--- a/include/uapi/linux/seg6.h
+++ b/include/uapi/linux/seg6.h
@@ -45,6 +45,7 @@ struct ipv6_sr_hdr {
 #define SR6_TLV_HMAC		5
 
 #define sr_has_hmac(srh) ((srh)->flags & SR6_FLAG1_HMAC)
+#define sr_has_oam(srh) ((srh)->flags & SR6_FLAG1_OAM)
 
 struct sr6_tlv {
 	__u8 type;
diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
index 0c4f0a0ad451..69f8e7b8e1f1 100644
--- a/net/ipv6/addrconf.c
+++ b/net/ipv6/addrconf.c
@@ -227,6 +227,9 @@ static struct ipv6_devconf ipv6_devconf __read_mostly = {
 	.ignore_routes_with_linkdown = 0,
 	.keep_addr_on_down	= 0,
 	.seg6_enabled		= 0,
+	.seg6_oam		= 0,
+	.seg6_oam_rate		= 1000,
+	.seg6_oam_burst		= 1000,
 #ifdef CONFIG_IPV6_SEG6_HMAC
 	.seg6_require_hmac	= 0,
 #endif
@@ -292,6 +295,9 @@ static struct ipv6_devconf ipv6_devconf_dflt __read_mostly = {
 	.ignore_routes_with_linkdown = 0,
 	.keep_addr_on_down	= 0,
 	.seg6_enabled		= 0,
+	.seg6_oam		= 0,
+	.seg6_oam_rate		= 1000,
+	.seg6_oam_burst		= 1000,
 #ifdef CONFIG_IPV6_SEG6_HMAC
 	.seg6_require_hmac	= 0,
 #endif
@@ -396,6 +402,9 @@ static struct inet6_dev *ipv6_add_dev(struct net_device *dev)
 	INIT_LIST_HEAD(&ndev->addr_list);
 	timer_setup(&ndev->rs_timer, addrconf_rs_timer, 0);
 	memcpy(&ndev->cnf, net->ipv6.devconf_dflt, sizeof(ndev->cnf));
+	spin_lock_init(&ndev->seg6_oam_lock);
+	ndev->seg6_oam_credit = (u64)ndev->cnf.seg6_oam_burst * HZ;
+	ndev->seg6_oam_stamp = get_jiffies_64();
 
 	if (ndev->cnf.stable_secret.initialized)
 		ndev->cnf.addr_gen_mode = IN6_ADDR_GEN_MODE_STABLE_PRIVACY;
@@ -5791,6 +5800,9 @@ static void ipv6_store_devconf(const struct ipv6_devconf *cnf,
 	array[DEVCONF_DROP_UNSOLICITED_NA] = READ_ONCE(cnf->drop_unsolicited_na);
 	array[DEVCONF_KEEP_ADDR_ON_DOWN] = READ_ONCE(cnf->keep_addr_on_down);
 	array[DEVCONF_SEG6_ENABLED] = READ_ONCE(cnf->seg6_enabled);
+	array[DEVCONF_SEG6_OAM] = READ_ONCE(cnf->seg6_oam);
+	array[DEVCONF_SEG6_OAM_RATE] = READ_ONCE(cnf->seg6_oam_rate);
+	array[DEVCONF_SEG6_OAM_BURST] = READ_ONCE(cnf->seg6_oam_burst);
 #ifdef CONFIG_IPV6_SEG6_HMAC
 	array[DEVCONF_SEG6_REQUIRE_HMAC] = READ_ONCE(cnf->seg6_require_hmac);
 #endif
@@ -7284,6 +7296,29 @@ static const struct ctl_table addrconf_sysctl[] = {
 		.mode		= 0644,
 		.proc_handler	= proc_dointvec,
 	},
+	{
+		.procname	= "seg6_oam",
+		.data		= &ipv6_devconf.seg6_oam,
+		.maxlen		= sizeof(int),
+		.mode		= 0644,
+		.proc_handler	= proc_dointvec,
+	},
+	{
+		.procname	= "seg6_oam_rate",
+		.data		= &ipv6_devconf.seg6_oam_rate,
+		.maxlen		= sizeof(int),
+		.mode		= 0644,
+		.proc_handler	= proc_dointvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+	},
+	{
+		.procname	= "seg6_oam_burst",
+		.data		= &ipv6_devconf.seg6_oam_burst,
+		.maxlen		= sizeof(int),
+		.mode		= 0644,
+		.proc_handler	= proc_dointvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+	},
 #ifdef CONFIG_IPV6_SEG6_HMAC
 	{
 		.procname	= "seg6_require_hmac",
diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index cd93b72a0b22..3a809a30d2a3 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -8,6 +8,8 @@
  */
 
 #include <linux/filter.h>
+#include <linux/jiffies.h>
+#include <linux/math64.h>
 #include <linux/types.h>
 #include <linux/skbuff.h>
 #include <linux/net.h>
@@ -26,6 +28,9 @@
 #include <net/dst_cache.h>
 #include <net/dst_metadata.h>
 #include <net/ip_tunnels.h>
+#if IS_REACHABLE(CONFIG_PSAMPLE)
+#include <net/psample.h>
+#endif
 #ifdef CONFIG_IPV6_SEG6_HMAC
 #include <net/seg6_hmac.h>
 #endif
@@ -1904,6 +1909,76 @@ static void seg6_local_update_counters(struct seg6_local_lwt *slwt,
 	u64_stats_update_end(&pcounters->syncp);
 }
 
+#if IS_REACHABLE(CONFIG_PSAMPLE)
+/* One packet costs HZ credits so sub-packet refills are preserved. */
+static bool seg6_oam_ratelimit_ok(struct inet6_dev *idev)
+{
+	u64 capacity, elapsed, now, room;
+	bool allow = true;
+	u32 rate;
+
+	spin_lock_bh(&idev->seg6_oam_lock);
+	rate = READ_ONCE(idev->cnf.seg6_oam_rate);
+	capacity = (u64)READ_ONCE(idev->cnf.seg6_oam_burst) * HZ;
+	now = get_jiffies_64();
+	elapsed = now - idev->seg6_oam_stamp;
+	idev->seg6_oam_stamp = now;
+
+	if (!rate) {
+		/* Start with a full bucket when limiting is re-enabled. */
+		idev->seg6_oam_credit = capacity;
+		goto unlock;
+	}
+
+	idev->seg6_oam_credit = min(idev->seg6_oam_credit, capacity);
+	room = capacity - idev->seg6_oam_credit;
+	/* Check for saturation before multiplying an unbounded elapsed time. */
+	if (elapsed >= DIV_ROUND_UP_ULL(room, rate))
+		idev->seg6_oam_credit = capacity;
+	else
+		idev->seg6_oam_credit += elapsed * rate;
+
+	allow = idev->seg6_oam_credit >= HZ;
+	if (allow)
+		idev->seg6_oam_credit -= HZ;
+
+unlock:
+	spin_unlock_bh(&idev->seg6_oam_lock);
+	return allow;
+}
+
+/* RFC 9259 adds step S01.1 for O-flag processing before the local action. */
+static void seg6_local_oam(struct net *net, struct sk_buff *skb)
+{
+	struct psample_group psample_group = {};
+	struct psample_metadata md = {};
+	struct ipv6_sr_hdr *srh;
+	struct inet6_dev *idev;
+
+	idev = __in6_dev_get(skb->dev);
+	if (!idev)
+		return;
+
+	if (!READ_ONCE(idev->cnf.seg6_oam))
+		return;
+
+	srh = seg6_get_srh(skb, 0);
+	if (!srh)
+		return;
+
+	if (!sr_has_oam(srh))
+		return;
+
+	if (!seg6_oam_ratelimit_ok(idev))
+		return;
+
+	psample_group.net = net;
+	md.in_ifindex = skb->dev->ifindex;
+	md.trunc_size = skb->len;
+	psample_sample_packet(&psample_group, skb, 1, &md);
+}
+#endif
+
 static int seg6_local_input_core(struct net *net, struct sock *sk,
 				 struct sk_buff *skb)
 {
@@ -1913,6 +1988,10 @@ static int seg6_local_input_core(struct net *net, struct sock *sk,
 	unsigned int len = skb->len;
 	int rc;
 
+#if IS_REACHABLE(CONFIG_PSAMPLE)
+	seg6_local_oam(net, skb);
+#endif
+
 	slwt = seg6_local_lwtunnel(orig_dst->lwtstate);
 	desc = slwt->desc;
 
diff --git a/tools/include/uapi/linux/seg6.h b/tools/include/uapi/linux/seg6.h
index f94baf154c47..b0b16e7dfb49 100644
--- a/tools/include/uapi/linux/seg6.h
+++ b/tools/include/uapi/linux/seg6.h
@@ -45,6 +45,7 @@ struct ipv6_sr_hdr {
 #define SR6_TLV_HMAC		5
 
 #define sr_has_hmac(srh) ((srh)->flags & SR6_FLAG1_HMAC)
+#define sr_has_oam(srh) ((srh)->flags & SR6_FLAG1_OAM)
 
 struct sr6_tlv {
 	__u8 type;

-- 
2.56.0

