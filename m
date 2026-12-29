Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546087;
	b=xCnTh95WnqxSw5Mfcrg8ZGhSxQkPraWlJeWy6Brq8/czTEBv5cQW3qIz8mkuPU8ODquG
	 4eHqV6LmUPFCACJViSfySthP3KOvHt77uYRB+QlROuM7/MmwiWtZmXUZflAnuBoVFeK4g
	 hWCiHYmC4LTxa4daCOybDlg+7kTcME5OaRBSNuV7C2aNdYUxNV7Z3Tl2yYewRFVf1LL5v
	 c5W7nowYmZ5YNr0gOdhW97Eti8WVfY6UX9iTL7Q/HnpvfjD5COEc5VXI4z4avWAy90oER
	 pVeCmCRRtl04eYpzorEOL2v05KajaRxmAHSSe0otMSRNObVM0aEKDkH8nGPi015OY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VagU5hPKJmpi5Pa1Vv/YrL4Ncg54lgYD6y0scX2Gt2g=;
	b=AUJW8ccQLU6KEZf9g7U92Ls142ApeagNgQz5l45LqT3Cw2dlX14nL3+a0AUBdRxlBGM+
	 56d5VkxU9RRbUKwrctqkNx0G+2i8flG6hdyX/RsHZgpX7Yyh5hTedK6hXn0HDT15m4wdo
	 rIkULUcvpueluieNzc3dJCqOQuFKFuJGe7um304ldwZKOyUK/bCWjUXHZ3khapURoJ32a
	 wRk7voDMhlRyHDM4az8xupSEAxo7fdxIEC9Dmtk9+triVtg8q6oUn0zL5Z3wFNy1xr352
	 En74AiUhhNwn1zW1WEEMjN8s83UllDXR6tEoxFKgl4plnknLrIOa8keoUxo0cFZajFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="frGB/Aio";
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BFA606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7BFA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frGB/Aio
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c59fa9b695aso853026666b.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 04:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546085; x=1799150885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VagU5hPKJmpi5Pa1Vv/YrL4Ncg54lgYD6y0scX2Gt2g=;
        b=frGB/AioUP12pJXRt1XxFwPu5KknfAE6wwLfnj63Cxa/RURNmIIgT9mdlP/5zqqRim
         R+JusbXwIivddRFS3s0x4elJU/+2ArakGFIB/ApwZ5uekMMwM7lIJ3n5+2okKPb5rslk
         1pIE2BABitCejVlQFc6qCk+iibhz7HyCd4VyLkLfa15a3ZJSb7Mh3RzbVlP6vXPIGAlN
         0ggAw41PHTHu84PixJ/XXjZKaOSTWQAauSL5/dvc1WiM89C5hblSd81pn2lO1Ek7wX8A
         ZKw7De1GXWwM+gx6+KZBqb1mBKY89dAseFybP2GoODvqgdgtJnATj8xxGBQnfpRv2mG4
         IEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546085; x=1799150885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VagU5hPKJmpi5Pa1Vv/YrL4Ncg54lgYD6y0scX2Gt2g=;
        b=UBL8uQ3zHTbEKrnklFqCHzz0oAgq54Dsg1yrQtCxN5NcaAEGTnLuJzip1flL0AZFRL
         U78i2R4JkCehMwv4ycUSA39lcjAMlM1Hfzq1m4XgZmIm9hurjAFty0ivoCTJA21mmQ4v
         nj+jK0pUfcEa3y3yPCZTOiba2PL0fJdgVqQCTPbPkOzPy06C+MeiN3wOAttl4uSSjVc3
         zX/9hVG0k29acMJtLdHR2BUr7BpaTKa2CgWVgdSr/Ktev0F+3QW3oD7+R/3/Abnkn62s
         TuLd1x6Q4j8L71cYtwn+ogE56HUTX7Wj+JuKphkXssPtYakg8iTEWVg5rFFVPL0PW3RY
         azFQ==
X-Forwarded-Encrypted: i=1; AL+hErFTQGRe4+yruW4MLxTaY4iEdaWTR1Ax+z80UznMVNuS638cnf19NzEQv46gNdlgdON2eDppQD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSkozj96qDTWtijOPzPa1wouN1as3C1x5LpmiTgR6SHf4y5+K5
	Zy/ZMrm8ybFN97hK9/FlGwONkG5Q3VWrZR6vYa9tB16wJAa7zZCDCIzUbNHIiyrAcM8=
X-Gm-Gg: AZFdTZdIhjRYKaA4o0Mme8dDCYGZYemg0+4+BK87eCB6QYbXPKhVwB8nQ3AEgfDKJmU
	vqNzCujUuIC+DnGfIkxdtDr/Wbz4tvJaX54WgudDo8nQpEhGP5qv1m3Jykj+uxtVDIUtFfQw6se
	ug1nSuOMUn9gmMIccm+6PjO2LowxNB3L7G6Cf/HxpReFn8TBm9Vc+ZRDM21cyT7L4NMn4McnEQe
	wibIsPr6XjmT2hxoTmnsbDjny7KFnkhq7bjUFgd377R22wbYImHJDh1ewaz4aH5msWFiMC0oalV
	4Zw5kETFE27ZQ62fyrXaDHbYq4/LnANRvfPAOUKogKl5Axg+DHMqHF8pPbwrI49weDBfBiUlnRR
	MrqJFpobXNuC71bqZ1Nkn0cwRaxhLt9ApW6skIRNtFspvmG4JTNk8rEZc28ifIispItYJCzrPnD
	mizNEkV7JKij4WBJHp9dzLupfIF1rFuT2u7Mz7v29ziFCfG+qWBngBkbDGC1YJwx+wkq3X4n16h
	YYYK7nl3+Ofrg48zHBhxJ3ep6V8M/QQeaulgSU6K1CrmYcRKRJL3W8wvt1EDOvv9OFiWFNR+ZWK
	xHc68bPbYJu2J2HNnW7S6Jb/5SQ2sA2HXjSWH/DD8HSeybvU2oDucBE2aruG81lrO0poAZ3B64l
	83YAYUzzjmDwEXqh/0YjkEhb7RsIufplHMYosEPNU1EYLKJLv5uvZlujwyATivoTvLanHCGD4NS
	sTGwT9rGy2aKtps4CWgBVXjB1VTXewkD/97r3tMI9U
X-Received: by 2002:a17:907:3d55:b0:c52:490d:70e0 with SMTP id a640c23a62f3a-c59ea80ee3cmr1261498066b.37.1798546084860;
        Tue, 29 Dec 2026 04:08:04 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f4116b2sm305632966b.69.2026.12.29.04.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:08:04 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	netdev@vger.kernel.org,
	linux@armlinux.org.uk,
	puranjay@kernel.org,
	illusionist.neo@gmail.com,
	ast@kernel.org,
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
	stable@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] bpf, arm32: Mask the shift count for register shifts
Date: Tue, 29 Dec 2026 15:07:58 +0300
Message-Id: <20261229120758.854973-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The ARM shift instructions take the count from Rs[7:0], so a count of 32
shifts everything out and a count of 64 shifts by 64, while BPF requires
the count to be masked with 31 for 32-bit and with 63 for 64-bit
operations. The JIT passes the count through unmasked, so the result
differs from the interpreter.

For example, with the classic socket filter

    ldi #1
    ldx #32
    lsh x
    ret a

the interpreter returns 1 and the JIT returns 0. The filter was attached
as uid 65534, so attaching it needs no privileges. ARSH leaks the sign
bit instead: 0x80000000 arsh 32 gives 0x80000000 in the interpreter and
0xffffffff on the JIT.

The upper half of a 32-bit result is already correct, bpf_jit_needs_zext()
is true and the verifier inserts the zero extension, so this is a wrong
value and not an out-of-bounds access.

Mask the count with 31 in the 32-bit path and with 63 in the 64-bit
helpers.

The mask is applied at the call sites because emit_alu_r() is also used
for the 64-bit ALU operations, so it cannot tell a 32-bit shift from a
64-bit one.

The same bug exists on powerpc64 and powerpc32; fixes for both are on the
list:

https://lore.kernel.org/bpf/20261228182723.664809-1-utkuerol71@gmail.com/
https://lore.kernel.org/bpf/20261229001500.742424-1-utkuerol71@gmail.com/

This was found by differential testing of the JIT against the interpreter
after the same problem was found on powerpc32 and powerpc64, and fixed
with the assistance of an AI coding tool (Claude Code). Tested under
qemu-system-arm with BPF_JIT=y and BPF_JIT_ALWAYS_ON=n, over three boots
each. On a battery of 1152 32-bit ALU programs, 31 differed before and
none after. On 6075 programs with 64-bit shifts by register, 954 differed
before and none after.

Fixes: 39c13c204bb1 ("arm: eBPF JIT compiler")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/arm/net/bpf_jit_32.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
index 16ae9c435c61..72bf82fa9ab1 100644
--- a/arch/arm/net/bpf_jit_32.c
+++ b/arch/arm/net/bpf_jit_32.c
@@ -829,6 +829,13 @@ static inline void emit_a32_alu_r64(const bool is64, const s8 dst[],
 
 		rs = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 
+		/* Rs[7:0] is the shift count, BPF requires count & 31 */
+		if (BPF_OP(op) == BPF_LSH || BPF_OP(op) == BPF_RSH ||
+		    BPF_OP(op) == BPF_ARSH) {
+			emit(ARM_AND_I(tmp2[0], rs, 0x1f), ctx);
+			rs = tmp2[0];
+		}
+
 		/* ALU operation */
 		emit_alu_r(rd[1], rs, true, false, op, ctx);
 		if (!ctx->prog->aux->verifier_zext)
@@ -984,6 +991,12 @@ static inline void emit_a32_lsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	if (rt != tmp2[1])
+		emit(ARM_MOV_R(tmp2[1], rt), ctx);
+	emit(ARM_AND_I(tmp2[1], tmp2[1], 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do LSH operation */
 	emit(ARM_SUB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_RSB_I(tmp2[0], rt, 32), ctx);
@@ -1008,6 +1021,12 @@ static inline void emit_a32_arsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	if (rt != tmp2[1])
+		emit(ARM_MOV_R(tmp2[1], rt), ctx);
+	emit(ARM_AND_I(tmp2[1], tmp2[1], 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do the ARSH operation */
 	emit(ARM_RSB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_SUBS_I(tmp2[0], rt, 32), ctx);
@@ -1033,6 +1052,12 @@ static inline void emit_a32_rsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	if (rt != tmp2[1])
+		emit(ARM_MOV_R(tmp2[1], rt), ctx);
+	emit(ARM_AND_I(tmp2[1], tmp2[1], 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do RSH operation */
 	emit(ARM_RSB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_SUBS_I(tmp2[0], rt, 32), ctx);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.34.1

