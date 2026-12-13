Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189633;
	b=Yp/YaMSt56e9T3GTfleHcnpbdXY44d3o6c9wmWm1xybJ4j13PogQ4+JF0CGhBxJHODV3
	 gcX4vJ4N45Amgq/+DQpMhmDqW2wfKELecIAEQwl+zZ3CjW86OqMl6B4Sy3031IrggtHtq
	 hok33VmFp1EQFBnSrpMEiKVH0ifIwWzBrHL5tuQgyV2JB1Ysrv00FMfl0Mbhh0+M9FF/b
	 /uarmsbM15uYVWVpGe4mr3wtjy5p2UUvFJ3uPk+isx3L0lmi0Q3hfhm9rRyLneiJhWtiv
	 tQoCj1XbYw0zLSBuLL66pwgkawIXDl0hm+QUz0Raws8c4x4SqDpVY/dqv3kvzB1zZ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IK2Xp5lPZZHNbhUMUQVmxJsV0mQFnoZJgaIXrzPa88M=;
	b=qOfNnLBHtw9vifh3+zYkEj7+AJX2M652f41UPKWlbsT3ZjVg9wBap/ix25IJ9Ha3VoTv
	 UsgBYUVpuPmULJY4Esv2gUMDeDvYZmUvc7kZqSSZ/JImkdocbno1bvPgzaZ307En89sg5
	 Qy8IUPkIBtbnRs0xj8VW/vrZvx6p7upXnzS928bKzBA2Qma0uqh8fuxqy+l3boPBNlr6c
	 X4z4exiXKhymdTOEDx5Jwoa/sZ0Hpvdc4+TTUllNcAC+JsyDWN/JRW4whQvnfphTljfKh
	 8I8qhTP7dRKqTfZsQLYhwMhDZjrSOkvZqTtrf8YsuLfYyCP2DhpaccBPlwuxOq93/2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S1SR8Go9;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA65C606A32D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 19:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA65C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S1SR8Go9
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1c01e6581so226885a12.2
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797189632; x=1797794432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IK2Xp5lPZZHNbhUMUQVmxJsV0mQFnoZJgaIXrzPa88M=;
        b=S1SR8Go9qC74+4mL9iEbjy7uHdPB1A3YzzHrn0zMQkIP3seIR5l0k4vf/ZF9kT1G2M
         dvsX0ExOMH8y3NLxzCua2mi94eFsB0m/oyy00EWot7StaBoYeyREktOCevRZmSLjbXtq
         Wz/0SUhEiz7BU244beppF9md75oJo61UDN8aYjkfQhapXZ6ODJrQJjoDQe1bsFTtf99/
         b+VHDMese418FUEd0ZRzc89MotxH1hvUiJ1hUCmR2zKagIxgNdyfNA1snUj2ch1Sb0lz
         dgs9NSdkjsJoIfhqHEz/1D96ix1Ls6My9J3DEFMAusfraQIvIXsR0FVh3Khzhv50byl0
         Qrag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189632; x=1797794432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IK2Xp5lPZZHNbhUMUQVmxJsV0mQFnoZJgaIXrzPa88M=;
        b=BnqycujMXuMwgUJUozPRpYB43o/rd3C4cImX2c9j50+FOG41MzZSu4iFSX+hhWpdgU
         QlUdui0/wBtoy0DLcID0bnw3d6u0MzqJLdqRjG40n8x36niBwCBLvH1W10js/djGol9W
         7n7Uh0MMbtGfM2UBW4r7LEwp1UOKB11exMNqqQrNGWNP8SJM4jTRJeGbxMVMHmgPVD+J
         tVrI/j9rnVnUlkcAMEP+O5ccnHiSvQAjKMsRCEo7Zr0cvw65e6d3R+FGQ4mLD7DYbNFq
         59/p4Zq6nKdLM8K2bJ+8bjJSobPexCIr0T0eGJlvxH9yhNaNau0Dyy7J0PeqZil/I6Fa
         rIBg==
X-Gm-Message-State: APuU4Z+PJxRc+Gk1zDFHs/W9mi/bAw57UCSbWMnoAcuVoteQOR6nNtFH
	XruVIuH721pDa1Kz7p5eZr57/HIwUXF37eO3R/FU3sMZnxqljw68RXmQr+2+lDzZjlEiCZ95CZm
	eus8VcIM=
X-Gm-Gg: AZFdTZdOnCU393wI09a3xdN9Mg5hRu1rVavbM0Qpx9UCs9KZtLiSP1DYcJR7TsgbOwt
	OEs2eBURJmb12OnOWxr46dY9yQEaO3cTvOOfRDIln0hs8IU/rAMTZ4ThOMQbM95tOlAk3ke1Fl4
	Vt3y9XOsrFmR3owCUv+fwB2JFdvrywDixUJYoyiS+xt7W7yF9OY3gCUFqLbjwFXsh6qHM86U1uC
	IBKd0vN85eMiXEMru3UaLNqK79YasPY/3BPtv/IG3wafD+SoCu0M49l651qBKuOPegl4TKFJiAW
	AEM5a65jK3MX1UCk0B7Ttk2mkMR25wWV6aHp22rQqyVTzADC/3SY4+xHQg5kC1J9sZaeg4BXHHY
	NXpT6z0jN+wLS9k2Xq4ifkA5zNy8juoKtt/NrugQ5sgIhDt8bS7zJcUISTI09BnYTnubO6ii8pz
	NCRGv+++ho//i4JgwdyC/orjrnr975XoXk4uWbaJqzU/3BnUCYACbVGIyzfJahUFMcI8BamdJjn
	yhvHdxrRhVxdPLILR3tBfGDIpDOAPiBiBv3w7NuwQx93/fAvo49xUIimQTQY/yXpYEGw9FlSddG
	xMqTw4qhjoVIjrux+6ysvaPc/yJfnLKRdp/7TlR+pob/OENG7kysS+hTOjX1j5VsGMUtEYz9PxO
	EDcnQGTC3QN+2nA==
X-Received: by 2002:a05:6a20:244c:b0:3e8:b7fd:6288 with SMTP id adf61e73a8af0-422f4145be5mr4158647637.41.1797189632430;
        Sun, 13 Dec 2026 11:20:32 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf20d8sm1396531a12.25.2026.12.13.11.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:20:31 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 v2 2/2] ip: do not overflow the flush buffer with an oversized message
Date: Sun, 13 Dec 2026 11:19:50 -0800
Message-ID: <20261213192029.1501441-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213192029.1501441-1-stephen@networkplumber.org>
References: <20261213192029.1501441-1-stephen@networkplumber.org>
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
If a route had an excessive number of nexthop entries (about 110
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
v2 - needed to account for overhead - kernel doesn't allow full 64K buffer

 include/libnetlink.h | 5 +++++
 ip/ip_common.h       | 7 +++++++
 ip/ipaddress.c       | 8 +++++++-
 ip/ipneigh.c         | 8 +++++++-
 ip/iproute.c         | 9 ++++++++-
 ip/tcp_metrics.c     | 2 +-
 lib/libnetlink.c     | 2 +-
 7 files changed, 36 insertions(+), 5 deletions(-)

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
index 3f55ea33..d55293c1 100644
--- a/ip/ip_common.h
+++ b/ip/ip_common.h
@@ -6,6 +6,7 @@
 #include <linux/mpls.h>
 
 #include "json_print.h"
+#include "libnetlink.h"
 
 struct link_filter {
 	int ifindex;
@@ -219,6 +220,12 @@ int ipstats_stat_desc_show_xstats(struct ipstats_stat_show_attrs *attrs,
 #define     LABEL_MAX_MASK          0xFFFFFU
 #endif
 
+/* Batch buffer for neighbour, address and tcp_metrics messages */
+#define FLUSH_BUF_SIZE		(4096 - 512)
+
+/* Larger flush buffer for routes */
+#define ROUTE_FLUSH_BUF_SIZE	(2 * SND_BUF_SIZE - 512)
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

