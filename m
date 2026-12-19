Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657057;
	b=gu0fRAEQzvZtO7QyuPKZ6lGidTfej09YMiAaUPmwsMNSuUcEvBMu8P2IpnAtgFB5Xxey
	 hnMl2jzCSgkNuBvaK84EXMCfmXXWOM9ZsSR0Ujw5L3o0RK3ReUQgXWhxpLPDUB4DluNqS
	 mkB0W9WM81Ih+RxFXvZgU6hoeX3tRRvfpPIASEsybEQ+P/hh1ZV4JlkFdGbSjNeKIn4eq
	 vekVQz+xK4chnQhf5pDZV01thkDfdoP9Sp+eQAROGZx9eVj8qEvIOGZsVM9GRj0MVKpQe
	 bnoSwK2y1886fRlClhqkw/TATx2KeGC7Gdpxnb30dQRCWkq0bc3R1APrLYHCJ9MjuDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aJEAIbk400P+W9RR1IMj2PYmu/XIlner5/DKjEYXF5A=;
	b=otxxGTB1hRdGV+cwGLs7UQhWZNBkvDBy336arS020i/cUyihpjFEfx0aBuh3M2XIFbB7
	 dELzfMcnWk7TcHoa9IvyssfSG05pYXpNSTmudxOz7TAMDvM0AWDLIltnG4fMtNIclRMOb
	 trQYAhm3E0GP8RG8mHZ73x/tNqZwWpJMi6BLNy8FWHcdHTBlYjwke607P9WIiz6fsNUDf
	 bgQNBkVPCz6K6yStFz38L3bJjk2aCwnIZYtv96gxkoFqBkzaMv/d5dms7krSJYiq3f4Xy
	 frHYM4Tocj0f38vQe+UmEAUGPb0IvhprDJd0g4HWvJwUdNBqmCH3Ko31g8WcqVXuwfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=F0g6iwGI;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC366606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 05:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC366606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=F0g6iwGI
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so819665a12.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797657056; x=1798261856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aJEAIbk400P+W9RR1IMj2PYmu/XIlner5/DKjEYXF5A=;
        b=F0g6iwGIK8NrsimmYsGTf4HLVHOM889Gd+FSfJd9ciPpSF29tNVRfe4LbzKM9DT1mb
         5AT4uyjYu25O/ohvRp9jsK+74jXwgBlNLUWZ8sYo3nBt21qpsQtzNcVwQwAyBkYrYckG
         ORVfcEXYmjuwdfQ7AER0sS/VUQaeMAs9dCJ/d5fDYoXTZGtuWeCXKCHVcIZBjO/BmaL1
         OD524w+COF8Dqz/Sz6ZiNkqnbQljBTkw6O5kIhyx3hUQDHzz4NzHFf2bBHUXicRgQGRs
         dvEOPTnA+2jYSZcbRs4Ass6CucZXNmF6Uc3aMTnombgZbpQtb9lyQ2bLuDWpQMt7gJUb
         1IgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657056; x=1798261856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aJEAIbk400P+W9RR1IMj2PYmu/XIlner5/DKjEYXF5A=;
        b=bM6p6jlCu8c3RaoI/sFS1kpuY7b7fl4r0fd70Yv68Aa3C5gvyglcXUwXbtbYXG45/5
         xWyu6lWa8HMpRoxxYSvx3DKVen79EeQRU59QVo2XIWjCaWPvtRkrhlBdyCaVMQ1y63Bf
         /iv/FxPCfNkWkJRbxy/4LPs3xPUbv38M+o/fBJ8bCpeDMlytrxghL+hryHLWmYrGdEvg
         TjZBp0JbpLbv76O4CYKrIp6vsB3vpgCJf7iAesc7UKEFflpYFni/mAbvAWJRF8bK0h4G
         aOB6X9KoxpvBGx1zBjscmG+jJCdqaFgRPWRs4tlfeLnHIHhO3NyEvok2YIfHlYIeXVQ5
         qI8g==
X-Forwarded-Encrypted: i=1; AL+hErHQD4H7bp4mcSZJERKrQARWoFHDPfsa9saE1zcK2Ur5SMxHAJYqpr6i5+YE5C7vXQUsLoPLuKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2WAz//HIuY0OQIeWwU57hFlJMIDgYtmBNs+nnYPx+ICckV0w/
	9zxKZT0XGqBN0bdQEhpxWzCn/pkgw/AYo93J0eFq0DDiIZJFiUDACrHzZNZjiGhoTwHs
X-Gm-Gg: AZFdTZe8m7Qc7IZ3qvfcU93Q1dQjhltZoXo9V5MJzfhE4CRzd0Q83MnLjynstY2oyCC
	RKgXVgMwUH5ztW36GE4U+FbwkhcTN+j45P9qGlDa0ZVg/2BmZM38aX57JrFglVESIvPfQNKha0M
	Y2THYTJZEezKK2VgykIcPEEbujPSTXmNX2z1zSPL8uH9sXTzeLS3SXly/Ex3rUP/ki8pm5KfbFT
	6nQFeaaGjV57L07SMqPY0479BVCAyqw+pp2Uk29FaJNRKAYc2EyoBtFB9/oyPFqglPvkX/U0GtV
	1WA+C8IYQALvZ9gClwYaZ992zPtsK18/0chsyYyKhD44C6V4X6Z4dvXiG4+J9SrZhr/PlFum6Rw
	qDMQLP0Gzu9C0vYbEP08H7l9H8YSTUEnnjTRnXudGJqi3suR24oEaQUhibZr3sm95jGYa12j1xW
	oBrZZxw/w8+8nvdsSlmDdi9Lhbadp+4mwBXt/W4WSwAImBK503InHc+7B+J9L8xo1W3h8lsxC4R
	dZ/KfTuk7nTLzCxGspjjH92u83PjmocLmwuvNQEU6F1dg+jIJAhnZ+hAu+MFPmtW+A8XxwVlk37
	M5TUG+kYjDaTcuV7TIU2KFcDFIA12TsqOyX7dagS+EupGcrGGAdfN2b+IKinfVXP9GL2qL5e7xK
	M2Zlw4pUMRkVqSltep547GibWUCRfDvK57nemG4YhxbhXuUnHu7k0/9BHNpbzri0VKfpzfYad6z
	aXUc+3koTsRGlAZ3A8bvu+1eWzXjJqIKXw
X-Received: by 2002:a17:90b:3f0b:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b9b4238f09mr485662a91.40.1797657056010;
        Fri, 18 Dec 2026 21:10:56 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm1121897a91.2.2026.12.18.21.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:10:55 -0800 (PST)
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
	satoki@ikotaslabs.com,
	leonardi@redhat.com,
	niuxuewei.nxw@antgroup.com
Subject: [PATCH net v4 3/3] vsock/test: add test for SOCK_STREAM queues over INT_MAX
Date: Sat, 19 Dec 2026 14:08:55 +0900
Message-ID: <20261219050855.188253-4-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
References: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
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

Add a vsock_test case for "vsock: avoid narrowing the receive queue
length to int" and "vsock: clamp SIOCINQ count to INT_MAX". Queue
INT_MAX + 2 bytes on a SOCK_STREAM socket. Check that MSG_PEEK reads
the first byte without consuming it and that SIOCINQ saturates at
INT_MAX and reports the exact count again below the boundary.

The queue alone takes over 2 GiB on the client, so skip this test
by default. Use the existing --pick option on both ends to run it.
Both data sockets use VMADDR_CID_LOCAL on the client regardless of
--peer-cid. The server only handles the control connection.

Check SIOCINQ every 32 MiB and sleep 1 ms between retries to let
the loopback worker run. Send progress updates outside timed waits
since both use SIGALRM. Allow the server two timeout intervals per
line for this test to cover a full client wait between updates.

Add an optional run callback to struct test_case so both sides can
report a skip after the NEXT barrier if loopback or SIOCINQ is
unavailable. Keep the existing run_client and run_server paths for
cases without that callback.

Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 tools/testing/vsock/README       |  10 ++
 tools/testing/vsock/control.c    |   9 +-
 tools/testing/vsock/control.h    |   1 +
 tools/testing/vsock/util.c       |   5 +
 tools/testing/vsock/util.h       |   2 +
 tools/testing/vsock/vsock_test.c | 191 +++++++++++++++++++++++++++++++
 6 files changed, 216 insertions(+), 2 deletions(-)

diff --git a/tools/testing/vsock/README b/tools/testing/vsock/README
index 680ce666ceb5..707f3aa3ad71 100644
--- a/tools/testing/vsock/README
+++ b/tools/testing/vsock/README
@@ -36,6 +36,16 @@ Invoke test binaries in both directions as follows:
                        --control-port=1234 \
                        --peer-cid=3
 
+The SOCK_STREAM client loopback test for queues over INT_MAX is skipped
+by default. It queues just over 2 GiB on the client. Allow extra memory
+for socket buffer overhead and check the client's cgroup limits first.
+Find the test ID with vsock_test --list and pass --pick <id> on both
+sides to run it.
+
+Both data sockets use VMADDR_CID_LOCAL on the client regardless of
+--peer-cid. The server only waits for the result. The test skips if
+loopback or SIOCINQ is unavailable.
+
 Some tests are designed to produce kernel memory leaks. Leaks detection,
 however, is deferred to Kernel Memory Leak Detector. It is recommended to enable
 kmemleak (CONFIG_DEBUG_KMEMLEAK=y) and explicitly trigger a scan after each test
diff --git a/tools/testing/vsock/control.c b/tools/testing/vsock/control.c
index 0066e0324d35..52472250c021 100644
--- a/tools/testing/vsock/control.c
+++ b/tools/testing/vsock/control.c
@@ -172,13 +172,13 @@ unsigned long control_readulong(void)
  *
  * The caller must free() the returned string.
  */
-char *control_readln(void)
+char *control_readln_timeout(unsigned int seconds)
 {
 	char *buf = NULL;
 	size_t idx = 0;
 	size_t buflen = 0;
 
-	timeout_begin(TIMEOUT);
+	timeout_begin(seconds);
 
 	for (;;) {
 		ssize_t ret;
@@ -224,6 +224,11 @@ char *control_readln(void)
 	return buf;
 }
 
+char *control_readln(void)
+{
+	return control_readln_timeout(TIMEOUT);
+}
+
 /* Wait until a given line is received or a timeout occurs */
 void control_expectln(const char *str)
 {
diff --git a/tools/testing/vsock/control.h b/tools/testing/vsock/control.h
index c1f77fdb2c7a..f0c7876589be 100644
--- a/tools/testing/vsock/control.h
+++ b/tools/testing/vsock/control.h
@@ -9,6 +9,7 @@ void control_init(const char *control_host, const char *control_port,
 void control_cleanup(void);
 void control_writeln(const char *str);
 char *control_readln(void);
+char *control_readln_timeout(unsigned int seconds);
 unsigned long control_readulong(void);
 void control_expectln(const char *str);
 bool control_cmpln(char *line, const char *str, bool fail);
diff --git a/tools/testing/vsock/util.c b/tools/testing/vsock/util.c
index 299a4e8ecb63..23f10bdc0ff2 100644
--- a/tools/testing/vsock/util.c
+++ b/tools/testing/vsock/util.c
@@ -529,6 +529,11 @@ void run_tests(const struct test_case *test_cases,
 		control_cmpln(line, "NEXT", true);
 		free(line);
 
+		if (test_cases[i].run) {
+			puts(test_cases[i].run(opts) ? "ok" : "skipped");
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
index 10b9074fb87f..05d52915cea8 100644
--- a/tools/testing/vsock/vsock_test.c
+++ b/tools/testing/vsock/vsock_test.c
@@ -11,7 +11,10 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <err.h>
 #include <errno.h>
+#include <limits.h>
+#include <stdint.h>
 #include <unistd.h>
 #include <linux/kernel.h>
 #include <sys/types.h>
@@ -2694,6 +2697,189 @@ static void test_so_inq_validation_client(const struct test_opts *opts)
 	close(fd);
 }
 
+#define QUEUE_BATCH		(32U << 20)
+
+static void set_large_buffer(int fd)
+{
+	setsockopt_ull_check(fd, AF_VSOCK, SO_VM_SOCKETS_BUFFER_MAX_SIZE,
+			     UINT32_MAX, "SO_VM_SOCKETS_BUFFER_MAX_SIZE");
+	setsockopt_ull_check(fd, AF_VSOCK, SO_VM_SOCKETS_BUFFER_SIZE,
+			     UINT32_MAX, "SO_VM_SOCKETS_BUFFER_SIZE");
+}
+
+static bool loopback_pair(int *tx, int *rx)
+{
+	struct sockaddr_vm addr;
+	socklen_t len = sizeof(addr);
+	int listener;
+
+	*tx = socket(AF_VSOCK, SOCK_STREAM, 0);
+	if (*tx < 0) {
+		if (errno == EAFNOSUPPORT || errno == EPROTONOSUPPORT)
+			return false;
+		err(EXIT_FAILURE, "socket");
+	}
+	listener = vsock_bind_try(VMADDR_CID_LOCAL, VMADDR_PORT_ANY,
+				  SOCK_STREAM);
+	if (listener < 0) {
+		if (errno != EADDRNOTAVAIL)
+			err(EXIT_FAILURE, "bind");
+		close(*tx);
+		return false;
+	}
+	set_large_buffer(listener);
+	set_large_buffer(*tx);
+	if (listen(listener, 1))
+		err(EXIT_FAILURE, "listen");
+	if (getsockname(listener, (struct sockaddr *)&addr, &len))
+		err(EXIT_FAILURE, "getsockname");
+	if (vsock_connect_fd(*tx, VMADDR_CID_LOCAL, addr.svm_port))
+		err(EXIT_FAILURE, "connect");
+	*rx = accept(listener, NULL, NULL);
+	if (*rx < 0)
+		err(EXIT_FAILURE, "accept");
+	close(listener);
+	return true;
+}
+
+static int queued_bytes(int fd)
+{
+	int bytes;
+
+	if (ioctl(fd, SIOCINQ, &bytes))
+		err(EXIT_FAILURE, "SIOCINQ");
+	return bytes;
+}
+
+/* Give the loopback worker time to deliver each batch. Control writes
+ * also use SIGALRM, so report progress outside this timeout section.
+ */
+static void wait_for_batch(int rx, int goal)
+{
+	timeout_begin(TIMEOUT);
+	while (queued_bytes(rx) != goal) {
+		timeout_check("SIOCINQ");
+		timeout_usleep(1000);
+	}
+	timeout_check("SIOCINQ");
+	timeout_end();
+}
+
+/* A single batch can take longer than the control socket timeout. */
+static void report_progress(time_t *last)
+{
+	struct timespec now;
+
+	if (clock_gettime(CLOCK_MONOTONIC, &now))
+		err(EXIT_FAILURE, "clock_gettime");
+	if (now.tv_sec - *last >= TIMEOUT / 3) {
+		control_writeln("PROGRESS");
+		*last = now.tv_sec;
+	}
+}
+
+static bool check_large_queue(int tx, int rx)
+{
+	static const char buf[60 * 1024] = { 'A', 'B', 'C' };
+	const unsigned int before = INT_MAX - 1;
+	unsigned int sent = 0;
+	unsigned char byte = 0;
+	time_t last = 0;
+	ssize_t ret;
+	int queued;
+
+	if (!vsock_ioctl_int(rx, SIOCINQ, 0)) {
+		fprintf(stderr, "SIOCINQ unavailable on the loopback stream\n");
+		return false;
+	}
+	while (sent < before) {
+		unsigned int goal = sent + min(before - sent, QUEUE_BATCH);
+
+		while (sent < goal) {
+			size_t n = min_t(size_t, goal - sent, sizeof(buf));
+
+			send_buf(tx, buf, n, 0, n);
+			sent += n;
+			report_progress(&last);
+		}
+		/* Limit outstanding work and check the exact count
+		 * at INT_MAX - 1 before crossing the boundary.
+		 */
+		wait_for_batch(rx, goal);
+		report_progress(&last);
+	}
+
+	send_buf(tx, buf, 3, 0, 3);
+	if (shutdown(tx, SHUT_WR))
+		err(EXIT_FAILURE, "shutdown");
+
+	/* Loopback delivers the shutdown after the preceding data. The
+	 * receiver has not consumed anything, so exactly INT_MAX + 2
+	 * bytes are queued even if SIOCINQ reports a saturated count.
+	 */
+	report_progress(&last);
+	vsock_wait_remote_close(rx);
+	report_progress(&last);
+	queued = queued_bytes(rx);
+	ret = recv(rx, &byte, 1, MSG_PEEK | MSG_DONTWAIT);
+	if (ret != 1 || byte != 'A')
+		errx(EXIT_FAILURE, "MSG_PEEK returned %zd (%#x), SIOCINQ %d",
+		     ret, byte, queued);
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
+	return true;
+}
+
+static bool wait_for_result(void)
+{
+	/* A client operation can consume a full TIMEOUT after part of
+	 * the progress interval has already elapsed. Allow for both.
+	 */
+	for (;;) {
+		char *line = control_readln_timeout(2 * TIMEOUT);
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
+
+static bool test_stream_large_queue(const struct test_opts *opts)
+{
+	bool passed;
+	int tx, rx;
+
+	if (opts->mode == TEST_MODE_SERVER)
+		return wait_for_result();
+
+	if (!loopback_pair(&tx, &rx)) {
+		fprintf(stderr, "VSOCK loopback is unavailable\n");
+		control_writeln("SKIP");
+		return false;
+	}
+
+	passed = check_large_queue(tx, rx);
+	/* Closing rx can purge more than 2 GiB. */
+	control_writeln("PROGRESS");
+	close(tx);
+	close(rx);
+	control_writeln(passed ? "DONE" : "SKIP");
+	return passed;
+}
+
 static struct test_case test_cases[] = {
 	{
 		.name = "SOCK_STREAM connection reset",
@@ -2912,6 +3098,11 @@ static struct test_case test_cases[] = {
 		.name = "SO_INQ option validation",
 		.run_client = test_so_inq_validation_client,
 	},
+	{
+		.name = "SOCK_STREAM client loopback queue > INT_MAX (opt-in)",
+		.run = test_stream_large_queue,
+		.skip = true,
+	},
 	{},
 };
 
