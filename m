Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037080;
	b=RUdnURAb4/2shir3rLJXcW6rO8y9KWOe5c6hkxwzBJqPW1ExpaIP51paqllrlaZqGyhU
	 cVS6guv2XvaIEwL0AQLooiPmxRu4YiyUyziw2ilZWAkI6ta+Qaz1mjZ7BtkqXRVXBVVn0
	 c2Y8dwAdfhwWarjNkstvSXAD68lw3AMnHy99AKM8BMQBVUFOHPvUr974bsRqc7bHsmt6m
	 vlL9wZ04o1oZLjsyYJ5G+AFIJRwHp14c7Mc3zRnICbThPIgDU4pPprZ3fWYLqANNPErti
	 XDuR2dUfCL2pfcJ43eq+e/CGHYWvjdJMBM8BBh8RBsxc5lu13EW1pYNwVH2HXCWJh0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1zRfoo9Xigj3yBULpF7icK8FlQdodEYck7PmEeR/EYI=;
	b=ZXQnGuY6gO4Dym0P2Rvm5ZbiHEpFTI8vXXqkEo2Ix2lfOxB+fRAeMZ2BnMXo+zPW4JEQ
	 DFm76/87xoQfESzUBo4SB0Rw4erDm5HZPJZF5LNdkbZhmCpWS8oOQpyCUjv8O7Wv9fjCp
	 o0TE4jqKDwNm55sNQxOGExxByg6rI06Hf/PAyVB/SpBE6B1MSrb8qCXTWAzcytJf7b6+a
	 qK14fMYa4O0uiCZE/DdBzjPm5s4ZT6MdVdGet6ZwmH1ReW37OIasGLTr+UrLS3Pk144AW
	 D3zt2OQWIFFpcezLsAaTHS7JXwbMhZOjgDWwYEQgT3qAAj0zSfHHqY4EmH0H9+lG82g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TPAoU4d7;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACB9606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TPAoU4d7
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso829523a91.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797037080; x=1797641880; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1zRfoo9Xigj3yBULpF7icK8FlQdodEYck7PmEeR/EYI=;
        b=TPAoU4d7SJ0TOZzb8yfoQl9EjCMZuHADxjfYpLlFe63OB5Ckb0r9AwQLXy1Nyg2mcP
         spOOlNSpXNi/cW6YSgw9p4YJIrIyDx06hSOgk/17YPJoF3e5Hqo5g1++PAUPJh9qRnq6
         4H1YhTlqNATXApV5ZFud6hBP/5j5S0bsuB+Aig7rhTP5GDbOKbti/wXqQIkoe7gA+P63
         JOHvLGu4MtrN9rurhakKte6nrnDtzuX0SXtMigmm73VL0o8Jehlv5R0llKLXU1pnal64
         q07257Re6Y/8STVKnkfpkUVDqRaUiIIPqf6BuDdnj1e9/xWnyRiYWV4W+R/6hD4eJ6nS
         6BTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037080; x=1797641880;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1zRfoo9Xigj3yBULpF7icK8FlQdodEYck7PmEeR/EYI=;
        b=ozYngfBWmkhzJDfVTUPozAfPZ/cWZMWGesctarW4HZAx5JWcefR5MVqRfGjF7yN25P
         nyzyhvw4AI/7QlKg/TGQrbFNLkZ9Jl5b9yzVvekDMS/Kpzfyfa/1ribHTN3WoWMbWjDH
         GifGcvFehRNwGuTVag9GORnNlQleiiN3pNZtstnSPnOdWQanLqBMuUQUTYxnh5l5EzYs
         aDHRH36bT3Cvz+AAFmjE0OTJ85w8brSHuxziW6es7eZAldZfR0REQ4jRvF5bVHWu1tg3
         iYuZM0uEvUj92kifDouB+bXlr3HyLd2o03/58ZDJj4ZcVWhCEASNCC3vSquSvZhdN7DZ
         tEdA==
X-Gm-Message-State: AB4q+uH9PHTNOHyMUqivBfh+YoLKJlmPv4/hTp8WU6zQ5Ewk+wZVPQKL
	k9yOCol1L4p3qKWz9RWMu8nZ4VeztuTQOhc2U+rxJDrwNZAmgbAOz4vS1wJTFG3E7d2qWdyLxmw
	0SgNHKE4=
X-Gm-Gg: AZFdTZcECO/hzMx/mydCeBcqzxKTvrITQaUcvXU7uqM0BxEBrfUW/FDosdrTvzZPaJQ
	xN+f6tNp7VBXOYAOBTzGzcOohxWL6xaDMFebefT8GKM3SN9uP972FIIXr3FQUVw7ylVGp0E+rIV
	vRkNLk0p1Y5fOFsxs/K3TuL0qs0ad1sXx75R1HsnqMQkHlJ1GOABzGHj4Cw+3WFErpY4Zm61sXO
	ThBk7HqLlWaRQOHmc0QsnQTCTbq68JbtE60tp6WpwBOdNAxaoSRkiKk+aLUmMTrnB1Bs8AQSRhV
	sZH8fvnZeBuOEOiMmotr4NTNtZ73xeT/rnR726lh2eGj7HSP5SktuDVbm78omnWJkyUyhmU47Dz
	yvWHlwSfpuGqoA981TAh1ykdcDx/Xl9TjEVdWL8nC26PgWJ3qaOfV1Qw0Sy1IEojGFm9eSejrM4
	JQ5QU1A0ZyYgBX1cE/M/VMbWnqvvvr2RjXvErgB39qzd3EODXzskV7r4TQYNJqBt6leDqRFEz29
	alHxjTF8/cgFdE2eHxeCyB2IFGyS/J2B2mMlf1HYhAPuFrlz8rzuADDBjrvzqxXFFiSRdsvvbM5
	1jQlT3qSV4hbMZeotjQ+SKYhXPmjTcQD3XU4nQptdiaI+/X/dhNlho/Z6CloVmR9bJo8
X-Received: by 2002:a17:90b:258f:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b8e0624c83mr253203a91.13.1797037079842;
        Fri, 11 Dec 2026 16:57:59 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf339f31sm5848154a91.1.2026.12.11.16.57.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:57:59 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 1/2] ip: do not overflow the flush buffer with an oversized message
Date: Fri, 11 Dec 2026 16:57:56 -0800
Message-ID: <20261212005757.3487271-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

