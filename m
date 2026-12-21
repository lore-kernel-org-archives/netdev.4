Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895022;
	b=RvfNDN8jnp1kgVxTp3zIm0tD/rXQqi6vtPFexqxajUQ2AhiGEDHclDF3Io7GNd8wShVj
	 JS8QS47b8hEZH16WHTspk1VvsyrEfxu2goqd+K/GNQLU9YRjUxAUUXCIb0437G/KvUfZx
	 xX1o1MXLF8ynJ7vsPqZBf3e00lnciCvJvCFNdQMFvHxcp3pZDj5EvkBY6EWlDEMZHQ4IP
	 qhk+aGUZWHuXMGF7pHPK82xrmej1lwt0QBj/wy6XiurjtlRyrShF1azsvztjrHAF+dlkf
	 BkBa3/L7rTNKkuudl/n79GsL1UKmuhW7OucgUYrKAKWMuIma10M2Op5qeVPsRCbpWLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SmBG7fH27BC3dwQG6YXVkfttiWOcWwFgceOkLslYEvY=;
	b=kj81blnXQglz3z5o6PSW9CtbJcF/XiyLbaPtGnLVT1aUxKg8Al4rI0FOsYEqvaVRoPAP
	 09O8IqO5thqRMbwQ9Nh8n7Q+61c7swvfvbs4DQH16pZaCNRFHvQfzQKU5bULcKOVKSsDG
	 VPGRDUwx3O0cbwKk/d0x+LInjNRfXbEnBcXMS0u2CRi+W5vGL701ZMben4pLHtZ2bE2U8
	 VHF7Zx7qTy1+uxY/n8zhe4HJbqm9N5dx/x8tb9HcEWS+Ft7RLIGyZGxNrokHsWxiaf/TE
	 8lBkOfJenDoacwjh712X1vkG5nESvStkA8goyAnZ6fJt5MoAb17gOfUz7mZxydvlmvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMQ5g6wf;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63359606A6B1
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63359606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMQ5g6wf
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so72879a12.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895022; x=1798499822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SmBG7fH27BC3dwQG6YXVkfttiWOcWwFgceOkLslYEvY=;
        b=GMQ5g6wfBjNsRhVE0m6qM12PEReiqlgkT4H6rZbXzeGDbnTPAuvXekn6U0pqxyryvm
         INoPz5gFCCk1zACzSPQKK4G0CQbj2HlCesAPLg/fX9JbSoswZOQ/O9R9s0F+sS/Tmht8
         RtueDY/PZNrHBuraBG2qu96PTUXmlZwnG2rc2N3Jf4WRUsEzMNA3JtOT9N6RfGOUN06I
         SqkTG6LQNPnHIUgJWfOmnUNM6NU3Z/NNDShNzH5Dz5SvRXUHNXJ6OM8qecblfGDPypII
         /h1qwoKP7KB02AJJg0XBeXNwF7NcoxnNwVWElg/DrzOdFY5Y6Jev5egIROLtzfmrUAP9
         FpqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895022; x=1798499822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SmBG7fH27BC3dwQG6YXVkfttiWOcWwFgceOkLslYEvY=;
        b=iUs8ZW1S3Lk9LFTQG00pAbUeQJ/CnOlDLkL67Znl0/KQjPtYUWuv0Q5YaU0euseqIx
         mEyTrmGhMVqL6zWatTRtZoLUDPvrtyOVJ1yp1bxKgj6kDUuprsZMMn+UnmQC6YLmUKsU
         tlMgrH46jogAAUc+KXJ53J8j555jMsLaSYAEHIjPOb9VXrS/UwPqtzbLwg2hW2tuB1bH
         ZH1tiSItSSfQp+6jpaVzCZyxH9om5SYDhYNxg6n9YO3bDt7H5hQ8Ttiz+P0yOvZhhpP0
         ACSTUyvOwdwrmzBwaGpZGuVozvbkfzIazi73DZuPl7UjeCz9WZdDqt7E5rf7n1u9pYoZ
         WADw==
X-Forwarded-Encrypted: i=1; AL+hErHY6T8f7pweP8sdMtrp7p3tQ7iWruTNA4iJ2+XrJamD60zGHUp1GdoQUQcBldVkIwFsL/mYh6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uESqRvo9kAaqS4il6EjaYtAtVfKTjnxwAawu290HIzOxVMgWQgH
	ux/85gTbNq30VXY2V3gw3TxP5bhCHnYYde+HkaX5Zo4U4Z7SLuemOWjp
X-Gm-Gg: AZFdTZfeFJRSBZWF82nF2yGS0DnzWYOClIvyLpQz8amNGGcUxJ0Oq1MxJL5dlfKQ0ec
	K49Ey3kEcXZIpKSLTIoA0YwSgAdHo/+rPKkz0copjif+EaVcm5TCXtwzdeEnv+jDR8tOQ71bSvD
	DUlIxVJsnOHyX6hPx3YOhWSHp5y1dk2s/PMpCFVvRhM40NRbKrIxm1t/K9O4MErRifM2VLFtKdZ
	XvN4G5cSxLrJISmmzE0rla9wX/khMF2hXiYwPs6hpmVqRCR+zByOnCrosu/d0Vzmpyt8TcFjKvi
	Gz6H9gh9ANMTTJ4WkrYdM43YdzHO5GYaOi4qLivLKTpmLnJck3t4sZNkY9Jxuomp4H+zMfHMHCG
	Xcn3bsg3hN6woMICrTmwlCQALbP5A8x3CXJ4ILVG+SAO/sdBRrU8pkBgJHlOnXLH7PdfA8wLwlv
	yQMr1Y1o5PM2YBCEcuMI44SZ+sNt5F6UosLfnIL0qfq7/YEl6jnnxOHGGqukTmah0WWCSrJ4/Er
	DSNrpCtiuoqTKKhAuoeVeGechIT9tw/m8sVh7uslIKr2HZsTBcxhE1SKTnzfi/yWSaLvEGyuR5N
	faaH64WWL3IyM53J5T86AXRJGHIM2wzaSfWdlXQkFl0Zq+1mdfQaYOUjsZxI/nU9tleyUUKaVui
	5rxEppogcH2Ih+rEDZpSfbCQbS5XyWV2TEcB3x/uKosYXjWz2R2U4zZT3nw==
X-Received: by 2002:a05:6a20:3c8e:b0:42d:a927:9dfa with SMTP id adf61e73a8af0-430dd91572cmr175520637.37.1797895021703;
        Mon, 21 Dec 2026 15:17:01 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:17:01 -0800 (PST)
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
Subject: [PATCH bpf-next 4/6] bpf: Bound a read-only map read at a variable offset
Date: Mon, 21 Dec 2026 15:16:41 -0800
Message-ID: <20261221231643.4148390-5-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221231643.4148390-1-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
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
offset can take only a few values. clang emits such reads for constant
tables, and for __builtin_ctzll(), which it computes with a de Bruijn
table in .rodata:

  static const u8 c[16] = { 3, 61, 4, 1, ... };   /* all < 64 */
  u8 table[64];
  return table[c[x & 15]];                  r1 += r2 /* r1 = &c */
                                            w1 = *(u8 *)(r1 + 0)
                                            r3 += r1 /* r3 = &table */
                                            w0 = *(u8 *)(r3 + 0)

The second read is rejected: c[x & 15] is only known to be below 256.

When the offset takes at most 256 values, read the value at each offset
in its tnum and range, and give the register the range of these values.

The far_rodata test of verifier_barrier.c reads at offset 0, 1 or 2 of
{ 1, 2, 3, 4 } and compares with 4. The read now gets [1, 3], the compare
is decided and the instruction the test looks for is removed. Make
bytes[0] 4, so that the compare stays and the test still checks that the
read is not folded to a constant.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c                         | 54 +++++++++++++++++++
 .../selftests/bpf/progs/verifier_barrier.c    |  6 ++-
 2 files changed, 58 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 24f524e0d18..bdc4fc45ce3 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7753,6 +7753,54 @@ static int check_func_ptr_read(struct bpf_verifier_env *env, struct bpf_reg_stat
 	return -EACCES;
 }
 
+/* Most offsets a read from a read-only map at a variable offset may take
+ * for the verifier to read the value at each of them.
+ */
+#define RDONLY_READ_MAX_OFFS 256
+
+/* A read from a read-only map at a variable offset gives one of the values
+ * at the offsets the pointer may have: give the register their range.
+ * Example: a table of 16 bytes, all below 64, read at offset (x & 15)
+ * gives a number in [0, 63].
+ */
+static int mark_rdonly_read_range(struct bpf_map *map, const struct bpf_reg_state *reg,
+				  int off, int size, bool is_ldsx,
+				  struct bpf_reg_state *dst)
+{
+	u64 umin = U64_MAX, umax = 0, o;
+	s64 smin = S64_MAX, smax = S64_MIN;
+	int err;
+
+	if (reg_umax(reg) - reg_umin(reg) >= RDONLY_READ_MAX_OFFS)
+		return -ENOENT;
+	for (o = reg_umin(reg); o <= reg_umax(reg); o++) {
+		u64 val = 0;
+
+		if (!tnum_in(reg->var_off, tnum_const(o)))
+			continue;
+		err = bpf_map_direct_read(map, off + o, size, &val, is_ldsx);
+		if (err)
+			return err;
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
@@ -7798,6 +7846,12 @@ static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state
 		__mark_reg_known(&regs[value_regno], val);
 		return 0;
 	}
+	if (bpf_map_is_rdonly(map) && map->ops->map_direct_value_addr) {
+		err = mark_rdonly_read_range(map, reg, off, size, is_ldsx,
+					     &regs[value_regno]);
+		if (err != -ENOENT)
+			return err;
+	}
 
 reg_unknown:
 	mark_reg_unknown(env, regs, value_regno);
diff --git a/tools/testing/selftests/bpf/progs/verifier_barrier.c b/tools/testing/selftests/bpf/progs/verifier_barrier.c
index 0982873ed0c..f6de10d6318 100644
--- a/tools/testing/selftests/bpf/progs/verifier_barrier.c
+++ b/tools/testing/selftests/bpf/progs/verifier_barrier.c
@@ -682,9 +682,11 @@ __naked void log_of_speculative_state(void)
 	"exit;");
 }
 
-static const volatile char bytes[4] = { 1, 2, 3, 4 };
+static const volatile char bytes[4] = { 4, 2, 3, 4 };
 
-/* const_fold.c does not follow 'r3 *= 2'. If it has r2 = 3, then r2 == 4 is a verifier bug. */
+/* const_fold.c does not follow 'r3 *= 2'. If it has r2 = 3, then r2 == 4 is a verifier bug.
+ * The verifier reads r2 at offset 0, 1 or 2, so it may be 4 and the compare stays.
+ */
 SEC("socket")
 __description("a far pointer to .rodata that comes back loads no constant")
 __success __retval(0) __xlated("r0 = r2")
-- 
2.53.0

