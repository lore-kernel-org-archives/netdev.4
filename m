Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097370;
	b=SDODJ7lJmlakOyTmwyyjaKbT6iUR9A8QOvJFpMipvGuSSNgN0ZMMZOYwjUP0JZ26Uzmv
	 rGgY/SRi2wvWPB/rKUu7yzzQlu0N0VKKs7d8CXcptw2ba1nqMJODiARnpKfEsBGFHX+q9
	 dda0l33N1WH23UMa/bWTK0zK8nCv7Uq63WicSEZOV81nZ6yifpTNKrR6f9cbZE5g4bywu
	 SMi3GddZBcxDWI9pFRO9WlEGJPd9NzAlR+4jiHLDqeeYZpv389tLRdkSvgH9DCIKKbFTQ
	 9h8bRuTwKlelXTB40twI+VzRXN5S+vGTSGa784+OfDffndDlkIsZgWWC22Gopn48FPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:To:Cc:Date:Subject:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6vqm9Zo67uzwU5mAK1g5v9rOrOPpI9j4km5kBtBgjg=;
	b=OSGbUR9oF/gnn2x3h1272jZ0IXPj+GTrqRO5oKOK0RsgUr66iacEuyhdgAEXK84iD4O8
	 KycDs8faCZ5mvc4OCfkskzse9a9LYOh+ZzXTZHVMTH8Ou45vka4+01AVUIhF7M/EV3WVx
	 wl5svxXQSUPk0972GsH0sMKAwM2Vp2mrIGXuykHllqdvdMLro8uZk0CmYh0cTwEx1WVMc
	 gKIgk+MOU88zipww2jezW4BUYVT0vzL0FLIK3JW5y+vIbC99Kx43PaBzplbw+lMAYwdiH
	 UdLcCvK3XDuXNHqrW2IAkbLj6WvBRARbdAitgePCJPAbzipKGEinMTLNKluSq7f3rAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KspvRu0F;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58A8606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E58A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KspvRu0F
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso1892199a12.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 23:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097369; x=1798702169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:subject:date:cc:to:from
         :references:in-reply-to:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6vqm9Zo67uzwU5mAK1g5v9rOrOPpI9j4km5kBtBgjg=;
        b=KspvRu0FZh6h78+n8HbFGM5TPG9tOwQNdh4Xvb2wgQX7+YnANpCMOF/phCJP1zBjJb
         QHnZMUJXIrAl5fjzr25Jl4q7h95t+sbVYUk0zefokZDm3NLcUMP/3FT9o6eU0od2NW3I
         M3PVv+B5oHw3B84XFHr61KVnv4c2xn2LWe2dLL4d9fEPC9dU5WZJ5O+D8et6SGiUYRCC
         i82QM2d8SnOSdE0wWxuB8/pTuvDbw3RnvuAIXoF1L/rhMHEdm2jmklgd96T5DlN/h2qn
         qtt/FHGVGvFExOP/Yslxv5RuYzWQAGxU04aRYZRo1/p2LgyDqYWA1xwwfzpkD04h5K2O
         KNUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097369; x=1798702169;
        h=content-transfer-encoding:mime-version:subject:date:cc:to:from
         :references:in-reply-to:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6vqm9Zo67uzwU5mAK1g5v9rOrOPpI9j4km5kBtBgjg=;
        b=Y+S5izTy1rT/23b3yiWiqdF1sWq3yUvujeKH+BoSmMqkpew5aW308YT+7uXk+doETG
         W+fxM3mrNrSgrWoVsmShQHTdueWKusUd88JYgHYDe+Bn24+NqWpB2E2VFnG/YP7pKW4n
         a3AXixoKFxKN/QQiVDgNfr5pj3sQ111cnDsQPEYCbfUGzAOaxwb3kCljZz/GABSatwZF
         45HexQFJI+KjQ/JMH61ToA/AGXD7Y2bNO1yCZqlWgHSf1lYzETlozPJwYLeg42MthgCj
         32moXdDvl0XYE7kKRggUjBH0KG29ptxT7/mhLxpi4+iS+edKGBpqwVxHOyZYtqmpGMuS
         SKVQ==
X-Forwarded-Encrypted: i=1; AL+hErEJROsWG3hQXTvajdftcKQttXWuQ2gSSgSqg8xjkLtx0j1FXED6eVq9v1kSMp5pwJ0F6i9fs4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0/6/O4AgidhnwQ5FNmx2RA8mSqlq8Yk4EwCbs4f4mQYr32uQn
	LFP5AWo3W37weni936X4N3I+R6AC2Ch8aMfgKbEOPFeXGYu3cPSMscaY
X-Gm-Gg: AZFdTZc0zhJ+69bg9ivCMgxAuleIjT7RaVDDuPhWFkA5O8bY+V3TwBRpcD3u14qOGCk
	epDAz0Me99EEbzWfQOximiHuQdsPHbEx6kkkROgGtgYSYxyRQNe5eioL9pkP+H51EZlP7dNDOZo
	CXkFO5U0pv1zmejYzn1zw1hPeUvcGGPJoq8yHDIup46oZN4crdvaBvGoABTb4t/oRKRO5uiXqM0
	h6T8Vf0K25Fv/lnMZvjX3IdPs33YOCsBSza3EleyujyG8dvqDQKpGA5bPcV1BA8Os/8dy5UuH8+
	+axpKTeCzycBeuIHV464QKDvSzQTDfyzS8fHTT71qSA8kc6guLW9mT5rjO3qSy19JzvS2OiQRPp
	G86tT5Fd4tJLg9e8TTksFoM8GVBftUnyKfZPMAuonvLmuYA1TD2U+xtN7iug2TpvfLaqbOiW44B
	ZeIpmtHzJy2FwQAcQyjf8Bl/qCKTREjeknc8AiL5+wqUeYbtqrNHEyNwB1om+9EGXWo4gPwflll
	DlZvYuCgwNkYFzT6Ty3Bu/Nm2an2zxOKn1CftRJ1tmrfu5NfxxwJUupcRmatM9hmIQkcP+KYgQU
	jY4roYILThWaE67wnPFYiO/2dxggxEGhDoGakzfUGwr1LvRuiz8XEAV+Nq+9gbBbiTeUO8BRfcq
	9fDSOrHPs9neOmIbfyvm3
X-Received: by 2002:a05:6a21:e110:b0:425:4627:4da2 with SMTP id adf61e73a8af0-430dffc7332mr7082176637.52.1798097369069;
        Wed, 23 Dec 2026 23:29:29 -0800 (PST)
Received: from localhost ([2a09:bac1:76a0:450::57b:76])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce42ba555c7sm10820000a12.3.2026.12.23.23.29.23
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 23 Dec 2026 23:29:28 -0800 (PST)
Message-ID: <1810d3d60b992729abf0821fc8163ca4552658ac.1798096720.git.zhiqizhangg@gmail.com>
In-Reply-To: <cover.1798096720.git.zhiqizhangg@gmail.com>
References: <20261223044948.5912-1-zhiqizhangg@gmail.com>
	<cover.1798096720.git.zhiqizhangg@gmail.com>
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: xuanqiang.luo@linux.dev,
	victor@mojatatu.com,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Date: Thu, 24 Dec 2026 15:29:11 +0800
Subject: [PATCH net v2 2/2] selftests: net: add CBS link change notifier test
X-Mailer: git-send-email 2.54.0 (Apple Git-157)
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

Add a CBS regression test that creates two software CBS qdiscs below
a prio root on a TAP device, changes the advertised link speed, and
measures the shaped throughput after NETDEV_UP and NETDEV_CHANGE.

The test compares the notified rates against the rates after reapplying
the same CBS parameters, which refreshes the cached port rate through the
normal change path. It also keeps an unrelated CBS instance on a second
TAP device to verify that notifier traversal skips other devices without
changing their cached speed.

This covers the bug fixed by the previous patch, where only the newest
CBS instance attached to a device was refreshed on link changes.

Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 tools/testing/selftests/net/Makefile       |   2 +
 tools/testing/selftests/net/cbs_notifier.c | 414 +++++++++++++++++++++
 tools/testing/selftests/net/config         |   1 +
 3 files changed, 417 insertions(+)
 create mode 100644 tools/testing/selftests/net/cbs_notifier.c

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 5c9bec88f8..ac2e712999 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -150,6 +150,7 @@ TEST_PROGS_EXTENDED := \
 
 TEST_GEN_FILES := \
 	bind_bhash \
+	cbs_notifier \
 	cmsg_sender \
 	fin_ack_lat \
 	hwtstamp_config \
@@ -263,6 +264,7 @@ $(OUTPUT)/reuseport_bpf_numa: LDLIBS += -lnuma
 $(OUTPUT)/tcp_mmap: LDLIBS += -lpthread -lcrypto
 $(OUTPUT)/tcp_inq: LDLIBS += -lpthread
 $(OUTPUT)/bind_bhash: LDLIBS += -lpthread
+$(OUTPUT)/cbs_notifier: LDLIBS += -pthread
 $(OUTPUT)/io_uring_zerocopy_tx: CFLAGS += -I../../../include/
 
 include bpf.mk
diff --git a/tools/testing/selftests/net/cbs_notifier.c b/tools/testing/selftests/net/cbs_notifier.c
new file mode 100644
index 0000000000..c63241133e
--- /dev/null
+++ b/tools/testing/selftests/net/cbs_notifier.c
@@ -0,0 +1,414 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Standalone CBS notifier regression test. Run as root. */
+#define _GNU_SOURCE
+#include <arpa/inet.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <linux/if_tun.h>
+#include <linux/rtnetlink.h>
+#include <net/if.h>
+#include <netpacket/packet.h>
+#include <poll.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/socket.h>
+#include <sys/utsname.h>
+#include <sys/wait.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "kselftest.h"
+
+#define DEV "cbstest0"
+#define CONTROL_DEV "cbscontrol0"
+#define COUNT 200
+#define SIZE 1500
+#define CMD(...) run((char *const[]){__VA_ARGS__, NULL})
+
+static void fail(const char *what)
+{
+	perror(what);
+	exit(2);
+}
+
+static bool have_command(const char *name)
+{
+	const char *env_path = getenv("PATH");
+	char *path, *saved, *dir;
+	bool found = false;
+
+	if (!env_path)
+		env_path = "/sbin:/usr/sbin:/bin:/usr/bin";
+
+	path = strdup(env_path);
+	if (!path)
+		fail("strdup");
+
+	for (dir = strtok_r(path, ":", &saved); dir;
+	     dir = strtok_r(NULL, ":", &saved)) {
+		char full[PATH_MAX];
+
+		snprintf(full, sizeof(full), "%s/%s", dir, name);
+		if (!access(full, X_OK)) {
+			found = true;
+			break;
+		}
+	}
+
+	free(path);
+	return found;
+}
+
+static void run(char *const argv[])
+{
+	pid_t pid = fork();
+	int status;
+
+	if (pid < 0)
+		fail("fork");
+	if (!pid) {
+		execvp(argv[0], argv);
+		fail(argv[0]);
+	}
+	if (waitpid(pid, &status, 0) != pid)
+		fail("waitpid");
+	if (!WIFEXITED(status) || WEXITSTATUS(status)) {
+		fprintf(stderr, "command failed: %s\n", argv[0]);
+		exit(2);
+	}
+}
+
+static void configure_cbs(char *verb, int band)
+{
+	char parent[16], handle[16];
+
+	snprintf(parent, sizeof(parent), "1:%d", band);
+	snprintf(handle, sizeof(handle), "%d0:", band);
+	CMD("tc", "qdisc", verb, "dev", DEV, "parent", parent,
+	    "handle", handle, "cbs", "idleslope", "50000",
+	    "sendslope", "-50000", "hicredit", "750",
+	    "locredit", "-750", "offload", "0");
+}
+
+struct sender {
+	int fd;
+	unsigned char frame[SIZE];
+	int error;
+};
+
+static void *send_frames(void *arg)
+{
+	struct sender *tx = arg;
+	int i;
+
+	for (i = 0; i < COUNT; i++) {
+		if (send(tx->fd, tx->frame, SIZE, 0) != SIZE) {
+			tx->error = errno;
+			break;
+		}
+	}
+	return NULL;
+}
+
+static uint64_t timestamp(void)
+{
+	struct timespec ts;
+
+	if (clock_gettime(CLOCK_MONOTONIC, &ts))
+		fail("clock_gettime");
+	return (uint64_t)ts.tv_sec * 1000000000 + ts.tv_nsec;
+}
+
+static double measure(const char *dev, int tap, int band, const char *phase)
+{
+	struct sockaddr_ll addr = {
+		.sll_family = AF_PACKET,
+		.sll_protocol = htons(0x88b5),
+	};
+	struct sender tx = {};
+	struct pollfd pfd = {.fd = tap, .events = POLLIN};
+	unsigned char buffer[65536];
+	uint64_t first = 0, last = 0;
+	unsigned int priority = 0x10000 | band;
+	pthread_t thread;
+	double seconds, mbps;
+	int n = 0;
+	ssize_t len;
+
+	while (poll(&pfd, 1, 0) > 0)
+		if (read(tap, buffer, sizeof(buffer)) < 0)
+			fail("drain TAP");
+	tx.fd = socket(AF_PACKET, SOCK_RAW, htons(0x88b5));
+	if (tx.fd < 0)
+		fail("socket");
+	addr.sll_ifindex = if_nametoindex(dev);
+	if (bind(tx.fd, (struct sockaddr *)&addr, sizeof(addr)))
+		fail("bind");
+	if (setsockopt(tx.fd, SOL_SOCKET, SO_PRIORITY, &priority, sizeof(priority)))
+		fail("SO_PRIORITY");
+	memset(tx.frame, band, sizeof(tx.frame));
+	memcpy(tx.frame, "\x02\x00\x00\x00\x00\x02"
+	       "\x02\x00\x00\x00\x00\x01\x88\xb5", 14);
+	if (pthread_create(&thread, NULL, send_frames, &tx))
+		fail("pthread_create");
+	while (n < COUNT) {
+		if (poll(&pfd, 1, 10000) <= 0) {
+			fprintf(stderr, "TAP timeout after %d frames\n", n);
+			exit(2);
+		}
+		len = read(tap, buffer, sizeof(buffer));
+		if (len < 0)
+			fail("TAP read");
+		if (len != SIZE || memcmp(buffer, tx.frame, SIZE))
+			continue;
+		last = timestamp();
+		if (!n)
+			first = last;
+		n++;
+	}
+	pthread_join(thread, NULL);
+	if (tx.error) {
+		errno = tx.error;
+		fail("send");
+	}
+	close(tx.fd);
+	seconds = (last - first) / 1e9;
+	mbps = (COUNT - 1) * SIZE * 8 / seconds / 1e6;
+	ksft_print_msg("phase=%s dev=%s band=%d frames=%d seconds=%.6f mbps=%.3f\n",
+		       phase, dev, band, n, seconds, mbps);
+	fflush(stdout);
+	return mbps;
+}
+
+static int open_tap(const char *dev)
+{
+	struct ifreq ifr = {.ifr_flags = IFF_TAP | IFF_NO_PI};
+	char ipv6_path[128];
+	FILE *setting;
+	int tap;
+
+	tap = open("/dev/net/tun", O_RDWR | O_CLOEXEC);
+	if (tap < 0)
+		fail("open TAP");
+	snprintf(ifr.ifr_name, sizeof(ifr.ifr_name), "%s", dev);
+	if (ioctl(tap, TUNSETIFF, &ifr))
+		fail("TUNSETIFF");
+	snprintf(ipv6_path, sizeof(ipv6_path),
+		 "/proc/sys/net/ipv6/conf/%s/disable_ipv6", dev);
+	setting = fopen(ipv6_path, "w");
+	if (setting) {
+		fputs("1\n", setting);
+		fclose(setting);
+	}
+	return tap;
+}
+
+static int link_monitor(void)
+{
+	struct sockaddr_nl addr = {
+		.nl_family = AF_NETLINK,
+		.nl_groups = RTMGRP_LINK,
+	};
+	int fd = socket(AF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_ROUTE);
+
+	if (fd < 0 || bind(fd, (struct sockaddr *)&addr, sizeof(addr)))
+		fail("link monitor");
+	return fd;
+}
+
+static void set_carrier(int tap, int monitor, bool on)
+{
+	unsigned int carrier = on;
+	unsigned int index = if_nametoindex(DEV);
+	struct pollfd pfd = {.fd = monitor, .events = POLLIN};
+	uint64_t deadline = timestamp() + 5000000000ULL;
+
+	if (ioctl(tap, TUNSETCARRIER, &carrier))
+		fail("TUNSETCARRIER");
+	/* Wait for linkwatch's RTM_NEWLINK after its NETDEV_CHANGE notifier. */
+	for (;;) {
+		char buffer[8192];
+		struct nlmsghdr *nh;
+		ssize_t len;
+
+		if (timestamp() >= deadline) {
+			errno = ETIMEDOUT;
+			fail("carrier notification");
+		}
+		if (poll(&pfd, 1, 1000) < 0)
+			fail("link monitor poll");
+		if (!(pfd.revents & POLLIN))
+			continue;
+		len = recv(monitor, buffer, sizeof(buffer), 0);
+		if (len < 0)
+			fail("link notification");
+		for (nh = (struct nlmsghdr *)buffer; NLMSG_OK(nh, len);
+		     nh = NLMSG_NEXT(nh, len)) {
+			struct ifinfomsg *ifi = NLMSG_DATA(nh);
+			struct rtattr *attr;
+			int left;
+
+			if (nh->nlmsg_type != RTM_NEWLINK ||
+			    nh->nlmsg_len < NLMSG_LENGTH(sizeof(*ifi)) ||
+			    ifi->ifi_index != (int)index)
+				continue;
+			left = IFLA_PAYLOAD(nh);
+			for (attr = IFLA_RTA(ifi); RTA_OK(attr, left);
+			     attr = RTA_NEXT(attr, left)) {
+				if (attr->rta_type == IFLA_CARRIER &&
+				    RTA_PAYLOAD(attr) >= 1 &&
+				    *(unsigned char *)RTA_DATA(attr) == carrier) {
+					if (!(ifi->ifi_flags & IFF_UP)) {
+						fprintf(stderr, "link was administratively down\n");
+						exit(2);
+					}
+					ksft_print_msg("carrier=%u RTM_NEWLINK IFF_UP=1\n",
+						       carrier);
+					return;
+				}
+			}
+		}
+	}
+}
+
+static int run_scenario(bool change, bool unrelated)
+{
+	double notified[2], refreshed[2], control_before = 0, control_after = 0;
+	int tap, band, monitor = -1, control = -1;
+	const char *phase;
+	struct utsname uts;
+	bool pass;
+
+	uname(&uts);
+	ksft_print_msg("kernel=%s machine=%s event=%s unrelated=%d\n",
+		       uts.release, uts.machine,
+		       change ? "NETDEV_CHANGE" : "NETDEV_UP", unrelated);
+	if (unshare(CLONE_NEWNET))
+		fail("unshare");
+	tap = open_tap(DEV);
+	CMD("ip", "link", "set", "dev", DEV, "txqueuelen", "1000");
+	CMD("ethtool", "-s", DEV, "speed", "10", "duplex", "full", "autoneg", "off");
+	/* The CHANGE case never changes IFF_UP once CBS instances exist. */
+	if (change)
+		CMD("ip", "link", "set", "dev", DEV, "up");
+	CMD("tc", "qdisc", "add", "dev", DEV, "root", "handle", "1:",
+	    "prio", "bands", "3");
+	configure_cbs("add", 1);
+	configure_cbs("add", 2);
+	if (unrelated) {
+		control = open_tap(CONTROL_DEV);
+		CMD("ip", "link", "set", "dev", CONTROL_DEV, "txqueuelen", "1000");
+		CMD("ethtool", "-s", CONTROL_DEV, "speed", "10",
+		    "duplex", "full", "autoneg", "off");
+		CMD("ip", "link", "set", "dev", CONTROL_DEV, "up");
+		CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "root", "handle", "1:",
+		    "prio", "bands", "3");
+		CMD("tc", "qdisc", "add", "dev", CONTROL_DEV, "parent", "1:1",
+		    "handle", "10:", "cbs", "idleslope", "5000",
+		    "sendslope", "-5000", "hicredit", "750",
+		    "locredit", "-750", "offload", "0");
+		control_before = measure(CONTROL_DEV, control, 1, "unrelated_before");
+	}
+	if (change) {
+		monitor = link_monitor();
+		set_carrier(tap, monitor, false);
+	}
+	CMD("ethtool", "-s", DEV, "speed", "100", "duplex", "full", "autoneg", "off");
+	if (change) {
+		set_carrier(tap, monitor, true);
+		close(monitor);
+	} else {
+		CMD("ip", "link", "set", "dev", DEV, "up");
+	}
+	phase = change ? "after_NETDEV_CHANGE" : "after_NETDEV_UP";
+	for (band = 1; band <= 2; band++)
+		notified[band - 1] = measure(DEV, tap, band, phase);
+	if (unrelated)
+		control_after = measure(CONTROL_DEV, control, 1, "unrelated_after");
+	configure_cbs("change", 1);
+	configure_cbs("change", 2);
+	for (band = 1; band <= 2; band++)
+		refreshed[band - 1] = measure(DEV, tap, band, "after_identical_tc_change");
+	pass = notified[0] > refreshed[0] * .6 &&
+	       notified[1] > refreshed[1] * .6;
+	ksft_print_msg("%s: both CBS instances track the new link speed\n",
+		       pass ? "PASS" : "FAIL");
+	if (unrelated) {
+		bool control_pass = control_after > control_before * .6 &&
+				    control_after < control_before / .6;
+
+		ksft_print_msg("%s: unrelated CBS instance keeps its own link speed\n",
+			       control_pass ? "PASS" : "FAIL");
+		pass &= control_pass;
+		close(control);
+	}
+	close(tap);
+	return pass ? 0 : 1;
+}
+
+static int run_case(bool change)
+{
+	int status;
+	pid_t pid;
+
+	pid = fork();
+	if (pid < 0)
+		ksft_exit_fail_perror("fork");
+	if (!pid)
+		exit(run_scenario(change, true));
+	if (waitpid(pid, &status, 0) != pid)
+		ksft_exit_fail_perror("waitpid");
+	if (!WIFEXITED(status))
+		return KSFT_FAIL;
+
+	switch (WEXITSTATUS(status)) {
+	case 0:
+		return KSFT_PASS;
+	case 1:
+		return KSFT_FAIL;
+	default:
+		return KSFT_SKIP;
+	}
+}
+
+int main(void)
+{
+	bool can_run = true;
+	static const char * const cmds[] = { "ip", "tc", "ethtool" };
+	int i;
+
+	ksft_print_header();
+	ksft_set_plan(2);
+
+	if (geteuid()) {
+		ksft_print_msg("needs root privileges\n");
+		can_run = false;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(cmds); i++) {
+		if (!have_command(cmds[i])) {
+			ksft_print_msg("missing command: %s\n", cmds[i]);
+			can_run = false;
+		}
+	}
+
+	if (!can_run) {
+		ksft_test_result_skip("NETDEV_UP updates all CBS instances\n");
+		ksft_test_result_skip("NETDEV_CHANGE updates all CBS instances\n");
+		ksft_finished();
+	}
+
+	ksft_test_result_report(run_case(false),
+				"NETDEV_UP updates all CBS instances\n");
+	ksft_test_result_report(run_case(true),
+				"NETDEV_CHANGE updates all CBS instances\n");
+
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
index 18dfb45fb9..81b8313cb0 100644
--- a/tools/testing/selftests/net/config
+++ b/tools/testing/selftests/net/config
@@ -106,6 +106,7 @@ CONFIG_NET_L3_MASTER_DEV=y
 CONFIG_NET_NS=y
 CONFIG_NET_NSH=m
 CONFIG_NET_PKTGEN=m
+CONFIG_NET_SCH_CBS=m
 CONFIG_NET_SCH_ETF=m
 CONFIG_NET_SCH_FQ=m
 CONFIG_NET_SCH_FQ_CODEL=m
-- 
2.54.0 (Apple Git-157)


