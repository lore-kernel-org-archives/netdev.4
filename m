Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895020;
	b=qgRU33aZwVIOe2f/MdGXBrMuSi+bvi2qofY9RfagNKcrGedkm0lDPHhdkIxz9eJQnVgq
	 yMNByPBGtMvrnzGNGq8DEyy7zm4iQNf+Mi3lww1QQIeHHuPewbLCRa+bi+twrpHwVQNsr
	 dKnHg4me1aQMA/ykHQdjBvLKTWR/oOLDshdNX44vodPwTLGsuMPfnGYAnSYrB73hnaJvr
	 3x/5qmggZYpTJ8AXW1FL6shim04W/fNu7yatRvPWHo4VzqYj5w/n34jk6kbzC3Xd5Q/W4
	 qpWBW4ZLixa8At0F2R3dhunFxyI3YT3P0k6rpQv9alIHxHRraN1nG3gYlaoD4rPtScA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s7coRR+UZRDVh8l+QQIVQbmHKhCyrrrj3du4kMBG/mw=;
	b=naEcnipiZ3377uBYSRJHDujJl4kyrMDC30drvDoQo1hru4pLimx7uQCVCieLpWyhiQNj
	 oxX1mgSwdedQ18YeKMBRIWt1siolMaaTxbcRxOo9ffI2inWPhGkey6ncFPxPaGYoxoXts
	 P2OYUV3zfiJx1Ju06P5si7PkHJlQsHzsph4RtBleaBJJ1N1FJFHVOIh0rdpQwXp93Syhs
	 FQxZBQRPMCigdBHqSv6ewKLqgIIpQPMc92tJNAHa/yhuMGpbyCC9eVcWqH6X/PJ9aK9nQ
	 DpJ1OzXLpJwr1speNuRURtH0K5VBT3eiMeetEqdOfxrXmjN+39I+C6ZBNf7ykZAtqjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGgjvKpW;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCDF606A693
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCDF606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGgjvKpW
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so89795a12.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895019; x=1798499819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s7coRR+UZRDVh8l+QQIVQbmHKhCyrrrj3du4kMBG/mw=;
        b=fGgjvKpWtDYRS71PbR3hEEt3tq/kZNMbvmXPr1zokUnV+cy7otGt3fURTvxu9DJmb5
         joo9NlI4JYe9earKslEIYHPONIiZCkB/SUq3/7lvASFoLLnSDYUMXp2qxSgj1A/uZZxl
         JyJnOdo5C72XmTGaY2thFv5xUirSV5p1duuZcrfGWeQU/wKvjhvDTrq74u71nBo5tCBf
         0stFeNrIX5dHfZGXCS1fmL9897jRgbsOwne6T6pVYeHPSMo23JVBrbBMcKjXiZ9p0Zel
         hxbA1AOQdNfJMibZm0OYTooxiIUoWgCmbZ9r5LorK1b4me/VIeJCrulwXnAcy2Tpx9gJ
         axVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895019; x=1798499819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s7coRR+UZRDVh8l+QQIVQbmHKhCyrrrj3du4kMBG/mw=;
        b=VnIZBc9TtroVsJGUZ6DLCVgeNb3Gg7F1T0/ux8mBkD8oAjbu/sNWGNHfgMIisGJZDx
         Uuh5+8ioHHh97SGJyDjyyDJ9y1/KgO8tjR2zSc15h9cwv2F9sZ9yfmL8xquk+ewx9e2Q
         IVcrKlCs4p0Dnhv+mQ8fiMk4Z/uyjjUoT36vVIvBDdfbHYGikNChg4RyFrIJm5xZZ/wc
         o5N97YULNfTH2Qj8vQzB9SSfxzPTezJdFdKi5u24dNxeiTpXbdA+3lp808rlwRLcazpO
         TbyPq7iZqwy8uA8Ll1HKHcMsVXUFmMYmAwWNl+unCpWSIuGHLhtw7A6IX8q8XryEvaoG
         Q26Q==
X-Forwarded-Encrypted: i=1; AL+hErEDrkfIq5BGipFRfl6a3Kxz82+64PX5jXvHFjt5745HqBSi1RBJ1d4yztPTpmZOjGqKUM/o+j0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0i1bqWFIMTx0sDl1f+06XojwWvXNPxQfbkhXUcSm4c8kVGl6u
	op5MLN6W+/Ai9kyWgcsMjWq1awpiCYVKSGLgxRCXfYl9B7JNgpvZH2z0
X-Gm-Gg: AZFdTZfxGMi+s6YyJn1EYxUEuocm7PCj+/x9dd2Zgl208naWoyDrrr6TrMhvNMfBGJU
	MdQxf837DZffYY1Fa3VIpd03CklF1341IgmSG4rL+THd1Eqxo0aYXC02nSNf9cUqsuT/xBPJm1s
	1/hd7KEfqZwe7YBqfWpOohBIi3IO2fuQcRxOWMCLUsr31VaydUo9zfl1tNvtK2IPtHeIFGFzVge
	N0rPUS7oI91Z4I0a9FKSwSE977Iui/Jk5ZaAYP1o1u7qTmtH+2M3XS3M7JrcxbsA/hxK6SWKRb1
	upAxtr4TXeSw7g5/vILTb5WIcSc+ENXXGOT9eVWEt++RePQkPg6KZuc/bSekC1KWyKoPp78nvBf
	xeZgyz87JsQREQlK4roBCz3bLyzhTRBFAAQyYg5jS5glA1IBeYx8W845m+D/R64X6uyGozQkSQ9
	W6lLxyiub1biz2GQcbfazrnTeYOYvNmrnNgj8PPg2Dzp1kTJy1Y9x+dj5hMNps8T+exZl/u8vKc
	q+uZ/RvLOy1JXRwd/CtaMnKpYnZvzhUosyyK0jgSjjfLEhi0SRit8zO0xbYeZBQqcucCCHJCX8k
	0gk+6BWLRDaGFCOvs56EVgzKRJ9fOG6ndVALXhpLjam0TfCyLdwsnLhrUi0tgh/yQScWVGav3O8
	QBIhbomP57HdkZyBZ0p9QDaM4tALGwHNuGmHnK2XYcZG6QLWH2UKaOgNLsg==
X-Received: by 2002:a05:6372:4592:b0:42f:a5cf:d08 with SMTP id adf61e73a8af0-430daddc5f7mr196946637.2.1797895019456;
        Mon, 21 Dec 2026 15:16:59 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:16:59 -0800 (PST)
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
Subject: [PATCH bpf-next 2/6] bpf: Bound the key of an array map read in a callback
Date: Mon, 21 Dec 2026 15:16:39 -0800
Message-ID: <20261221231643.4148390-3-priya13swarn@gmail.com>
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

The callback of bpf_for_each_map_elem() and of a timer gets a pointer to
the key. For an array map the key is an index below max_entries, but a
read of it gives an unknown value:

  struct { __uint(type, BPF_MAP_TYPE_ARRAY);
           __uint(max_entries, 64); ... } cells SEC(".maps");
  u8 table[64];
  static int cb(struct bpf_map *map, u32 *key, u64 *val, u64 *sum)
  {
          *sum += table[*key];              w2 = *(u32 *)(r2 + 0)
          return 0;                         r1 += r2
  }                                         w1 = *(u8 *)(r1 + 0)

The read of table[*key] is rejected: *key is unbounded.

A 4-byte read of the whole key of an array or per-CPU array map gets the
range [0, max_entries - 1].

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 9dac2c117d0..d78bd74afd2 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7804,6 +7804,19 @@ static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state
 	return 0;
 }
 
+/* The key of an array map is an index below max_entries. Callbacks of
+ * bpf_for_each_map_elem() and of timers get a pointer to it.
+ */
+static void mark_array_key_range(struct bpf_map *map, struct bpf_reg_state *reg)
+{
+	if (map->map_type != BPF_MAP_TYPE_ARRAY &&
+	    map->map_type != BPF_MAP_TYPE_PERCPU_ARRAY)
+		return;
+	reg_set_urange64(reg, 0, map->max_entries - 1);
+	reg_set_urange32(reg, 0, map->max_entries - 1);
+	reg_bounds_sync(reg);
+}
+
 /* check whether memory at (regno + off) is accessible for t = (read | write)
  * if t==write, value_regno is a register which value is stored into memory
  * if t==read, value_regno is a register which will receive the value from memory
@@ -7839,8 +7852,12 @@ static int check_mem_access(struct bpf_verifier_env *env, int insn_idx, struct b
 					      reg->map_ptr->key_size, false);
 		if (err)
 			return err;
-		if (value_regno >= 0)
+		if (value_regno >= 0) {
 			mark_reg_unknown(env, regs, value_regno);
+			if (size == sizeof(u32) && tnum_is_const(reg->var_off) &&
+			    off + reg->var_off.value == 0)
+				mark_array_key_range(reg->map_ptr, &regs[value_regno]);
+		}
 	} else if (reg->type == PTR_TO_MAP_VALUE) {
 		struct btf_field *kptr_field = NULL;
 
-- 
2.53.0

