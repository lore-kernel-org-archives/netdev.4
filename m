Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895023;
	b=4g6zox+om/NBXhQUDjt0hVs97lUWQHtQmsNNfotPyPB4YG+z0QLx1a7Ide6dknFiwM1V
	 wRcb3lcVhRgafcU58T0COcN+t7rTgO98uY9D8VwAwebkwI77sbx33biD5IIHuG+Mdq1Gb
	 OvCVug+0yAuEDhojp5MHf8ZGZ2NBpTisYv1ESM8qnBqpoK3g1dw+3eDuPYh+XRWOlnDJU
	 T4NbaLXsZOoMK4yk+MvFSjoDSbj2wtLHVbGoi3xkz74Zfb0ylln7DTB9WH1mVBpDPAjPm
	 6o+oxl5UFqdXu2cr5G67pTmKnLZgoCSmPij90gTEaTI172eEMR2WeX2Jn27Kzl1KBng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VmgtraagAXgOYFQMl3SrIg/zxx/+sAboB6IVXCyokYQ=;
	b=eO4iFJ2yDXDIoBnwoLZxvsQx/WMLI7J3WLRPLcDXKuM9d/WrVtv5kNoa+sFr5gpOVbSp
	 qj0HiNuaWG0+ypN2ixtIUXBZn2JteB+H+53xy5PPx7H0MCn5qMtsdUnpE/9m0Z4FsrWhe
	 +tAI/q0peihGf7sN8Pc3KhLNPMk9pqCJbytkbeTtLkwiMMIv57oo2sP6ZGIZCSQ3ew00p
	 TiGoyuF0IDUzWIBjs85R0TCsqMC+aSeoGUuU4eeyq83Cdw41ZkC4Y60NzOSVf8INfmsBy
	 G/gBbC5S616kwQJDg1TQ/0EIN934Pcv2xa9mwlrdWW5Bk4n38vAvkbt2zbJ+87kFw9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBmY4pJl;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F84606A6B9
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F84606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBmY4pJl
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso84920a12.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895023; x=1798499823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmgtraagAXgOYFQMl3SrIg/zxx/+sAboB6IVXCyokYQ=;
        b=nBmY4pJllvsXTlXp+QqpYN+Mmbono3lU0fkjABtD//1cyRgF7i1ntVlHMjvXxM04fc
         L2jE98F45/nYGgckbEGepOsdS/I/nsi5VkrQuTVbwml4KmvEYuETwDtPkVCO2sWgRO2N
         yTD8TR2qKTt9BryJCF3VkHduWDEfU8WQhPvbdvbPNvZYpjy69ytRec8u8tUyHOYGraN7
         qdomseg3gpIoBK1njDzgIp3bfGj1vsD8wlFppmM6KD37NE96s8pH2esc1zXtYyG4AGgO
         VPaWAYJfxTvKVO8OTNqxDuAGJMZugYjNxGUuCfh8cAv/wdVYnPQY50rvzJ/5kQttjo7g
         sNWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895023; x=1798499823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VmgtraagAXgOYFQMl3SrIg/zxx/+sAboB6IVXCyokYQ=;
        b=yWNzmCKhTngzueiOtVdKwjVD3nqWrILYzPle2/JsiAVGs1NCjAQ77ByZjHwPnuPcIa
         l8IOZuMyKIkUtTCdLF9G3/AMpUI2Cm9cRYfkEA/pvbDKLF1X6jRmUTABUOmi0dSNKoFE
         q8Z7iPxzRstLUCGdXSYSq3FX6/HZgMdqKEwQf2E9FK4HJoeHHigsaaZvWNEFbi9LjeY/
         D91iLPike0x/ixczXnlINEym89T+XbO5HkBBwFmvPRTaBfevp7AHNBKOyRMB2QGrnDa+
         P0oowDyCHR/6X3/sL1DaloBwFk89BHbCCDbaj2n27UDfeP3OU4cRqOl4mc6eEarSgVnX
         E+sw==
X-Forwarded-Encrypted: i=1; AL+hErGYeQ2w2gUXW6duQ4h3ZsIYj9BSNfUc8fR1vyszVeNECLn3LSWNgmP4MYAfvI2Z/CACMm6a6QU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwpAr/6gXLSwH5vjyWc5kmnqWaEtbtY3/lysLbykrpzKgp7kwL
	T/JeqNjzQl5FP5iCD841en2WJy1F1L4MAoEucCBpriw1UJsllHU2NCCooLye1bsx
X-Gm-Gg: AZFdTZeWDRfHS0TAQPBlUvRhIbIpp//AtYLcGMBY4CoyziBKbtXEbcAEEfh3ZmAK3RU
	k248dSgjLKrWCVbooCLyn0YEI8B8KtwkRXLV4MMmdWdcR0pTUoCi3+x32xj16Ux6VG0j0nP5qQX
	ivsDy7Tpoh/LNd7vzld7liPQNepjBJKnbbYUvWk4o5W2coiKC2MWg6qTZu3ebvoktGE8YlYppfE
	ZaUVcsHbcZXqNxsnJ85jg/7dae9NylgbeGu/htylgeWpzy/Yacm6TGaN19km8iE6o1d7LRXkB1N
	ly4flCNuQVMZgiMElK+H2SSxgEfFl6i/W3H94FjzJ0zopYDbtn+iNiYSVWmf6o3FblOrzqUO3/K
	/GsoaRGphEVHi0JrPEN/jFkDwLDjsHT3nRqdODvkVXL6vz11qQ2YEW4hGf43bHthq9tapYgGmw4
	Yj18rUm6Sr1DsLlMf0S1xLBqFguOALBAnBnIg+BPVna75kIonxSXX52h8BVZDv0o736TSuMY9Tt
	qf9cWfA4Y0eAtM8VFW9EwEto6S9jvk3ktal/ADd7dTCZ3dyS2QMQV4NX6SC9lUSUieOo90zVU/J
	yGKS00J+ll4tnrpikqyZJAKf4l31c0v5I5cxm25KzF+7215DQ0ZE55y4WMx83egPP8BkzpS7mMw
	GrRm/pBKXytcyvjtoBOuHua0muAljIx8bBYWEjVEm8wLbmIePxPz1WttjOw==
X-Received: by 2002:a05:6300:218f:b0:42d:171f:6b15 with SMTP id adf61e73a8af0-430dd41b7b3mr207586637.38.1797895022862;
        Mon, 21 Dec 2026 15:17:02 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.17.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:17:02 -0800 (PST)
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
Subject: [PATCH bpf-next 5/6] bpf: Give the union of spilled scalars to a stack read at a variable offset
Date: Mon, 21 Dec 2026 15:16:42 -0800
Message-ID: <20261221231643.4148390-6-priya13swarn@gmail.com>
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

A read from the stack at a variable offset gets an unknown value, unless
every byte it may read is zero. When every value stored there is a
bounded scalar, the read is rejected later:

  volatile u64 v[4];
  v[0] = x & 63; ... v[3] = (x >> 18) & 63;  *(u64 *)(r10 - 32) = r1 ...
  return table[v[y & 3]];                     r2 += r10
                                              r1 = *(u64 *)(r2 - 32)

When the read is 8 bytes and every offset it may have is the start of a
slot that holds an 8-byte spilled scalar, give the register the union of
those scalars, with scalar_union().

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 49 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index bdc4fc45ce3..8281db139f3 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -4276,6 +4276,51 @@ static void mark_reg_stack_read(struct bpf_verifier_env *env,
 	}
 }
 
+/* An 8-byte read at a variable offset where every offset the pointer may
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
+	for (o = reg_smin(reg); o <= reg_smax(reg); o++) {
+		struct bpf_stack_state *ss;
+		int slot;
+
+		if (!tnum_in(reg->var_off, tnum_const(o)))
+			continue;
+		if ((o + off) % BPF_REG_SIZE)
+			return false;
+		slot = -(o + off) - 1;
+		ss = bpf_stack_slot(ptr_state, slot / BPF_REG_SIZE);
+		if (!bpf_is_spilled_scalar_reg(ss) ||
+		    bpf_spill_size(ss) != BPF_REG_SIZE)
+			return false;
+		if (found) {
+			scalar_union(&acc, scalar_of(&ss->spilled_ptr));
+		} else {
+			acc = *scalar_of(&ss->spilled_ptr);
+			found = true;
+		}
+	}
+	if (!found)
+		return false;
+	bpf_mark_reg_unknown(dst);
+	*scalar_of(dst) = acc;
+	reg_bounds_sync(dst);
+	return true;
+}
+
 static void bpf_diag_stack_read_invalid(struct bpf_verifier_env *env, int off, int i, int size,
 					enum bpf_stack_slot_type type)
 {
@@ -4503,6 +4548,10 @@ static int check_stack_read_var_off(struct bpf_verifier_env *env, struct bpf_reg
 	if (err)
 		return err;
 
+	if (size == BPF_REG_SIZE &&
+	    mark_stack_read_union(env, ptr_state, reg, off, dst_regno))
+		return 0;
+
 	min_off = reg_smin(reg) + off;
 	max_off = reg_smax(reg) + off;
 	mark_reg_stack_read(env, ptr_state, min_off, max_off + size, dst_regno);
-- 
2.53.0

