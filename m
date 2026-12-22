Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963422;
	b=frxr1fOmUglyNTB8CjXd5fE9Ak7DnbPCvrVIg0sp8vIKUO7HxKfhD44iaWER/M3VCehb
	 T5skheqfDPtvLUGEmBBQm71NIbijSqyvR5/CMBQ4w5JKhsUjHBw3es+cqoRtmCqcVc2yJ
	 TxyIRPRFFC6VaoYBUtzg1SjS38bxatSgrCDo1KI5JEqAZhwxh95xMoPk/9+k1zXGGeJbv
	 JejeJEDGcpc4m6HH1QKgINHF0/vdx6R7DA2D+/9KZHqrSisHQKVSk9lrujYVTY0Xid+dJ
	 sZJg6T7hpg1R8tVCpHC3akeIY53IFKedzFhxIWfDFkQUq2g721mmpTP9ho+439/wgUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RpbyIVO6+qCKEYq+NxN5qeJxG+ytkorpKotZpsckIzA=;
	b=ISgsbKFq2xeHexwlx4tOLYuZL8hvUtsDUE6SlD3M1AlqDl4X0c7hoLNJPhJ89BDOjqwc
	 vf577vylT6pFIppsV8gOXOTz7bJAHi0vJaQjBtY6elNJdUTaw/W4lHqKK/bDDHs1T3IFF
	 vrHtesP/DzbqRRlH10Mz8GNfeY8N6UPSj/XoaSdXSE7XRqccHwEJWh17s/hvRShUJoLzI
	 xM9aVqR4JgHGASqgRZE++sEeMPmXA+Sh6LQalzYC5GFWuYZQtf3ryUlILdIt2pLDRsQqx
	 dhDAD6VfqZHadge4th6TacWVxew1/HkGKYbnMVhLaJxGSNqboqpnVlvtSSBMp7uFD7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOLHVBez;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC319606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 18:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC319606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOLHVBez
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5601f4d41eeso14064651cf.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 10:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963420; x=1798568220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RpbyIVO6+qCKEYq+NxN5qeJxG+ytkorpKotZpsckIzA=;
        b=sOLHVBezy+uJbm1Xo0bM+e3qwKsoeCSVDCtRI3OEgIiCFmcE/IDArjp//Lh2DkydmD
         vk5TkPkUDLCHzlH1jiDzEeced6My4R+FlgAlj2Wdt2VzFkvLF8eBE1Ipxryxz+u/bdyr
         I7nobRlcefJf2b3vQAD1MnwWcaX6GUGp+zeCota5uB+PDmtN0NNDEByNPtJDkcWlIGjQ
         gzu/cEAt8cbZDNvgNQoiMg365ESXdJIC56ZJ5AepbdljGQttMK882411XDF0cOaoTJ8B
         tka8PAX4iZnXBwB+1FhRZqgrC89Ob7I57ajAalEIccyIWTinvsf2tyn6J9LUcAPFIppu
         PN5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963420; x=1798568220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RpbyIVO6+qCKEYq+NxN5qeJxG+ytkorpKotZpsckIzA=;
        b=QbvyygjWCqhWzih9KRp3GdhMT/7NK80QVxlVbTOnUR7Xdg2Nx9by5FAfyWNuHSM52g
         GfdJfTXy30ZyObRQKB7tMzSUgW4ceoI/dFcz6RUD1s30AQkPY1wiQWyRwImTzL3YAq0b
         rpSF0Bt1aD7zmt3GGsXhpFHaASyfIjc06nTQMZSmABJzAYvmh5PkvRDDnH2pEqkTvB+m
         Z61Ky/3l/6vAmRkAf9uGxLVtbBtgEJuSxjI/v+KRSOyS/+0jdgRYGTEWX1cdMa2GNLus
         ie49yj2M4cYOp3P4xKHxb+aPh1apQTSiVaipWv7ua2Sb5MZhc562QFV7wjA9/vtbCeIH
         urUA==
X-Forwarded-Encrypted: i=1; AL+hErG6vTg7K0ukRts79WZ6YpefwBVCnDNGRieUAk2ZNtRJdpfrfDIYCV0D+XX3s46CgXL+kZUG+k8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzr3lKQLu4epJhtaBRMNKx+RoP7r+LtVJhdU2uWfJj5nXVWYWZ
	IbAMRzVslK3w/LWB85k6CqnJfaiF3g/hBDKYVsSEyhNEZkEWvFrm8kTnz152atSx
X-Gm-Gg: AZFdTZc+DGjxbruvjjlcVOYhS8fCIv1ncZkvV2ufzq41JxMN8Eu5yQqt3IjDo03Rfn3
	+6DyW5IIgmbHQ694HYc7FK7toWnb+DBeUqUOzTWLYJFfYYl5ZdOCXzlfHJbFaKaDuHONd1xJS+8
	nAFsW+a2AiPwOq/8yvsn3635x61UcRyjX1kCCTtRaUnas/uByI/ZvBTl7MdsW6fxywqFvTckWRj
	AQ3yT4J6KBgtaNm+EskGTJtftZ0F50pR7X44Kv+TGo2yOeLrJVwzdFhPGga8qNCxT14v+kQs/Bc
	yUhh8mK5s5WVfVOkxjZu/Ya3N8NoMmFk3muWFro79WJgvMUkNqq3IG3HBH5J8QgG7FN54P6AMbG
	FsRBx53/SaqK/dMWDPv6oNLOAEZLmGQCqQvHuh4EwXcvSOsgf3/uhVuCuJJSF6BOq3e8RX2qlYT
	UCSuet5A/Mwq56XpRmEY09qW4LkcvlgddWls1Vc/gUlMsdBT1qli67QIp8WD3HKtbsM7ykSurzq
	U+5Zr/RllJLWz64HkfCFhtN1y2dQIDd6A3s2lcJITvIaSZhM4bj2Pmvu0XpLEhM4eSv3CZVGRoU
	bdRaa0xELC+Mtguk1MAk3XGv2C86LmGYq+T3l95EOR32h7so03U0ajoc8IkNczwQ93CNyJgJ89J
	89NwOVFwxA+LD3xdvHavAc4XaNw==
X-Received: by 2002:a05:622a:552:b0:55c:6ef2:7103 with SMTP id d75a77b69052e-5608f49e0b8mr45209101cf.39.1797963420380;
        Tue, 22 Dec 2026 10:17:00 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607e13a235sm62796751cf.17.2026.12.22.10.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:17:00 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] io_uring/zcrx: fix mmap offset collision for large ifq ids
Date: Tue, 22 Dec 2026 21:16:54 +0300
Message-ID: <20261222181655.5280-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222181655.5280-1-ndokutovich@gmail.com>
References: <20261222181655.5280-1-ndokutovich@gmail.com>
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

io_mmap_get_region() identifies the region type with IORING_OFF_MMAP_MASK
(0xf8000000).  zcrx ifq ids are encoded from bit 16, and ids whose bits
11..15 are non-zero ((id & 0xf800) != 0) overlap that type mask, so
mmap() of the returned rd.mmap_offset fails with -EINVAL or decodes as
another region type (for example id 0x5000 yields offset 0x80000000,
classified as IORING_OFF_PBUF_RING).

Only kernel-allocated refill regions need a usable mmap offset;
IORING_MEM_REGION_TYPE_USER regions are pinned user memory and are
rejected by io_region_validate_mmap() anyway.  Still, limit xa_alloc()
unconditionally to IORING_ZCRX_MMAP_MAX_ID (2047), the largest id in the
contiguous range whose encoded offset fits below IORING_OFF_MMAP_MASK,
instead of special-casing user-backed regions.

Reproduced on x86-64 with ZCRX_REG_NODEV: registering 2050 ifqs succeeds;
ids 0, 1, 2046 and 2047 mmap their refill regions, while id 2048 returns
0x38000000 and id 2049 returns 0x38010000, both failing mmap with
-EINVAL.  With this fix zcrx ids stop at 2047, so the allocator fails
cleanly instead of handing out an unmappable id.

Suggested-by: Pavel Begunkov <asml.silence@gmail.com>
Fixes: 76f1cc98b23c ("io_uring/zcrx: add support for multiple ifqs")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 io_uring/memmap.h | 3 +++
 io_uring/zcrx.c   | 6 ++++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index 0714bb5a9616..e90cbc04ef96 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -6,6 +6,9 @@
 #define IORING_MAP_OFF_ZCRX_REGION		0x30000000ULL
 
 #define IORING_OFF_ZCRX_SHIFT		16
+/* The id sits between IORING_OFF_ZCRX_SHIFT and IORING_OFF_MMAP_MASK. */
+#define IORING_ZCRX_MMAP_MAX_ID		\
+	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
 
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index ed5e81434bd9..da841b7e56eb 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -863,7 +863,8 @@ static int import_zcrx(struct io_ring_ctx *ctx,
 	refcount_inc(&ifq->user_refs);
 
 	scoped_guard(mutex, &ctx->mmap_lock) {
-		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
+		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL,
+			       XA_LIMIT(0, IORING_ZCRX_MMAP_MAX_ID), GFP_KERNEL);
 		if (ret)
 			goto err;
 	}
@@ -1042,7 +1043,8 @@ int io_register_zcrx(struct io_ring_ctx *ctx,
 
 	scoped_guard(mutex, &ctx->mmap_lock) {
 		/* preallocate id */
-		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
+		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL,
+			       XA_LIMIT(0, IORING_ZCRX_MMAP_MAX_ID), GFP_KERNEL);
 		if (ret)
 			goto ifq_free;
 	}
-- 
2.43.0

