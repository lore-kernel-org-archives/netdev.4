Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904506;
	b=k5Flo7dwTKxRD7DygXHZMf5cZwB/k27/p2LeI3lojSAe5RnLIP4v2ThI04iUqMjS/2dH
	 pwrbc2scRBMdPVPTdpbO0/+fHVJsz01odLvvnvVYJur9OVJss9Ij0tZ3amzI9xaoCcLzo
	 sumsVHkhS8U7ACtrcBo131hJEJmps1ylIQdC/fF0NjlqiuiJDYhKlA8V4Oq31496uiYFS
	 yvVMoj1uw6jOxl0IJyKYqD/rMQcrejDTUCB34uO8Reu5JBULwR1Oev9B8kdZyECqroyuY
	 erOSSJCgxWXrTWByP4Nib2ZBh5Ku0qXWnJB4E1WYnCrkBEsU+EzuWU+MH0Vy4azgRhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=inO/qfsMHnI1xYWWvP9TW9Ik4ShYbCUCA4pYhtLMl00=;
	b=ziRkV2PhKlAkHA9m8+B09XUZu43pnLXJHv9IebzKKqqwrOtnU/hBpMBu0hb1z94d8PUl
	 T0DEZQLeg6xxnLRseyWgbjz16XMJHMhpqlcg51spa3AO92Tb5ECvlj+0EDhJ3WarmmBWd
	 SJzS0QdlVotvEmokdH6C8WKY6+Za9jXFJt01b/3uhGrh9aC8t2cHTz3YwMdLNjfF2VcLh
	 XGEeTqvJdR3lkRohgSZ2pkqPsT17h4wCEQm6MpWcV1VTMOHMeDRj+CjH4mLDyChFU6TwP
	 8XHDZIONUMiojE32tkphkqXHODrncQihv2golEmpDST+jG1nFEcUzD/ddkJCGmG1ZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3asG45u;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3416B606A683
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3416B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3asG45u
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f776e574d7so27665ad.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904505; x=1798509305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inO/qfsMHnI1xYWWvP9TW9Ik4ShYbCUCA4pYhtLMl00=;
        b=u3asG45uf1kYR5AtxHYGK3K8RgLLmRfWvRLQQbZXXRjt6T9gA+JbmQEOr5Dnrm4YNz
         DptNppb7W38pUG7Ag2Mw0kj0+U9v64ZQAu9uZmkUeSCA6qjJ8gKretNnIlKnOpSNg5Va
         Ns81pZD3dY42/bxnRaFN9W1qATKMup/fzhTEV019LV/XnoZR5M2haXVi4FlNTN/KOsiM
         NwTtwEwCB5CWK3MZ2jxcrCdKp1urPpiYgqs2Wnr0UJkhmkEn1VnaSCAwDKVkmkvR7fCx
         ZJqWrMxavaFaxnVf5mNW+K8b6HLghOp8ChnX2T4EtM6QBpTQ3+qciqNi1x3ViIyRWIpC
         ia+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904505; x=1798509305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=inO/qfsMHnI1xYWWvP9TW9Ik4ShYbCUCA4pYhtLMl00=;
        b=v8cy/0BsS6dSsA797zHFLVJ2mhTUNGLQCVnZJwBE/ALzo18bQPl6TbBW11F9wNipvg
         aJNjcRMdQw4PCnkrkcd/x/ps49zWC3xfdXuZdvPJ3AjcnDLlkI3D46Cgr902ZVriXCam
         BlOzTd079dBkunNFtiYIYotumip5b+IYvP0ydoB8X4JJxkOzEPnj24nzVaaOHrPZ8gqc
         l2uW/d+5KMVYguXjFdRhDjoTwHVLSU2v7Wj3ojggE3kjT5AOBS6xc2htQhqf1DFtOuRT
         l9vzssyGSNrpjPVTsZKr6hii/75yxB+vGi/FQH7Oz/XS8sed652PgAEN+2WZp8hL/Q17
         KE4Q==
X-Forwarded-Encrypted: i=1; AL+hErF5kITIUqi5lXh9DKF175oa+kw2pBLCznRUOkN2vPU/qztQG+GKC8Ht8T0pTgt0Oh0otEzY/s8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4lYda6lD052xKQwvbQvR985ogL9F+t/HCwjFLOfgdhyYumnlR
	MHS5iG7hh37FqnCYIJaPAyud44OOza8bvNuTNSZRolPG+KVoyT669Ppd
X-Gm-Gg: AZFdTZdCRBHlB3lsQWluuXP93x1zJ5Fa25WPmUsFSPJKeZ+aSMR8N6eSxUA1nUEnKsB
	flpMrHW5lbAU3P+968AhyYNV00hHL39pCoN9tGGm6O19POxLsHngMHbnWRORXzFWR6mT5QpiQV6
	hB5F4o6J0dMkgNSbjd/+E2W/SDYHzik5uzMJ9yg3hCcjlGHqjfv6XKgEUsTRsYM5UQKlE/ggWBN
	J78WDGqMMEu1iV7fhvduZAqSxyf45AcRXXqHTB9U4/ZaEc+n71W15yOGM3JicmBgfaUFB1gNoiE
	HQcqLFTLpN7DEBPEqbxxJyHlOZlV3R89Nac5b9g3//1ZC20/3XnlC4GogdGylcUCA6q0fzjxVbk
	M9D5gFK6sMBsNQmbE9ubCccFDFeh+U+whi4G77TjO/EcpMxxnthJsxI6c359/3v/FQc4cjnoYyc
	OwlRiQTuoZuqXUKwr7C+CjdLpbF2IYR4YGiWeVl5dTOeG8AwAJMN9c/pKd4smMP65WNYstVOsuv
	ofe8awAQsNYurk48DUJVDdTPsri4jfcC5LQzJJveAKxwQFVe5yj9fLO5IfRNbohl/x2pSbYRQCz
	otkBowl/pUqgdlYkz72tjWNirTNk/LTcO9IootgZGHo8LcC5YXFI0/FJVLB/5lbXp1UlmzBmHF+
	YoREUrORTGeOtNtmV7DY77jb8L7+vAlGRz0D97IPvgiL5ZWybmVBJSpIwjP4=
X-Received: by 2002:a17:903:40d1:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f771d4aa44mr4006055ad.7.1797904505522;
        Mon, 21 Dec 2026 17:55:05 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:05 -0800 (PST)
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
Subject: [PATCH bpf-next v2 1/6] bpf: Bound the index that bpf_loop() passes to its callback
Date: Mon, 21 Dec 2026 17:54:12 -0800
Message-ID: <20261222015417.4167978-2-priya13swarn@gmail.com>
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

bpf_loop(nr_loops, cb, ctx, 0) calls cb with index 0 .. nr_loops - 1, and
not at all when nr_loops > BPF_MAX_LOOPS. The verifier gives the index an
unknown value, so a callback that uses it to index an array is rejected:

  u8 table[64];
  static int cb(u64 i, u64 *sum)
  {
          *sum += table[i];                 r1 += r2 /* r1 = &table */
          return 0;                         w1 = *(u8 *)(r1 + 0)
  }
  ...
  bpf_loop(64, cb, &sum, 0);

The read of table[i] is rejected: i is unbounded.

Give the index the range [0, min(umax32(nr_loops), BPF_MAX_LOOPS) - 1].
The bound holds for every call, so it holds for the state the callback is
verified with, however the calls are joined.

A mispredicted loop exit may still call the callback with index
nr_loops, and neither bpf_loop() nor its inlined form has a barrier
there. So the index gets the range only with bypass_spec_v1.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab..5a6960be605 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12968,11 +12968,25 @@ static int set_loop_callback_state(struct bpf_verifier_env *env,
 				   struct bpf_func_state *callee,
 				   int insn_idx)
 {
+	struct bpf_reg_state *index = &callee->regs[BPF_REG_1];
+	u32 max_loops;
+
 	/* bpf_loop(u32 nr_loops, void *callback_fn, void *callback_ctx,
 	 *	    u64 flags);
 	 * callback_fn(u64 index, void *callback_ctx);
+	 *
+	 * bpf_loop() passes index 0 .. nr_loops - 1, and makes no call
+	 * when nr_loops > BPF_MAX_LOOPS. A mispredicted loop exit may still
+	 * call the callback with index nr_loops: bound the index only when
+	 * Spectre v1 need not be mitigated.
 	 */
-	callee->regs[BPF_REG_1].type = SCALAR_VALUE;
+	max_loops = min_t(u32, reg_u32_max(&caller->regs[BPF_REG_1]), BPF_MAX_LOOPS);
+	bpf_mark_reg_unknown(index);
+	if (max_loops && env->bypass_spec_v1) {
+		reg_set_urange64(index, 0, max_loops - 1);
+		reg_set_urange32(index, 0, max_loops - 1);
+		reg_bounds_sync(index);
+	}
 	callee->regs[BPF_REG_2] = caller->regs[BPF_REG_3];
 
 	callee->in_callback_fn = true;
-- 
2.53.0

