Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365559;
	b=uGaSlQ76qsyQWP6Bzf7foHXTkI/849saZB2Vg8shPZiCGcSgqYLYuoUGNIKKDtUF61aM
	 dGh3rDKGQWJrfmDe7yQ71n6DtAaG1RAutaxiPsigwoafjaMV6hoegJjD9MkqCZfWJVgBB
	 J6f7WuJF+wNVByEHGLFo3nh0aTs8OQHwcdX+IjCgSvXmsKyK7eCEqcKSB2PFv+jVwtLdL
	 77eqSrJW9V3hT7sxG0uANrN6vYajf0twUcRqCiQM67CxtPJCwBhBbKkKNbbwjaDxl6+6x
	 n8T3+R3SOqVzK/RQMOKFo7UcTgbov0174oWZBSB3Ug381NaTva3iiYj+MzW4DmEHylw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v9s+OQvU6wFm8HU2ZB0fUz0zffndbBnYVrLI+dF0ZGA=;
	b=yyhQMv1gGNvEPHaTNXGMKTKHyp2LUAYr3eHNlmgr1QvW4ptNiv/WeBIR1PhrFyJ5qCe0
	 a6rnx9lIYyhI0Md4eFxHbMJdPS5dJmh5aaYmyQAwxzLccxEFDIoOfx+4v8IXx5nkHeyDr
	 +fN29H0QCIT4R4l7f3mY63Y9zdaSHg8ld8/pFUltBdxcBP/OnHT1vUKoTk2TYTNrQKdbF
	 JDu15RlMVStLGd4w9OttOihb54+A39yh5ZVUOCK3we+nYkbgKdO728mwaIXTiQRLNSg0M
	 4Uo5+f2+dzOvCmLP8FscYJ780UBUIfjMFs91jmyZ5hvc7SlEsE6hsWy9ARiWXD3Z2aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b="r/vTmXm+";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4117606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4117606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=r/vTmXm+
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1af1d8f9cso731759a12.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797365558; x=1797970358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9s+OQvU6wFm8HU2ZB0fUz0zffndbBnYVrLI+dF0ZGA=;
        b=r/vTmXm+Wno5RzBI1kmRGIRDuh+7IIuC2qB+CHWUPtJnlrWJjza9/S3GEFG6vbo/LI
         CxRDuIkeL9Oz8tTbmVP9dTMycVsJWqxmxwwIpFWHj6jN8iItzTK13Xf6C1QEtBJ1EDoy
         m9+CCbtxjIyJdU3+TjYmYjdkHf5HKNyPfpcniYLiXKMlz0IUGXBT2H0I0YPsZ3XYyAN1
         LOh8FSdCFYKzpoKej/GeUrWat5iXagofIWEwd1CtXF/QjOfHXGvbjvaSLXrWOIxC7JFv
         mLWi6maoZTc8gIVXk2BWtLxT7h7JTS1sr+H3Zzdm1mE5zeETJt0PLSi5iUGcGalD/oBW
         DqZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365558; x=1797970358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9s+OQvU6wFm8HU2ZB0fUz0zffndbBnYVrLI+dF0ZGA=;
        b=N5Ix1dPKVuEdOp0fZ6h1G4vMnk7SJnaEjsNMS3jS4fWDMBOFMWG8GIAGZ79eZuD9eV
         z3L2XJFXuAMIVuurPWY394A0S+zk7erbeImoBNBVshDTJznFpWT6BEjyR0ah8tk4d2OD
         xzUv1V71mM8uRxZQgyDe7HOWQf8XWfayj0GexaP52oObGQSZiSvPxpLxeysZGKiz4ig5
         IT/p/CtQHBXF2YnAgTzjPqad2kuJcXFAa2Adp3Sq7+RqticFQlD3iEdeorIUwh5h9u9l
         HnjlZ+zCpPr7oPNrYfe+9VOIsbd8GbsG7w96R8w9ZvENZI5UvMf+jhnvBJqiZuqI2Kqd
         imUA==
X-Forwarded-Encrypted: i=1; AL+hErFFWnZG79zQL770Uqw0h1mT2pXZgC0J5wnBlVpQ0MYZ4lIt/xf47WOgo7uRv87JdhElfVJPLyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ8NdVyDup2DOA8jx3MG/aB5IgeMSo9REnLGhOULQZXKHLr6M4
	oc+8GVJm5GzCQamT6zvRcpCL5ft1W9OPvPpzgZYlHo23Fnr8bfi67LBuN1uqOEa9heI6
X-Gm-Gg: AZFdTZcaMtl0hJ9abKlnWo4An9mTrJCYW16GeP+J213a2z0NdPvGyIaHD6sJQHoxpQN
	fZewVxgRghcIqOHsWxiCRBjMfTmN9wJS+SQJHZJD84oq/aYiNc+xHztBUwm0xUKAmsdVRvp3YJa
	MNc1uSsaiRhlkBP5xTxX3ssHpZtXBMqYWjFeTWr+BeCsPX5c8zlw+74vd7Lkc5FRGOJreoYC6eU
	PDZXv2PbPKP5b9dgvJTR1RDBSAtSVyquLMTBpU5t9Q7+Eoqzsy6oLNWQNib3H5S+NgrnIZQ7bTU
	MMO5lOZ0Vj2oXG4ddcWiaEabwIbRvQdqwyMVMIwkMRUAYnDyeTAX1QOR3NLru/fxRWsxw2wuyuU
	2kRJKKXAH3U85skdC90ixRTUG6smG43Ikyt3cmg2AY7gjSexkRIuE2heCbTzToHcfNfMH/fPBY2
	q99VSBvlJSr+ltm8S92jbD10ascOsNAL36JOMgDbN4OjOrVPRKGo1Nh3y6yO4cXjkIAgO6pHOXK
	zZJPx63znKfGwC48S1hZR1pDhPfwatRUcQswR3WH6sV15dl3yjx+EOol+UD6L+lYGAegBvQJEY/
	Ttgq6cPKx8ldsi1kF/JGqKULRbTn/GZlT2Zrc2bqxsdoQf/p+4mfrk8XPX3DXMgd97MZU8zHnDq
	fceSjdR6UgYxbSOggx+dKgw0zB3JAZ7Y+1ePCUs6Z+CJE/XZvTui5dA8IwcvQyP5oP2PJUcVqNd
	Gbbq512mXay3w=
X-Received: by 2002:a05:6a21:4ea3:b0:424:5f63:c631 with SMTP id adf61e73a8af0-428304ed85amr433937637.31.1797365558148;
        Tue, 15 Dec 2026 12:12:38 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da589ae3sm268413a12.0.2026.12.15.12.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:12:37 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com
Subject: [PATCH net v2 3/3] vsock/test: add test for SOCK_STREAM queues over INT_MAX
Date: Wed, 16 Dec 2026 05:11:43 +0900
Message-ID: <20261215201143.1215653-4-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
References: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Add a default vsock_test case for the fixes in
"vsock: avoid narrowing the receive queue length to int" and
"vsock: clamp SIOCINQ count to INT_MAX".

Queue INT_MAX + 2 bytes on a client-local AF_VSOCK SOCK_STREAM loopback
connection. Verify that a one-byte MSG_PEEK returns the first byte
without consuming it. Check that SIOCINQ saturates at INT_MAX and
reports the exact count again as reads drain the queue below INT_MAX.

Have the client send SKIP unless the peer CID is VMADDR_CID_LOCAL. Skip
if loopback is unavailable or if the initial 3 GiB of headroom cannot be
confirmed, including visible cgroup limits. Recheck the remaining
headroom while filling the queue.

A single 32 MiB batch can take longer than the control socket timeout.
Send progress updates while data is being queued so the server can keep
its normal timeout.

Tested in a 6 GiB x86-64 QEMU/KVM guest on net 8c702ac3974b. The test
fails with either fix alone and passes with both.

Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 tools/testing/vsock/Makefile                 |   2 +-
 tools/testing/vsock/util.c                   |   5 +
 tools/testing/vsock/util.h                   |   2 +
 tools/testing/vsock/vsock_test.c             |   5 +
 tools/testing/vsock/vsock_test_large_queue.c | 398 +++++++++++++++++++
 tools/testing/vsock/vsock_test_large_queue.h |  11 +
 6 files changed, 422 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.c
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.h

diff --git a/tools/testing/vsock/Makefile b/tools/testing/vsock/Makefile
index 88211fd132d2..e25a77a2ce35 100644
--- a/tools/testing/vsock/Makefile
+++ b/tools/testing/vsock/Makefile
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 all: test vsock_perf
 test: vsock_test vsock_diag_test vsock_uring_test
-vsock_test: vsock_test.o vsock_test_zerocopy.o timeout.o control.o util.o msg_zerocopy_common.o
+vsock_test: vsock_test.o vsock_test_large_queue.o vsock_test_zerocopy.o timeout.o control.o util.o msg_zerocopy_common.o
 vsock_diag_test: vsock_diag_test.o timeout.o control.o util.o
 vsock_perf: vsock_perf.o msg_zerocopy_common.o
 
diff --git a/tools/testing/vsock/util.c b/tools/testing/vsock/util.c
index 299a4e8ecb63..2065c405ba87 100644
--- a/tools/testing/vsock/util.c
+++ b/tools/testing/vsock/util.c
@@ -529,6 +529,11 @@ void run_tests(const struct test_case *test_cases,
 		control_cmpln(line, "NEXT", true);
 		free(line);
 
+		if (test_cases[i].run) {
+			printf("%s\n", test_cases[i].run(opts) ? "ok" : "skipped");
+			continue;
+		}
+
 		if (opts->mode == TEST_MODE_CLIENT)
 			run = test_cases[i].run_client;
 		else
diff --git a/tools/testing/vsock/util.h b/tools/testing/vsock/util.h
index 9dabb547021e..18e253e20df5 100644
--- a/tools/testing/vsock/util.h
+++ b/tools/testing/vsock/util.h
@@ -65,6 +65,8 @@ struct test_case {
 	/* Called when test mode is TEST_MODE_SERVER */
 	void (*run_server)(const struct test_opts *opts);
 
+	/* Combined callback for cases which can skip at run time. */
+	bool (*run)(const struct test_opts *opts);
 	bool skip;
 };
 
diff --git a/tools/testing/vsock/vsock_test.c b/tools/testing/vsock/vsock_test.c
index 10b9074fb87f..4b1617a8432a 100644
--- a/tools/testing/vsock/vsock_test.c
+++ b/tools/testing/vsock/vsock_test.c
@@ -27,6 +27,7 @@
 #include <linux/sockios.h>
 
 #include "vsock_test_zerocopy.h"
+#include "vsock_test_large_queue.h"
 #include "timeout.h"
 #include "control.h"
 #include "util.h"
@@ -2912,6 +2913,10 @@ static struct test_case test_cases[] = {
 		.name = "SO_INQ option validation",
 		.run_client = test_so_inq_validation_client,
 	},
+	{
+		.name = "SOCK_STREAM receive queue over INT_MAX",
+		.run = test_stream_large_queue,
+	},
 	{},
 };
 
diff --git a/tools/testing/vsock/vsock_test_large_queue.c b/tools/testing/vsock/vsock_test_large_queue.c
new file mode 100644
index 000000000000..7226c82494db
--- /dev/null
+++ b/tools/testing/vsock/vsock_test_large_queue.c
@@ -0,0 +1,398 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Exercise the signed int boundary on a real virtio-vsock receive queue. */
+#include <errno.h>
+#include <limits.h>
+#include <mntent.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <time.h>
+#include <unistd.h>
+#include <linux/sockios.h>
+
+#include "control.h"
+#include "timeout.h"
+#include "util.h"
+#include "vsock_test_large_queue.h"
+
+/* Allow another GiB for skb overhead and other allocations. */
+#define QUEUE_MEMORY_MIN	(3ULL << 30)
+#define QUEUE_BATCH		(32U << 20)
+
+static bool system_memory_available(unsigned long long needed)
+{
+	unsigned long long available = 0, low_free = ULLONG_MAX;
+	char line[128];
+	FILE *f;
+
+	f = fopen("/proc/meminfo", "r");
+	if (!f)
+		return false;
+	while (fgets(line, sizeof(line), f)) {
+		if (sscanf(line, "MemAvailable: %llu kB", &available) == 1)
+			continue;
+		/* The socket buffer allocations cannot use highmem. */
+		if (sscanf(line, "LowFree: %llu kB", &low_free) == 1)
+			continue;
+	}
+	fclose(f);
+	return min(available, low_free) >= (needed + 1023) / 1024;
+}
+
+static FILE *cgroup_file(const char *dir, const char *name)
+{
+	char path[PATH_MAX];
+
+	if (snprintf(path, sizeof(path), "%s/%s", dir, name) >= sizeof(path)) {
+		errno = ENAMETOOLONG;
+		return NULL;
+	}
+	return fopen(path, "r");
+}
+
+static int cgroup_value(const char *dir, const char *name,
+			unsigned long long *value)
+{
+	char word[4];
+	FILE *f;
+	int ret = 0;
+
+	f = cgroup_file(dir, name);
+	if (!f)
+		return -errno;
+	if (fscanf(f, "%llu", value) != 1) {
+		if (fscanf(f, "%3s", word) == 1 && !strcmp(word, "max"))
+			*value = ULLONG_MAX;
+		else
+			ret = -EINVAL;
+	}
+	fclose(f);
+	return ret;
+}
+
+/* A parent can impose a smaller limit than the test's own cgroup. */
+static bool cgroup_hierarchy_available(const char *root, char *dir, bool v2,
+				       unsigned long long needed)
+{
+	const char *usage_file = v2 ? "memory.current" : "memory.usage_in_bytes";
+	const char *limit_file = v2 ? "memory.max" : "memory.limit_in_bytes";
+	unsigned long long limit, high, usage;
+	int ret;
+
+	for (;;) {
+		ret = cgroup_value(dir, limit_file, &limit);
+		/* v2 only exposes memory.max where the controller is enabled. */
+		if (ret && !(v2 && ret == -ENOENT))
+			return false;
+		if (!ret && v2) {
+			if (cgroup_value(dir, "memory.high", &high))
+				return false;
+			limit = min(limit, high);
+		}
+		if (!ret && limit != ULLONG_MAX &&
+		    (cgroup_value(dir, usage_file, &usage) ||
+		     usage > limit || limit - usage < needed))
+			return false;
+
+		if (strlen(dir) == strlen(root))
+			return true;
+		*strrchr(dir, '/') = '\0';
+	}
+}
+
+/* A subtree mount can hide a limiting ancestor. A cgroup namespace can
+ * also make the membership path relative to a different root than the
+ * mount. Check both before trusting the apparent headroom.
+ */
+static bool cgroup_matches(const char *root, const char *dir, bool v2)
+{
+	int pid, self = getpid();
+	bool found = false;
+	FILE *f;
+
+	f = cgroup_file(root, v2 ? "cgroup.type" : "cgroup.sane_behavior");
+	if (f) {
+		fclose(f);
+		if (v2)
+			return false; /* cgroup.type is absent only on the root. */
+	} else if (!v2 || errno != ENOENT) {
+		return false; /* cgroup.sane_behavior exists only on the v1 root. */
+	}
+	f = cgroup_file(dir, v2 ? "cgroup.threads" : "tasks");
+	if (!f)
+		return false;
+	while (fscanf(f, "%d", &pid) == 1) {
+		if (pid == self) {
+			found = true;
+			break;
+		}
+	}
+	fclose(f);
+	return found;
+}
+
+static bool cgroup_available(const char *member, bool v2, unsigned long long needed)
+{
+	struct mntent *mnt;
+	char dir[PATH_MAX];
+	bool ok = false;
+	FILE *mounts;
+
+	mounts = setmntent("/proc/self/mounts", "r");
+	if (!mounts)
+		return false;
+	while ((mnt = getmntent(mounts))) {
+		if (v2 ? strcmp(mnt->mnt_type, "cgroup2") :
+		    strcmp(mnt->mnt_type, "cgroup") || !hasmntopt(mnt, "memory"))
+			continue;
+		if (snprintf(dir, sizeof(dir), "%s%s", mnt->mnt_dir,
+			     strcmp(member, "/") ? member : "") >= sizeof(dir))
+			continue;
+		if (!cgroup_matches(mnt->mnt_dir, dir, v2))
+			continue;
+		ok = cgroup_hierarchy_available(mnt->mnt_dir, dir, v2, needed);
+		break;
+	}
+	endmntent(mounts);
+	return ok;
+}
+
+static bool cgroup_memory_available(unsigned long long needed)
+{
+	char *line = NULL, *controllers, *member;
+	size_t len = 0;
+	bool ok = true;
+	FILE *f;
+
+	f = fopen("/proc/self/cgroup", "r");
+	if (!f)
+		return errno == ENOENT; /* CONFIG_CGROUPS=n */
+	while (getline(&line, &len, f) >= 0) {
+		struct mntent opts;
+
+		member = line;
+		strsep(&member, ":");
+		controllers = strsep(&member, ":");
+		if (!member || *member != '/') {
+			ok = false;
+			break;
+		}
+		member[strcspn(member, "\n")] = '\0';
+		opts.mnt_opts = controllers;
+		if (*controllers && !hasmntopt(&opts, "memory"))
+			continue;
+		if (!strcmp(member, "/..") || !strncmp(member, "/../", 4) ||
+		    !cgroup_available(member, !*controllers, needed)) {
+			ok = false;
+			break;
+		}
+	}
+	ok = ok && feof(f);
+	free(line);
+	fclose(f);
+	return ok;
+}
+
+static bool memory_available(unsigned long long needed)
+{
+	if (system_memory_available(needed) && cgroup_memory_available(needed))
+		return true;
+	fprintf(stderr, "Cannot confirm enough system and cgroup memory for the receive queue\n");
+	return false;
+}
+
+static int loopback_listener(void)
+{
+	struct sockaddr_vm addr = {
+		.svm_family = AF_VSOCK,
+		.svm_cid = VMADDR_CID_LOCAL,
+		.svm_port = VMADDR_PORT_ANY,
+	};
+	int fd;
+
+	fd = socket(AF_VSOCK, SOCK_STREAM, 0);
+	if (fd < 0 && (errno == EAFNOSUPPORT || errno == EPROTONOSUPPORT))
+		goto unsupported;
+	if (fd < 0) {
+		perror("socket");
+		exit(EXIT_FAILURE);
+	}
+	if (bind(fd, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
+		if (errno == EADDRNOTAVAIL) {
+			close(fd);
+			goto unsupported;
+		}
+		perror("bind");
+		exit(EXIT_FAILURE);
+	}
+	if (listen(fd, 1)) {
+		perror("listen");
+		exit(EXIT_FAILURE);
+	}
+	return fd;
+
+unsupported:
+	fprintf(stderr, "VSOCK loopback is unavailable\n");
+	return -1;
+}
+
+static void set_large_buffer(int fd)
+{
+	setsockopt_ull_check(fd, AF_VSOCK, SO_VM_SOCKETS_BUFFER_MAX_SIZE,
+			     UINT32_MAX, "SO_VM_SOCKETS_BUFFER_MAX_SIZE");
+	setsockopt_ull_check(fd, AF_VSOCK, SO_VM_SOCKETS_BUFFER_SIZE,
+			     UINT32_MAX, "SO_VM_SOCKETS_BUFFER_SIZE");
+}
+
+static int queued_bytes(int fd)
+{
+	int bytes;
+
+	if (ioctl(fd, SIOCINQ, &bytes) < 0) {
+		perror("SIOCINQ");
+		exit(EXIT_FAILURE);
+	}
+	return bytes;
+}
+
+/* A single batch can take longer than the control socket timeout. */
+static void report_progress(time_t *last)
+{
+	struct timespec now;
+
+	if (clock_gettime(CLOCK_MONOTONIC, &now)) {
+		perror("clock_gettime");
+		exit(EXIT_FAILURE);
+	}
+	if (now.tv_sec - *last >= TIMEOUT / 3) {
+		control_writeln("PROGRESS");
+		*last = now.tv_sec;
+	}
+}
+
+static bool test_stream_large_queue_client(void)
+{
+	static const char buf[60 * 1024] = { 'A', 'B', 'C' };
+	const unsigned int before = INT_MAX - 1;
+	struct sockaddr_vm addr;
+	socklen_t addrlen = sizeof(addr);
+	unsigned int sent = 0;
+	int listener, tx, rx, queued;
+	unsigned char byte = 0;
+	bool passed = false;
+	time_t last = 0;
+	ssize_t ret;
+
+	if (!memory_available(QUEUE_MEMORY_MIN))
+		goto skip;
+	listener = loopback_listener();
+	if (listener < 0)
+		goto skip;
+	set_large_buffer(listener);
+	if (getsockname(listener, (struct sockaddr *)&addr, &addrlen)) {
+		perror("getsockname");
+		exit(EXIT_FAILURE);
+	}
+	tx = socket(AF_VSOCK, SOCK_STREAM, 0);
+	if (tx < 0) {
+		perror("socket");
+		exit(EXIT_FAILURE);
+	}
+	set_large_buffer(tx);
+	if (vsock_connect_fd(tx, VMADDR_CID_LOCAL, addr.svm_port)) {
+		perror("connect");
+		exit(EXIT_FAILURE);
+	}
+	rx = accept(listener, NULL, NULL);
+	if (rx < 0) {
+		perror("accept");
+		exit(EXIT_FAILURE);
+	}
+	close(listener);
+
+	if (!vsock_ioctl_int(rx, SIOCINQ, 0)) {
+		fprintf(stderr, "SIOCINQ unavailable on the loopback stream\n");
+		goto close_sockets;
+	}
+	while (sent < before) {
+		unsigned int goal = sent + min(before - sent, QUEUE_BATCH);
+
+		if (sent && !memory_available(QUEUE_MEMORY_MIN - sent))
+			goto close_sockets;
+		while (sent < goal) {
+			size_t n = min_t(size_t, goal - sent, sizeof(buf));
+
+			send_buf(tx, buf, n, 0, n);
+			sent += n;
+			report_progress(&last);
+		}
+		/* Limit outstanding work on the sender. The last checkpoint
+		 * also verifies the exact count just below the boundary.
+		 */
+		if (!vsock_ioctl_int(rx, SIOCINQ, goal))
+			exit(EXIT_FAILURE);
+	}
+	send_buf(tx, buf, 3, 0, 3);
+	if (shutdown(tx, SHUT_WR)) {
+		perror("shutdown");
+		exit(EXIT_FAILURE);
+	}
+	/* Loopback delivers the shutdown after the preceding data. The
+	 * receiver has not consumed anything, so exactly INT_MAX + 2
+	 * bytes are queued even if SIOCINQ reports a saturated count.
+	 */
+	vsock_wait_remote_close(rx);
+	queued = queued_bytes(rx);
+	ret = recv(rx, &byte, 1, MSG_PEEK | MSG_DONTWAIT);
+	if (ret != 1 || byte != 'A') {
+		fprintf(stderr, "MSG_PEEK returned %zd (byte %#x), SIOCINQ %d\n",
+			ret, byte, queued);
+		exit(EXIT_FAILURE);
+	}
+	expect_res(queued, INT_MAX, "SIOCINQ above INT_MAX");
+
+	recv_byte(rx, 1, MSG_DONTWAIT);
+	expect_res(queued_bytes(rx), INT_MAX, "SIOCINQ after first byte");
+	recv_buf(rx, &byte, 1, MSG_DONTWAIT, 1);
+	expect_res(byte, 'B', "second byte");
+	expect_res(queued_bytes(rx), INT_MAX, "SIOCINQ at INT_MAX");
+	recv_buf(rx, &byte, 1, MSG_DONTWAIT, 1);
+	expect_res(byte, 'C', "third byte");
+	expect_res(queued_bytes(rx), INT_MAX - 1, "SIOCINQ below INT_MAX");
+
+	passed = true;
+close_sockets:
+	close(tx);
+	close(rx);
+skip:
+	control_writeln(passed ? "DONE" : "SKIP");
+	return passed;
+}
+
+bool test_stream_large_queue(const struct test_opts *opts)
+{
+	if (opts->mode == TEST_MODE_CLIENT) {
+		if (opts->peer_cid != VMADDR_CID_LOCAL) {
+			control_writeln("SKIP");
+			return false;
+		}
+		return test_stream_large_queue_client();
+	}
+
+	/* Both data sockets are local to the client. Wait for its result,
+	 * keeping the normal per-message timeout on slower clients.
+	 */
+	for (;;) {
+		char *line = control_readln();
+		bool more = control_cmpln(line, "PROGRESS", false);
+		bool ok = control_cmpln(line, "DONE", false);
+
+		if (!more && !ok)
+			control_cmpln(line, "SKIP", true);
+		free(line);
+		if (!more)
+			return ok;
+	}
+}
diff --git a/tools/testing/vsock/vsock_test_large_queue.h b/tools/testing/vsock/vsock_test_large_queue.h
new file mode 100644
index 000000000000..2666098a6530
--- /dev/null
+++ b/tools/testing/vsock/vsock_test_large_queue.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef VSOCK_TEST_LARGE_QUEUE_H
+#define VSOCK_TEST_LARGE_QUEUE_H
+
+#include <stdbool.h>
+
+struct test_opts;
+
+bool test_stream_large_queue(const struct test_opts *opts);
+
+#endif /* VSOCK_TEST_LARGE_QUEUE_H */
