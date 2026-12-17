Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466539;
	b=IYofr5sbYjCFi1djTZwAqj/8vRqFI3IHbMxfJWlrBHW2UVfTTxCz5EfCjmx2NdR4smQD
	 T1LwsUyvnOrXFXwpM7C9lh5U/7Ht5MeIxDzZjQ4cJ1TmZ0zJIXMepOf2XvodXtb4ujy/v
	 umukBIunCDwFiyKT87mdShvYiy5ecV2Rq6PXAysHpD5cR8RD6Yg8S3WuEKwumF970JW/x
	 Eqdc7lZuUX3muVdaFUS5hUC7YEGzdibwXoyxCsYG9ho7fR0YwDY5rOo92ykA17sgyNTTr
	 eWLmAA3M4CaDIr8hmUr+wdnS+rsVNMRPlLJzwB80fQaer3gpMhz5qfgYw/NpLEPg83A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IvLrhUCMzEoHbbt0ZrS2cgWKhCNxrOCtK6oXnu7ove8=;
	b=bRh6ORhouE4f4Dwr8WU5DcEcgb7tSRtDGGsUhWocShBgEnpHsDXUZayWtC3SqZB4DKXO
	 cdYeE3PdRKluuqBuzhh6X0xtFRkERD/qXaoNNp58ZM4Mi+R5bbgHqFM3Rpmd09ACP2Oc8
	 ultSTtLiJwuIz4k8bJnrcVkCccnWkLAuh+rsC4Q6T0SLFqZRV7uRTel5eBK5sK5pFFUTl
	 wvAGFE+3nsychlft/wA29jeEwgcNaVou4ao2QHixd8ytKJbmBZhs9M514ulhIdzO9Mx6t
	 q28qm1ApK+1uyTvOvMbjawABrbr+9kNRaWXgTQRh8HkjLvOtXGWAZkO1jKJ3QdUb7aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=ehotmDVU;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC8E606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=ehotmDVU
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so155310c88.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797466538; x=1798071338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IvLrhUCMzEoHbbt0ZrS2cgWKhCNxrOCtK6oXnu7ove8=;
        b=ehotmDVUkABs41fxvk8xg1gPfwUT11dqhDG06uWfPEOPGKh0wvvlMD81pBGKIlURkU
         T18SvIORktO7ByGOM0420BLNRFQ8AuKHCUrHyf3C2CD+fO/g/gaWvbOO+S5Zi7WlvPHt
         SiovsQWZ4HJG+NI2gFVlYkN+cXE3GWbohODf6Kjs2j6prOKc176dfOnn8nvqREdB49eg
         yTtRL9FGxXy3c6AlrMkB24EYMbMznFQdd9PZqLQGHPnLtdOe6FVzcIOGraIX3VyKBKqg
         xrrFQK1XiK/ugVIgEpGOC8IPIYXN7Uc+CZ54MWPR8t3U40h5kz6TsWrLNKt0iNYGTH/T
         9u2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466538; x=1798071338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IvLrhUCMzEoHbbt0ZrS2cgWKhCNxrOCtK6oXnu7ove8=;
        b=GSkCxucw00TanKV9lQ+DbflTV2Ft5eq1pDE6E3/c+bkd5jeJfnmaV+/Z9uYKCCrS9x
         wX7Ibcq7DZT0yl6g+DAYi/1xMCRR5Tn+wYtNa5DUMj8uGOGMppgbARDO6oMBmvITIanE
         OUJdgXmfvsqZcDTDgmd66XiYPP+H4e4fUWU5sAKQxehTYrYXckGuNHVq4/6aGNI4V+0q
         O1Em2x8aQI/IYpRx4wcjEGWjN36IVFYjVkLVzPqtBdTHy8kLIfxXxcGFq1X0NcGnX9g7
         8dE/BmOytcOuWnL7+o9LWZ1SgeTKJFzmDJia6pKPG0iW65mtBn/tHjNCYz4RP+kwSUOp
         8eYw==
X-Forwarded-Encrypted: i=1; AL+hErFblJLDWDfRUadlBaNwY7HyUSZKckVu6pLF4anVJMPzOJh8btQBsJHbudpGWQFA3jSfvNpLWm4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFybphiGUSbaxaR10mKtc2vIUAHmuryHh0g9kPr2XHwX919Cue4
	/eBp5TSGmhrMEM2LGxPgpBS6FfSZLPo21ycKO4NmHd/KfGP/+oONv3cP5coDU+uv4Bav
X-Gm-Gg: AZFdTZcwwD7oy0RESra6x2yF4vcKbY9UJjKSNxxNqgPjDcO6UwMN5Ul+v6upkOJiIiL
	vAfdCiJAwpMktp8YE9ZmCu2bNsYx/BXTBEUktdVcX+z3j/NKSMrbQtxh1J3CrdDgOO7IeAu6cOv
	klkf1ZdBjue+ZsceJZ9UzqVOUJY3B0JsSxsJ87mJZyHMz4tRgyZxI73dhN4jBAGzznEQUyjsDBg
	qHnbSXGuO1Tf+W11I6S82mN6MovQLaWqkzSI9kOdxynaVhXBW0P76+aipU2bubHRCyL/QDVuppL
	dqSlhbQaE68PxtHrK8z6WTWMjh7dgF6cKhtaLU5RJ0XijV7GcHAOkfkrOdut7yvc8Wg7GnaPKSB
	3Tn6NdCo3dUDCNyOv4Acoa+/lYN5ZFgiSOkQctEgBgtZUm+j+peBpKcwrmKjV3BCNhRzpauM4OT
	TpXb3ykzCLkOMI570AtzoAHdnvFaeidnbTFFNk8f/1HgAm9GFT0S1eWYy64pYUZx2eNhPC35IxQ
	NpTkP4XHiTAp2z8xm75Q7h30ZrM5LzXSbVpi0QZGLbpJWqWJQ8rB6XDcvk9wsTLEPM7bC0r9Dpm
	rRXzl8bN7Dw835vqILu8qNDr2bJzft2oCUnjQOgqXaAERZI+jD4V2mbVxagGRUjg5/uLfijQm+X
	9dRH2QjAq9WH2UELMRUDq9h2zAQjdlWRs5Yk88yldeyMye3AP8nHZWS3eDMEeHNj8KWFJlTrtxb
	FQ1KR9w8w7i6xMm/bqhPsjC8WvvAsS5OPT
X-Received: by 2002:a05:701a:cc88:20b0:1b6:2066:f506 with SMTP id a92af1059eb24-1bc09e44329mr24318c88.32.1797466538248;
        Wed, 16 Dec 2026 16:15:38 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm13819299c88.6.2026.12.16.16.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:15:37 -0800 (PST)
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
Subject: [PATCH net v3 3/3] vsock/test: add test for SOCK_STREAM queues over INT_MAX
Date: Thu, 17 Dec 2026 09:13:30 +0900
Message-ID: <20261217001330.2669971-4-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
References: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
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

Use loopback on the client for both data sockets. The peer only
handles the control channel. Skip if loopback or SIOCINQ is
unavailable or if the client cannot confirm 3 GiB of headroom,
including visible cgroup limits. Recheck the remaining requirement
as the queue fills.

Check SIOCINQ every 32 MiB and sleep 1 ms between retries to let
the loopback worker run. Send progress updates outside timed waits
since both use SIGALRM. Allow the server two timeout intervals per
line for this test to cover a full client wait between updates.

Add an optional run callback to struct test_case so both sides can
report a skip after the NEXT barrier. Keep the existing run_client
and run_server paths for cases without that callback.

Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 tools/testing/vsock/README       |   7 +
 tools/testing/vsock/control.c    |   9 +-
 tools/testing/vsock/control.h    |   1 +
 tools/testing/vsock/util.c       |   5 +
 tools/testing/vsock/util.h       |   2 +
 tools/testing/vsock/vsock_test.c | 374 +++++++++++++++++++++++++++++++
 6 files changed, 396 insertions(+), 2 deletions(-)

diff --git a/tools/testing/vsock/README b/tools/testing/vsock/README
index 680ce666ceb5..30b1fa379d71 100644
--- a/tools/testing/vsock/README
+++ b/tools/testing/vsock/README
@@ -36,6 +36,13 @@ Invoke test binaries in both directions as follows:
                        --control-port=1234 \
                        --peer-cid=3
 
+The SOCK_STREAM client loopback test checks a receive queue larger than
+INT_MAX. Both data sockets use VMADDR_CID_LOCAL on the client, regardless
+of --peer-cid. The server only waits for the result. This test does not
+exercise the host-to-guest transport. It skips if loopback or SIOCINQ is
+unavailable or if the client cannot confirm 3 GiB of available memory
+before filling the queue.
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
index 10b9074fb87f..8ac8cd2fcf03 100644
--- a/tools/testing/vsock/vsock_test.c
+++ b/tools/testing/vsock/vsock_test.c
@@ -11,7 +11,11 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <err.h>
 #include <errno.h>
+#include <limits.h>
+#include <mntent.h>
+#include <stdint.h>
 #include <unistd.h>
 #include <linux/kernel.h>
 #include <sys/types.h>
@@ -2694,6 +2698,372 @@ static void test_so_inq_validation_client(const struct test_opts *opts)
 	close(fd);
 }
 
+/* Allow another GiB for skb overhead and other allocations. */
+#define QUEUE_MEMORY_MIN	(3ULL << 30)
+#define QUEUE_BATCH		(32U << 20)
+
+static bool memory_available(unsigned long long needed);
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
+		if (!memory_available(QUEUE_MEMORY_MIN - sent)) {
+			fprintf(stderr, "Cannot confirm enough memory\n");
+			return false;
+		}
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
+/* Memory checks for a default test that queues over 2 GiB. */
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
+	FILE *f = cgroup_file(dir, name);
+	char word[4];
+	int ret = 0;
+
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
+/* A subtree mount can hide a tighter limit. Only the v2 root lacks
+ * cgroup.type, and only the v1 root has cgroup.sane_behavior.
+ */
+static bool cgroup_matches(const char *root, const char *dir, bool v2)
+{
+	bool found = false;
+	int pid, self = getpid();
+	FILE *f;
+
+	f = cgroup_file(root, v2 ? "cgroup.type" : "cgroup.sane_behavior");
+	if (f) {
+		fclose(f);
+		if (v2)
+			return false;
+	} else if (!v2 || errno != ENOENT) {
+		return false;
+	}
+
+	/* The membership path may be relative to another namespace. */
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
+static bool cgroup_has_room(const char *dir, bool v2, unsigned long long needed)
+{
+	unsigned long long limit, high, usage;
+	int ret;
+
+	if (v2) {
+		ret = cgroup_value(dir, "memory.max", &limit);
+		/* No limit here if the memory controller is disabled. */
+		if (ret == -ENOENT)
+			return true;
+		if (ret || cgroup_value(dir, "memory.high", &high))
+			return false;
+		limit = min(limit, high);
+		if (limit == ULLONG_MAX)
+			return true;
+		ret = cgroup_value(dir, "memory.current", &usage);
+	} else {
+		if (cgroup_value(dir, "memory.limit_in_bytes", &limit))
+			return false;
+		ret = cgroup_value(dir, "memory.usage_in_bytes", &usage);
+	}
+	return !ret && limit >= usage && limit - usage >= needed;
+}
+
+static bool cgroup_available(const char *member, bool v2,
+			     unsigned long long needed)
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
+		if (strcmp(mnt->mnt_type, v2 ? "cgroup2" : "cgroup"))
+			continue;
+		if (!v2 && !hasmntopt(mnt, "memory"))
+			continue;
+		if (snprintf(dir, sizeof(dir), "%s%s", mnt->mnt_dir,
+			     strcmp(member, "/") ? member : "") >= sizeof(dir))
+			continue;
+		if (!cgroup_matches(mnt->mnt_dir, dir, v2))
+			continue;
+
+		/* Check the leaf and every ancestor, including the root. */
+		do {
+			ok = cgroup_has_room(dir, v2, needed);
+			if (!strcmp(dir, mnt->mnt_dir))
+				break;
+			*strrchr(dir, '/') = '\0';
+		} while (ok);
+		break;
+	}
+	endmntent(mounts);
+	return ok;
+}
+
+static bool cgroup_memory_available(unsigned long long needed)
+{
+	FILE *f = fopen("/proc/self/cgroup", "r");
+	char *line = NULL;
+	size_t len = 0;
+	bool ok = false;
+
+	if (!f)
+		return errno == ENOENT; /* CONFIG_CGROUPS=n */
+	while (getline(&line, &len, f) >= 0) {
+		char *member = line;
+		struct mntent opts;
+
+		strsep(&member, ":");
+		opts.mnt_opts = strsep(&member, ":");
+		if (!member || *member != '/')
+			goto out;
+		if (*opts.mnt_opts && !hasmntopt(&opts, "memory"))
+			continue;
+		member[strcspn(member, "\n")] = '\0';
+		if (!strcmp(member, "/..") || !strncmp(member, "/../", 4) ||
+		    !cgroup_available(member, !*opts.mnt_opts, needed))
+			goto out;
+	}
+	ok = feof(f);
+out:
+	free(line);
+	fclose(f);
+	return ok;
+}
+
+static bool memory_available(unsigned long long needed)
+{
+	unsigned long long available = 0, low_free = ULLONG_MAX, kb;
+	FILE *f = fopen("/proc/meminfo", "r");
+	char line[128], key[32];
+
+	if (!f)
+		return false;
+	while (fgets(line, sizeof(line), f)) {
+		if (sscanf(line, "%31s %llu", key, &kb) != 2)
+			continue;
+		if (!strcmp(key, "MemAvailable:"))
+			available = kb;
+		/* Socket buffers cannot use highmem. */
+		if (!strcmp(key, "LowFree:"))
+			low_free = kb;
+	}
+	fclose(f);
+	return min(available, low_free) * 1024 >= needed &&
+	       cgroup_memory_available(needed);
+}
+
 static struct test_case test_cases[] = {
 	{
 		.name = "SOCK_STREAM connection reset",
@@ -2912,6 +3282,10 @@ static struct test_case test_cases[] = {
 		.name = "SO_INQ option validation",
 		.run_client = test_so_inq_validation_client,
 	},
+	{
+		.name = "SOCK_STREAM client loopback queue over INT_MAX",
+		.run = test_stream_large_queue,
+	},
 	{},
 };
 
