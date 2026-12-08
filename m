Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713768;
	b=wnI71JCZyMVzQ0aE2PtOmZVvGTB6UTVmme5eY9gFSGGDt5UtN59okSylpJVv15hCrPZB
	 6TNFSI8VDjjcZgwXMglGuW48BrbrJVs5YeiMXYbb+hPaHmzxI9V1EvURPwRSui1SAkDM+
	 6+Pnm0MCnqKdime+eAkzybEu9rZnchGUj3IpWx9yDmub8oDMKsGxSTAoGjOoVwUr1d8Cg
	 /00Ecz+Ttq2BbpoOOkbkV5ceyFsqLRZdZ9dnbLGCkQZqWAzLl5akAwl6+nbp4/KVIq9Z4
	 c7wlEhfvCTitA8CeI8jfXYB0/XDdK9Oo0s+R3SQBuJCpL8XTxgY5l+qIgedp/jG6oZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713768;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=815vEH8RKrWzNcbxXFYLMlAShUNvOLi43vUsbJSLPXI=;
	b=sb4skr3FR9NMo5gxxvi3q0rNYazgcQNloYOgg1lhzBkbd0X5qhUcLMaF+zjmmggmzvsO
	 mJhgvjs50dafNij8T7mYfna8bF+rl7aoDMZsvPCRV6+DLK7uCGXTJ1ehwwyzpfloBkywe
	 BDoOS8gmptYS0UI2oDGssMHPO19XwuTXp1oPxNGoba/C8mmPPe3R/0nGD5alj++ja0q08
	 mLnAnVDwNuxvdkOLOcS7/ExXWV4iY1d75EY/Es26UQEDv2mP2alxloMitjWPBMmbZGgGy
	 dxxKW4obLARqRjFyIh6YmjIQhSw4PjQOW2uDTTJlgxPTYSZ8aBWI/B/OhhGSql7gBIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ubuntu.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56A9606A33A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 07:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56A9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so5192290eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 23:09:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713767; x=1797318567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=815vEH8RKrWzNcbxXFYLMlAShUNvOLi43vUsbJSLPXI=;
        b=YdLZBURkdrT6kyMiN2DLdw4n9NxPun3IFPfMn8TayGBRzbkrDeNxB0RHQvevayHe2W
         MLtavrwnBTRxJ9R3TzexeiH/nkBSGpDm7/blShdhBl574MYb7zmDtuSKC1hTBTko02nq
         CfUE5dExZh7HPIC000kRiJhJS/3XMOj2UfW8nlskKNwYDXKLW41e2gkmGWPe60/FDPM5
         h09/FsnPIFvt/m6WOPXgeP1dwehB7LjwCDwa1+eBJgkdziby7dObF8oTSWJfvmh+hGOc
         C+Bj8ao4t5eoOq5Yiby+hWfIrYzdT2Y0JlJl0HaWkn4yKb7p34gNmIhLUer+C7s6aNjm
         jOHA==
X-Forwarded-Encrypted: i=1; AL+hErFww9CCXiLMk7lnTXAXyGHeZv7NHnH72V/CilA4sts1PL6k61Npxyv+iIcEvnzmh3ENxjAiHQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRnuwik5ogIzTE8uTVbMxh2q+gzq9qDh7YMkHG/VY1G1f169Mr
	yxbaPb9IX4AhttZJKglc8Uqic93czbN0TDWeXX/aXeGWMyqbPo6x+rUj
X-Gm-Gg: AZFdTZdVzoF8IspZ0hmlBZRcsC0K/J7L4USoiB0hILskCcHqke1G9C+MIGyp5tga0K2
	cVLiMDWV3ghABcq5pDKMRQG871GWoigSkQd2FglhN0k1Dm8dwrB7lJf2iJFpOwEtU0rcf6i32TS
	DwafhPr6ErKsSJhV1Tx3vQRogwBgTaA/NTfNCggDFbnn8njb4+9HfCPvXiQBRW8xPHEdaKx0wXy
	fZTMM9UPN2PYhA16pZqhigrG+UCvSs+i5IHSokKDYeK7klZET91jnKkaTkFSxbySizehIWephfI
	ZkOm/UgPV+UdlM3hvkVKsSytBPjOloZqKsB+WKv0EZxW1JKRSK4pJ1PLfhhfTP9PynbrPMOLvwP
	kZt+uIPlHXf8DwcjAY8X7EG6VF13l1vu9wXMtE6Wg0gAXJuBnPt/j7Wd4mQGq1NQoc0NIWc5T3+
	G4ql1drgrGXxLUJykIfZw7FEdrmyUVuNO2mDbKTrfoPvvE+I2VKM0x+WT0aOGfZmZeL7a3zNuok
	JfRQdEVbM+yRVuGNTGQ2COopDvMj2ZQFXcIESsWyNfBIZb8DasPlhQKKnn11lo7+2UAJ+ZHFZBE
	L4DyyXU0St55q0JzsLx9JDSsXvEgpTPZPRk=
X-Received: by 2002:a05:693c:885a:b0:385:b8f4:756a with SMTP id 5a478bee46e88-387520dbf61mr12885236eec.12.1796713766932;
        Mon, 07 Dec 2026 23:09:26 -0800 (PST)
Received: from x1c ([103.158.43.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm49652858eec.27.2026.12.07.23.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:09:26 -0800 (PST)
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
To: bpf@vger.kernel.org
Cc: varunrmallya@gmail.com,
	kc@kcsrk.info,
	ngs@cse.iitm.ac.in,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	yonghong.song@linux.dev,
	memxor@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test raw_tp test_run ctx backing for tail calls
Date: Tue,  8 Dec 2026 12:39:05 +0530
Message-ID: <20261208070905.128385-3-r41k0u@ubuntu.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208070905.128385-1-r41k0u@ubuntu.com>
References: <axPUDKyHAFXUXdp_@x1c>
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

Add tailcall_raw_tp_ctx: a raw_tp caller that only tail-calls
(max_ctx_offset 0) and a target that reads 96 bytes of ctx and
returns 42 only if everything past the bytes supplied by test_run
reads as zero.  The 8-byte run checks the zero-fill without KASAN;
on unpatched kernels the target reads past the copy, which may or
may not read as non-zero.  The zero-length run covers the minimum
backing for an empty ctx; on unpatched kernels it faults on a NULL
ctx, so it runs last.

Signed-off-by: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
---
 .../selftests/bpf/prog_tests/tailcalls.c      | 46 +++++++++++++++++++
 .../selftests/bpf/progs/tailcall_raw_tp_ctx.c | 37 +++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c

diff --git a/tools/testing/selftests/bpf/prog_tests/tailcalls.c b/tools/testing/selftests/bpf/prog_tests/tailcalls.c
index 88d223110ec..e4a3d878976 100644
--- a/tools/testing/selftests/bpf/prog_tests/tailcalls.c
+++ b/tools/testing/selftests/bpf/prog_tests/tailcalls.c
@@ -17,6 +17,50 @@
 #include "tailcall_callback.skel.h"
 #include "tailcall_bpf2bpf2.skel.h"
 #include "tailcall_bpf2bpf_fexit.skel.h"
+#include "tailcall_raw_tp_ctx.skel.h"
+
+/*
+ * test_tailcall_raw_tp_ctx checks that a raw_tp program run through
+ * BPF_PROG_TEST_RUN gets a fully backed ctx when it can be reached by
+ * a tail call.  The caller supplies 8 bytes of ctx and tail-calls a
+ * target that reads 96 bytes; without the backing the target reads
+ * past the copy, which an unpatched kernel may or may not report as
+ * non-zero.  The zero-length run covers the minimum backing for an
+ * empty ctx; it faults on a NULL ctx on unpatched kernels, so it runs
+ * last.
+ */
+static void test_tailcall_raw_tp_ctx(void)
+{
+	struct tailcall_raw_tp_ctx *skel;
+	__u64 ctx[12] = {};
+	int err, key = 0, prog_fd;
+
+	skel = tailcall_raw_tp_ctx__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	prog_fd = bpf_program__fd(skel->progs.target);
+	err = bpf_map_update_elem(bpf_map__fd(skel->maps.jmp_table), &key,
+				  &prog_fd, BPF_ANY);
+	if (!ASSERT_OK(err, "jmp_table"))
+		goto out;
+
+	/* raw_tp test_run does not accept repeat */
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.ctx_in = ctx,
+		.ctx_size_in = 8,
+	);
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.caller), &topts);
+	ASSERT_OK(err, "test_run 8-byte ctx");
+	ASSERT_EQ(topts.retval, 42, "ctx backed with zeros");
+
+	LIBBPF_OPTS(bpf_test_run_opts, topts_empty);
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.caller), &topts_empty);
+	ASSERT_OK(err, "test_run empty ctx");
+	ASSERT_EQ(topts_empty.retval, 42, "empty ctx backed with zeros");
+out:
+	tailcall_raw_tp_ctx__destroy(skel);
+}
 
 /* test_tailcall_1 checks basic functionality by patching multiple locations
  * in a single program for a single tail call slot with nop->jmp, jmp->nop
@@ -2138,4 +2182,6 @@ void test_tailcalls(void)
 		test_tailcall_bpf2bpf_fexit_links();
 	if (test__start_subtest("tailcall_large_stack"))
 		test_tailcall_large_stack();
+	if (test__start_subtest("tailcall_raw_tp_ctx"))
+		test_tailcall_raw_tp_ctx();
 }
diff --git a/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c b/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
new file mode 100644
index 00000000000..d21b91d231a
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+
+struct {
+	__uint(type, BPF_MAP_TYPE_PROG_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u32);
+} jmp_table SEC(".maps");
+
+SEC("raw_tracepoint/sched_switch")
+int caller(void *ctx)
+{
+	bpf_tail_call(ctx, &jmp_table, 0);
+	return 0;
+}
+
+SEC("raw_tracepoint/sched_switch")
+int target(void *ctx)
+{
+	__u64 *a = ctx;
+
+	/*
+	 * The test runs the caller with an 8-byte or empty ctx.  Everything
+	 * past the supplied bytes must read as zero: without the test_run
+	 * ctx backing, these reads go out of bounds.  The verifier only
+	 * accepts constant-offset ctx loads, so the loop must unroll.
+	 */
+	for (int i = 1; i < 12; i++) {
+		if (a[i])
+			return 1;
+	}
+	return 42;
+}
+
+char LICENSE[] SEC("license") = "GPL";
-- 
2.53.0

