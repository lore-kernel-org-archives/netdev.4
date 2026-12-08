Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713763;
	b=ww1L+AGwXqXG+Lp+dJXMZL3/H7dpVaGroGGhS6GGW8kCsq2BdWYMNfcLdjQuYoZl0aGF
	 D1dOiFCobUvkqSDbROJ3Q+zndeNMtDaEGwXZH2lmC5M95QpyibwXc6ZepklEz5jCSCSES
	 nCK9wlC96HBNpy2OMzB2C0fD/whlXAU3QpWcpHNoxpVZWeWR9TlqbG/Iw2zADYgc+grZK
	 LjvggwzcJCjEfPefk+AJ92zZzXD1v/elkHYm9PKnDTD7qKsfPOlxXKW+YGKMkPm4AD7hR
	 +hgCrEdWWp2LXbu53sSEgCoQQRxcBZd8ssLS5CFpHQBTMMMxq/baX5Vkn1IV+xrqMFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713763;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GIFqHN7KYS1HdXRm7tZTyiJceSOiffg5jIMJLrl+ExQ=;
	b=5sKOBDfBjQEF/uvd64+3QQd6GPW4dx5oY6Kgznc55uKU/9z3ouCor1qryHrIArUzGHj1
	 0fDSozfHzIOPudeo3v8XhZ4W630jlqyhWBaukf2mzuvKoA3nvGebGa5zubS53QdJdnTt9
	 zKpyD/lahZNViyoNNIeXqLhB8piOukZsk9ElLCBxeV5R0GfUmIfgVw5fDiJr8FnsBFYxw
	 UJPwfyy2fZDCMCI1LyI5k7d1akI44+4C0L/Fbxa/ExeSuFrJDMoSJxSGvmsB/Dljke1X/
	 AOLMe0qXz5e94aogRUl27r17TQCszhyk69zKfeBq9f2sTm2+lT9JQ6yUZOQVhxctexQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ubuntu.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC727606A697
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 07:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC727606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38190551625so5656763eec.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 23:09:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713762; x=1797318562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GIFqHN7KYS1HdXRm7tZTyiJceSOiffg5jIMJLrl+ExQ=;
        b=mewxOHIMF/Vk/vAilcErGM3YT4HRnjPaQ5xzQQ8U3u/wSuVV+P569L0OlJQcwGh/YL
         1AArNTbu1GKSdo0PIJO5bfppMFYCa62U7zXEUkElJsTheGAOlbJ8QEe6FP4o6G4LwdCg
         5CH7Az7N3z1CvL4LAOlb0RLiVcUlXgO73MEed2j3e1YkWlZ7edmtRMKLrCU4hDETkJKF
         dnaeTQhpqZVTKLrGanNP0Do3nPtKJiG778JkXHwQHHWSv1FgDPbIkKmh282pcM8wKTno
         CciJLvNVLiTDDMFdgcOkH1KwzGO3RhthKj5UpD/PGyTGm3aAzW1h2hgf2KclcZFmFI25
         6I4w==
X-Forwarded-Encrypted: i=1; AL+hErGooNw1c0p2KonSf4upmkrzX4P669i7BkiDI8enHxLGJnHPe/u482xKHLpIqD5yiOPLzRhP9jc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmbNxQ5Yi4scXH9pN2pLrJ+MEEWFLTklHaWcRA6RJDkIYvLr3i
	yDJAyJ7iw1ojjCt4VwH5cEMwYApBtKxrCRAxBtglQ3O0CAfV5X2HwsFj
X-Gm-Gg: AZFdTZeUu65XzCg9EbU/oZ8RY3m/5lGn40ZDo66l95jKw0b95ff7v7wrMVuVyLozLOA
	6tN0ymaCY+bZ9g1KZD8c8FyHHP7GAcVYNS+QVn+9dkwnqRkX22oXlK6mwQSERIlLymQpGWC+7uh
	Irjutv2zI/4pws10k6yj+jJGUgTsku3UqvjjpbVgrLK4FnavPkU9ENV3d1XjWLsMrAHVuYSlXWC
	WfOPocOywVEBMbdDX0KiwzhZzVt0ikAPZ+wW9FsYcbGfINQTMUt1Fz5HXq6C+lOboVU9auI9TIu
	eFFfn5HlFfhsZqgFhRtAjoiqOxdILgVcBL/26R7pl1IszWULRIuMx7pivgOoTuJI3Gxm7M2usek
	HWHc6k63Jsdqrng8AwkSKXtT1aaBlzQyyIcKRB5ykl6EnddWZ9GsKIKLXT5lRm4tVwMjdnfmWmk
	pX7OqeYlwkTsBBD3LnPsqBCwgvDP6B9kmNuHk/2AOzdtFbUQHKntdtDla+D9TRNp34I5aW64Jh8
	MFoUnYZD6ECkbmzIaAJcDKBLpGrKkhczcrPGwPsRrN518UK89nrr/mMSXD8Te3aBzB7UFQqPeqA
	Pg8R38snB7ZBBw==
X-Received: by 2002:a05:7301:618b:10b0:386:cef4:1ffc with SMTP id 5a478bee46e88-3875215e1abmr11743115eec.12.1796713761798;
        Mon, 07 Dec 2026 23:09:21 -0800 (PST)
Received: from x1c ([103.158.43.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm49652858eec.27.2026.12.07.23.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:09:21 -0800 (PST)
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
Subject: [PATCH bpf v2 1/2] bpf: Back the full raw_tp context in test_run
Date: Tue,  8 Dec 2026 12:39:04 +0530
Message-ID: <20261208070905.128385-2-r41k0u@ubuntu.com>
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

BPF_PROG_RUN for RAW_TRACEPOINT compares ctx_size_in with the
max_ctx_offset of the program that it runs. The target of a tail call
gets the same context:

  first:   bpf_tail_call(ctx, ...)      max_ctx_offset 0, ctx_size_in 8
  target:  r0 = *(u64 *)(ctx + 88)      out of bounds

The target is not known before the run, and the tail_call_reachable
flag of the entry program does not fully account for who can reach
the ctx: a freplace extension that contains a tail call can attach to
a raw_tp program that has none (bpf_tracing_prog_attach() rejects that
combination for SYSCALL targets only). With ctx_size_in 0 the entry
even runs with a NULL ctx.

Allocate MAX_BPF_FUNC_ARGS zeroed u64 slots (the raw_tp verifier
limit, see bpf_tracing_ctx_access()) unconditionally. The first
ctx_size_in bytes come from userspace; the remaining bytes up to the
limit are zero. Empty input keeps its old semantics: ctx_in is not
touched.

With KASAN and BPF_JIT_KASAN the unpatched kernel reports:

  BUG: KASAN: slab-out-of-bounds in bpf_prog_..._target+0x2a/0x259
  Read of size 8 at addr ffff88810486a818 by task rawtp_chain_leak/285
   bpf_prog_..._target+0x2a/0x259
   __bpf_prog_test_run_raw_tp+0x5b8/0x900
   bpf_prog_test_run_raw_tp+0x42f/0x7e0
  The buggy address belongs to the cache memdup_user-8 of size 8

The copy is accounted now. It comes from kmalloc-cg, not from the
caches of memdup_user().

Fixes: 1b4d60ec162f ("bpf: Enable BPF_PROG_TEST_RUN for raw_tracepoint")
Signed-off-by: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
---
 net/bpf/test_run.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index 8b8c4e9ded9..3479d6bf177 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -782,6 +782,7 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	__u32 ctx_size_in = kattr->test.ctx_size_in;
 	struct bpf_raw_tp_test_run_info info;
 	int cpu = kattr->test.cpu, err = 0;
+	__u64 *ctx;
 	int current_cpu;
 
 	/* doesn't support data_in/out, ctx_out, duration, or repeat */
@@ -804,13 +805,18 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	if (prog->sleepable && (kattr->test.flags & BPF_F_TEST_RUN_ON_CPU))
 		return -EINVAL;
 
-	if (ctx_size_in) {
-		info.ctx = memdup_user(ctx_in, ctx_size_in);
-		if (IS_ERR(info.ctx))
-			return PTR_ERR(info.ctx);
-	} else {
-		info.ctx = NULL;
+	/*
+	 * A tail call hands the ctx to another program; back everything
+	 * the verifier lets a raw_tp program read.
+	 */
+	ctx = kzalloc_objs(*ctx, MAX_BPF_FUNC_ARGS, GFP_KERNEL_ACCOUNT);
+	if (!ctx)
+		return -ENOMEM;
+	if (ctx_size_in && copy_from_user(ctx, ctx_in, ctx_size_in)) {
+		kfree(ctx);
+		return -EFAULT;
 	}
+	info.ctx = ctx;
 
 	info.retval = 0;
 	info.prog = prog;
-- 
2.53.0

