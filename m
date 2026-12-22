Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963424;
	b=Vbg40iAI6Mki4DTNYRs3sDWQn35U34Q42nbY/dOiFsKxna9vRh4zm6E1h0APEGSMEwdZ
	 iSaRQP/KKwa8K8fCuuPHOLdkNXEFWtvyOjR+y40lN72jkBj5V9+XwoRtifWkYvKDaEbaj
	 yb6Re4pZnZdUwpkEdkrzE1B4qhrisVNs/AE7WJ4lpUYCqNv/T8Wqc5EOLzUt2OayTrg1n
	 +KwRfOiA5vl+KDT5ThnRfiXE4dRUqcgcf85aH6pshV/JluAX+/OrDVYYgrCFzJVwzReH0
	 TVjegLj99dadLAUsWBMidBBlv0HYF64UVKOjPOsovbKNCuecznKZGo/uFKF2NlpZR9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i3JXS/ZTLE81mrf1+5JweGov0Mx5M2NPOgU5iYZKIe0=;
	b=GPvkOnn3kz7/uL3b3uVNpruGxmrVxH9xlPmH/Z2jHQPg5ulMT+kSge11C07XpHujJ+3F
	 E5mr/DSRG30u6ZoqCSUDwjF1O+oyqwYJvbk4NAODyuhTW0KEBGWGX88am2AbY463DgLVo
	 DcPI/TKE8/m3rWWtncGOS6o0oo6sKM1kunyJjLoj6FgkDJcuZOQ6c+vQoNA1sVmHGMpeA
	 49phRncZMjkrdHkui6MyQSSE1dh+cqsOw6+Uki0VhjKSeYhszNqaC2CbuCiBjzufVAGgi
	 +zvLTZMcvR5qcGRYX2w6J/coeZyOEwHDgbXmd5lWkh22sC68neXEqU9IlP15QtRKSpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gds87T/1";
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05172606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 18:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05172606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gds87T/1
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c649bfee7so77334285a.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 10:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963423; x=1798568223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3JXS/ZTLE81mrf1+5JweGov0Mx5M2NPOgU5iYZKIe0=;
        b=gds87T/1m4dHknw/MQO4/DyEYIcb/4IFW9cX38YlSwe70DyKyKRPxQ1Xc7Ha8/SpAv
         yOn2WOPGjwvocFN08PvrvRUWtYPGCMdvhZwXDvZ6PxmwNtf/MK9lOvBvTZc3QFetSWhE
         QyqjX7aCGPen1z5YWpduAhYsX6ey5G30x6HqZ4H1ksl4/sKZVqfrUk4ga2VVsKiocv1w
         dew1LcezpL5aes1PBUM3cUlhlz7joo/cYSWlhOOBdUg9U/56L4zAuFgcuqsY7PCn39Ow
         ZH8qlTDFYhMDE64lsW3JlDWzvOTS9drgm22jGkEJae1h1l4mxbpFa2opml1fUsUMsePT
         Kmqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963423; x=1798568223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3JXS/ZTLE81mrf1+5JweGov0Mx5M2NPOgU5iYZKIe0=;
        b=esqL+pqHbvMShTim8VmDjwtmKZm9ke6iGJ1qfRtp5He5sLDFNw72sgU3liAqnHiwV2
         YczeXdVRihfV9HVa2Dn1VsnNmmE1iEUMBXSra9zA1hJRg/pq+LAcjCbZ7pCpKzWN3A0W
         SOZx1wVKk7N40hPvJwnhbQ2/RJillTptRVj81XjIGngb2DEsj/moOEcSHOtxXUHvCqv7
         ag6rjxbhpQFtq70CZw4JVnXyniNF1VKmhqMBWV1je98xakU5hu61UiUkPAD98Jk7BxLh
         Ed+kNx+XpBGxgjwKa7bcp75YHrVdtMDmFKqxUAEnD8arR2Qo4SQb26+LIKaJraRgP0zZ
         Msng==
X-Forwarded-Encrypted: i=1; AL+hErFMCytf3sT1KG8z1tZ8lrCVtNhf6inWDiKbts65uLjGG5X7QzJFfuSWBcBLqJyE8FT/RPofsVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB4j8dxpRTj7DZCuqHpTamvoFmUmO0vY6XgZP+ASskNOk/LPGm
	Ivcii9Pi4rLc48YplimDwJbAO0Zns+5tDRBwr8uiPrK/6vWGq5sZmc0HuAwKr73f
X-Gm-Gg: AZFdTZdr1FhZI5zxFvjnSXb8rywhX7O8QmzK/KncgvKeBbPI9KyC35GnFwH6jDf9k9n
	ECV4x2Ke4LD+3TruDUiP9v0CYlcj3EX6ac65rZ4nro9Ews39mq1ZBmqMvBL+cZvUxy90aQPm+qJ
	tWTZeTqggRvnRheOQGwtlPOpuv51IiwTYGqs8ls81hZQl+WdSsFFCCVvo6ck1N5SSq83fFWsmpg
	BhvbzIn0MlufMRRPMJullhKf1L3VZaeUrScsOdjepLrCK7NXafxmKGgjppk7rH7AMQhZOh3m/Dz
	3+1hVauHfMYXwNVleFtF4YltPn4w6uP437tPyTmBdM5/GA/CDF4o3aFbkoW0JYfRI+/iyHemWKo
	S5fS3a/6Mq6bbj0BVulQoPOF0QVFgQUSNmyVdahZ2Xu7H7JKT5c7nHj7r8PK8tdwYg8XH1rBh+v
	XEzTWFHaLv5VJqiTGvTiyMsQUSNYHSnO2AkJnxfq2f23c0jqaHlD90LWmlAfCXzLFs24+tgMH3Q
	Gq0xPu84gc0jRVgV6CemhlhJVppUK4B3LI0ARBrpOB1jPhAhgjMnfoXD5r4pfT7b040EzlbzoO8
	UD9zrcOUdXSbiWKddjk6NC+URtL/95+DfzdpnI7F2GpcHIYlowYToD9NQ/3vNnrXuZSCr832QZE
	/Y+fhcezA+7kL1xSzAmM6hds5ge5FZcAtdOgYfE/MQMwvjZE=
X-Received: by 2002:a05:620a:c44:b0:94b:735:c063 with SMTP id af79cd13be357-9562d278e95mr491355685a.26.1797963422899;
        Tue, 22 Dec 2026 10:17:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953486285aesm665904185a.28.2026.12.22.10.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:17:02 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] io_uring/kbuf: fix mmap offset collision for large pbuf bgids
Date: Tue, 22 Dec 2026 21:16:55 +0300
Message-ID: <20261222181655.5280-3-ndokutovich@gmail.com>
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

io_mmap_get_region() identifies the region type with
IORING_OFF_MMAP_MASK (0xf8000000).  PBUF_RING offsets are encoded as
IORING_OFF_PBUF_RING | (bgid << IORING_OFF_PBUF_SHIFT); the base uses
bit 31 and the type mask covers bits 27..31, so only bits 16..26 remain
for bgid.  For bgid 2048..32767 the mask no longer matches
IORING_OFF_PBUF_RING and mmap() of the just registered ring fails with
-EINVAL; for bgid 32768..34815 bit 15 collides with the base bit; the
decoded id wraps to a lower bgid and mmap() can alias another ring when
that lower ring exists.

Reject IOU_PBUF_RING_MMAP registrations whose bgid exceeds
IORING_OFF_PBUF_MAX_BGID (2047), which also covers 34816..65535 that
previously failed mmap with -EINVAL.  User-backed rings do not use the
kernel-provided mmap offset and keep the full 16-bit bgid range.
Document the 2047 limit in the IOU_PBUF_RING_MMAP UAPI comment.

Reproduced with a raw io_uring probe on x86-64: bgid 0, 1 and 2047 mmap
their rings, while bgid 2048 gets offset 0x88000000 and mmap fails with
-EINVAL; bgid 32768 registered with mmap produces offset 0x80000000 and
aliases bgid 0.  With this fix bgid 2048, 32767 and 32768 fail
registration with -EINVAL instead of handing out an unrepresentable or
aliasing offset.

Fixes: c56e022c0a27 ("io_uring: add support for user mapped provided buffer ring")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/io_uring.h | 3 ++-
 io_uring/kbuf.c               | 3 +++
 io_uring/memmap.h             | 4 ++++
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index cf1afd11bb87..b7503413fc42 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -916,7 +916,8 @@ struct io_uring_buf_ring {
  *			io_uring_buf_reg, instead it must subsequently call
  *			mmap(2) with the offset set as:
  *			IORING_OFF_PBUF_RING | (bgid << IORING_OFF_PBUF_SHIFT)
- *			to get a virtual mapping for the ring.
+ *			to get a virtual mapping for the ring.  The bgid must be
+ *			less than 2048 when this flag is used.
  * IOU_PBUF_RING_INC:	If set, buffers consumed from this buffer ring can be
  *			consumed incrementally. Normally one (or more) buffers
  *			are fully consumed. With incremental consumptions, it's
diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 78d29008919a..2382ad834aaf 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -651,6 +651,9 @@ int io_register_pbuf_ring(struct io_ring_ctx *ctx, void __user *arg)
 		return -EINVAL;
 	if (reg.flags & ~(IOU_PBUF_RING_MMAP | IOU_PBUF_RING_INC))
 		return -EINVAL;
+	if ((reg.flags & IOU_PBUF_RING_MMAP) &&
+	    reg.bgid > IORING_OFF_PBUF_MAX_BGID)
+		return -EINVAL;
 	if (!is_power_of_2(reg.ring_entries))
 		return -EINVAL;
 	/* cannot disambiguate full vs empty due to head/tail size */
diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index e90cbc04ef96..793012402f42 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -10,6 +10,10 @@
 #define IORING_ZCRX_MMAP_MAX_ID		\
 	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
 
+/* PBUF_RING base uses bit 31; only bits 16..26 remain for bgid. */
+#define IORING_OFF_PBUF_MAX_BGID	\
+	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_PBUF_SHIFT)
+
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
 #ifndef CONFIG_MMU
-- 
2.43.0

