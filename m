Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406096;
	b=0Hx+vXgrmG6B9ZTk9oC0C+Dk6F4mQd3gIUE/8BPkT5OMbooKTHACOgSplzgAFgPHgRbE
	 C3J+ZsvxuZs1EyjtynlZlaJeT3ijLaLZEnMAH2dTjUVPrROP3rbGpYsVvQcKf79eidU96
	 Ogkdwoq3lPyhOfS/0P4mBxaGOj8UV6wj3nBhkozONGULQ3LYb4nKmqRbJmVe7+hKwp1VM
	 VVIn3AKvmVoOHTy4gYUtwN58QyiwcFtMHMgTiYGQy1RHqAK+Gnbqqxil03uIfIiTh8Vls
	 WDwLvpAEuh023RwSj4FPy46MKwVYppe2kyv8olmoK8JzA68KiVqp/nXV52JTn6KCGbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OTxBH9uvm58bzGxvAMhG3mXJ6fV1iC5MqRZ8gs2Upp0=;
	b=jzVK88lv8ejoowdRILbPsR7A6tyc683/6FE0mMceIqbWIbB7GbDn2Dou7SyLJGRCXu09
	 guZLghThGC/hz0p7ONSramKkzeS+FX51U9fGefGX7JJ3kr27GtAamf+TbUxVdG1TYX6je
	 hpjAjUbS8edhLGNWoS/bwgiAqUzROim5vxyg4Ibm4OxKMsGUUeVPvCR3zqIXGMTur8s5l
	 Wulgvy+d7S8NM1hSgXAKGUuOAKUFrgVfBBky/JWOzYMEzlPyguFG7WAoWfxUBkGBShW5/
	 PqRDShJURgK/4RLolouEw2xVcfNUJGDv/AIVTBVqyQC2AaMCZjP8V+Qr7+4tYSurxtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DOkJbZXl;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E85606A33D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E85606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DOkJbZXl
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so1624910a91.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797406096; x=1798010896; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OTxBH9uvm58bzGxvAMhG3mXJ6fV1iC5MqRZ8gs2Upp0=;
        b=DOkJbZXltrRKo2w9uz+690ajGyWLGDX6yUu8wIaxFs67LVJVdwQMQ7T2ssLiOcAJgd
         bn1qIAjqwI0Nx7t+v3UlELtKmoP0dPXsPuJXoQHFUdsYNKZRjThRzAhZqd3RVVTH+CB8
         b5jHKnM3t0KH8ptmCBuiLKkYYc7X+3i+T+yGnrSxglsPheT2FvEZw/7b/5UVWz+MALUu
         o3tOJhLxdH1UXDWY4gIzWonCLorgmJotr52+Dep8v2N6alI59ODhUz0Ac4TgdchbnanJ
         p7Lo51gDzM69JTvT93PDjlF1M6MdOIB/TlS2VwjDH/SQ7oAl8JxwIJwJl6+jwC5PT1sb
         cmfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406096; x=1798010896;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTxBH9uvm58bzGxvAMhG3mXJ6fV1iC5MqRZ8gs2Upp0=;
        b=zxf89e5aKlKVMYnYnMROsTUFqzKVRwdCfOnE2ZLDyyLDwNnsPmOF74A0YE/PUNaML2
         Vg9FetlkBnJyLp/SvDpK4w6JWGE+Ae3hc4ZB/19BSA+5AjdCBypaRI/J+I1ie9I+GEa5
         hUNiPAGIaZuJvzl3Wn0bGqWXGDIkMASBTS78TsDKA13ImAsPo3+PaqhTPB20kHSm8ie7
         KtlOANPwPJvomPuvYDBLuJjXEJHytF1RsNZQC3Pw6vrQcqe/OZTbhb8Cg7rtKfLGymoU
         8A1p0N16K3FYDY8XLFkl+qiBiNjqZmu9ZImK7WomtU6NSyxCYYDUQ/j6PBWLF0NyW0Y2
         y5BA==
X-Forwarded-Encrypted: i=1; AL+hErG1496B9tAcMi2GPap/UfJ7McZdJyvQ3imo7QFpEcck/oOPzB8za/vidSlftSYMcLQ7MfblDFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDZupOTBgbtis91SHXqDpAkgfhXQxAUVvTo8K0Agn1C21YAieS
	C1A8+nobLemkIqoIMdXXMORc5+MXH7ubYOPBU59lssEEe8ho18h2COlqcZtZQ0zrkXm1eDnCHZr
	lOBe82w==
X-Received: from pjbx34.prod.google.com ([2002:a17:90a:38a5:b0:3b4:2a5f:97bc])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:33d2:b0:3b9:4aef:68c2
 with SMTP id 98e67ed59e1d1-3b94c97b270mr1031976a91.47.1797406095610; Tue, 15
 Dec 2026 23:28:15 -0800 (PST)
Date: Wed, 16 Dec 2026 16:27:14 +0900
In-Reply-To: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216072809.1914227-7-kuniyu@google.com>
Subject: [PATCH v1 net-next 6/6] selftest: tcp: Add test for reuseport score.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This test creates multiple listeners in 3 orders and checks if the
highest-priority socket processes the connection requests by closing
one by one.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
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
index 000000000000..5b13ba1bd0f3
--- /dev/null
+++ b/tools/testing/selftests/net/reuseport_priority.c
@@ -0,0 +1,404 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright 2025 Google LLC */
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
2.98.0.rc1.278.g4ba0cf19fe-goog

