Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904511;
	b=C6c+3XbZgZF7mhNnGuyhTLWwToYM99H2k+b7Cl9BSpJXGDhGCXo0ZBdgKs0xVB9IiDFu
	 +apCGUhDIwaCJUYT8KNFmyXa91xi98nYbXSkbZ6annJKShHGps2HW0ZQvsFH5pu6JON7R
	 kW2jTovyrOWEsxYN9H8hzy2nL0q/fedFGDpSL5vkw3Hw6DaDjQQSuBB7dKXMtyRwqEygb
	 iTFNQGHxHdcvjePYIBGhwoQWik1fd/iqR8R+gq22WgAMXE2d6pndBupqTtw//PRLnHnah
	 nCV6fIvM7dGAlaN/LqMFsJwwslAjvAbS+ofympcPHcgJ9lXkzHS74I4c4BFgnJRssmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K7O3+t4DeN4heYpn0H4iIoMW7A7HPFZGN5jEaTnYf5M=;
	b=dO2ha9GrRR20k4ajnaRcDRWhEtG0JGmB8Z3MSazgoK9X8c9MG5NeAXZjYG1X6xmhMik1
	 qZO6PwRdH5X7OmCd+uuVnutWAnfkR2X91wyzWYsf0KQ1HtPxy3CJVEISNyPE9e0UYzr46
	 6nYqmBqwhdSmf9wSb3kGpEQw3zp998GaVYt2oEp0Wht5LsL2B4e8wvlz7I6N+HsWpzfNB
	 z0VV7ifljeWb92WCVg+ANFj7Yb3x+EhtqBiKzzGLnkzyM43mxqyJlUP5W7L+I6GsOFB7n
	 zc23ElFSJMLqHH6iIRSP4g+8pfWBCNBZ+iViL5AopxXomWHCFaH8C1OzfMjk29/wCXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ob6kzIzo;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02425606A687
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02425606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ob6kzIzo
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f3f8e00920so1892095ad.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904510; x=1798509310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7O3+t4DeN4heYpn0H4iIoMW7A7HPFZGN5jEaTnYf5M=;
        b=ob6kzIzoZH4pXxcTsaz0+fhpo37iFEmH5kxRtE+HKStrAFyuqZh+nMprTquUuk7+8R
         rgJNixfzjYpkq3chtC6Z8c9VQmgZVebULFObuHZ65o24B7iW1xgCJcJ+vzarxT5jNf12
         CBSyg2r8O1bX6zYA4/6SCq1+87WSfir4ZekIU1q7PLlMOY2Wa85J9NBWylkF1fz1EoEN
         SQdW20P0R/gx/otKbthVLqiO+purbw+B0zRvyiEifVRmxjNWJ5HFQ7P3UvsA3RAagn5h
         EvgPAJ982H1ndzjaXwcTPYIOD36P00Ao2GzAUEH9GDv1DYkFA/NI35VM0TdUDcmGeIoD
         ZdKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904510; x=1798509310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7O3+t4DeN4heYpn0H4iIoMW7A7HPFZGN5jEaTnYf5M=;
        b=aBSF2ppbDtXXXb32VjRdNHCnUuvg2KeMJOHnDiL8T+6NWZXrNojuDZaFoj4bHKqajv
         UtJnXXgVdChLwM7spQhPJUGg4Q7Clsxu5Z44fOZIgRAZw4kFI1UNwQCS4dVWj+W4ttpU
         N6zH8s3MFvLfUgTEgr+JvFH83udyqBxCmXpyHLutev07fYjAY+c9aG5cHGPtmvhAzYu8
         m7yTSoRDlzWiXdDiA77neFwWgbF/Oc3XsnCVBEGC03VkNKaF2Y3A0yMrep9YNhMRvyob
         HoNsRvvjnnubNfa1yvptLxeUYsH/ooql5TMzzzGFuZyr34P+SE7sIF8YhVxfhocX3uco
         NHdA==
X-Forwarded-Encrypted: i=1; AL+hErGCrw8PJZpWprGnNwsGznDAFtoGsZVzKXbiDHO0DkzxbrnAwjDJBaJNo1Gcwf1La0Ju3B563wY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0Q5avx9XA199hahZw7pALr+Zfb7xlyQlpPji0riD1y9I2AgiG
	PCC4uG3RIXwAsMSLP/Dc1S88eGRVgG2DAIA8Szy/txkNFl0raNhKQb4L
X-Gm-Gg: AZFdTZet9WQod+tUbAjtQA/hpxGbBwfNoQcT+w/9KFR5x5XosaMcQpRwKPEJDzPR3oh
	L9LQXZtMDlKlKbbHXXTj0Lnia01BZafyk2Opr/x9muh+DLODXrOPzLYKHRZD+tGYaIxBSJfPuwT
	aGqNJ4oNGefSU9PKb4q6rXK90HfypGCzrA4Iyt2H6/DNNbPgWC80Ucphu6076YfFZZcibzyT681
	3SOSivrlzVYJ1VGfEfxYCTcgunhjgc2T93P5kGN7jnmh5JTiZQ3eNlXMxxdOcKcrjTX6yvn+OnS
	peKZRHCmkgMOYYUz/yq7o4IaqV6JRYPMoczTBwy+wSLxtO3dQSdqBR2Z+XX1gL2AF2LdCWRZkse
	Tmj8ZYzdFB3rIIQw3Dv3f23hqLqabvOHFDlPAIAHyG40Qxir8Bibvskltt0lo/iFFM7sI9e2XpV
	D/dSe0kJOwXX9ADG8fJNolpw++ctIXIsPIbwC9oteULtnIGDrruOrhukg0m8bE4iQEN/wZ9J149
	dww3wEblIq0wmZsnoOjaMuhaijV+0pik7GRlkVjV7ekrxUPKB07VQrOi3U2xdbBm/T4+8XXiWnR
	4x5gmvMTIerc+xRLqRyjq0rb5oaPet9T8aG+jg+AFF1faVetPHb63tarJv0vHTMUX7os45Fib9u
	esWHLQxzMQA8WWYh4DhKEmDn6MUmr7/krEtwB4hFGZKFlPdsWQrtjCn7U+GUXgXsa8EvEoZ9k28
	gjZHA=
X-Received: by 2002:a17:903:244e:b0:2f7:3899:2b6d with SMTP id d9443c01a7336-2f765a043e9mr11867295ad.38.1797904510272;
        Mon, 21 Dec 2026 17:55:10 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:09 -0800 (PST)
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
Subject: [PATCH bpf-next v2 5/6] bpf: Give the union of spilled scalars to a stack read at a variable offset
Date: Mon, 21 Dec 2026 17:54:16 -0800
Message-ID: <20261222015417.4167978-6-priya13swarn@gmail.com>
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

A read from the stack at a variable offset gets an unknown value, unless
every byte it may read is zero. When every value stored there is a
bounded scalar, the read is rejected later:

  volatile u64 v[4];
  v[0] = x & 63; ... v[3] = (x >> 18) & 63;  *(u64 *)(r10 - 32) = r1 ...
  return table[v[y & 3]];                     r2 += r10
                                              r1 = *(u64 *)(r2 - 32)

When the read is 8 bytes and every offset it may have is the start of a
slot that holds an 8-byte spilled scalar, give the register the union of
those scalars, with scalar_union(). The result is from_unproven if any of
them is, and has not grown at a loop header yet. The scan over the
offsets is charged to the verifier's cost.

A stack pointer has a variable offset only with bypass_spec_v1 (see
sanitize_check_bounds()), so Spectre v1 needs nothing more here.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 62 ++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 59 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 1530c5fa113..a2ba61018ec 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -4276,6 +4276,56 @@ static void mark_reg_stack_read(struct bpf_verifier_env *env,
 	}
 }
 
+/*
+ * An 8-byte read at a variable offset where every offset the pointer may
+ * have is the start of a slot that holds an 8-byte spilled scalar reads
+ * one of those scalars: give the register their union.
+ * Example: every v[k] of a u64 v[8] on the stack holds a number below 64,
+ * so v[y & 7] does too.
+ */
+static bool mark_stack_read_union(struct bpf_verifier_env *env,
+				  struct bpf_func_state *ptr_state,
+				  const struct bpf_reg_state *reg, int off,
+				  int dst_regno)
+{
+	struct bpf_verifier_state *vstate = env->cur_state;
+	struct bpf_reg_state *dst = &vstate->frame[vstate->curframe]->regs[dst_regno];
+	struct scalar acc;
+	bool found = false;
+	s64 o;
+
+	bpf_add_cost(env, reg_smax(reg) - reg_smin(reg) + 1, BPF_COST_SCAN);
+	for (o = reg_smin(reg); o <= reg_smax(reg); o++) {
+		struct bpf_stack_state *ss;
+		int slot;
+
+		if (!tnum_in(reg->var_off, tnum_const(o)))
+			continue;
+		if ((o + off) % BPF_REG_SIZE)
+			return false;
+		slot = -(o + off) - 1;
+		mark_stack_slot_scratched(env, slot / BPF_REG_SIZE);
+		ss = bpf_stack_slot(ptr_state, slot / BPF_REG_SIZE);
+		if (!bpf_is_spilled_scalar_reg(ss) ||
+		    bpf_spill_size(ss) != BPF_REG_SIZE)
+			return false;
+		if (found) {
+			scalar_union(&acc, scalar_of(&ss->spilled_ptr));
+			acc.from_unproven |= scalar_of(&ss->spilled_ptr)->from_unproven;
+		} else {
+			acc = *scalar_of(&ss->spilled_ptr);
+			found = true;
+		}
+	}
+	if (!found)
+		return false;
+	acc.grew_once = false;
+	bpf_mark_reg_unknown(dst);
+	*scalar_of(dst) = acc;
+	reg_bounds_sync(dst);
+	return true;
+}
+
 static void bpf_diag_stack_read_invalid(struct bpf_verifier_env *env, int off, int i, int size,
 					enum bpf_stack_slot_type type)
 {
@@ -4484,9 +4534,10 @@ static struct bpf_reg_state *reg_state(struct bpf_verifier_env *env, int regno)
  * 'size' is assumed to be <= reg size and the access is assumed to be aligned.
  *
  * As opposed to check_stack_read_fixed_off, this function doesn't deal with
- * filling registers (i.e. reads of spilled register cannot be detected when
- * the offset is not fixed). We conservatively mark 'dst_regno' as containing
- * SCALAR_VALUE. A fixed offset gets here only for a part of a spilled
+ * filling registers, except for an 8-byte read where every offset is the
+ * start of an 8-byte spilled scalar, which gets their union, see
+ * mark_stack_read_union(). Otherwise we conservatively mark 'dst_regno' as
+ * containing SCALAR_VALUE. A fixed offset gets here only for a part of a spilled
  * pointer, see check_stack_read().
  */
 static int check_stack_read_var_off(struct bpf_verifier_env *env, struct bpf_reg_state *reg,
@@ -4503,6 +4554,11 @@ static int check_stack_read_var_off(struct bpf_verifier_env *env, struct bpf_reg
 	if (err)
 		return err;
 
+	/* A variable offset needs bypass_spec_v1, see sanitize_check_bounds() */
+	if (size == BPF_REG_SIZE &&
+	    mark_stack_read_union(env, ptr_state, reg, off, dst_regno))
+		return 0;
+
 	min_off = reg_smin(reg) + off;
 	max_off = reg_smax(reg) + off;
 	mark_reg_stack_read(env, ptr_state, min_off, max_off + size, dst_regno);
-- 
2.53.0

