Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904507;
	b=d2+aYS1+tfDn3YKQnpBu0/rhTCboH4LN4LOBVA7BVmERtozpnu6bO/V6TyIo+4XBklfl
	 mJnUJ2+gZCkrvz9wOoAzr5yjNaR8CuC6sUUPJ+pniPCldDoikMWs6IoOnzJIspqUh6lLm
	 Uy+BQULuCJYmPTAH0LOUW+ZEVYI94ZwFKgOdkFml6zwTs41ec26kzJXmiRSsFZMwqT0nX
	 sdN746y8L/tvx6FaraSj3ijLtWWsmOmulIE53ooex9X5EsUg+4gGJ+AlM8dMgvbrIaxIQ
	 6Q0zgipPgSKxTslCC6ecg1PEm4X4Gje77IYVGhkKn9xou0rAupU8m4BTIDF4hH9HUXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sEXVssicKlZyD4+tom0DZlwrFnplzdTYV4aT8Fesajk=;
	b=IIC4+S/sXGwi16A8LnaB70TfUEeQjL6cNegEidFikxuKxqFm89k6meTI1fuA3Bx9DFz4
	 NqT06oRPkH+m1ORm3GU68iT4X3VNGv8WeKuAoepw9ivyPW2/mc4moPdI5WUWZWzOLLVIG
	 EAd3YkO20zztDkgVODK6Z/YzqaQBOeAvVPM7siMdisiEzd5s5P0twtb8Gbq0NA7kZ14ZR
	 wtXB2pbmM7lNdScySyjkDaTuqkrFeszHr1OjaS3IZb87Ex3D1/P7va+Ca68MVwW1MFY06
	 tynS8spRb9Y9p1IIbJM6ls38T00thbokOEZV3SEURaMWyARWyNmrf5THJUzAFOqq92Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DglX/yOG";
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E06C606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E06C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DglX/yOG
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso114035a91.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904507; x=1798509307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEXVssicKlZyD4+tom0DZlwrFnplzdTYV4aT8Fesajk=;
        b=DglX/yOGdMUr6EGa8TYzX0wEhAXA5yA0pojwnm3ZQWBcBEcCgI+Z1Diti8QkwuBe7H
         7a94CWpMk1M8G3wgwGnG5Ow2CUWb6ca34jPsaXbmO+QIgOdWxKRg/Bnrsrdlxdr+GZJD
         M6e2U3MuaO4jLlfWWe+Sac2ZEqMOGCNYz1SJFvw7sl+xWSzoQWakjpLA7A5GB+6507SX
         x9Dw4Q9R5t8pUURrsjgPWHCewjD/ilaA3rTE/RilLy4bixbdmJHe4zZlh6RlQRon1XND
         AbxFeFR758TM9PjaJPWqi99HDsBjn/zrGVM+D8hbIGr5+7Haoi4bJwEuOw7SKOHPukJV
         Gd2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904507; x=1798509307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sEXVssicKlZyD4+tom0DZlwrFnplzdTYV4aT8Fesajk=;
        b=GkrXwb1I2FqqBbum6MThBMQrS9a3lcBlVHC8NbFnPE7JUpA3l2l7K0KRXecDIvmYzm
         upmx4e/KTZXJ0bZCszUPGrIs2xTovf7cqErZQYMW0LUVadPlPDkpsRno9iGs1++b0cVm
         xgCWWiIwbu4OJhVcQFIhQ3iRxcWmtnbDYJSZgL1PiXLuFaKzJCaFLfxiQlGyoqLmc7/5
         MeEk97+sEGFP8RSLTjVNAj/8NTTMrsBX5RAyRUTkg1pa40cLatjGIpfe+2uL/tPv+ZDd
         KSu4Ywb2+h+qqWFKnZpShkmGqaoDx/rsYgXYt160H7ZPNkTgUEZuf87QafBvM8zXyXGu
         sbqA==
X-Forwarded-Encrypted: i=1; AL+hErFXDQEnKBmNny9PCJIbSa8GWFicCg3E+2PK6xK4YXoBZ2WzSi3itVx0LxW8khLgzWkwaeM9eC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVsVAjodmgOMlJqEJRYn6qr7F9icNFDtfnVphwm0x39cooAOU3
	X0riIr0Z7XuwcSFdOftzuusdWkwey7jvwYShW+kjNdassBT7gBWzZ4k8
X-Gm-Gg: AZFdTZeDLOQHVFFOLR0fMdHrRdMSzBiEPn9U1U4W0L4EyZ6Mx5xloUWVuO1oeeToSSq
	Fe4l+uMqkLFSaTxoDSDJwthayN2L3pPId7AAwuISaRgdBOGmxRnU5Ix6/QL0pQRuP8sMDViAQAl
	7x+I1o/ZmdTsfiK/WqQMmL9u0vc/mvlL/SKiIrQUyNKm3Vc/TYOup5OSAmFY6kU3sKTfkCLiM1V
	U923qUWx9ZZ5GbJ8R/bW2kOX4adTdP3rdygNDU5PzFSey9XEuN3Z9Dwwre6CbZCTKdDxZDTIQcj
	3mRpEVn+IlY/EtjDpsg5ec5kT/E0bZQbGiK0A0XL74y+NlqtLnZh/kTW9C9ayuMR2jS5M7YeMMu
	iYx2Wz70mdKTTdMbu2UxgBy2LXJP+dvyH3WqOJ34oZSZa/OFoYL8NGxZjgv5yjpq9sYVyJYHXbM
	ZLDIdpZhMAwMmrowgMWJLOsLkkxr5Kp/KXZKm/MENSb3m0T3wO3+pj8+SVcRkb2J64dv5ROxJvC
	76m765hNAx2KBqa40DMzmZIq2w+EE8wa7t3J2KoIPRW3m/1Z/bGgWdkCYALoVwAUFehM2JHTZGz
	WVrDH7wD34at9/9oPPWhC6igUvZWM1YL7rpj9YU2jNCYm1oi3x9KUKiyqhEdk9TEeJ5qKPKalcM
	lkBaNUxVcBAQJDUOeJbbSignyWrDrYtGpQb7v2JgNkFn3f0daI0DXrn2hUnx/YcmcTezIF1Xnb+
	Vlg6B8
X-Received: by 2002:a17:90b:3c12:b0:3b9:b910:aee4 with SMTP id 98e67ed59e1d1-3bbbaeb583bmr457750a91.7.1797904506651;
        Mon, 21 Dec 2026 17:55:06 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:06 -0800 (PST)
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
Subject: [PATCH bpf-next v2 2/6] bpf: Bound the key of an array map read in a callback
Date: Mon, 21 Dec 2026 17:54:13 -0800
Message-ID: <20261222015417.4167978-3-priya13swarn@gmail.com>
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

The callbacks of bpf_for_each_map_elem(), timers, task_work and RCU get
a pointer to the key. For an array map the key is an index below
max_entries, but a read of it gives an unknown value:

  struct { __uint(type, BPF_MAP_TYPE_ARRAY);
           __uint(max_entries, 64); ... } cells SEC(".maps");
  u8 table[64];
  static int cb(struct bpf_map *map, u32 *key, u64 *val, u64 *sum)
  {
          *sum += table[*key];              w2 = *(u32 *)(r2 + 0)
          return 0;                         r1 += r2
  }                                         w1 = *(u8 *)(r1 + 0)

The read of table[*key] is rejected: *key is unbounded.

A 4-byte read, not sign-extending, of the whole key of an array or
per-CPU array map gets the range [0, max_entries - 1], with these
exceptions:

- A map with BPF_F_INNER_MAP is left out: the array used at run time may
  have more entries, as in can_elide_value_nullness().
- Without bypass_spec_v1 the key gets no range: a mispredicted exit of
  the bpf_for_each_map_elem() loop may pass max_entries.

The load may write the register that points to the key, as in the
example, so the map and the offset are looked at before the result is
written.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 5a6960be605..7cf976a0685 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7804,6 +7804,29 @@ static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state
 	return 0;
 }
 
+/*
+ * The key of an array map is an index below max_entries. Callbacks of
+ * bpf_for_each_map_elem(), timers, task_work and RCU get a pointer to it.
+ * An inner map with BPF_F_INNER_MAP may be replaced by one with more
+ * entries. A mispredicted exit of the bpf_for_each_map_elem() loop may
+ * pass max_entries: bound the key only when Spectre v1 need not be
+ * mitigated.
+ */
+static void mark_array_key_range(struct bpf_verifier_env *env, struct bpf_map *map,
+				 struct bpf_reg_state *reg)
+{
+	if (!env->bypass_spec_v1)
+		return;
+	if (map->map_type != BPF_MAP_TYPE_ARRAY &&
+	    map->map_type != BPF_MAP_TYPE_PERCPU_ARRAY)
+		return;
+	if (map->map_flags & BPF_F_INNER_MAP)
+		return;
+	reg_set_urange64(reg, 0, map->max_entries - 1);
+	reg_set_urange32(reg, 0, map->max_entries - 1);
+	reg_bounds_sync(reg);
+}
+
 /* check whether memory at (regno + off) is accessible for t = (read | write)
  * if t==write, value_regno is a register which value is stored into memory
  * if t==read, value_regno is a register which will receive the value from memory
@@ -7839,8 +7862,17 @@ static int check_mem_access(struct bpf_verifier_env *env, int insn_idx, struct b
 					      reg->map_ptr->key_size, false);
 		if (err)
 			return err;
-		if (value_regno >= 0)
+		if (value_regno >= 0) {
+			/* reg may be regs[value_regno]: look at it first */
+			struct bpf_map *map = reg->map_ptr;
+			bool whole_key = size == sizeof(u32) && !is_ldsx &&
+					 tnum_is_const(reg->var_off) &&
+					 off + reg->var_off.value == 0;
+
 			mark_reg_unknown(env, regs, value_regno);
+			if (whole_key)
+				mark_array_key_range(env, map, &regs[value_regno]);
+		}
 	} else if (reg->type == PTR_TO_MAP_VALUE) {
 		struct btf_field *kptr_field = NULL;
 
-- 
2.53.0

