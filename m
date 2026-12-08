Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765524;
	b=tYsQ12UM+y/a0Rp37Mm8oNargVgReQWSYGKODmymuu6v8/Cp/eazQOScqJSz9nyeAdde
	 YRFwLO17YYsAXIrX0HKFoec7DDKJ6NtAB0/iBgjr3KZIphCj1EqE70hwDSvbaHfQw0Mtr
	 2Lw1RBXjuReXoj/5uTwnWUiCLXl5nzaluqMrXyRsNAl0gLn7zLtkr5AN+KrcLJuC4Su1r
	 JLdACG2TS0BqyIGiIQFXbgYbZ1DGUKHBiFOPUR08vo2UaTDQZ+rQtwXBrO3WUlrSif8wO
	 uhvh8rVfpqVcLrXnq5KEwtaDFRrH1gC/ugB+ShYdAKUw7erWN9FsQ77vo9WKRBrWK4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dU2xfND2hICeQAEp3Ey8vnZsh5+EJ+yb6JbQVd2Gom0=;
	b=TDt/xv0qaAjcAZWIdCumCUY/i2e8qTvedgq7Bm62hkpi34YGw/EY5VYwradmY6Z8DxN5
	 CjtZOw7Pu9uNMsvyYdsD6OHnHQra7INIHbc9h0b9D14sTcu75N4e7+zglBrBYAOc6IbBE
	 KVBLsyaLozZDHxdHKFdvt1MggmxZvqSqvAIc/DmKegtUBPzcyrJMPEzUmCgOLVmfDkzw9
	 X3ldERM/KocrC2a3yzTO6ziydGkUYit5M+adMANDezx68vsPE7wEWakSkSpOxESKEAUeE
	 VC2CQlTbJwKlPgVnBAoJl3mbqv+qEwzBwK63tWiO38e4T2PiQpKXG/Z2oOSAJg0UNQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=abIGHxof;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2203606A685
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 21:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2203606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=abIGHxof
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-18818daa3e7so807640c88.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 13:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796765523; x=1797370323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dU2xfND2hICeQAEp3Ey8vnZsh5+EJ+yb6JbQVd2Gom0=;
        b=abIGHxof6uDB5eKYTnP9MjpnlWAgLwQfy+vIV09KgDG7p53XtV8G0ncRnk6AOppPqH
         pVOxrpAZ1oCVLq7QokRMyBqblmk0PsoFxE3B+B0Ftke0PDBGKbSc+jTYdstqe/O3N6pW
         W9jLuCnTd6AUnprbGm5wAjzj+qIhpeZJhvYmH+Oj2CqKaO2Y/O5lMP1+mlzCGvYYTzSf
         agplaTYC2DxRbjEre10qrdoysdo+KfF810dTB/bfFvzwozjEwQqdRv2GdvzynM4V1iSK
         7GnTBJGaihuBhiix6TezgpRsR/hNo1GZOMSWlsae9n09y9Ym/gezCneZfGIVFMDNR0Lo
         D53w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765523; x=1797370323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dU2xfND2hICeQAEp3Ey8vnZsh5+EJ+yb6JbQVd2Gom0=;
        b=sAx/JYmyAQoxeMF3+Dx3z5u2s9tfFqq5f4B3kHhCY8pKTBul3FmQ/jZNN1ueGlfcoR
         zSpvrp+RAkhPQcFyYX/2Ty5e3StCIpvN+j5AE8e2/qU+TjGmGGaKJrGr+jh/9YDaVNDh
         CmMTSQ4BfpragDTqyTPHDrXlC5BAkXkEcAttyRIWLQ007uDTgYc/Ow0isc78HUSe22tP
         pYTyVLrNT2mn8jsFDI41rfrrCdGp4kqNB1O6CpiGKf38O4OFDzlKOoYjUHtGrdcO+NPN
         26kzspSXIWSSADJzX171aTj4fvmMnrZHHDPaqflfMqAwtr7SH3G7txYue70OdrHKOFZk
         Nztg==
X-Forwarded-Encrypted: i=1; AL+hErHNi08pdjj+wI+gf4rQQZ9RUqQwtaNyDnBrpwCeCsnzzmfkUfMevyDkOci6iJ21cON/b42trg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NfrkF4FCQHIZS2xBusdpCC8K0xHq6cKtHL3o+OVXYeaWrbVum
	w9yoapHCtCr3vvcZ7PxE7xO8bMr3hclJmQe6JxnW7ZwcCYTHVED+SZkWRPzYHYI0hGrB
X-Gm-Gg: AZFdTZefqo3BRi8bn/xaTuygNNKI48ckRaJlFsbN3/5IhU4PY0uv35gKas6AiTW8oMv
	juudEvf/iRtWHRaPRg661mcR65qnipSt0ln6dUekr0ZCscvEWw6SjnDWRPE8xs9TavFzjfhsmhn
	qOzJYRD+Gr9vyvXf3Tul4pvgk+noBrR5xO+A06z1JyIlJbIfGZec3/5/nR4EKiYsXnrOZy7yyVe
	RzZ18yLxDZP+sD7M5ePq2d09OPbWRhOKej+TldbxD8xxh7lCiyVIaOZQ2pGCk+xKYQRS7WsBL+X
	y5vkupU8uMyoMxsq5JO1VSo/gRHDqeg/nLhsCrLcY6RkliZMfQ2/Cr1kSOIhfSV48xB4wh9pnE4
	KsFbK6hDnDZ6lnAcYVy6h5cBgJ5+1v8Om5+JCv3Qg8bCRtuhzibJMmvPhh7E4eo2PFaXmo10wnH
	soeECJQunybo6KnrrvxjnH2u+wklIdDo06uRn5fL+8vjXzLORZEYHGjVTiaqEruQlqrwTRNOxsR
	pRNaeDadbztb+SyOrP3AqOlHCTRguzOgXbEsv5zd2H5v75kpxo1FKjo6NKLo5WvHu/OYP6dVUcS
	NE2/HyZsVPjy3zRlvNqyVnwF2aBVdmMca1QZjclb7dTaXQbr2peFpMuw5Jm5qHBA+AL+Ua91C47
	gdzlbnS7w1fAPFVrC6jc5Jh9G0yJuTia+E0vCjJk/qIkWcGQu8sWPz2inM0ebPgacgystTDBxt6
	se8If31QI3E6hNT/XXpg==
X-Received: by 2002:a05:701b:458e:10b0:1b5:b7c8:2607 with SMTP id a92af1059eb24-1b5fe8828edmr338751c88.15.1796765522351;
        Tue, 08 Dec 2026 13:32:02 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm1483147c88.10.2026.12.08.13.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:32:02 -0800 (PST)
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
Subject: [PATCH net 2/2] vsock/test: add test for SOCK_STREAM queues over INT_MAX
Date: Wed,  9 Dec 2026 06:31:53 +0900
Message-ID: <5de243819ed0eae06d089401198c894ed9d9ae73.1796693971.git.ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796693971.git.ryosuke@ikotaslabs.com>
References: <cover.1796693971.git.ryosuke@ikotaslabs.com>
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

Add a default vsock_test regression test for SOCK_STREAM receive queues
larger than INT_MAX bytes. Using a single AF_VSOCK SOCK_STREAM loopback
connection on the client, it queues up to INT_MAX + 2 bytes (2 GiB + 1)
once to exercise both the receive readiness fix and the SIOCINQ fix.

Before and during queueing, the test checks available memory and visible
ancestor memory cgroup limits, requiring at least 3 GiB of initial
headroom. It skips if headroom cannot be confirmed or if loopback is
unavailable, coordinating peer skips over the regular control channel.

The test verifies that a 1-byte MSG_PEEK succeeds with the expected
first byte and leaves the data queued. It also checks that SIOCINQ
writes the exact byte count to its output argument just below INT_MAX,
saturates that output at INT_MAX above it, and writes the exact count
again once reading drops the queue below INT_MAX.

Codex assisted with implementation and VM testing, and Gemini Neon
drafted this commit message.

Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 tools/testing/vsock/Makefile                 |   2 +-
 tools/testing/vsock/util.c                   |   5 +
 tools/testing/vsock/util.h                   |   2 +
 tools/testing/vsock/vsock_test.c             |   5 +
 tools/testing/vsock/vsock_test_large_queue.c | 375 +++++++++++++++++++
 tools/testing/vsock/vsock_test_large_queue.h |  11 +
 6 files changed, 399 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.c
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.h

diff --git a/tools/testing/vsock/Makefile b/tools/testing/vsock/Makefile
index 88211fd13..e25a77a2c 100644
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
index 299a4e8ec..2065c405b 100644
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
index 9dabb5470..18e253e20 100644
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
index 10b9074fb..4b1617a84 100644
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
index 000000000..593e86272
--- /dev/null
+++ b/tools/testing/vsock/vsock_test_large_queue.c
@@ -0,0 +1,375 @@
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
+#include <unistd.h>
+#include <linux/sockios.h>
+
+#include "control.h"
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
+		}
+		/* Limit outstanding work on the sender. The last checkpoint
+		 * also verifies the exact count just below the boundary.
+		 */
+		if (!vsock_ioctl_int(rx, SIOCINQ, goal))
+			exit(EXIT_FAILURE);
+		control_writeln("BATCH");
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
+	if (opts->mode == TEST_MODE_CLIENT)
+		return test_stream_large_queue_client();
+
+	/* Both data sockets are local to the client. Wait for its result,
+	 * keeping the normal per-message timeout on slower clients.
+	 */
+	for (;;) {
+		char *line = control_readln();
+		bool more = control_cmpln(line, "BATCH", false);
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
index 000000000..2666098a6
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
