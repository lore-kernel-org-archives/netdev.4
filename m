Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904508;
	b=v8Lh03pb8aoNnCBff+7FmnAnSvL6mKucZCarMkCCrlm6FZjemmhQ5ZkYKsE4d0N0xTeQ
	 H5FZbglYbZLVNsWCuznClvv/4sJQgSBtLycQq0IlAp9WS5byanWb4/2xOx++xL6aG9LLJ
	 n3iK+g9rarq0ziW6S8W5mKGwPlvBa2AoLUVho0o0NGDS0S3S15+YaYvLehB3HwIReXMiS
	 0EJ7s64q6Jyw94Uzrnk3Imr4pcXy/7BqtLVHXe8n9Ys7v5p0e2c2B+B5W+Xgl8YLxw38e
	 NPsA4yfsiku6maqbImOM82CFDa6qScPxPcNBjjpNCopwS4EfM9OdMN68TtiKd5cm9Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6HPjsjranD17yukwYkJtV2Koq5mm4cPcjKT4UxlYwmo=;
	b=flN5nEfoLI7WaHUczUYZNuVKVY1zRAso9EHF6xwA2ZhigqW1UAOUE/a3Z4OskHE18leB
	 0ltZ9SBh3d4rUQEQLXpio9DKzUbOhEcLZt0iLvxyVSIQp3HoHb1ELwSkf4cEZSX+OHsRm
	 MrNllzRQ97zyrothJ5d4eMfI0VgtpxjvloJszjEF4qaWkfEsS36pAe5xhn9BRwccLgAbj
	 zc/5SU5ZVET0EhAkNrjWTn6VOV1QZPUQWfiWGrXLQvc6eXRzkslVNRsxv7cX/GmA0t9bk
	 kU9ST29VMItFWyMXUJsNS1Fcqnri3b0cSIrZ9ZtswFhgAirA7wen8PxjF4d8B4kXNZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlbsncyN;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AADD606A69F
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AADD606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlbsncyN
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f5a104417eso2555915ad.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 17:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904508; x=1798509308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6HPjsjranD17yukwYkJtV2Koq5mm4cPcjKT4UxlYwmo=;
        b=KlbsncyNyS+ffETY/VcWC2lvxRNabfn+yB2zleAQEyoYXLqGM2inkAEVnR4JnSOGjY
         pJAfU81o0sU1gS0u6nWxK6yevPCzvJYvO/LFoRxuz/yNr65zsQeHrSWp259O3xyqqMaS
         FRvd7M35VdQJd+UYk2wbwqBILKtepnoMHfa/HIHPc8cNyBv8SExdld9fYwAfOgvKUwE6
         VZsQFM26Eg9wlxnh00dii7j6UGTx1mn2OWo0kIDd5FeW4zHjP1cZqwdZAG1xZDCgeLmA
         wYGxiywSYiUrCAGc2kG69Omhvd5I9X1TS5wxRgCkcTlcFz3oOngZlJocJF9UWs4QyI8e
         5F8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904508; x=1798509308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6HPjsjranD17yukwYkJtV2Koq5mm4cPcjKT4UxlYwmo=;
        b=iMXj4d8pn6fi3e7Cfy0qAC0vQWN0TMu1FrQwzGu0rE24Gxp2w4boocaUScRkFDUZiJ
         dlwLKQdYst0R6+bXZTwX9ev9AP27CU7oGfzx5lvlY0Xh4ouFcnXjGlcHttrcJesBt1ei
         SJWpSS9fefdbpBBHHQ4pqHz++mOykI6XuImyf4sQrYvku5kudle8BSjjfG0bU+NZ72ww
         wY3q2/uxZFzxNEifKLlqrKTANWD3UROf0LUTpZbO23Z+QwwrpETbjoMRzHXNbf29OEC3
         g7mwV4U3oWTcy+6LyksEsCWvl2DhUsCZRy1LDPNhcffs/ygweqlRSo/USV4wesvdh/a1
         i/5g==
X-Forwarded-Encrypted: i=1; AL+hErHh4mV/p5B+gpOFGdWer/n80FUTkkN4tvVZwWI116yNqpFFnuGpm2FO1OpJfKs/6sxOAzHJpVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVO0GHvKyApaU3FYQL6ZcX/H6fT4y2ASTvBfHXQDLd0hgoBfFy
	1ALtLnOUQjdTsIX5pzVkPA5dhG3VyFmqu+u59ED0xKdxD37haHPXKAIn
X-Gm-Gg: AZFdTZcTWB62ohNFb4Qf1dOfGjM+lZJrX+iAlhe7iuZ9Rx3ZGyXZDYJ+JUCFjzGrf85
	1O6I9XuUT1VlIHupgOD+HOTLDp01+ODCK4mTmmDpaV+vjoCcNqkeBpSqjxeHkEwMi3mchWrKcSk
	AVT9UI9i5xSAhp+BSPK3F1FoJHHZEodobGoxG7QPoqa9diCVtWJs+zE6TyFSZpzcMOtbFL8FAEA
	8bIu/1aS6z8//bFqgvcxRAmy43CHM+EmEGinidrHV76loLdWJdlBhCZGU9q0vPuhPQoHiaxwk7i
	kaWL9q9uZq02PwnliaDRodZ/E57YwY6mIxA8P83+n32VvUMb7JufOdiJbBofsy4I4dMu7tNXBhQ
	kLYyg0lgVWZUavR6zBQL+2gaLEmQjRwnfokdRZPy7fyQm3I8Tnd7N1Ho+RKn3nna0Z9bAfWLUOj
	MbPD6kkkowp+a5/GCyE0A7w5g9tvXl9y1U1K9moJjwi+XivjmyO4lsXSbgnKWW/LeSNfH3Iu017
	8dzR/asbsGhFvRVrOLhpGzH3rHWo2epFriNaI6W95rDObQOKYNOhvnxvm+VR+cSgK82wjU8oPzS
	IMDVzctQah2ULIV3immH1h4e+T8GIVcQkrWoockKHB6x2IPfqazZax0mAK2eZyIAv1+KKYkkZHk
	TM/oWxg0DqSYWDr3PRWzI3AuWticoy2NL8ZAIs7sj7gN4bZWLtoWMTIQ9tg==
X-Received: by 2002:a17:902:dac1:b0:2f7:23b6:8569 with SMTP id d9443c01a7336-2f7659c4dabmr12226015ad.22.1797904507688;
        Mon, 21 Dec 2026 17:55:07 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:07 -0800 (PST)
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
Subject: [PATCH bpf-next v2 3/6] bpf: Give ranges to __sk_buff pkt_type and vlan_present
Date: Mon, 21 Dec 2026 17:54:14 -0800
Message-ID: <20261222015417.4167978-4-priya13swarn@gmail.com>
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

bpf_convert_ctx_access() keeps two __sk_buff fields small: pkt_type is
masked with PKT_TYPE_MAX (and shifted down on big endian), and
vlan_present is 0 or 1. The verifier checks the program before the
rewrite and gives these reads the range of a u32:

  u8 table[8];
  SEC("tc")
  int f(struct __sk_buff *skb)
  {
          return table[skb->pkt_type];      w1 = *(u32 *)(r1 + 4)
  }                                         r2 += r1
                                            w0 = *(u8 *)(r2 + 0)

The read of table[skb->pkt_type] is rejected: pkt_type is unbounded.

Let is_valid_access() give the largest value of a scalar read in a new
field of bpf_insn_access_aux, max_value, and have check_mem_access()
bound the register with it, as it does for a return value.
bpf_skb_is_valid_access() sets it for the two fields; it is shared by
every program type that reads __sk_buff through bpf_convert_ctx_access().
pkt_type gets 7 on both byte orders. A narrow read of such a field gives
no larger a value. A sign-extending read is left unbounded.

The 16-bit fields (protocol, queue_mapping, ...) are left unknown: many
selftests use them as an unknown number.

vlan_present is computed with a branch, so a mispredicted branch may
leave another value in the register. Without bypass_spec_v1 neither
field gets a range, for simplicity.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 include/linux/bpf.h   |  1 +
 kernel/bpf/verifier.c | 11 +++++++++++
 net/core/filter.c     | 23 +++++++++++++++++++++++
 3 files changed, 35 insertions(+)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 9530379258f..c5c545c6b6a 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1207,6 +1207,7 @@ struct bpf_insn_access_aux {
 	u32 mem_size;
 	struct bpf_verifier_log *log; /* for verbose logs */
 	bool is_retval; /* is accessing function return value ? */
+	u32 max_value;	/* scalar read: largest value it gives, 0 if unknown */
 };
 
 static inline void
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 7cf976a0685..b4e8c3d9b56 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7962,6 +7962,17 @@ static int check_mem_access(struct bpf_verifier_env *env, int insn_idx, struct b
 				if (err)
 					return err;
 			}
+			/*
+			 * vlan_present is computed with a branch, so under Spectre v1 it may
+			 * be any value; no field gets a range there, for simplicity.
+			 */
+			if (info.reg_type == SCALAR_VALUE && info.max_value &&
+			    !info.is_ldsx && env->bypass_spec_v1) {
+				err = __mark_reg_s32_range(env, regs, value_regno,
+							   0, info.max_value);
+				if (err)
+					return err;
+			}
 		}
 
 	} else if (reg->type == PTR_TO_STACK) {
diff --git a/net/core/filter.c b/net/core/filter.c
index dd154bd9209..a45262bdf35 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -9214,6 +9214,28 @@ lwt_seg6local_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 	}
 }
 
+/*
+ * Largest value a read of a __sk_buff field gives, for fields whose values
+ * bpf_convert_ctx_access() keeps small; 0 if not known.
+ * A narrow read of such a field gives no larger a value.
+ */
+static u32 bpf_skb_field_max(int off)
+{
+	switch (off) {
+	case bpf_ctx_range(struct __sk_buff, pkt_type):
+		/* as bpf_convert_ctx_access(): masked, then shifted down */
+#ifdef __BIG_ENDIAN_BITFIELD
+		return PKT_TYPE_MAX >> 5;
+#else
+		return PKT_TYPE_MAX;
+#endif
+	case bpf_ctx_range(struct __sk_buff, vlan_present):
+		return 1;
+	default:
+		return 0;
+	}
+}
+
 static bool bpf_skb_is_valid_access(int off, int size, enum bpf_access_type type,
 				    const struct bpf_prog *prog,
 				    struct bpf_insn_access_aux *info)
@@ -9274,6 +9296,7 @@ static bool bpf_skb_is_valid_access(int off, int size, enum bpf_access_type type
 			bpf_ctx_record_field_size(info, size_default);
 			if (!bpf_ctx_narrow_access_ok(off, size, size_default))
 				return false;
+			info->max_value = bpf_skb_field_max(off);
 		}
 	}
 
-- 
2.53.0

