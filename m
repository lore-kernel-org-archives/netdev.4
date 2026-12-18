Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619754;
	b=ufy58qoNTSSpKd5ZNNlrb74J6lX4G9HxhMEz/RDqgxwj0lrjtJnFlu5gZsMJxqoAHoEC
	 otSpMSalKG7k58Dd1bgUGFSNrjUuVyrI/dyqHHtVHnoUnLWG/ck6qUj5PauW2Yj6lX4mk
	 C2dzfTUY/2CGRj2NyBkKBmJI4+jK5M9hH5sZbxnvcdDKDwVQwCuw37Zbuuf4KXoYf+dfI
	 pZ4BLKkFonOZ/f3Caj3d3us2SgzwYGhNNi/rzOfk6bG/Nez4NlS4qEB2Z+VFKXYbSfyAJ
	 AvLUwjF3q29rsd/hEm4ksEKNacJ4yE93ShiPTFMVdGTpy+0rL4AwJ1souH+PdRKA9xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nqssLI3/q3wWCBHNd6CMW+gLk7W79BRjtsPp099MLHk=;
	b=5SW6BlW4tkiZKQUien1am4WuFoYEoPm3MdRyA11Is0Dq6558U+/5xIbprcLF5gBLSpQ8
	 F3DQEhAskvLuK2ZT4J5rfqvhW3wS8b2WGiQ4EF32An1NzeEWp8S63UZaccDnGKGpAIKkj
	 EiiTwyVWOwfikjAiPrm1Dh892c9rYLsOpCzj+oUZ32m8XIOPI2vxQ9vpr38mQf/HxVHnN
	 FMAQT90MEfurXbX23Mh6sY/S267ROwFCpyYn11F6kav35mK5MAmF86yhxg5kbtn1WY0oB
	 6ghoNDWOpnQGIQtJx3I+IN9cNLbOGayz8WHBNcSwSebE4MrmeyBWsQFrCbyLfQBpLGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UgDdKL0F;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4902606A69B
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4902606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UgDdKL0F
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86588998470so1445414a34.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797619752; x=1798224552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nqssLI3/q3wWCBHNd6CMW+gLk7W79BRjtsPp099MLHk=;
        b=UgDdKL0FFn3duJPKryNteIKBfvTS6e+zMIrm1uj3jmSmwywhT5MN0coMqlDl9IXOlQ
         LOXuhO4G/QAI29WQwFuHZwHx6aEBw46FuxnKp8u5mUC9rcsoO+CQRMXNSLCq7HJ1qFXh
         sa9dnCwFbG9NewR9pjuatlLT7Ho2X3jeHTXBvwvQDSDM2x701YgQuy3alPYkPOvdpbLT
         gu8MY7FS7KeUFTvyGwRD6EiO9MA0SqCWisvsqMDTem/Re9s0jcZybJQGjBgVTrlobm9s
         NUKf5zESJDXOWgApD1c88VsC05egOQ6B2Z2mpC6sJvHO/zn7qmHJSsk0891XZ6Mr0A1W
         lI/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619752; x=1798224552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqssLI3/q3wWCBHNd6CMW+gLk7W79BRjtsPp099MLHk=;
        b=Fn3Mc9YSjvjKFD4GIfXF28A9jBWc8iWVA+TGTjKq3LNZxtbsWdIfaBc8mIWF4kx7dp
         hEhObh7Dlsapuh8j5930rk+Q6pFaKa7bAsogbKvKkiExOJYmIptte/XphXwe27HQzW8P
         QJp+jt1iF7miM2NILqjo3SjuZBbG18offHn2AUxsP0mjHmpjpi3stZ6UcgSSIpkxCfFM
         XZHoqlh6WEPcQEHSJwXKEjsEO11GuRfshZc4z92AzmiT/c/sntr3e32Qr8r7bFG/kfqG
         EU0GtC7Tr83mRFeWof5Lu2FGgzA3603XjlOcAK+NN0ksPu8zMB3L2Y2SeG2L+JnFUAky
         ST/A==
X-Forwarded-Encrypted: i=1; AL+hErGRTvQcN4LZMCY74PBC7uclE9Q3prM4ZINguQ8QJDTsfQfMnXYcqibADy8O1i9Oi6jeq1iR7fs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnnE7yNr7fJ0RZ9BL9JP0XoDa/dr1z1qJ/8syvaqB+imOlnP15
	52wdHF34qsfFEhKehJWIYuTObLZCyRGJk5yvV7gqJ3WOQy3617GqMEUQdJiZwnRZQO8=
X-Gm-Gg: AZFdTZceMzj8xAvJBQkdIKQ/mG9ytiXOr2b/NNXmCTyBdf9PVLKtuqqoN4CWEAH/EWO
	5RkfrCKAm6qaTFHzSwnLhjizPWsJpr9N2qjyQxfzypB46LMjx+yoszkqeuqaLfbvmESUsfQnhJ4
	pHEqJZgZSTjJhNcSCE5PayOXUoEIraOQsi9WTBWqjkMRBUG84qIKE2ZeAsfSWmzheFndyI/eakn
	+jw8BH6GuBk+QoY+dszcR8kjKnnfajt101+v3oPiYbdhtS3fQe+MeDVZuANwAXkK4sU6dc+yS6N
	Fic9exGL0+uPxbgeo5jD7HcOiVp9eVZSbtRLYlJEgn9iG9a930ocGO26RNb8vmrH4v4seg3PHip
	yFyR9HtD2ML8ryFnlIZ0XL1lzUobJ6nnlIXJ05YNrNl+G7RH1SsWW9FeJRilSSV1bOyYl/UAIzA
	o5xQE9VtU7ALBRH+O6RwfYPW5TGf9F+BsBc8gEaS1aOhrZiHcqHf4PythfwI/3v7vT/GKCAx7hs
	z9CwJsLXmsWmd+UEVP0w0lVTbV/t21CZKMnlUbt/6RgCKpixOXBf/BwcjXnvYeeo1QY3K7bSRVF
	tpMWg4xwXemxj6FWfvpZ+PmmmIqqYYAtbWlg3MAc/LojW8nJBdyjJnMvWJD5oy3i8OFwPyCQFsI
	hB/UFcHGBEBx/9wUpEoJz/7dLtSCYd6q5H58PqUAzoWdm5pnetjKRWzepfuTwO2fAqvc7
X-Received: by 2002:a05:6830:a1cc:10b0:862:af88:e9bc with SMTP id 46e09a7af769-8663ebd422fmr1620300a34.7.1797619752537;
        Fri, 18 Dec 2026 10:49:12 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a3932sm12013481a34.15.2026.12.18.10.49.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 10:49:11 -0800 (PST)
Message-ID: <2a3d026e-6c64-4195-a746-119306107040@kernel.dk>
Date: Fri, 18 Dec 2026 11:49:11 -0700
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] io_uring: fix mmap offset collisions for large zcrx
 and pbuf ids
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218181023.118-1-ndokutovich@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218181023.118-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 11:10 AM, Nikolai Dokutovich wrote:
> The two patches fix mmap offset encoding and decoding for large zcrx ifq
> IDs and provided-buffer bgids.  Both ID fields start at bit 16 and
> overlap the region-type bits in IORING_OFF_MMAP_MASK: mmap() of the zcrx
> offset returned by the kernel fails with -EINVAL (and some larger IDs
> decode as another region type), while for pbuf some bgids fail mmap()
> and others alias a lower ring.
> 
> Patch 1 preserves the existing zcrx offsets for IDs 0..2047 and moves
> the upper bits above bit 31, leaving bit 31 free for PBUF_RING.  For
> kernel-allocated refill regions on native 32-bit kernels, IDs are capped
> to the legacy range because the mmap_offset handoff is unsigned long on
> 32-bit; compat rings on 64-bit kernels are capped at 0x7fffff, the
> largest ID whose encoded byte offset fits a 32-bit page offset in
> mmap2(); user regions and imports keep the full ID range.  Patch 2
> depends on patch 1 and decodes PBUF_RING directly from bit 31 plus 15
> bgid bits, rejecting IOU_PBUF_RING_MMAP bgids that cannot be represented.
> 
> Compatibility:
> - zcrx IDs 0..2047 keep their existing mmap offsets.
> - pbuf bgids 2048..32767 now map instead of failing or aliasing a lower
>   ring; IOU_PBUF_RING_MMAP registrations with bgid > 32767 now fail with
>   -EINVAL instead of aliasing, while userspace-backed rings are not
>   restricted.
> - On native 32-bit kernels, kernel-allocated zcrx refill-region IDs stop
>   at 2047; on compat rings on 64-bit kernels they stop at 0x7fffff.
>   Registration beyond those limits fails cleanly instead of handing out
>   a truncated offset.  User regions and imports keep the full ID range.
> 
> Tested on x86-64 under KASAN on the final series build with raw io_uring
> probes; native 32-bit and compat ID caps were not runtime-tested and
> follow from the unsigned long mmap_offset handoff and the 32-bit mmap2
> page-offset bound:
> - zcrx IDs 2048/2049 failed mmap() before the fix and map at
>   0x130000000/0x130010000 after it.
> - pbuf bgid 2048/32767 failed mmap() and bgid 32768 aliased bgid 0
>   before the fix; after it 2048/32767 map and bgid 32768 registration is
>   rejected.
> 
> The series applies cleanly on the stated base and checkpatch --strict is
> clean on both patches.

This to me seems like some LLM finding, because who on earth has > 2048
queues? IOW, why not just do something ala the below rather than try and
"architect" around it?


diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index 0714bb5a9616..afa3dd8f8e68 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -6,6 +6,9 @@
 #define IORING_MAP_OFF_ZCRX_REGION		0x30000000ULL
 
 #define IORING_OFF_ZCRX_SHIFT		16
+/* the id sits between IORING_OFF_ZCRX_SHIFT and IORING_OFF_MMAP_MASK */
+#define IORING_ZCRX_MMAP_MAX_ID		\
+	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
 
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 6b83a0c5e1a8..f539a0d1af70 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -1041,8 +1041,14 @@ int io_register_zcrx(struct io_ring_ctx *ctx,
 	ifq->rq.nr_entries = reg.rq_entries;
 
 	scoped_guard(mutex, &ctx->mmap_lock) {
+		struct xa_limit limit = xa_limit_31b;
+
+		/* the id of a kernel allocated region must fit the mmap offset */
+		if (!(rd.flags & IORING_MEM_REGION_TYPE_USER))
+			limit.max = IORING_ZCRX_MMAP_MAX_ID;
+
 		/* preallocate id */
-		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
+		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, limit, GFP_KERNEL);
 		if (ret)
 			goto ifq_free;
 	}

-- 
Jens Axboe
