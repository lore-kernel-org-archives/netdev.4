Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895024;
	b=xjFH6IhTx2qE3reZMY8YWOQwwSNMTTJmYfbLYNqBLHrspISRfxJhItTa4fM92/taJXKg
	 +LJOolgM5cuCKclMOjeG7qJ/KSTMKhLmRuVqkX8J3OoyvWQWJBxxWMkaYzoY4ZsN4Qq/y
	 J5nMEwb+hqOvWN6sYARspPUk7N+08nauQzEWMPWpDW7r/GSqvvwOIZ3toV6u5TOcWorOm
	 iuXfcEEt1XXPfbQNxg5IGBrRiZtxwDeNwHhmyfkJWK5IPbr0X59mfkugC3R1hNa83/IRp
	 Uz0+YU1XnfWzISFBm+ZmKyOOXjVTLMr71XZhSYnWWJvtAy9rENb3ntRexm6njFKmFCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gp3/bchiRf2TLgNv/hREl7gcwqUvh9Po+yGeXVjadSU=;
	b=zn2ZX1Yn2sa3w7u8SPFsA/GLGmCbxMPB5Esq4iE08+kAuvI4vK3wuJQwwfgLkBt4xYF+
	 2Si6Q76qeOdn696u+6VHVhsh/wRyyUSnmhDsRCWJZIlWpkAS+fDEWyPQ0HhgxkgNYWXx4
	 Zg87/53g1/0FSjBn8aBq2YGS4bakUUHnvA5Fqyj5iftL3RgGZPCFiGJP5pVlQoPW2R2gL
	 KNXqy6sjIx8TuD7DUvWPy3YLMMMkyAvCTKUTHu1RuBOG7aYfEDqQanqs33ZQbOwUoxAHz
	 sH9i7Yor3RPIQ1DLBIzjiCpcd4dlA+4bloEYblwUbMSduFkNMpU+zumVg5I2OssvJOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P6Q/wioY";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8944460A2602
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8944460A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6Q/wioY
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so89820a12.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895024; x=1798499824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gp3/bchiRf2TLgNv/hREl7gcwqUvh9Po+yGeXVjadSU=;
        b=P6Q/wioYrTrbVqywCTDLbb1vBY8XFmDsQ2YtARDXqGl/qwvdFW3cVP52B0KZbcFhlc
         9kVzBIW14OWeehv12OQU2ThjaQ/BD1Akr6/aZNqXwajmgO06knZiSrKcSh0OdoRahAMK
         96JIxApM3Dmvr1jksn5HRD+qKRY3FY7UeTUMOrnrGt9kKpNSdSk3d7LI7A2FCji3dJey
         etOWTepHFv9kBfnnupqPYxmuK+me4i+4zDICM4XxB4aPEH5xsXFAfExaGp4/cXE7v9/g
         Qp8TeYsbyTcArBA4cy6z9ZGmJhSZjGKqgq4Csevg/k012WQjIzxYBoG8qra/AJgv5GSr
         VYQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895024; x=1798499824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gp3/bchiRf2TLgNv/hREl7gcwqUvh9Po+yGeXVjadSU=;
        b=o6ud8/WUxAkhScd4uLRUCJaM+ZIuU7JeKsr5MR2Uq28DEMASB0FsL82yPrt7gsx+El
         JIZ+/i0MmVPklSxbV0SLAFx8bThuebtdxiviAJKNhHy1YqTblwU+aSAxqNC87iOw7Hud
         Y9nJjFoCKDTzDNbgZHd4z+MXQJhDloJBECkOt4wWA2uCU+77/jWNMkF2uyNweZR4iIOt
         fT5FCYSIsrfDsPB6zs7OYk3t39htdYVHaReILlpeBNvdV2+9G4CCrQ8kGlwvA+ujVosN
         WP0jz9A+FvtolxVfjDuLydG6G1QCerLSQ9keYypk8aB+e4tknTMGlZQOiWSYcj7FSY2F
         iMOw==
X-Forwarded-Encrypted: i=1; AL+hErG8zxLWVn1ygfka4UkJgCnw8rY5ZgTLFtMd2o1FNREsWHKOqTvx2t6IgcGRGGJLkK2rrrZofho=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpmOtHtWXzOUSVt1GDKOSznOjZGu5gy+IA7tHRsN6aFlPQkzNU
	W4wEPasFeEDcbr+lHdwAMfDvSfbcc4AWA0Ru7FszFoZBZK5TJN4k2+6U
X-Gm-Gg: AZFdTZeAGEUNN0CYyL7Vqnm+d2PSXAQW3WCtG/JfRgzhM2EB9KzReqT1mxD55nBBnhW
	c7isT6U5jQrn6R8VIX2xjxXU2YK5hws60lOnTbmOBiKPBYQD8yw5jyhxjplriDRq1puTskmeJ1J
	xQih6nQ27RxPKs9Ac6G8cd0sL9paKdYPTIW7ixV/e9uNpo3eyv0dk6JbfLLnRTZAjjWCEVWMSZb
	aa7XT5WRTTGN5rn1qigytmSA+czzcQq+uA2UVecr5uirUcwBjlv7Rxgi7qNsoD4Ngk2HN6z0Y+V
	Ph9Hvh/UDN/BiBwiYrj7HWQNLU23v4tMbIfzngPNcdE9o5MQSnC7125l5iqoV/BoPU5z5i60zb5
	oPBwRTddqrQOAFT62ijfAANoovCloIPbF476LSyN/L8zMfndC49v8qus7ULbJhsIkWwwac92O7O
	Bt0tyAMUhRjwK3srL0DNQYQxQEs9/uNJDE0fK4hhFIOxWZssE6kHksupwiU5uie8XXb6h4VHEtK
	CiibtI/R7dLBNXSA3N7cH5+XSGzlhsi7otKVLs+2o69aMAtu00/Ohb1vCWAGI6OcEwrTRz9NG9l
	ug+Hk9vu5/DDNUQ1+Dtt9ubQRJAaH6HC31jof3uMBjiVeKbb79Wo2aAu+X4dyvj9whcqSaYrU6x
	+aIClLX7l1jV0U6Kyy2JXIX0qnsT4v29t+RVG42VLtlKy90sCZFuGF2QdkA==
X-Received: by 2002:a05:6a21:9190:b0:423:693e:eea4 with SMTP id adf61e73a8af0-430df3eaf23mr147148637.43.1797895023872;
        Mon, 21 Dec 2026 15:17:03 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:17:03 -0800 (PST)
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
Subject: [PATCH bpf-next 6/6] selftests/bpf: Test ranges of callbacks, ctx fields, rodata and stack
Date: Mon, 21 Dec 2026 15:16:43 -0800
Message-ID: <20261221231643.4148390-7-priya13swarn@gmail.com>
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

For each of the previous patches, a program that reads a 64-byte (or
8- or 2-byte) table at an index that is in bounds, and a near program
whose index can be one past the end and that must stay rejected:

- verifier_iterating_callbacks.c: the bpf_loop() index with nr_loops 64
  and 65, the key of an array map with 64 and 65 entries.
- verifier_ctx_rewritten.c: pkt_type (at most 7), vlan_present (0 or 1);
  mark has no range, pkt_type may be above 1.
- verifier_const.c: a .rodata table whose entries are all below 64, and
  one whose last entry is 64.
- verifier_var_off.c: four spilled scalars below 64, and one below 128.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 .../selftests/bpf/progs/verifier_const.c      | 26 +++++++
 .../bpf/progs/verifier_ctx_rewritten.c        | 35 +++++++++
 .../bpf/progs/verifier_iterating_callbacks.c  | 72 +++++++++++++++++++
 .../selftests/bpf/progs/verifier_var_off.c    | 32 +++++++++
 4 files changed, 165 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_const.c b/tools/testing/selftests/bpf/progs/verifier_const.c
index e118dbb768b..908707b5b8d 100644
--- a/tools/testing/selftests/bpf/progs/verifier_const.c
+++ b/tools/testing/selftests/bpf/progs/verifier_const.c
@@ -95,4 +95,30 @@ int BPF_PROG(bprm, struct linux_binprm *bprm)
 	return 0;
 }
 
+const volatile __u8 entries_below_64[16] = {
+	3, 61, 4, 1, 59, 9, 2, 6, 53, 5, 8, 47, 7, 0, 33, 12
+};
+
+const volatile __u8 entry_64[16] = {
+	3, 61, 4, 1, 59, 9, 2, 6, 53, 5, 8, 47, 7, 0, 33, 64
+};
+
+__u8 table_64[64];
+
+SEC("tc/ingress")
+__description("rodata: read at a variable offset gets the range of the entries")
+__success
+int rodata_var_off_range(struct __sk_buff *skb)
+{
+	return table_64[entries_below_64[skb->len & 15]];
+}
+
+SEC("tc/ingress")
+__description("rodata: read at a variable offset, one entry too large")
+__failure __msg("invalid access to map value")
+int rodata_var_off_large_entry(struct __sk_buff *skb)
+{
+	return table_64[entry_64[skb->len & 15]];
+}
+
 char LICENSE[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c b/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
index 5feba7e1af7..8284deb55ad 100644
--- a/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
+++ b/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
@@ -57,4 +57,39 @@ int skb_merge_loads(struct __sk_buff *skb)
 }
 #endif
 
+__u8 ctx_table_8[8];
+__u8 ctx_table_2[2];
+
+SEC("tc")
+__description("ctx: pkt_type is at most 7")
+__success
+int ctx_pkt_type_range(struct __sk_buff *skb)
+{
+	return ctx_table_8[skb->pkt_type];
+}
+
+SEC("tc")
+__description("ctx: vlan_present is 0 or 1")
+__success
+int ctx_vlan_present_range(struct __sk_buff *skb)
+{
+	return ctx_table_2[skb->vlan_present];
+}
+
+SEC("tc")
+__description("ctx: mark has no range")
+__failure __msg("unbounded memory access")
+int ctx_mark_no_range(struct __sk_buff *skb)
+{
+	return ctx_table_8[skb->mark];
+}
+
+SEC("tc")
+__description("ctx: pkt_type may be above 1")
+__failure __msg("invalid access to map value")
+int ctx_pkt_type_past_table(struct __sk_buff *skb)
+{
+	return ctx_table_2[skb->pkt_type];
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c b/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c
index 45ed4487ca7..a5b8ec03200 100644
--- a/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c
+++ b/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c
@@ -956,4 +956,76 @@ int array_park_map_value(void *ctx)
 	return 0;
 }
 
+__u8 loop_table[64];
+
+static int loop_table_cb(__u64 idx, __u64 *sum)
+{
+	*sum += loop_table[idx];
+	return 0;
+}
+
+SEC("?raw_tp")
+__success
+int loop_index_below_nr_loops(void *unused)
+{
+	__u64 sum = 0;
+
+	/* bpf_loop() calls loop_table_cb() with idx 0 .. 63 */
+	bpf_loop(64, loop_table_cb, &sum, 0);
+	return sum;
+}
+
+SEC("?raw_tp")
+__failure __msg("invalid access to map value")
+int loop_index_past_table(void *unused)
+{
+	__u64 sum = 0;
+
+	/* idx 64 is past the end of loop_table */
+	bpf_loop(65, loop_table_cb, &sum, 0);
+	return sum;
+}
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 64);
+	__type(key, __u32);
+	__type(value, __u64);
+} array_64 SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 65);
+	__type(key, __u32);
+	__type(value, __u64);
+} array_65 SEC(".maps");
+
+static int key_table_cb(struct bpf_map *map, __u32 *key, __u64 *val, __u64 *sum)
+{
+	*sum += loop_table[*key];
+	return 0;
+}
+
+SEC("?raw_tp")
+__success
+int array_key_below_max_entries(void *unused)
+{
+	__u64 sum = 0;
+
+	/* the key of an array map with 64 entries is below 64 */
+	bpf_for_each_map_elem(&array_64, key_table_cb, &sum, 0);
+	return sum;
+}
+
+SEC("?raw_tp")
+__failure __msg("invalid access to map value")
+int array_key_past_table(void *unused)
+{
+	__u64 sum = 0;
+
+	/* key 64 is past the end of loop_table */
+	bpf_for_each_map_elem(&array_65, key_table_cb, &sum, 0);
+	return sum;
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_var_off.c b/tools/testing/selftests/bpf/progs/verifier_var_off.c
index bc45adafca3..f4eed5905a3 100644
--- a/tools/testing/selftests/bpf/progs/verifier_var_off.c
+++ b/tools/testing/selftests/bpf/progs/verifier_var_off.c
@@ -805,4 +805,36 @@ __naked void stack_ptr_var_off_in_loop(void)
 "	::: __clobber_all);
 }
 
+__u8 var_off_table[64];
+
+SEC("socket")
+__description("stack read at a variable offset gets the union of the spilled scalars")
+__success
+int stack_var_off_spilled_union(void *ctx)
+{
+	volatile __u64 v[4];
+	__u64 x = bpf_get_prandom_u32();
+
+	v[0] = x & 63;
+	v[1] = (x >> 6) & 63;
+	v[2] = (x >> 12) & 63;
+	v[3] = (x >> 18) & 63;
+	return var_off_table[v[bpf_get_prandom_u32() & 3]];
+}
+
+SEC("socket")
+__description("stack read at a variable offset, one spilled scalar too large")
+__failure __msg("invalid access to map value")
+int stack_var_off_spilled_large(void *ctx)
+{
+	volatile __u64 v[4];
+	__u64 x = bpf_get_prandom_u32();
+
+	v[0] = x & 63;
+	v[1] = (x >> 6) & 63;
+	v[2] = (x >> 12) & 127;
+	v[3] = (x >> 18) & 63;
+	return var_off_table[v[bpf_get_prandom_u32() & 3]];
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.0

