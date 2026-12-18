Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562167;
	b=zDeL+LctivMK7GDyY89FBbB627F8LPJNDTyW/YwLVnDJlEnI+RbL5WQv9EypnFuR0bwn
	 mXqlhtilU21en1RCYeU+rps8TAGoTAPg3ITFywLc8N0jZBl+SlzR/DR9mFmbO1j0cFoom
	 +syligAOMhRxiwi74eGWX6oK2Z4vBAmZdFembE+gGwhJkL9S6UCPZaZLwclzqH3qfwuBV
	 1nV1MegC+JSH8wVaW5r9tsmEHFt77v4hB7sorWnjuh+nfVoH2UoFPm5BSO1/FEuC7Zcku
	 iLqPihCWW0zaiv6EklM0UkOEk6yRCiITvcrGWvfBCLNiRYKSDuUlb300GzvGCQNpwew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4RghxP1k8cTKs2miia2w8sWOoncF0Ie67Aj71CKjA2w=;
	b=4YvRxL/iffGz2t9CPDu6Tp4Rid3M8KxTjz8M2s7iH3qzrJBCHLrp2jVNvyiWPvlhp/iT
	 6BlLew91aKB1q0i7B6Gge/23ajFbLfjjn1JIBGBnWcXmc47ROJtEaHJB7cM8UBQpS74+H
	 jiIDbL67+QGloH+mcdT+viJIhwJ8yhkrQg1OMtJ8JtWsXrQ7eH42GLG2V17UPHjCOeRUi
	 xBukLGTc3TyvqvA+PqTRgZWbHLc+4R9fdBmR9LvtvLmxeGKTCR9tCcIfGTNfuqKH265dr
	 6k53EuEWEww781Ymo0z9Lmpld6xW599QYv7yZtnIXoItrKuF9o1stZXojb+WqZCZXWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qe8An63Y;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4590606A687
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4590606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qe8An63Y
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41b099809so1147225a91.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797562166; x=1798166966; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4RghxP1k8cTKs2miia2w8sWOoncF0Ie67Aj71CKjA2w=;
        b=Qe8An63YnfuE/sjvuBYlwIljmc+M5uX9rEtFp9SoVnP8pqL652Jjid3Jb9+U00u67m
         n95BPB4niYIlTbsFz5i5lZKGeHgXqpEtSxT72PLc9L0nYiLetqMJihdVW63HGN97hXaM
         kHGP2hn5W3MJlpw8Pp9dMWhdJyGp75lluWo3UPiVfxdoUVcRQxaOdk+fPTkh48CcAM98
         /9HYXK+kE3u22AfRlLb2WQmKRGyHe/iYD7T0xeQF5KjxjkTXcRWpNzaCVb4e3No0Slti
         ahgTZdoOK/GoANQmo/jpQ3A/v6ziGCkdzl3oLFIEcDqBYMSE2UtgZrGwnKf71graKwqQ
         NqEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562166; x=1798166966;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4RghxP1k8cTKs2miia2w8sWOoncF0Ie67Aj71CKjA2w=;
        b=Ue6DzVM55bFUu4ZNqPF+WbyjHvkRj7SQEuOyjfYDW3hQLivDBwABF8AA7hIlYMAJWh
         OHOOqeEZM702aKKPFyrmd09BmeS9bXNugUpqd+mZXRMzagYDkbbmg+PTBOvP245y2rsU
         LS7rnDIA+G1CxqEOT7Vv4hQKZLW08ac6wJTJsw7yEfK+fD20PiS6r6ilq15NeZWlTcCx
         iKz1Xox9sjJ5dMcAJyuQ3+HQwgibgrUr2aLkiEhDKqGzXo3QRmXva6e1N7IVOO3bc9fm
         shAipWcqbvuF6gJju2oIjEB9IT109f8yrH2JOloPqm+0U3ReijuQcfqW4laBEx+rbsoF
         mKcA==
X-Forwarded-Encrypted: i=1; AL+hErGHw3qS/aOrlYtxgBm8z+2aD3+hJL/xIq7AakV3l6G0rBSvcEFpdXiZnoXxNtyerlnoRxxAseY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3TjsZ7LcD+Mt6af/Vjs7kDJu3jjYk1NTymAo/LF0iXffXCLUR
	a9K81zcwTz4ZTW+yAuXsY6UzeTK8mJsYvA3lt6ZnYo4VCACIXGAPeP/1a0OlAQL6tXlzadFWnbi
	G7WJr6Q==
X-Received: from pjbbj21.prod.google.com ([2002:a17:90b:895:b0:3b9:62a1:9e72])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:1fc8:b0:3b7:e56e:49b4
 with SMTP id 98e67ed59e1d1-3b970005ae3mr2861196a91.51.1797562165936; Thu, 17
 Dec 2026 18:49:25 -0800 (PST)
Date: Fri, 18 Dec 2026 11:48:35 +0900
In-Reply-To: <20261218024919.1313996-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218024919.1313996-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218024919.1313996-7-kuniyu@google.com>
Subject: [PATCH v2 net-next 6/6] selftest: tcp: Add test for reuseport score.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kalash Nainwal <kalash@nexthop.ai>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This test creates multiple listeners in 3 orders and checks if the
highest-priority socket processes the connection requests by closing
one by one.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v2: Update copyright s/2025/2026/
---
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/reuseport_priority.c        | 404 ++++++++++++++++++
 3 files changed, 406 insertions(+)
 create mode 100644 tools/testing/selftests/net/reuseport_priority.c

diff --git a/tools/testing/selftests/net/.gitignore b/tools/testing/selftests/net/.gitignore
index dfba4e133210..d43c137be290 100644
--- a/tools/testing/selftests/net/.gitignore
+++ b/tools/testing/selftests/net/.gitignore
@@ -33,6 +33,7 @@ reuseport_bpf
 reuseport_bpf_cpu
 reuseport_bpf_numa
 reuseport_dualstack
+reuseport_priority
 rxtimestamp
 sctp_hello
 sctp_ifwdtsn
diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 5c9bec88f8cd..bd4bd32d1af4 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -201,6 +201,7 @@ TEST_GEN_PROGS := \
 	reuseport_bpf_cpu \
 	reuseport_bpf_numa \
 	reuseport_dualstack \
+	reuseport_priority \
 	sk_bind_sendto_listen \
 	sk_connect_zero_addr \
 	sk_so_peek_off \
diff --git a/tools/testing/selftests/net/reuseport_priority.c b/tools/testing/selftests/net/reuseport_priority.c
new file mode 100644
index 000000000000..9930192579be
--- /dev/null
+++ b/tools/testing/selftests/net/reuseport_priority.c
@@ -0,0 +1,404 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright 2026 Google LLC */
+
+#define _GNU_SOURCE
+#include <fcntl.h>
+#include <net/if.h>
+#include <netinet/in.h>
+#include <poll.h>
+#include <sched.h>
+#include <sys/socket.h>
+
+#include "../kselftest_harness.h"
+
+static const __u32 in4addr_any = INADDR_ANY;
+static const __u32 in4addr_loopback = INADDR_LOOPBACK;
+static const __u32 in4addr_vrf = (192U << 24) | (0U << 16) | (2U << 8) | 1U;
+static const struct in6_addr in6addr_v4mapped_any = {
+	.s6_addr = {
+		0, 0, 0, 0,
+		0, 0, 0, 0,
+		0, 0, 255, 255,
+		0, 0, 0, 0
+	}
+};
+static const struct in6_addr in6addr_v4mapped_loopback = {
+	.s6_addr = {
+		0, 0, 0, 0,
+		0, 0, 0, 0,
+		0, 0, 255, 255,
+		127, 0, 0, 1
+	}
+};
+static const struct in6_addr in6addr_v4mapped_vrf = {
+	.s6_addr = {
+		0, 0, 0, 0,
+		0, 0, 0, 0,
+		0, 0, 255, 255,
+		192, 0, 2, 1
+	}
+};
+static const struct in6_addr in6addr_vrf = {
+	.s6_addr = {
+		0x20, 0x01, 0x0d, 0xb8,
+		0, 0, 0, 0,
+		0, 0, 0, 0,
+		0, 0, 0, 1
+	}
+};
+
+#define MAX_SERVERS 8
+#define NR_CLIENTS 100
+
+struct bind_addr {
+	socklen_t addrlen;
+	union {
+		struct sockaddr addr;
+		struct sockaddr_in addr4;
+		struct sockaddr_in6 addr6;
+	};
+};
+
+struct bind_attr {
+	sa_family_t family;
+	const void *addr;
+	const char *dev;
+};
+
+FIXTURE(reuseport_priority)
+{
+	int fd[MAX_SERVERS];
+	struct bind_addr src[MAX_SERVERS];
+	struct bind_addr dst;
+	unsigned short port;
+	int client_ifindex;
+};
+
+FIXTURE_VARIANT(reuseport_priority)
+{
+	int nr_servers;
+	struct bind_attr src[MAX_SERVERS]; /* highest to lowest priority */
+	struct bind_attr dst;
+	bool vrf;
+};
+
+FIXTURE_VARIANT_ADD(reuseport_priority, v4)
+{
+	.nr_servers = 8,
+	.src = {
+		{ .family = AF_INET,  .addr = &in4addr_loopback,          .dev = "lo", },
+		{ .family = AF_INET6, .addr = &in6addr_v4mapped_loopback, .dev = "lo", },
+		{ .family = AF_INET,  .addr = &in4addr_loopback,          .dev = NULL, },
+		{ .family = AF_INET6, .addr = &in6addr_v4mapped_loopback, .dev = NULL, },
+		{ .family = AF_INET,  .addr = &in4addr_any,               .dev = "lo", },
+		{ .family = AF_INET6, .addr = &in6addr_any,               .dev = "lo", },
+		{ .family = AF_INET,  .addr = &in4addr_any,               .dev = NULL, },
+		{ .family = AF_INET6, .addr = &in6addr_any,               .dev = NULL, },
+	},
+	.dst = { .family = AF_INET, .addr = &in4addr_loopback, }
+};
+
+FIXTURE_VARIANT_ADD(reuseport_priority, v4_mapped_any)
+{
+	.nr_servers = 4,
+	.src = {
+		{ .family = AF_INET,  .addr = &in4addr_any,          .dev = "lo", },
+		{ .family = AF_INET6, .addr = &in6addr_v4mapped_any, .dev = "lo", },
+		{ .family = AF_INET,  .addr = &in4addr_any,          .dev = NULL, },
+		{ .family = AF_INET6, .addr = &in6addr_v4mapped_any, .dev = NULL, },
+	},
+	.dst = { .family = AF_INET, .addr = &in4addr_loopback, }
+};
+
+FIXTURE_VARIANT_ADD(reuseport_priority, v6)
+{
+	.nr_servers = 4,
+	.src = {
+		{ .family = AF_INET6, .addr = &in6addr_loopback, .dev = "lo", },
+		{ .family = AF_INET6, .addr = &in6addr_loopback, .dev = NULL, },
+		{ .family = AF_INET6, .addr = &in6addr_any,      .dev = "lo", },
+		{ .family = AF_INET6, .addr = &in6addr_any,      .dev = NULL, },
+	},
+	.dst = { .family = AF_INET6, .addr = &in6addr_loopback, }
+};
+
+FIXTURE_VARIANT_ADD(reuseport_priority, vrf_v4)
+{
+	.nr_servers = 8,
+	.src = {
+		{ .family = AF_INET,  .addr = &in4addr_vrf,          .dev = "vrf1", },
+		{ .family = AF_INET6, .addr = &in6addr_v4mapped_vrf, .dev = "vrf1", },
+		{ .family = AF_INET,  .addr = &in4addr_vrf,          .dev = NULL,   },
+		{ .family = AF_INET6, .addr = &in6addr_v4mapped_vrf, .dev = NULL,   },
+		{ .family = AF_INET,  .addr = &in4addr_any,          .dev = "vrf1", },
+		{ .family = AF_INET6, .addr = &in6addr_any,          .dev = "vrf1", },
+		{ .family = AF_INET,  .addr = &in4addr_any,          .dev = NULL,   },
+		{ .family = AF_INET6, .addr = &in6addr_any,          .dev = NULL,   },
+	},
+	.dst = { .family = AF_INET, .addr = &in4addr_vrf, .dev = "vrf1", },
+	.vrf = true,
+};
+
+FIXTURE_VARIANT_ADD(reuseport_priority, vrf_v4_mapped_any)
+{
+	.nr_servers = 4,
+	.src = {
+		{ .family = AF_INET,  .addr = &in4addr_any,          .dev = "vrf1", },
+		{ .family = AF_INET6, .addr = &in6addr_v4mapped_any, .dev = "vrf1", },
+		{ .family = AF_INET,  .addr = &in4addr_any,          .dev = NULL,   },
+		{ .family = AF_INET6, .addr = &in6addr_v4mapped_any, .dev = NULL,   },
+	},
+	.dst = { .family = AF_INET, .addr = &in4addr_vrf, .dev = "vrf1", },
+	.vrf = true,
+};
+
+FIXTURE_VARIANT_ADD(reuseport_priority, vrf_v6)
+{
+	.nr_servers = 4,
+	.src = {
+		{ .family = AF_INET6, .addr = &in6addr_vrf, .dev = "vrf1", },
+		{ .family = AF_INET6, .addr = &in6addr_vrf, .dev = NULL,   },
+		{ .family = AF_INET6, .addr = &in6addr_any, .dev = "vrf1", },
+		{ .family = AF_INET6, .addr = &in6addr_any, .dev = NULL,   },
+	},
+	.dst = { .family = AF_INET6, .addr = &in6addr_vrf, .dev = "vrf1", },
+	.vrf = true,
+};
+
+static void write_sysctl(struct __test_metadata *_metadata,
+			 const char *filename, const char *val)
+{
+	int fd, len, ret;
+
+	fd = open(filename, O_WRONLY);
+	ASSERT_NE(-1, fd);
+
+	len = strlen(val);
+	ret = write(fd, val, len);
+	ASSERT_EQ(len, ret);
+
+	close(fd);
+}
+
+static void setup_vrf(struct __test_metadata *_metadata)
+{
+	ASSERT_EQ(0, system("ip link add vrf1 type vrf table 10"));
+	ASSERT_EQ(0, system("ip link set vrf1 up"));
+	ASSERT_EQ(0, system("ip addr add 192.0.2.1/24 dev vrf1"));
+	ASSERT_EQ(0, system("ip addr add 2001:db8::1/64 dev vrf1 nodad"));
+
+	write_sysctl(_metadata, "/proc/sys/net/ipv4/tcp_l3mdev_accept", "1");
+	write_sysctl(_metadata, "/proc/sys/net/ipv4/ip_nonlocal_bind", "1");
+	write_sysctl(_metadata, "/proc/sys/net/ipv6/ip_nonlocal_bind", "1");
+}
+
+static void setup_addr(struct bind_addr *addr,
+		       const void *addr_const, int family)
+{
+	if (family == AF_INET) {
+		struct sockaddr_in *addr4 = &addr->addr4;
+		const __u32 *addr4_const = addr_const;
+
+		addr4->sin_family = AF_INET;
+		addr4->sin_port = htons(0);
+		addr4->sin_addr.s_addr = htonl(*addr4_const);
+
+		addr->addrlen = sizeof(struct sockaddr_in);
+	} else {
+		struct sockaddr_in6 *addr6 = &addr->addr6;
+		const struct in6_addr *addr6_const = addr_const;
+
+		addr6->sin6_family = AF_INET6;
+		addr6->sin6_port = htons(0);
+		addr6->sin6_addr = *addr6_const;
+
+		addr->addrlen = sizeof(struct sockaddr_in6);
+	}
+}
+
+FIXTURE_SETUP(reuseport_priority)
+{
+	int i;
+
+	for (i = 0; i < MAX_SERVERS; i++)
+		self->fd[i] = -1;
+
+	ASSERT_EQ(0, unshare(CLONE_NEWNET));
+	ASSERT_EQ(0, system("ip link set lo up"));
+
+	if (variant->vrf)
+		setup_vrf(_metadata);
+
+	self->port = 0;
+
+	if (variant->dst.dev) {
+		self->client_ifindex = if_nametoindex(variant->dst.dev);
+		ASSERT_NE(0, self->client_ifindex);
+	} else {
+		self->client_ifindex = 0;
+	}
+
+	for (i = 0; i < variant->nr_servers; i++)
+		setup_addr(&self->src[i], variant->src[i].addr,
+			   variant->src[i].family);
+
+	setup_addr(&self->dst, variant->dst.addr, variant->dst.family);
+}
+
+FIXTURE_TEARDOWN(reuseport_priority)
+{
+	int i;
+
+	for (i = 0; i < variant->nr_servers; i++) {
+		if (self->fd[i] >= 0)
+			close(self->fd[i]);
+	}
+}
+
+static void create_listener(struct __test_metadata *_metadata,
+			    FIXTURE_DATA(reuseport_priority) *self,
+			    const FIXTURE_VARIANT(reuseport_priority) *variant,
+			    int idx)
+{
+	const struct bind_attr *attr = &variant->src[idx];
+	struct bind_addr *addr = &self->src[idx];
+	int fd, err;
+
+	fd = socket(addr->addr.sa_family, SOCK_STREAM | SOCK_NONBLOCK, 0);
+	ASSERT_LE(0, fd);
+
+	if (attr->dev) {
+		int ifindex = if_nametoindex(attr->dev);
+
+		ASSERT_NE(0, ifindex);
+
+		err = setsockopt(fd, SOL_SOCKET, SO_BINDTOIFINDEX,
+				 &ifindex, sizeof(ifindex));
+		ASSERT_EQ(0, err);
+	}
+
+	err = setsockopt(fd, SOL_SOCKET, SO_REUSEPORT, &(int){1}, sizeof(int));
+	ASSERT_EQ(0, err);
+
+	addr->addr4.sin_port = self->port;
+
+	err = bind(fd, &addr->addr, addr->addrlen);
+	ASSERT_EQ(0, err);
+
+	err = listen(fd, -1);
+	ASSERT_EQ(0, err);
+
+	if (!self->port) {
+		err = getsockname(fd, &addr->addr, &addr->addrlen);
+		ASSERT_EQ(0, err);
+
+		self->port = addr->addr4.sin_port;
+		ASSERT_NE(0, self->port);
+	}
+
+	self->fd[idx] = fd;
+}
+
+static void create_clients(struct __test_metadata *_metadata,
+			   FIXTURE_DATA(reuseport_priority) *self)
+{
+	int i;
+
+	self->dst.addr4.sin_port = self->port;
+
+	for (i = 0; i < NR_CLIENTS; i++) {
+		int fd, err;
+
+		fd = socket(self->dst.addr.sa_family, SOCK_STREAM, 0);
+		ASSERT_LE(0, fd);
+
+		if (self->client_ifindex) {
+			err = setsockopt(fd, SOL_SOCKET, SO_BINDTOIFINDEX,
+					 &self->client_ifindex,
+					 sizeof(self->client_ifindex));
+			ASSERT_EQ(0, err);
+		}
+
+		err = connect(fd, &self->dst.addr, self->dst.addrlen);
+		ASSERT_EQ(0, err);
+
+		close(fd);
+	}
+}
+
+static void accept_connections(struct __test_metadata *_metadata,
+			       FIXTURE_DATA(reuseport_priority) *self,
+			       int active, int nr_servers)
+{
+	struct pollfd pfd = {
+		.fd = self->fd[active],
+		.events = POLLIN,
+	};
+	int i, fd, err;
+
+	for (i = 0; i < NR_CLIENTS; i++) {
+		err = poll(&pfd, 1, 1000);
+		ASSERT_EQ(1, err);
+
+		fd = accept(self->fd[active], NULL, NULL);
+		ASSERT_LE(0, fd);
+
+		close(fd);
+	}
+
+	for (i = active + 1; i < nr_servers; i++) {
+		fd = accept(self->fd[i], NULL, NULL);
+		ASSERT_EQ(-1, fd);
+		ASSERT_EQ(EAGAIN, errno);
+	}
+}
+
+static void verify_priority(struct __test_metadata *_metadata,
+			    FIXTURE_DATA(reuseport_priority) *self,
+			    const FIXTURE_VARIANT(reuseport_priority) *variant)
+{
+	int i;
+
+	for (i = 0; i < variant->nr_servers; i++) {
+		create_clients(_metadata, self);
+		accept_connections(_metadata, self, i, variant->nr_servers);
+
+		close(self->fd[i]);
+		self->fd[i] = -1;
+	}
+}
+
+TEST_F(reuseport_priority, ascending_order)
+{
+	int i;
+
+	for (i = 0; i < variant->nr_servers; i++)
+		create_listener(_metadata, self, variant, i);
+
+	verify_priority(_metadata, self, variant);
+}
+
+TEST_F(reuseport_priority, descending_order)
+{
+	int i;
+
+	for (i = variant->nr_servers - 1; i >= 0; i--)
+		create_listener(_metadata, self, variant, i);
+
+	verify_priority(_metadata, self, variant);
+}
+
+TEST_F(reuseport_priority, interleaved_order)
+{
+	int i;
+
+	for (i = 0; i < variant->nr_servers; i += 2)
+		create_listener(_metadata, self, variant, i);
+
+	for (i = 1; i < variant->nr_servers; i += 2)
+		create_listener(_metadata, self, variant, i);
+
+	verify_priority(_metadata, self, variant);
+}
+
+TEST_HARNESS_MAIN
-- 
2.98.0.rc1.299.g237ac43ce3-goog

