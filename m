Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446952;
	b=sFKEJ281Nb1lONiYeBCI3QC0losZ6RWY7WKy8wvAy9WGpDag0HN+Nsao3EK29+Sd1eAU
	 tTeaX4qohdedav/QPvc9s/B7G8m167YKd/e+ELOYCUXxR/wlx5pw+3demd86R3OrU3CS/
	 j14aJQ+3Mc7bB0pQ6McUU5YWJ+S3Q/k5oP/daoVlqFtUL3D+RPaeySI9SwaZxvNzSrCFJ
	 FuyQrS+8gfgRO/BtJFL0Ld1r1BbzGoE08RaZBkx8UTbwA66cX6HkK3DjJXquHFv/3bvSs
	 5bT/g9D9VsRtX0mu6G2SdsM+YTgJV18tl3LNyDerop1GC5o7fw/4oNy8vnFGLz+yPvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WxQteLpr1xLVUKEUEoFwkv5V+NYmXXinEZ2ZfceIygE=;
	b=QUFmCSkxhGiz9UHh0aDLOonf1PGKORkpO4b+lSS/F2CmUrD/jGBuEzcgZKIyohvuofdI
	 dAvl/w1hSLWykmo/hjOT4NUTzq67GZ/ueXOj1ZbhiCuEYcKtMC09+kA1mqN67koeRSUpk
	 KZASjZ6DVVbE2ALiRSxpHW3ukYKZz+5uOOd/nzTjNFuiMNSnZMFmBaqWw4calj4aQ9KF8
	 RPsVaIrugQvUiTNWSFGBbe1kZ4VTHHImUQBvaKWtKVyUObU7IFNwSucdT54PwSKf+ECmG
	 enK8Wr1+F63AAU9e1VXeBSjTz4PLuQR/9uRD6PF/GNFxzFiSa/+fd3Dq0NopgSgrVUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g96RqFJU;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F05606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F05606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g96RqFJU
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f59f770a06so28333345ad.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 00:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446951; x=1799051751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WxQteLpr1xLVUKEUEoFwkv5V+NYmXXinEZ2ZfceIygE=;
        b=g96RqFJUU3TTodmg9tZy371/ETKkru9xQbJaaqrYZ96jtH4AjDCVM+8xTMSRqi5g5e
         pBm/v6yIcbWVb7Y2VrvWAsbtN+nmfpMItn27VV/pw9FIE0vqgcVfgjdGFCZrZlk84Zfh
         /7ZZJaMorr+wb8NyMPF67jKli2BBwruhvszdB2d9a18yIoglqvBJiIarN588zW9BqEJn
         N/2Y4M2N8UgYta9nTHn6wzGLSvrsrlSuB5DZoOVVyESKNnN1735V6VcC2vQClWOokNgn
         m5OugWnKQoKWD79C/tfkk1SrCE9UU/1fW9qACan/XqrBYhjv1I/KlVqEogb71jp2Ltaw
         4W1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446951; x=1799051751;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxQteLpr1xLVUKEUEoFwkv5V+NYmXXinEZ2ZfceIygE=;
        b=2JRmCaDJhj4ksCf6fIX33CNpG3lju/+wWCiQlobjmuZjSE5inbbf8gcq2EoHaaN7Ig
         6cfagq2QpFJcFs9bz23E/JhIctk1XPt2/0abK0qNxfyjy4ns33e8LcISHxFm/7XtF0Hj
         O7xtReUphqNrp28DymtXWlffEZlS2dfk/wsWX0Zx6pujpZKJt2WXclkFmK4UVl6tIb8O
         ktDgDyxI1aAiX7WNZEqs8/Fo8qDK+q51bxfVuk1F2D+0h8e/6Re2AHPlEsHPb3lAS+OB
         Xdg26HQ/viqhb8QwU1SLNer1s8hXHxpzMBd1Ehj1jx6VDkLnWuN+Rryd5QDlEZtexgWB
         FP1g==
X-Forwarded-Encrypted: i=1; AL+hErHcTaAM7YTvYl7U7WuvAbev8RmSAsd3JhT3vyjxqt4cCVfFdLTDGiseFcq4q+eVi0NydYy1m54=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFA77zmIx1Rt/nG9ZDyze3ScEWDe6Tm+/0qZERHTKjqN0NaP5r
	xtc9Z//R95KjzeFz8TI+GXXmOqBQwSKi26m5wz2P3XPl0sl2M1c+4qpXrih6XQ==
X-Gm-Gg: AZFdTZdHOLHSMWu0TARA3Xv57ymCGhSpbPwEwjHaPfJeh0MJ3b2IQpzTgroolK3DP9r
	1YAxUISsQynu//nkJeIB1mWrLbUH3UUka+0hoMHtf+HfCIik63jtgkjkzdi+V0QDKkSqL2/u0Ip
	I3RtB7TCd6PRfrH8b24d9GXdFHosRvgakqQ+06dn/yEp0wzECUFEF5IdRNmH2nBiexzHu4Jf2Rs
	NwHN6VS+Ybnmyaeuw14b6m5jgKK8ExtVH4xWLrLQWrNXxjtB9Ae9Dr5rOVpBDlSVbIF9oNIj7MT
	gXPBMst4w2wG6Q+hpUeblGvy5nA97X6VI3FkklBRk7FYsFj6MVCkmjworLlZwsNdA2XMBzhP5+7
	XFdPSAILjG6Gf65XksJaUpreFxJl8m4j1IeKEbWfEXq6v+zlFA8OX92jfmViJRn41pf8ZRPC+hY
	3lG99cZ8Z+BOohZMhmqfZxIrDX0zJ16yhhUOC3OqWIGmnyvCTnrNPdZ3Ween6HpAsbPM4GJmavh
	HpHn6bdpRdB8MI7no/jNYKZIEud163zGo7O1kYLV+Vrfzv26TgXPLJ33/5ZKJnM8jbPVFMDnQvm
	gh0kztEJqPeUv6FX5wx/mFK+cqa3m+wRDfq/QgGilZSWl6vlJxt7VWpkXm0jixHJhQ==
X-Received: by 2002:a17:902:cecb:b0:2f0:dc93:78a4 with SMTP id d9443c01a7336-2f772126fe2mr163459855ad.26.1798446950653;
        Mon, 28 Dec 2026 00:35:50 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a511353sm177489505ad.54.2026.12.28.00.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:35:50 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: count qdisc transmits in the tunnel recursion level
Date: Mon, 28 Dec 2026 17:35:36 +0900
Message-ID: <20261228083536.578-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

iptunnel_xmit() and ip6tunnel_xmit() drop packets that are nested too
deep, based on dev_recursion_level(). That level only grows for devices
without a qdisc and for the tunnels themselves. A device with a qdisc
that can be bypassed calls its driver from __dev_xmit_skb() on the same
stack, but is not counted.

Up to MAX_NEST_DEV such devices can be stacked between two tunnels. With
three VLANs with a pfifo qdisc on each gretap device, a single packet
overflows a 16K stack before the tunnel limit is reached:

  BUG: TASK stack guard page was hit
   ...
   __dev_queue_xmit
   vlan_dev_hard_start_xmit
   dev_hard_start_xmit
   sch_direct_xmit
   __dev_queue_xmit
   ...
   iptunnel_xmit
   ip_tunnel_xmit
   gre_tap_xmit
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can set this up in a user and network namespace.

Count the qdisc path too, separately from the level that is checked for
devices without a qdisc, so that nothing changes for them. There is no
check in the qdisc path itself: stacks of devices are bounded by
MAX_NEST_DEV, only tunnels can lead to another stack.

Since tunnel devices with a qdisc, such as gretap, now add two levels
instead of one, raise the tunnel limit to 8. The deepest stacks tried on
x86-64 then leave more than 6K of the 16K stack. Keep 5 with KASAN, where
frames are much larger.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
(also with PREEMPT_RT) and 6.18.71.

Fixes: 6f1a9140ecda ("net: add xmit recursion limit to tunnel xmit functions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
Nested gretap devices with the default qdisc now reach the limit after four
levels instead of six, and earlier with VLANs in between. Tunnels without a
qdisc can nest four instead of three deep.

 include/linux/netdevice.h      | 29 +++++++++++++++++++++++++++--
 include/linux/netdevice_xmit.h |  1 +
 include/net/ip_tunnels.h       | 11 ++++++++---
 net/core/dev.c                 |  5 +++++
 4 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e7a91d3febc..3f1dba67ec2 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3716,10 +3716,25 @@ DECLARE_PER_CPU(struct page_pool_bh, system_page_pool);
 #define XMIT_RECURSION_LIMIT	8
 #endif
 
+/* dev_recursion_level() also counts the devices with a qdisc that the packet is
+ * nested in. They use the same stack, but are not subject to
+ * XMIT_RECURSION_LIMIT: MAX_NEST_DEV limits how many of them can be stacked.
+ */
 #ifndef CONFIG_PREEMPT_RT
 static inline int dev_recursion_level(void)
 {
-	return this_cpu_read(softnet_data.xmit.recursion);
+	return this_cpu_read(softnet_data.xmit.recursion) +
+	       this_cpu_read(softnet_data.xmit.qdisc_nest);
+}
+
+static inline void dev_xmit_qdisc_nest_inc(void)
+{
+	__this_cpu_inc(softnet_data.xmit.qdisc_nest);
+}
+
+static inline void dev_xmit_qdisc_nest_dec(void)
+{
+	__this_cpu_dec(softnet_data.xmit.qdisc_nest);
 }
 
 static inline bool dev_xmit_recursion(void)
@@ -3740,7 +3755,17 @@ static inline void dev_xmit_recursion_dec(void)
 #else
 static inline int dev_recursion_level(void)
 {
-	return current->net_xmit.recursion;
+	return current->net_xmit.recursion + current->net_xmit.qdisc_nest;
+}
+
+static inline void dev_xmit_qdisc_nest_inc(void)
+{
+	current->net_xmit.qdisc_nest++;
+}
+
+static inline void dev_xmit_qdisc_nest_dec(void)
+{
+	current->net_xmit.qdisc_nest--;
 }
 
 static inline bool dev_xmit_recursion(void)
diff --git a/include/linux/netdevice_xmit.h b/include/linux/netdevice_xmit.h
index 286ae5a6101..c51c1015e93 100644
--- a/include/linux/netdevice_xmit.h
+++ b/include/linux/netdevice_xmit.h
@@ -11,6 +11,7 @@ struct net_device;
 struct netdev_xmit {
 	u16 recursion;
 	u8  more;
+	u8  qdisc_nest;
 #ifdef CONFIG_NET_EGRESS
 	u8  skip_txqueue;
 #endif
diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 87046ba50d4..9489b60d895 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -28,11 +28,16 @@
 #endif
 
 /* Recursion limit for tunnel xmit to detect routing loops.
- * Unlike XMIT_RECURSION_LIMIT (8) used in the no-qdisc path, tunnel
- * recursion involves route lookups and full IP output, consuming much
- * more stack per level, so a lower limit is needed.
+ * It is compared with the number of devices and tunnels the packet is already
+ * nested in. Up to MAX_NEST_DEV more devices can follow the last tunnel, and
+ * tunnel recursion involves route lookups and full IP output, so leave enough
+ * stack for that.
  */
+#ifdef CONFIG_KASAN
 #define IP_TUNNEL_RECURSION_LIMIT	5
+#else
+#define IP_TUNNEL_RECURSION_LIMIT	8
+#endif
 
 /* Keep error state on tunnel for 30 sec */
 #define IPTUNNEL_ERR_TIMEO	(30*HZ)
diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e415e..167bb29c2ba 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5069,7 +5069,12 @@ int __dev_queue_xmit(struct sk_buff *skb, struct net_device *sb_dev)
 
 	trace_net_dev_queue(skb);
 	if (q->enqueue) {
+		/* The qdisc may call the driver directly. Count this level so
+		 * that tunnels stacked below see how deep we really are.
+		 */
+		dev_xmit_qdisc_nest_inc();
 		rc = __dev_xmit_skb(skb, q, dev, txq);
+		dev_xmit_qdisc_nest_dec();
 		goto out;
 	}
 
-- 
2.43.0

