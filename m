Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037065;
	b=AAgg4pX+6thTGjRfo0XoGRSVeGcxXo3JvPyNGDn89doU36FepsR6+D5sE7utZ0UOMsW2
	 QcXC7D2jFWNsnGJJUjwg8N0MSygMBJjCUlJZYwC8G67Qor42lmtX1cCdBtzrX8FPEr3Ae
	 sSprz8bSO3XSslKqaIbMS0pw8VH26B/RiscOXZuTq9vC4/AZdbIZpU8n8+U4AOxi66JVg
	 CzlSI6h3gdXqCGEoT5R8807IN0L/uH/zqIcZrJma6WJ351T//ywCpBvMmsgnTMSv9cBig
	 gRNgAxKZx5cLouDdoB4G1ZWyCg8NV5tBNPF9rg1mmDod+uLny7FXGnw7iNtzAMXChaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1zRfoo9Xigj3yBULpF7icK8FlQdodEYck7PmEeR/EYI=;
	b=ugEvuQV/4REdSXkDvKmuBKLFuYtarUA8ofCCVLiiKn+vtRhl244+jFmjM5btC53HyAmi
	 kdtM2jFDkVax/L/jACBiGS8bzVdgJQUO+0N1wlrvVQ9j6aM1Eh4um5Jiqy1QVkMWcxSWO
	 zpg6QqWnTt9c0Sw/c2Xu6z/OOIr/r9jBN7YWHxHmZO0bf4aSh+1Hs3XlDib3rkXHp466r
	 HAo4QATyMSa0MjZaE33pHOJXfgVPdoZ+Xy41dXzvhHDO9xWWlsgvO5LLB2+QtGtyt/8yv
	 RE5BBx4xUt0SkZMfBfGX1bfKXiLbz4TCLXLs4Kxt///Tas/Orjqu9e2hI5hNxbbnw6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="CVqvJ1/K";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61367606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61367606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CVqvJ1/K
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04e3bf46dso12692545ad.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797037065; x=1797641865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1zRfoo9Xigj3yBULpF7icK8FlQdodEYck7PmEeR/EYI=;
        b=CVqvJ1/KjylTFDZboh5hbFV5rbPEBrwhxkA81IqsdSXqQekXnbFVdDKMj25u8eRY8J
         F18AVoUbV7KBBTiirOzM1LtwZkJV8utLAKNZyw8/Z5CBeQse+1mlKam9scFCVyKxQQfU
         CAywb7wJLvCFkQCyZSgWPxTLEaeUGCwcTKuNxXGg+/O0EPFkBh7dGubz5mNDG2fbDE2z
         SYpYfSMEBWlyq6cGvg7bavXworXmzHZJd9Mxyy4/t/o1xJMnhL64fZZH32xEwM9PlZpo
         eGx2xHESjcMSxVyEO5VXt1EKz/I4nEbZLNr0yyY68FABDW3s8fIPHjwdmIC/NCS1uwF+
         WW1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037065; x=1797641865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1zRfoo9Xigj3yBULpF7icK8FlQdodEYck7PmEeR/EYI=;
        b=JgR05/ViTGuCXCmtuDT7FXRm2e06JBEiNO3kVAiicyC16lRVosb5g3SJXmkS16tAOw
         kJCOziHxWPPFSzIqjRsoRikYFg4Cn+OxBypltNE3gv4fslsWmObVV0HIqrXwmO4b0en9
         24UVKyEAPBum/BROG3mvhjV+Q2yoLyOwxTLaoQTpsBDXMRNmqDKxOJ16E5nIwiFTmtcV
         JYWofNO9V14Gf66x1x5GksCYmTCsbQQXS0MiGYFJW0V3pGylgoFl3HKfH0FnHF72CozC
         KnwTYcl6KioDzjK5DQomM2SEaz6PENmq4HiVBpuUGOUywRfE5vUuy0cAIQ7aFHp+6el7
         Xdig==
X-Gm-Message-State: AB4q+uGLPcODE/h2g+RqGZPY0UPfC5SRQh9rOss5J1fB41jr3fygWr65
	ncPSyKxwz78pbRuGiDoUHbca4PSQ5uOqEh1Vnz7di31ymHuz0NFnc8Hv44zK8B3GtPW+LH3a1fA
	P6bSJC98=
X-Gm-Gg: AZFdTZeGiYEx7ABd0FVCUbk+weVqRsLBPWcoHY0d4AaPlFS6aHEw3uhpwY0Nut0Zk6I
	lORD2ZqGUKjZACqwZaKx0AMACNSSplrxZB1JD8e7qeocMu59N224PlVIaOlUEN0Oc1AG9IYFEYR
	N8fb0zZoeQnkemQ5xpSe7e8XbY2RB2A2CKCVmF9lO7GLngwsp0AmLtqb5SCEc+EK15kIovP/TVL
	HLh+KIgt/f3ira0VOWX7ff1kUjc9vhydMKhUnjVr+PfkgPnpjHoAyfWcirJbZBtvgAw0MCKsMmA
	WLS3FyX5gTUj+cvoJc1/5jx0RUD028v00fuzgDrhBuWyHTEwX9a925oYvKs51T0Z8OwLjUW3mt4
	1xzz0lV2f4ClEoT5Qt+sVcd342FWCu3ki1dzo284nk/USaOlqVh2e5NJehgxTfOpboZKYOeRAKt
	58fJqiFbm2VRbFeg7blky2nP6IsXuBfzvVk6dERY7JHFHyo7TfUqDdHzECFKHBY0iJ08EPLyfjT
	xzXstLSM+yT6rN4YBM0D39ns83knBLAr+CqkgiVACDyODiDTK1b9KxCM/7OmHZpCGvEC3Oof17R
	SlZNlMv/jvIpKS6AQKKHHZ7OjTy2ov2pnlXiiVc4ypkitpqkXw+7LdBz5ANHO0QisFih
X-Received: by 2002:a17:903:2b0e:b0:2f3:feb7:1cf8 with SMTP id d9443c01a7336-2f47ba0c5admr41281045ad.52.1797037064825;
        Fri, 11 Dec 2026 16:57:44 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990e57sm27536245ad.33.2026.12.11.16.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:57:44 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 2/2] ip: do not overflow the flush buffer with an oversized message
Date: Fri, 11 Dec 2026 16:57:40 -0800
Message-ID: <20261212005740.3486712-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212005740.3486712-1-stephen@networkplumber.org>
References: <20261212005740.3486712-1-stephen@networkplumber.org>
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

This fixes an unrealistic corner case found by code scanner.
If a route had a excessive number of nexthop entries (about 110
IPV6 gateways) then attempting to do route flush would overrun
the stack buffer.

The solution is to increase the on stack buffer to be the largest
possible message that can be sent over netlink socket. Flushing
of neighbors, addresses and metrics can not bump into this limit
today because they have bounded size.

These sizes were open coded in original iproute2 since olden times
and are now replaced with proper #defines.

Reported-by: Anthropic OSS scanner (ANT-2026-SBC56TAT)
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 include/libnetlink.h | 5 +++++
 ip/ip_common.h       | 6 ++++++
 ip/ipaddress.c       | 8 +++++++-
 ip/ipneigh.c         | 8 +++++++-
 ip/iproute.c         | 9 ++++++++-
 ip/tcp_metrics.c     | 2 +-
 lib/libnetlink.c     | 2 +-
 7 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/include/libnetlink.h b/include/libnetlink.h
index e1d93119..aa92200a 100644
--- a/include/libnetlink.h
+++ b/include/libnetlink.h
@@ -44,6 +44,11 @@ struct ipstats_req {
 	char buf[128];
 };
 
+/* Send buffer requested on every netlink socket; the kernel doubles it,
+ * so a single message larger than 2 * SND_BUF_SIZE can never be sent.
+ */
+#define SND_BUF_SIZE	(32 * 1024)
+
 extern int rcvbuf;
 
 int rtnl_open(struct rtnl_handle *rth, unsigned int subscriptions)
diff --git a/ip/ip_common.h b/ip/ip_common.h
index 3f55ea33..f73c6ef9 100644
--- a/ip/ip_common.h
+++ b/ip/ip_common.h
@@ -6,6 +6,7 @@
 #include <linux/mpls.h>
 
 #include "json_print.h"
+#include "libnetlink.h"
 
 struct link_filter {
 	int ifindex;
@@ -219,6 +220,11 @@ int ipstats_stat_desc_show_xstats(struct ipstats_stat_show_attrs *attrs,
 #define     LABEL_MAX_MASK          0xFFFFFU
 #endif
 
+/* Batch buffer for neighbour, address and tcp_metrics messages */
+#define FLUSH_BUF_SIZE		(4096 - 512)
+/* Larger flush buffer for routes */
+#define ROUTE_FLUSH_BUF_SIZE	(2 * SND_BUF_SIZE)
+
 void print_rt_flags(FILE *fp, unsigned int flags);
 void print_rta_ifidx(FILE *fp, __u32 ifidx, const char *prefix);
 void __print_rta_gateway(FILE *fp, unsigned char family, const char *gateway);
diff --git a/ip/ipaddress.c b/ip/ipaddress.c
index fb9c05ee..40aeb7df 100644
--- a/ip/ipaddress.c
+++ b/ip/ipaddress.c
@@ -1569,6 +1569,12 @@ int print_addrinfo(struct nlmsghdr *n, void *arg)
 	if (filter.flushb) {
 		struct nlmsghdr *fn;
 
+		if (n->nlmsg_len > filter.flushe) {
+			fprintf(stderr, "Address message of %u bytes is too big to delete\n",
+				n->nlmsg_len);
+			return -1;
+		}
+
 		if (NLMSG_ALIGN(filter.flushp) + n->nlmsg_len > filter.flushe) {
 			if (flush_update())
 				return -1;
@@ -1992,7 +1998,7 @@ static int ipaddr_dump_filter(struct nlmsghdr *nlh, int reqlen)
 static int ipaddr_flush(void)
 {
 	int round = 0;
-	char flushb[4096-512];
+	char flushb[FLUSH_BUF_SIZE];
 
 	filter.flushb = flushb;
 	filter.flushp = 0;
diff --git a/ip/ipneigh.c b/ip/ipneigh.c
index be537187..42edc558 100644
--- a/ip/ipneigh.c
+++ b/ip/ipneigh.c
@@ -369,6 +369,12 @@ int print_neigh(struct nlmsghdr *n, void *arg)
 	if (filter.flushb) {
 		struct nlmsghdr *fn;
 
+		if (n->nlmsg_len > filter.flushe) {
+			fprintf(stderr, "Neighbour message of %u bytes is too big to delete\n",
+				n->nlmsg_len);
+			return -1;
+		}
+
 		if (NLMSG_ALIGN(filter.flushp) + n->nlmsg_len > filter.flushe) {
 			if (flush_update())
 				return -1;
@@ -604,7 +610,7 @@ static int do_show_or_flush(int argc, char **argv, int flush)
 
 	if (flush) {
 		int round = 0;
-		char flushb[4096-512];
+		char flushb[FLUSH_BUF_SIZE];
 
 		filter.flushb = flushb;
 		filter.flushp = 0;
diff --git a/ip/iproute.c b/ip/iproute.c
index 067569c2..14b45835 100644
--- a/ip/iproute.c
+++ b/ip/iproute.c
@@ -803,6 +803,13 @@ int print_route(struct nlmsghdr *n, void *arg)
 	if (filter.flushb) {
 		struct nlmsghdr *fn;
 
+		/* Buffer holds the largest message the kernel can send */
+		if (n->nlmsg_len > filter.flushe) {
+			fprintf(stderr, "Route message of %u bytes is too big to delete\n",
+				n->nlmsg_len);
+			return -1;
+		}
+
 		if (NLMSG_ALIGN(filter.flushp) + n->nlmsg_len > filter.flushe) {
 			ret = flush_update();
 			if (ret < 0)
@@ -1742,7 +1749,7 @@ static int iproute_dump_filter(struct nlmsghdr *nlh, int reqlen)
 static int iproute_flush(int family, rtnl_filter_t filter_fn)
 {
 	time_t start = time(0);
-	char flushb[4096-512];
+	char flushb[ROUTE_FLUSH_BUF_SIZE];
 	int round = 0;
 	int ret;
 
diff --git a/ip/tcp_metrics.c b/ip/tcp_metrics.c
index 6b9e6831..d24e0b99 100644
--- a/ip/tcp_metrics.c
+++ b/ip/tcp_metrics.c
@@ -452,7 +452,7 @@ static int tcpm_do_cmd(int cmd, int argc, char **argv)
 	f.cmd = cmd;
 	if (cmd & CMD_FLUSH) {
 		int round = 0;
-		char flushb[4096-512];
+		char flushb[FLUSH_BUF_SIZE];
 
 		f.flushb = flushb;
 		f.flushp = 0;
diff --git a/lib/libnetlink.c b/lib/libnetlink.c
index f771c3f0..43daa29b 100644
--- a/lib/libnetlink.c
+++ b/lib/libnetlink.c
@@ -194,7 +194,7 @@ int rtnl_open_byproto(struct rtnl_handle *rth, unsigned int subscriptions,
 {
 	const struct sockaddr_nl kernel_addr = { .nl_family = AF_NETLINK };
 	socklen_t addr_len;
-	int sndbuf = 32768;
+	int sndbuf = SND_BUF_SIZE;
 	int one = 1;
 
 	memset(rth, 0, sizeof(*rth));
-- 
2.53.0

