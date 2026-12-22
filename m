Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903971;
	b=mFBr+b4dqg6HqADAGFmPKnpTejnuA5DxsnOUHA3FnxNXRbXf+bo49Iq1tqBZdefXGfwD
	 AqqwIEZ7rCUCj7CQqxp3sambijAl+J2X0s6ckaKjgRoN3P/hCcxxLVATWcNxCIFD/gNXz
	 KX/sFbkV++jcPFijkHTEuXUqFGoQRpUqVsfxHInUktFA/ofTZKy2BsQvcmWFG4TWxEmUa
	 3+H9Yl6oHxTPRVMSxgx0fJJ5zdBlAZRN1pzlWXkG6M3CyxKK1/mNOC3wEQt9669ht+00j
	 xe6u1hgvcBLNqO7hLJ7cHsi4vxjzrOMea5jz6Ik0vrQrVxCDA6/smIhZ1k26f/Vf2Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903971;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=wMHo3pFBDVpsfys5cQfez8AsdyFXdLj0toat5/au99g=;
	b=LQ1UadC6/sqHyZ/eByT+ayqC9oc5SPAzGMsdMnAkicKt7hhVMmZAb3YkopJYJ62PBwC2
	 Vze78NC2ar3g0UCz65SQ60WmCmAJz2BXqyYrNGoGi7deNfNZQd5D4bNfux35edEpolkTK
	 9j4qDUCUWG2bcob6KVLPCzfI2FqZWCMQ1r7EIVcMBhk5B+VICf+pCXITVN2jaSQH/WE/p
	 3XhIgcycKbJ6H2CBtXPZnkfhVw0OgqfZMV73T8xOAblLPW1rI8fHxMxalRhxR77M3KflZ
	 21pMW3bJKOOoIg4T03B0zbkBlzARn/NffZODk97bguU7qfYqd+j7/od8Cyekp4lCZ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=vqXLqAIM;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C80606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C80606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=vqXLqAIM
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=wMHo3pFBDVpsfys5cQfez8AsdyFXdLj0toat5/au99g=;
	b=vqXLqAIMcaU0n8kpw9jk1Oo3XeEV42NwEKoVa4QA1SI9OU5NkJXVwmaOtHHtZ4HiGxgS/V2um
	EX8yBt+bpeV6M8rqbnLee0eEB6ZVWU6ojJwneNiATExZ2BzOiNhuOsfK2VqspFlDK/sbNIYHBku
	K0HJ2lFEsPXGEXgws8a7oUo=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jtdGM21K0zRhxL;
	Tue, 22 Dec 2026 09:44:27 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id B119F40579;
	Tue, 22 Dec 2026 09:46:03 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 09:46:03 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <dsahern@kernel.org>, <idosch@nvidia.com>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <shuah@kernel.org>,
	<tom@herbertland.com>
CC: <netdev@vger.kernel.org>, <kuniyu@google.com>
Subject: [PATCH net v2 6/6] selftests: net: test failed encap changelink does not alter state
Date: Tue, 22 Dec 2026 10:10:17 +0800
Message-ID: <20261222021017.2722096-7-yuehaibing@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222021017.2722096-1-yuehaibing@huawei.com>
References: <20261222021017.2722096-1-yuehaibing@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk100014.china.huawei.com (7.202.194.62)

Add a regression test for failed tunnel encap changelinks.  Create ip6tnl,
ipip, sit, gre, gretap, erspan, ip6gre and ip6gretap tunnels with FOU
encapsulation, then issue changelink requests that fail because

  - the requested encap type is not supported,
  - collect_md is rejected,
  - the requested parameters do not match the tunnel flags, or
  - the parameters conflict with another tunnel.

In every case verify that the request fails while the encapsulation and MTU
of the live tunnel are left unchanged.

The requests are sent through a small rtnetlink helper because iproute2
only accepts known encap types.

Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/tunnel_encap.c  | 254 ++++++++++++++++++++
 tools/testing/selftests/net/tunnel_encap.sh | 204 ++++++++++++++++
 4 files changed, 461 insertions(+)
 create mode 100644 tools/testing/selftests/net/tunnel_encap.c
 create mode 100755 tools/testing/selftests/net/tunnel_encap.sh

diff --git a/tools/testing/selftests/net/.gitignore b/tools/testing/selftests/net/.gitignore
index 83d68e2dd4ac..3ee9eaf06a20 100644
--- a/tools/testing/selftests/net/.gitignore
+++ b/tools/testing/selftests/net/.gitignore
@@ -56,6 +56,7 @@ timestamping
 tls
 tools
 tun
+tunnel_encap
 txring_overwrite
 txtimestamp
 udp_splice_checksum
diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 4409ecaf0b5f..215db76f8508 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -125,6 +125,7 @@ TEST_PROGS := \
 	test_vxlan_vnifiltering.sh \
 	tfo_passive.sh \
 	traceroute.sh \
+	tunnel_encap.sh \
 	txtimestamp.sh \
 	udpgro.sh \
 	udpgro_bench.sh \
@@ -179,6 +180,7 @@ TEST_GEN_FILES := \
 	tcp_mmap \
 	tfo \
 	timestamping \
+	tunnel_encap \
 	txring_overwrite \
 	txtimestamp \
 	udpgso \
diff --git a/tools/testing/selftests/net/tunnel_encap.c b/tools/testing/selftests/net/tunnel_encap.c
new file mode 100644
index 000000000000..c0beb931d725
--- /dev/null
+++ b/tools/testing/selftests/net/tunnel_encap.c
@@ -0,0 +1,254 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Send a tunnel changelink request with the given encap type/port and
+ * tunnel parameters.
+ *
+ * Usage: tunnel_encap <dev> <kind> <encap_type> <dport> <local|-> \
+ *                     <remote|-> [collect_md]
+ *
+ * kind is one of ip6tnl, ipip, sit, gre, gretap, erspan, ip6gre or
+ * ip6gretap.  Used to verify that a failed changelink does not modify the
+ * tunnel.
+ */
+#include <arpa/inet.h>
+#include <errno.h>
+#include <linux/if_link.h>
+#include <linux/if_tunnel.h>
+#include <linux/netlink.h>
+#include <linux/rtnetlink.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/socket.h>
+#include <unistd.h>
+
+static int addattr_l(struct nlmsghdr *n, int maxlen, int type,
+		     const void *data, int alen)
+{
+	int len = RTA_LENGTH(alen);
+	struct rtattr *rta;
+
+	if (NLMSG_ALIGN(n->nlmsg_len) + RTA_ALIGN(len) > (unsigned int)maxlen)
+		return -1;
+	rta = (struct rtattr *)((char *)n + NLMSG_ALIGN(n->nlmsg_len));
+	rta->rta_type = type;
+	rta->rta_len = len;
+	if (alen)
+		memcpy(RTA_DATA(rta), data, alen);
+	n->nlmsg_len = NLMSG_ALIGN(n->nlmsg_len) + RTA_ALIGN(len);
+	return 0;
+}
+
+static struct rtattr *addattr_nest(struct nlmsghdr *n, int maxlen, int type)
+{
+	struct rtattr *nest = (struct rtattr *)((char *)n +
+						NLMSG_ALIGN(n->nlmsg_len));
+
+	addattr_l(n, maxlen, type, NULL, 0);
+	return nest;
+}
+
+static void addattr_nest_end(struct nlmsghdr *n, struct rtattr *nest)
+{
+	nest->rta_len = (char *)n + NLMSG_ALIGN(n->nlmsg_len) - (char *)nest;
+}
+
+static unsigned int read_ifindex(const char *name)
+{
+	char path[256], buf[32];
+	unsigned int idx = 0;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/sys/class/net/%s/ifindex", name);
+	f = fopen(path, "r");
+	if (!f)
+		return 0;
+	if (fgets(buf, sizeof(buf), f))
+		idx = (unsigned int)strtoul(buf, NULL, 10);
+	fclose(f);
+	return idx;
+}
+
+int main(int argc, char **argv)
+{
+	char req[4096], resp[4096];
+	struct sockaddr_nl sa = { .nl_family = AF_NETLINK };
+	struct nlmsghdr *nlh = (struct nlmsghdr *)req;
+	struct ifinfomsg *ifi;
+	struct rtattr *li, *data;
+	struct in6_addr laddr6, raddr6;
+	struct in_addr laddr4, raddr4;
+	int encap_type_attr, encap_dport_attr;
+	int local_attr, remote_attr, collect_md_attr;
+	__be16 dport;
+	int have_local, have_remote, collect_md, is_v6, is_gre;
+	struct iovec iov;
+	struct msghdr msg;
+	const char *kind;
+	unsigned int idx;
+	uint16_t type;
+	ssize_t len;
+	int fd;
+
+	if (argc < 7) {
+		fprintf(stderr,
+			"usage: %s <dev> <kind> <encap_type> <dport> <local|-> <remote|-> [collect_md]\n",
+			argv[0]);
+		return 2;
+	}
+	kind = argv[2];
+	is_gre = !strcmp(kind, "gre") || !strcmp(kind, "gretap") ||
+		 !strcmp(kind, "erspan") || !strcmp(kind, "ip6gre") ||
+		 !strcmp(kind, "ip6gretap");
+	if (strcmp(kind, "ip6tnl") && strcmp(kind, "ipip") &&
+	    strcmp(kind, "sit") && !is_gre) {
+		fprintf(stderr, "unsupported tunnel kind: %s\n", kind);
+		return 2;
+	}
+	is_v6 = !strcmp(kind, "ip6tnl") || !strcmp(kind, "ip6gre") ||
+		!strcmp(kind, "ip6gretap");
+
+	if (is_gre) {
+		encap_type_attr = IFLA_GRE_ENCAP_TYPE;
+		encap_dport_attr = IFLA_GRE_ENCAP_DPORT;
+		local_attr = IFLA_GRE_LOCAL;
+		remote_attr = IFLA_GRE_REMOTE;
+		collect_md_attr = IFLA_GRE_COLLECT_METADATA;
+	} else {
+		encap_type_attr = IFLA_IPTUN_ENCAP_TYPE;
+		encap_dport_attr = IFLA_IPTUN_ENCAP_DPORT;
+		local_attr = IFLA_IPTUN_LOCAL;
+		remote_attr = IFLA_IPTUN_REMOTE;
+		collect_md_attr = IFLA_IPTUN_COLLECT_METADATA;
+	}
+	idx = read_ifindex(argv[1]);
+	if (!idx) {
+		fprintf(stderr, "no such device: %s\n", argv[1]);
+		return 2;
+	}
+	type = (uint16_t)strtoul(argv[3], NULL, 0);
+	dport = htons((uint16_t)strtoul(argv[4], NULL, 0));
+	have_local = strcmp(argv[5], "-") != 0;
+	have_remote = strcmp(argv[6], "-") != 0;
+	collect_md = argc > 7 && !strcmp(argv[7], "collect_md");
+
+	if (have_local) {
+		if (is_v6) {
+			if (inet_pton(AF_INET6, argv[5], &laddr6) != 1) {
+				fprintf(stderr, "bad local address: %s\n",
+					argv[5]);
+				return 2;
+			}
+		} else if (inet_pton(AF_INET, argv[5], &laddr4) != 1) {
+			fprintf(stderr, "bad local address: %s\n", argv[5]);
+			return 2;
+		}
+	}
+	if (have_remote) {
+		if (is_v6) {
+			if (inet_pton(AF_INET6, argv[6], &raddr6) != 1) {
+				fprintf(stderr, "bad remote address: %s\n",
+					argv[6]);
+				return 2;
+			}
+		} else if (inet_pton(AF_INET, argv[6], &raddr4) != 1) {
+			fprintf(stderr, "bad remote address: %s\n", argv[6]);
+			return 2;
+		}
+	}
+
+	memset(req, 0, sizeof(req));
+	nlh->nlmsg_len = NLMSG_LENGTH(sizeof(*ifi));
+	nlh->nlmsg_type = RTM_NEWLINK;
+	nlh->nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK;
+	nlh->nlmsg_seq = 1;
+
+	ifi = NLMSG_DATA(nlh);
+	ifi->ifi_family = AF_UNSPEC;
+	ifi->ifi_index = idx;
+
+	addattr_l(nlh, sizeof(req), IFLA_IFNAME, argv[1], strlen(argv[1]) + 1);
+	li = addattr_nest(nlh, sizeof(req), IFLA_LINKINFO);
+	addattr_l(nlh, sizeof(req), IFLA_INFO_KIND, kind, strlen(kind) + 1);
+	data = addattr_nest(nlh, sizeof(req), IFLA_INFO_DATA);
+	addattr_l(nlh, sizeof(req), encap_type_attr, &type, sizeof(type));
+	addattr_l(nlh, sizeof(req), encap_dport_attr, &dport, sizeof(dport));
+	if (have_local) {
+		if (is_v6)
+			addattr_l(nlh, sizeof(req), local_attr, &laddr6,
+				  sizeof(laddr6));
+		else
+			addattr_l(nlh, sizeof(req), local_attr, &laddr4,
+				  sizeof(laddr4));
+	}
+	if (have_remote) {
+		if (is_v6)
+			addattr_l(nlh, sizeof(req), remote_attr, &raddr6,
+				  sizeof(raddr6));
+		else
+			addattr_l(nlh, sizeof(req), remote_attr, &raddr4,
+				  sizeof(raddr4));
+	}
+	if (!strcmp(kind, "erspan")) {
+		__be16 gre_flags = GRE_SEQ | GRE_KEY;
+		__be32 gre_key = htonl(102);
+
+		addattr_l(nlh, sizeof(req), IFLA_GRE_IFLAGS, &gre_flags,
+			  sizeof(gre_flags));
+		addattr_l(nlh, sizeof(req), IFLA_GRE_OFLAGS, &gre_flags,
+			  sizeof(gre_flags));
+		addattr_l(nlh, sizeof(req), IFLA_GRE_IKEY, &gre_key,
+			  sizeof(gre_key));
+		addattr_l(nlh, sizeof(req), IFLA_GRE_OKEY, &gre_key,
+			  sizeof(gre_key));
+	}
+	if (collect_md)
+		addattr_l(nlh, sizeof(req), collect_md_attr, NULL, 0);
+	addattr_nest_end(nlh, data);
+	addattr_nest_end(nlh, li);
+
+	fd = socket(AF_NETLINK, SOCK_RAW, NETLINK_ROUTE);
+	if (fd < 0) {
+		perror("socket");
+		return 2;
+	}
+	if (bind(fd, (struct sockaddr *)&sa, sizeof(sa)) < 0) {
+		perror("bind");
+		return 2;
+	}
+
+	memset(&iov, 0, sizeof(iov));
+	iov.iov_base = nlh;
+	iov.iov_len = nlh->nlmsg_len;
+	memset(&msg, 0, sizeof(msg));
+	msg.msg_name = &sa;
+	msg.msg_namelen = sizeof(sa);
+	msg.msg_iov = &iov;
+	msg.msg_iovlen = 1;
+
+	if (sendmsg(fd, &msg, 0) < 0) {
+		perror("sendmsg");
+		return 2;
+	}
+	len = recv(fd, resp, sizeof(resp), 0);
+	if (len < 0) {
+		perror("recv");
+		return 2;
+	}
+
+	{
+		struct nlmsghdr *r = (struct nlmsghdr *)resp;
+		struct nlmsgerr *e = NLMSG_DATA(r);
+
+		if (r->nlmsg_type == NLMSG_ERROR) {
+			fprintf(stderr, "netlink error: %d (%s)\n", e->error,
+				e->error ? strerror(-e->error) : "ack");
+			return e->error ? 1 : 0;
+		}
+	}
+
+	fprintf(stderr, "unexpected reply type %d\n",
+		((struct nlmsghdr *)resp)->nlmsg_type);
+	return 1;
+}
diff --git a/tools/testing/selftests/net/tunnel_encap.sh b/tools/testing/selftests/net/tunnel_encap.sh
new file mode 100755
index 000000000000..2fe6c339b1bf
--- /dev/null
+++ b/tools/testing/selftests/net/tunnel_encap.sh
@@ -0,0 +1,204 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# A failed tunnel encap changelink must not modify the live tunnel.
+#
+# Covered failure paths:
+#  1. ip6_tnl_encap_setup() must not clear the encapsulation when the
+#     requested encap type is invalid (not registered).
+#  2. ip6_tnl_changelink(), ipip_changelink(), ipip6_changelink(),
+#     ipgre_changelink(), erspan_changelink() and ip6gre_changelink()
+#     must validate the new parameters before applying the encapsulation.
+#
+# In every case the failed request must leave the encapsulation and MTU of
+# the live tunnel unchanged.
+
+source lib.sh
+
+RET=0
+ns=""
+ran=0
+
+cleanup()
+{
+	cleanup_ns "$ns"
+}
+
+trap cleanup EXIT
+
+# FOU encapsulation is provided by the fou and fou6 modules.
+for m in fou fou6 ip_gre ipip ip6_gre sit ip6_tnl; do
+	command -v modprobe >/dev/null 2>&1 && modprobe -q "$m" 2>/dev/null
+done
+
+if ! setup_ns ns; then
+	exit $ksft_skip
+fi
+NSEXE="ip netns exec $ns"
+
+encap_state()
+{
+	$NSEXE ip -d link show dev t0 2>/dev/null |
+		sed -n 's/.*\(encap [a-z]* encap-sport [^ ]* encap-dport [^ ]*\).*/\1/p'
+}
+
+tunnel_mtu()
+{
+	$NSEXE ip -o link show dev t0 2>/dev/null |
+		sed -n 's/.* mtu \([0-9]*\).*/\1/p'
+}
+
+# setup_tunnels <kind>
+#
+# Create t0 with FOU encapsulation and t1 without it.  t1 uses different
+# addresses so that a changelink of t0 with t1's parameters conflicts.
+setup_tunnels()
+{
+	local kind=$1 l r al ar
+	local extra=()
+
+	case $kind in
+	ip6tnl)
+		l=2001:db8::1
+		r=2001:db8::2
+		al=2001:db8::3
+		ar=2001:db8::4
+		extra=(mode ip6ip6)
+		;;
+	ip6gre|ip6gretap)
+		l=2001:db8::1
+		r=2001:db8::2
+		al=2001:db8::3
+		ar=2001:db8::4
+		;;
+	gre|gretap)
+		l=192.0.2.1
+		r=192.0.2.2
+		al=192.0.2.3
+		ar=192.0.2.4
+		;;
+	erspan)
+		l=192.0.2.1
+		r=192.0.2.2
+		al=192.0.2.3
+		ar=192.0.2.4
+		extra=(seq key 102 erspan_ver 1 erspan 488)
+		;;
+	ipip|sit)
+		l=192.0.2.1
+		r=192.0.2.2
+		al=192.0.2.3
+		ar=192.0.2.4
+		;;
+	*)
+		return 1
+		;;
+	esac
+
+	$NSEXE ip link del t0 2>/dev/null
+	$NSEXE ip link del t1 2>/dev/null
+	$NSEXE ip link add dev t0 type "$kind" "${extra[@]}" \
+		local "$l" remote "$r" \
+		encap fou encap-sport 4444 encap-dport 5555 || return 1
+	$NSEXE ip link add dev t1 type "$kind" "${extra[@]}" \
+		local "$al" remote "$ar" || return 1
+	return 0
+}
+
+# run_case <kind> <name> <expected error> <helper args...>
+run_case()
+{
+	local kind=$1 name=$2 expect=$3 before after mtu_before mtu_after out rc
+
+	shift 3
+	if ! setup_tunnels "$kind"; then
+		echo "SKIP: $kind: $name (tunnel or FOU encapsulation unavailable)"
+		return
+	fi
+	ran=$((ran + 1))
+
+	before=$(encap_state)
+	mtu_before=$(tunnel_mtu)
+	out=$($NSEXE "$net_dir/tunnel_encap" t0 "$kind" "$@" 2>&1)
+	rc=$?
+	after=$(encap_state)
+	mtu_after=$(tunnel_mtu)
+
+	if [ $rc -eq 0 ] || ! echo "$out" | grep -q -- "$expect"; then
+		echo "FAIL: $kind: $name: unexpected result rc=$rc: $out"
+		RET=1
+		return
+	fi
+	if [ "$before" != "$after" ]; then
+		echo "FAIL: $kind: $name: encapsulation changed: " \
+		     "'${before:-none}' -> '${after:-none}'"
+		RET=1
+		return
+	fi
+	if [ -n "$mtu_before" ] && [ "$mtu_before" != "$mtu_after" ]; then
+		echo "FAIL: $kind: $name: MTU changed: $mtu_before -> $mtu_after"
+		RET=1
+		return
+	fi
+	echo "PASS: $kind: $name"
+}
+
+# ip6tnl: ip6_tnl_encap_setup() must reject an unsupported encap type
+# without clearing the current encapsulation.
+run_case ip6tnl "invalid encap type" "-22" 99 5555 2001:db8::1 2001:db8::2
+
+# ip6tnl: collect_md cannot be enabled through changelink.  Use a valid
+# encap type and a different dport so that applying it before the
+# validation fails is detected.
+run_case ip6tnl "collect_md rejection" "-22" 1 6666 2001:db8::1 2001:db8::2 \
+	 collect_md
+
+# ip6tnl: parameters matching another tunnel are rejected with -EEXIST.
+run_case ip6tnl "locate conflict" "-17" 1 6666 2001:db8::3 2001:db8::4
+
+# ipip: dropping the remote address of a point-to-point tunnel is rejected
+# before the encapsulation is applied.
+run_case ipip "point-to-point mismatch" "-22" 1 6666 192.0.2.1 -
+
+# ipip: collect_md cannot be enabled through changelink.
+run_case ipip "collect_md rejection" "-22" 1 6666 192.0.2.1 192.0.2.2 \
+	 collect_md
+
+# ipip: parameters matching another tunnel are rejected with -EEXIST.
+run_case ipip "locate conflict" "-17" 1 6666 192.0.2.3 192.0.2.4
+
+# sit: dropping the remote address of a point-to-point tunnel is rejected
+# before the encapsulation is applied.
+run_case sit "point-to-point mismatch" "-22" 1 6666 192.0.2.1 -
+
+# sit: parameters matching another tunnel are rejected with -EEXIST.
+run_case sit "locate conflict" "-17" 1 6666 192.0.2.3 192.0.2.4
+
+# gre: dropping the remote address of a point-to-point tunnel is rejected
+# before the encapsulation is applied.
+run_case gre "point-to-point mismatch" "-22" 1 6666 192.0.2.1 -
+
+# gre: parameters matching another tunnel are rejected with -EEXIST.
+run_case gre "locate conflict" "-17" 1 6666 192.0.2.3 192.0.2.4
+
+# gretap: parameters matching another tunnel are rejected with -EEXIST.
+run_case gretap "locate conflict" "-17" 1 6666 192.0.2.3 192.0.2.4
+
+# erspan: parameters matching another tunnel are rejected with -EEXIST
+# before the encapsulation is applied.
+run_case erspan "locate conflict" "-17" 1 6666 192.0.2.3 192.0.2.4
+
+# ip6gre: parameters matching another tunnel are rejected with -EEXIST
+# before the encapsulation is applied.
+run_case ip6gre "locate conflict" "-17" 1 6666 2001:db8::3 2001:db8::4
+
+# ip6gretap: same as above for the L2 variant.
+run_case ip6gretap "locate conflict" "-17" 1 6666 2001:db8::3 2001:db8::4
+
+if [ $ran -eq 0 ]; then
+	echo "SKIP: no tunnel encapsulation support available"
+	exit $ksft_skip
+fi
+
+[ $RET -eq 0 ] && echo "PASS: failed encap changelink left the tunnel unchanged"
+exit $RET
-- 
2.43.0

