Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713758;
	b=mOQpw9pmXOYNNeBrgD+5IJDCsuR+bZh3tKhAyOeayiu8naUWnbButxP/bVZDD3sr2o6t
	 zvBEhQdn7fbBelq0NG+wSekY6qINC3J5Vo6Fl74QZ4oFRBfpM7HpwVV6Bq231SO9k1nkA
	 1o+YsDRXSJF0YM5UetyqRhV0Cmi1HiXRiIRismzxjyOxiISt1n1xaX5AYdb4MdZjjDBx9
	 zU5RZTn5pE780Y23OjPCf3hnT0iQY1rSS1dhYEYKqdkfMxPz8cF+/20fH/zcqmdS2e+Jl
	 e7gjK+//p05aG3T9cOpChlTyTPj1y4bflDkwh4GPoNvlTRzVh949ZuI3/fvMR+wlZaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713758;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=l6EH7q28Xx0KqPvbGnbAl2ibfhtAntQUjQU1Om22pK8=;
	b=SO3TRparqb4YwbQptCfr+XO0XmPeZQvTdISzO16yJk8vEPG/3njluL8i7gZ620LkRLUg
	 /l4nXcq1BTD63ZRAgj4+vHXh3dQTkGlLQfTvFZipOtyQbjztlB5oxJtlGNLq1Sy+BgF5+
	 0xG2btbypBdaNPl4DS/E68oLzKSY+Iwd0T3XdsW7TCTpi9+5tOFG+52MgU+aGXus2ITtJ
	 z84Keutxp+Be6QBY0gkc6h++Mep7m/xrPrUx0EnF/0cKP5YdqiK1me623M4rSdBehMVXd
	 pemqUMos7+DdSojOPN7W6lFDMROHX5fiNn7KdFND4g1F1tACgimWDVhuwK1KMGFpDEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ubuntu.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714A7606A338
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 07:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714A7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf36e63so6549277eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 23:09:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713757; x=1797318557;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6EH7q28Xx0KqPvbGnbAl2ibfhtAntQUjQU1Om22pK8=;
        b=v5MBZmh+oncoPD6dlQ+zHtgmIHybct9qFFVot44T7hL03rbkeMvRLT0sEqIQVG4oLk
         DyxKeyypEwggfOTGftoDzFuItfDYBKMIPkS28LDDHqzrl3f59y2FnbL34YBu1/pCPJOt
         gki/gj2OvSXz7LfXodgp50t66JgOec8s07nHxSDCw5w7Fd7q4AlWdzOLe+K4Fh0N7x4Y
         rfvPWFOSWzCluy9i+Lkwvsk+1hUWLc6FO0qJ2Jzj3yLwvikp7v1fRGSEmG6rTeZj3TDP
         D0XiwMz3/DhUS5PbRIGilADJyxXy+5w3LaKJkK6nSJdOpiiX8LNP/ZAdh78P7DLgezBC
         x0LQ==
X-Forwarded-Encrypted: i=1; AL+hErH4sWc2Mq0w8aTNrWdYhFZdu2yQ/+gEfT4C9xjOVUzfkgJhBLqbggtSnpIy0eSbLK3rGw1FKwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJlS5u4owIybteQoeQkkz9CIkrpN2+vwrOtBMCD9kriBoPiEGt
	kaDLK3utqk9U0HLXoBH42fjZGawAhYEy7awIO5iBNevRWNpAG/7KgNyK
X-Gm-Gg: AZFdTZfdfWqpszsLOc7sX8rOadfNr8/ElXZ0ai+6E0Q5VSqC1QVG8RrXCwBoUWIUgbI
	kE+yoAuz9HGh2a9lMmVZ7jLzsGfotnN7kvF/zs1LzWYx6DjlTDB0rWJMLAQ3NkoHO+btqZQ/7HU
	e6OVvMGpUCk9FQrxDYALhmbG9u67GnodNmhLSoXrEqtHQtO758IxMPZ+67OGVR4uqT2ue8PV97D
	bi7MKCGeHXYUKJwvGAsSRvYmRoZQE+QNrckzejkBPlWfnzhEkX7Rj9MjGyak3Wc6KfrQsCkjY8X
	nXyN8pgULiOyXwKSLpCQ5WL4hcxttGEj2IHosRkJMM2sTCXCamGdw3X2qS0eQMsp7e2bqJ+eVLl
	3XynZG6/uX5TklZfK30qTTy9MYKPZsaWycuW5iUkDhEuYFhnIJXJy18e+iZearYjvDmyGjfcR36
	nPCOjOkBELq9gDa2Zm17o9wH+GwSoOs8l6QIwqiC1PNIZ5aS/Q3NHETWSbPLYVXRFLKqEkCgqnu
	vi0WCRzUBftzK09cQ8oIixUJgoBPZEOnZCDHn8iDQHBxN3ckXws+6pyZ0Xyo/DNpmpx4Hs19N5d
	rQLQlYXuParkC1Ms3cciwd+VMJ95KHMn+AE=
X-Received: by 2002:a05:693c:4150:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-38752199c53mr14552774eec.34.1796713756616;
        Mon, 07 Dec 2026 23:09:16 -0800 (PST)
Received: from x1c ([103.158.43.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm49652858eec.27.2026.12.07.23.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:09:16 -0800 (PST)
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
Subject: [PATCH bpf v2 0/2] bpf: Back the full raw_tp context in test_run (OOB read fix)
Date: Tue,  8 Dec 2026 12:39:03 +0530
Message-ID: <20261208070905.128385-1-r41k0u@ubuntu.com>
X-Mailer: git-send-email 2.53.0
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

The verifier records the furthest ctx byte a program may read in
prog->aux->max_ctx_offset, but bpf_prog_test_run_raw_tp() validates
only the program being run and then hands a ctx_size_in-sized copy to
whatever the program tail-calls.  A caller that never touches ctx
(max_ctx_offset 0) passes the gate, runs with an 8-byte (or NULL)
ctx, and a tail-call target reads past the copy.  With KASAN and
BPF_JIT_KASAN:

  BUG: KASAN: slab-out-of-bounds in bpf_prog_..._target+0x2a/0x259
  Read of size 8 at addr ffff888103c8af18 by task ld-linux-x86-64/104
  Not tainted 7.4.0-rc4-gf7b94a6f8311 #1
   bpf_prog_..._target+0x2a/0x259
   __bpf_prog_test_run_raw_tp+0x5b8/0x900
   bpf_prog_test_run_raw_tp+0x42f/0x7e0
  The buggy address belongs to the cache memdup_user-8 of size 8

Patch 1 gives the copy the full size the verifier permits for raw_tp
programs (MAX_BPF_FUNC_ARGS u64 slots, zeroed) unconditionally, so the
guarantee no longer depends on the entry program's tail_call_reachable
flag.  Patch 2 adds a selftest for the zero-fill.

v1: https://lore.kernel.org/bpf/axPUDKyHAFXUXdp_@x1c/

v1 -> v2:
- Allocate the full raw_tp verifier limit unconditionally instead of
  U16_MAX padding gated on tail_call_reachable. This also covers the
  freplace-extension vector.
- Fixes: tag corrected to 1b4d60ec162f ("bpf: Enable
  BPF_PROG_TEST_RUN for raw_tracepoint").
- Allocation via kzalloc_objs(). copy_from_user() skipped for empty
  input, preserving its old semantics.
- Comment style in test_run.c (multi-line comment convention)
- selftest: check a[0] too, and enforce unrolling portably with the
  paired "#pragma clang loop unroll(full)" + "#pragma GCC unroll 12"
  pattern used in verifier_trip_count.c.
- selftest text made accurate: the 8-byte run may read zeros by luck
  on unpatched kernels. The empty run faults on a NULL ctx there, so
  it runs last.

Pragyansh Chaturvedi (2):
  bpf: Back the full raw_tp context in test_run
  selftests/bpf: Test raw_tp test_run ctx backing for tail calls

 net/bpf/test_run.c                            | 18 +++--
 .../selftests/bpf/prog_tests/tailcalls.c      | 46 ++++++++++++++
 .../selftests/bpf/progs/tailcall_raw_tp_ctx.c | 37 +++++++++++
 3 files changed, 95 insertions(+), 6 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
-- 
2.53.0
