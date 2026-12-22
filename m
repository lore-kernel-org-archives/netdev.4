Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904509;
	b=cC466vq9NsbwyCeQ2bfZppAc9U3gG1apkM2wGgyIpW3Y6xds53/z77MN491UP8RruZZ7
	 dMtAwa8dhQPbnQ41JldtZMCOOOQB/BXulIs5LzkfCpfiOtxVLe7ggw+CoZJqNolLLyOdX
	 zs6MkzG936r9I07slThhe8vZ5VHK6NAcJ8YbNXDS0Rv7i7jFT98iAkdl9kgAmj/DG9a/4
	 EWEAexVMcEN9J1Ktbluk7B7Ks9Hg/TCjela6Qy5Ee2Ghx37lWIQpenwLsZ7Ge2Qa5GO/u
	 XkRRMk7pvrzeduN7AISonOd45QN7Zi0gLdtVx2DNf6TNbTl/mUtWQacstYm/uQYzUZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hNc0lJ0HyJMhmdM0IxJIgyvbNJntkqf/TCaat4CkwqM=;
	b=HAYwfoBV0QEcrbMLtUCKjvAw/h0m3XUlzY77NUsbdW/mqmQ9Tw3QxpZP7Mtq+k+Mf8TV
	 aJHeaM6ZLQiWv7r8jM9fzDUyQQvR1mGbNF1HShiOopZk9/vbsLJZtvE4Pk1Lu9VyMz0q9
	 jJUhibc4YO+ci5iTmc97XeHI0ZjmaqhZbEtT8hiNxr1jIKQzSkXZJtGdkU7X+/KoSO+ec
	 K4WH/YYHLCBoBwmolfuzF4rmn8gdMgvMFqYv5Ti4QVMZe7U33UznkEOOBqQFfmp7bijWe
	 YhMaKiO4l3p5MsNOCHUeyAcPeGl/mPLsSR0u43J1mSDOf5BLBqkjFqCGbuLIRvOYr/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WN3fyssD;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AEA606A6AB
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89AEA606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WN3fyssD
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f402a5e13bso2224645ad.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904509; x=1798509309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNc0lJ0HyJMhmdM0IxJIgyvbNJntkqf/TCaat4CkwqM=;
        b=WN3fyssDzoumOvX7uASaIE80kG4ZmILJ1RRusNSqufqq+0D8RvoFGsRxeY7SQoavPb
         Z1GQfLJOWYopuy5PHCM7vuXIrIJiEYPfxEX7EKhtCcNVMmX2izRhYiZRY73JTB0ZXSRW
         Oy0KhVwBjetwt3OlidXuGh/XpN6RV8ECoVAYM93aj+6AeMhuUY4GWYOsnei+e9O8NZPI
         mgupqvYKkqZZbxetcWVAZknSiXKaLOyjSEMaXKHWW5KFy8om113X92oqdpIZNur4Ltqr
         2RioWURFzo9pOjs0/yR/sqQlCZuyCUDhUStM9uO2t/cWoyAeuzGwtU/4QmvIPpBFufye
         0iRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904509; x=1798509309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hNc0lJ0HyJMhmdM0IxJIgyvbNJntkqf/TCaat4CkwqM=;
        b=Lz+/uRhaD1pF5UqAMZtEo2QSXE5wqdUcp/g8xJq00Rg+r4aBiV2Wlaow0BWMXtl1AR
         vOuaseAPxQkcfufwlJdhOp6EKrZBKsFZVHtECAyee7wLn9RLFHShVUeVPdzIkc6Wkcth
         Gqn1LTjC0f9P6krCMYNpuROSJ9iVgCBcKQgs+EHbrM0MBc5qZnl3zJ3CB+agiaDYhSRu
         xLpG8IuuS1zvGb+JVLm0qKmBqGr5D24JjIPR1HR18KegrVYViK7L+bzSLcVT76mDPwCq
         OKQtZoTst5n28WmeuMRTrtHG+B+lOXu4bPHSwzUWdH5NMM8BTVOghtvLeOKpL7fAM5ap
         EnRw==
X-Forwarded-Encrypted: i=1; AL+hErF4ND+dFm4uQ83TCEqLZ9ivHzUbZva7Q1YvDS0L7EV+NZmb0kVqitTy++Wo28Ipxci4NaoLUfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXJ9HFgloHw8MWzrLoDv/HcnWRDZBQP/vVgFoC0muaCw27iYIr
	r8KYWaXW812eTiL3Ju8/wz1CjG30VuV3E+Ga/bSlNAe/lbExJJAalLMK
X-Gm-Gg: AZFdTZcQ0t4voi5rKkQnsu1BtMBNf0a+5YAqwFKAK1byOhWdXBcenxiUrAeCIzwgWFB
	wgxqBk2ShaEQGs+1ZlrffDnUMTI+p3I+TD50n+24+4dUCrDNEutEKrtxd8yiDlyACrrqEC0NQ5z
	c36CaHjfKYDfoOpNVdFgwwPIbIn4Iy8jNBYW7G2BrjwGPzJ2CHPyLa9K3PCOsUiqR6FSc3mN/4B
	H2zr48Ay6FxrB0Wd/GK6YdjrPd2Wk3ls+PMjn6ylgGybBzaquNlRVrvv1oq/DZMKg38OGevX536
	nSxw2TGY9wNeGuzJIsNrEH3hRz3VVWH2bBdwjMlAgZr7ue+VZNSj7N3r30HaoNqBCtiZpD/tCTV
	qBBYNYl15wekTlHPzBCGt5tMxI1hFvLz66w/NuXHM1ArYSr/24kyzXP8eYWtjb90P+yIlggVGag
	1iMBsRTT32Ctn24iaGHLc0pI/anf2LrJuPtkHzQrUonf90WeJVEgwhgnb/EkZazbJ3xoQHmTfOl
	ZsoHNhfD++58bA6NWoHngNO39ljOMIW9AOuTmD9PGNnD+N06qyU5HMoi7dnEuv0Bz7CBzydMMlX
	zu8aUwvvURPCBKxkGtEenpRovc8BAb3Ej2ObXbh7H5qPx4pY5QKn6GSk1tIQcZw5jsAQWyukn9U
	a+k44COnlvWwwKXIqqhi1L3gRZpE9fjIH6HnePta4PL6+SN8spbuAfxqpzq4=
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr4083945ad.4.1797904508830;
        Mon, 21 Dec 2026 17:55:08 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:08 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next v2 4/6] bpf: Bound a read-only map read at a variable offset
Date: Mon, 21 Dec 2026 17:54:15 -0800
Message-ID: <20261222015417.4167978-5-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222015417.4167978-1-priya13swarn@gmail.com>
References: <20261222015417.4167978-1-priya13swarn@gmail.com>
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

A read from a read-only map at a constant offset gets the value stored
there. A read at a variable offset gets an unknown value, even when the
offset spans only a few bytes. clang emits such reads for constant
tables, and for __builtin_ctzll(), which it computes with a de Bruijn
table in .rodata:

  static const u8 c[16] = { 3, 61, 4, 1, ... };   /* all < 64 */
  u8 table[64];
  return table[c[x & 15]];                  r1 += r2 /* r1 = &c */
                                            w1 = *(u8 *)(r1 + 0)
                                            r3 += r1 /* r3 = &table */
                                            w0 = *(u8 *)(r3 + 0)

The second read is rejected: c[x & 15] is only known to be below 256.

When the range of offsets is less than 256 bytes wide, read the value at
each offset of the range that the tnum allows, and give the register the
range of these values. The scan is charged to the verifier's cost.

The range is given only when:

- bypass_spec_v1 is set: under Spectre v1 the pointer may have an offset
  outside its range;
- the map's values can be read (map_direct_value_addr() succeeds, so not
  for an array with more than one entry); otherwise the read gets an
  unknown value, as before.

Two tests of far pointers read a table at two or three offsets and
compare the result with 4, to check that the read is not folded to a
constant. With this patch the compare would be decided and the code the
tests look at removed. So one of the offsets now holds 4:
- far_rodata in verifier_barrier.c: bytes[0] becomes 4;
- far_map_value.c: a map update writes 4 at FAR_OFF - 17 before the map
  is frozen. The update copies the 512 MB value once more in the kernel,
  so the test is skipped on -ENOMEM, as it is when the map cannot be
  created.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c                         | 65 +++++++++++++++++++
 .../selftests/bpf/prog_tests/far_map_value.c  | 25 +++++++
 .../selftests/bpf/progs/verifier_barrier.c    |  7 +-
 3 files changed, 95 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index b4e8c3d9b56..1530c5fa113 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7753,6 +7753,63 @@ static int check_func_ptr_read(struct bpf_verifier_env *env, struct bpf_reg_stat
 	return -EACCES;
 }
 
+/*
+ * Widest range of offsets, in bytes, for which the verifier reads the value
+ * at each offset of a read from a read-only map at a variable offset.
+ */
+#define RDONLY_READ_MAX_OFFS 256
+
+/*
+ * A read from a read-only map at a variable offset gives one of the values
+ * at the offsets the pointer may have: give the register their range.
+ * Example: a table of 16 bytes, all below 64, read at offset (x & 15)
+ * gives a number in [0, 63].
+ */
+static int mark_rdonly_read_range(struct bpf_verifier_env *env, struct bpf_map *map,
+				  const struct bpf_reg_state *reg, int off, int size,
+				  bool is_ldsx, struct bpf_reg_state *dst)
+{
+	u64 umin = U64_MAX, umax = 0, span = reg_umax(reg) - reg_umin(reg), i;
+	s64 smin = S64_MAX, smax = S64_MIN;
+	u64 addr;
+	int err;
+
+	if (span >= RDONLY_READ_MAX_OFFS)
+		return -ENOENT;
+	/* e.g. -ENOTSUPP for an array with more than one entry */
+	if (map->ops->map_direct_value_addr(map, &addr, 0))
+		return -ENOENT;
+	err = bpf_add_cost_and_check(env, span + 1, BPF_COST_SCAN);
+	if (err)
+		return err;
+	/* check_map_access() has checked every offset of the range */
+	for (i = 0; i <= span; i++) {
+		u64 o = reg_umin(reg) + i, val = 0;
+
+		if (!tnum_in(reg->var_off, tnum_const(o)))
+			continue;
+		if (bpf_map_direct_read(map, off + o, size, &val, is_ldsx))
+			return -ENOENT;
+		umin = min(umin, val);
+		umax = max(umax, val);
+		smin = min_t(s64, smin, val);
+		smax = max_t(s64, smax, val);
+	}
+	bpf_mark_reg_unknown(dst);
+	if (umin > umax)
+		return 0;
+	if (is_ldsx) {
+		reg_set_srange64(dst, smin, smax);
+		reg_set_srange32(dst, smin, smax);
+	} else {
+		reg_set_urange64(dst, umin, umax);
+		if (size < sizeof(u64))
+			reg_set_urange32(dst, umin, umax);
+	}
+	reg_bounds_sync(dst);
+	return 0;
+}
+
 static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state *reg, int off,
 			      int bpf_size, int value_regno, bool is_ldsx)
 {
@@ -7798,6 +7855,14 @@ static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state
 		__mark_reg_known(&regs[value_regno], val);
 		return 0;
 	}
+	/* Under Spectre v1 the pointer may have an offset outside its range */
+	if (bpf_map_is_rdonly(map) && map->ops->map_direct_value_addr &&
+	    env->bypass_spec_v1) {
+		err = mark_rdonly_read_range(env, map, reg, off, size, is_ldsx,
+					     &regs[value_regno]);
+		if (err != -ENOENT)
+			return err;
+	}
 
 reg_unknown:
 	mark_reg_unknown(env, regs, value_regno);
diff --git a/tools/testing/selftests/bpf/prog_tests/far_map_value.c b/tools/testing/selftests/bpf/prog_tests/far_map_value.c
index f2fb2aaaa26..e62ffeaae40 100644
--- a/tools/testing/selftests/bpf/prog_tests/far_map_value.c
+++ b/tools/testing/selftests/bpf/prog_tests/far_map_value.c
@@ -8,6 +8,9 @@
 void serial_test_far_map_value(void)
 {
 	LIBBPF_OPTS(bpf_map_create_opts, opts, .map_flags = BPF_F_RDONLY_PROG);
+	__u32 zero = 0;
+	char *value;
+	int err;
 	struct bpf_insn insns[] = {
 		BPF_LD_MAP_VALUE(BPF_REG_1, 0, FAR_OFF),
 		BPF_ALU64_IMM(BPF_ADD, BPF_REG_1, -16),
@@ -28,6 +31,28 @@ void serial_test_far_map_value(void)
 	}
 	if (!ASSERT_GE(map_fd, 0, "map_create"))
 		return;
+	/*
+	 * The verifier reads r2 at FAR_OFF - 17 or FAR_OFF - 16: a 4 at
+	 * FAR_OFF - 17 keeps 'r2 != r3' undecided.
+	 */
+	value = calloc(1, FAR_OFF + 8);
+	if (!value) {
+		close(map_fd);
+		test__skip();
+		return;
+	}
+	value[FAR_OFF - 17] = 4;
+	err = bpf_map_update_elem(map_fd, &zero, value, 0);
+	free(value);
+	if (err == -ENOMEM) {
+		close(map_fd);
+		test__skip();
+		return;
+	}
+	if (!ASSERT_OK(err, "map_update")) {
+		close(map_fd);
+		return;
+	}
 	ASSERT_OK(bpf_map_freeze(map_fd), "map_freeze");
 	insns[0].imm = map_fd;
 	prog_fd = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns,
diff --git a/tools/testing/selftests/bpf/progs/verifier_barrier.c b/tools/testing/selftests/bpf/progs/verifier_barrier.c
index 0982873ed0c..99be574a35f 100644
--- a/tools/testing/selftests/bpf/progs/verifier_barrier.c
+++ b/tools/testing/selftests/bpf/progs/verifier_barrier.c
@@ -682,9 +682,12 @@ __naked void log_of_speculative_state(void)
 	"exit;");
 }
 
-static const volatile char bytes[4] = { 1, 2, 3, 4 };
+static const volatile char bytes[4] = { 4, 2, 3, 4 };
 
-/* const_fold.c does not follow 'r3 *= 2'. If it has r2 = 3, then r2 == 4 is a verifier bug. */
+/*
+ * const_fold.c does not follow 'r3 *= 2'. If it has r2 = 3, then r2 == 4 is a verifier bug.
+ * The verifier reads r2 at offset 0, 1 or 2, so it may be 4 and the compare stays.
+ */
 SEC("socket")
 __description("a far pointer to .rodata that comes back loads no constant")
 __success __retval(0) __xlated("r0 = r2")
-- 
2.53.0

