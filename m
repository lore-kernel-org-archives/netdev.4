Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617434;
	b=yXolvCHPSJgCHQD7NtvjI4UfITBmk6kz6o6naIjuedW3QkRloy0dzITUfG8HVhvDIWbQ
	 SjkJQdA9vWmSjeRzM6F5oDhnLpnLsUWefrisaMuay+ETeOX5Bz1pgVoJYAy9bw+Be/1yC
	 KMRRrkgdzPyXlH0ltNR3qiCNeFkIpCVlposLfXPWpr+0flsHclBOQ56L0WjeAUxsBFQAy
	 f3DS7sV0ypMy08ZAMvblzsvpTc1PLrGVjiLKA8CyYx6WNEmK4GTK/CqefJWiUjkOwGMCx
	 7OiwZUh3XnDQL2AwwCeIOqkxVMyNQ9b5WpeGzUM3GYuqboLzVzKR37Z46vWQkjKgb1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UjqA98zHHowjMrMusoOd+ih9kAGxlYu7IPeSLk9BlwM=;
	b=p1p3u/D5U6lmQtFCjZTGf6fiVrzkI8/5DcrU/RTMTNjzMz6dbXBsnNnzEDu+oW+QGsON
	 Clwvsvy93Zp9fprD+MFFYv8DFMXMzKrRd18bVVeXUIdz68Q9HKMFguORWRzDXgCMPHKwJ
	 GOm8UDf4gSnH2BCCHAASO4A4DGNuJVPeb8ESNFrBCOgqK3UP7ZYO0nzKPY+Lwj6T0TU39
	 Hyavd+XFcRzyAtwuYoAXOYbLHwhxP/FbmG4aU8jw/S7t4WxEzV7lNABocvBGfyiEnxPaj
	 zVGAinWY+TS8QHpT+WwpVWsCn22f0LyihmDlYgM+esXpC20lzi+/4ZDbzmT+pHi0Kdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xo9WL4oO;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FC7606A68E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96FC7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xo9WL4oO
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-560211b9935so22159261cf.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617432; x=1798222232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UjqA98zHHowjMrMusoOd+ih9kAGxlYu7IPeSLk9BlwM=;
        b=xo9WL4oOghc/cJ2YwC8yBoq4Kw7hSruqplbp3qsnT+mVAgRsuVJ/pGIKwx52Y0DvFG
         DHlSQDJYxV0nC5MtX/R81i++qTfQOMLPapZpqhL0Na3OuJH2FbWdLt9c3y49uE8OKYQU
         TKDEwfo/VZrTqZpj3ejnCginGTMqwRwIZLwPxMWE+FwlKoRicjNiz2BLWD4FfFmnpGbm
         WLD8WtksMbrWnErUDV1mqF3R0vR/VSS9WzdDFU9QlzZMoiy1ij+htGdCneUpHEHgHZQ9
         zAbv02N33M+1aUJemQDemQ5Z0NGOmjceq4C5Cr5HGBqDJjKNP2AtkFuzIH1ENx3AwtJO
         FWSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617432; x=1798222232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UjqA98zHHowjMrMusoOd+ih9kAGxlYu7IPeSLk9BlwM=;
        b=fBluiMLISqNQsjk53CPY3aSc4Ihqeoq5GUco9y9XiZ5Fr3voKjHJuY+bmXPERC2w3x
         zL8r5y1JBlJUdMOzTbCQ9agJsLIeMGXAKwnErTDB9tNzqB/fuJpiLOnQcSRGJH90LeQo
         us/pmbzMHgXU0wigNsL8zCgY+FN14CrbfXylIFUm98W/3BInLh8m8O2gx8NXDWpLInb+
         2QbRswN/GIa/4TPhGlMztSVu9yzZ9dLwcR5RLWEEEebD9F/ITzMhcS8/bih0vDDXT793
         xvJfcgQhJ6kfZmoPy8FzpCNaWWrLMZu2JxCtcxG3V4ASiP1dqtS6mFe0sT+yyGUl4/kX
         CoWg==
X-Forwarded-Encrypted: i=1; AL+hErEZPCXaBDwzVL4jfAnnVocnLu759kOA/Qog2VQDJ6QB3k6w2stOvZK+TrGK0VskwIGEWbOh15U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWnGaLzmq3hn6UEUQRGgKU5CWgoyPqOSH7kCejyCHD0wTw0Rki
	MilYq174cQsNCSIYjNEVgYGyzR6NaWPGdZNTf/QjbGITDy/5h/s9fl8v
X-Gm-Gg: AZFdTZcxb/wKpkz13vcatl8uhTgSRJnWmfyNnWA0drCsf2xCq3W9Ln6gdFu5OyqsREL
	hrRrjkMl5mfZXiuEAUTJU1jnms9UjmDx0uA+S3IZGIz7kCqNYDK0rFpck/YXVhcmsQS9QJ+wH2b
	h4OhY3bLd5di+KdR2/3tZ4RkJCIr23oyHE8Rfa8nXvCvRzji6SItAsBJsF7O88UxFxFyO8fNeFK
	5YWEU+Uaa5PESOejQP1sXEJ8HScNS802vS8YeeoFy8JsidueLCq42GpMyvnfL3623VRPUKYmEud
	kAssSwmXRZY1U7yqHxZEpo9ptXJXmvSwf+Lwze/e6BxJbezLsNSyqntQK46hdAxUed9+0pVc6CH
	oA8s58JwLln0uR3z5KfP2dr9OCZXBCnlBkvJ2+omNpKeO8aU/bs/aw2F+FfhjI51Nap+wMpRK4d
	6vEH4GgKG5Z0vhPmHWBCofomHuHctCoZzQ0R2Iga0c5ImsPaopoabmbkQhh3dmn6qY4s8mqT8K2
	jPac9w7djhpdoahtgbs6u3gDu2bW2F9nPcFaMS70Qb3OV2MgK/zabGDw5SegsTLA0tDHdFO+tGC
	btOGGWvJdpgEcnqy0RWF220OK8CBp49pgIPY/gR7BWUEVJY130ivjPzg6NhagxNwrofKb/QpFrK
	lT3EOM6/n1OM2pZ/7tJWMftYTtg==
X-Received: by 2002:ac8:5f92:0:b0:560:35c5:8e1f with SMTP id d75a77b69052e-56050afc7dcmr114725721cf.75.1797617432354;
        Fri, 18 Dec 2026 10:10:32 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bdb88sm74387736d6.6.2026.12.18.10.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:32 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] io_uring/kbuf: fix mmap offset decoding for large pbuf bgids
Date: Fri, 18 Dec 2026 21:10:23 +0300
Message-ID: <20261218181023.118-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218181023.118-1-ndokutovich@gmail.com>
References: <20261218181023.118-1-ndokutovich@gmail.com>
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
IORING_OFF_PBUF_RING | (bgid << IORING_OFF_PBUF_SHIFT), where the base
uses bit 31 and bgid bits 11..14 overlap the type mask.  For bgid
2048..32767 (and 34816..65535), the mask no longer matches
IORING_OFF_PBUF_RING, so mmap() of the just registered buffer ring fails
with -EINVAL; for bgid 32768..34815 the bits wrap and mmap aliases a
lower bgid.

With the preceding zcrx offset encoding fix, bit 31 is not used by any
other region type.  Detect PBUF_RING directly, validate the low zero bits
and reject high bits, and decode the 15 bgid bits stored in bits 16..30.
Reject IOU_PBUF_RING_MMAP registrations whose bgid cannot be represented
because bit 15 overlaps the base, and document the limit.

Reproduced with a raw io_uring probe on x86-64: bgid 0, 1 and 2047 mmap
their rings, while bgid 2048 gets offset 0x88000000 and mmap fails with
-EINVAL; bgid 32768 registered with mmap produces offset 0x80000000 and
aliases bgid 0.  With the fix bgid 2048 and 32767 mmap successfully and
bgid 32768 registration with IOU_PBUF_RING_MMAP is rejected.

Fixes: c56e022c0a27 ("io_uring: add support for user mapped provided buffer ring")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/io_uring.h |  3 ++-
 io_uring/kbuf.c               |  3 +++
 io_uring/memmap.c             | 14 +++++++++++---
 io_uring/memmap.h             |  4 ++++
 4 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index cf1afd11bb87..520e4a4cc0d7 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -916,7 +916,8 @@ struct io_uring_buf_ring {
  *			io_uring_buf_reg, instead it must subsequently call
  *			mmap(2) with the offset set as:
  *			IORING_OFF_PBUF_RING | (bgid << IORING_OFF_PBUF_SHIFT)
- *			to get a virtual mapping for the ring.
+ *			to get a virtual mapping for the ring.  The bgid must be less
+ *			than 32768 when this flag is used.
  * IOU_PBUF_RING_INC:	If set, buffers consumed from this buffer ring can be
  *			consumed incrementally. Normally one (or more) buffers
  *			are fully consumed. With incremental consumptions, it's
diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 78d29008919a..55fe57b1eb4f 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -651,6 +651,9 @@ int io_register_pbuf_ring(struct io_ring_ctx *ctx, void __user *arg)
 		return -EINVAL;
 	if (reg.flags & ~(IOU_PBUF_RING_MMAP | IOU_PBUF_RING_INC))
 		return -EINVAL;
+	if ((reg.flags & IOU_PBUF_RING_MMAP) &&
+	    reg.bgid > IORING_OFF_PBUF_BGID_MASK)
+		return -EINVAL;
 	if (!is_power_of_2(reg.ring_entries))
 		return -EINVAL;
 	/* cannot disambiguate full vs empty due to head/tail size */
diff --git a/io_uring/memmap.c b/io_uring/memmap.c
index 99f9b065dbd1..37efb17d2ce6 100644
--- a/io_uring/memmap.c
+++ b/io_uring/memmap.c
@@ -267,6 +267,17 @@ static struct io_mapped_region *io_mmap_get_region(struct io_ring_ctx *ctx,
 	loff_t offset = pgoff << PAGE_SHIFT;
 	unsigned int id;
 
+	if (offset & IORING_OFF_PBUF_RING) {
+		u64 off = offset;
+
+		if (off & ((1ULL << IORING_OFF_PBUF_SHIFT) - 1))
+			return NULL;
+		if (off >> 32)
+			return NULL;
+		id = (off >> IORING_OFF_PBUF_SHIFT) &
+		     IORING_OFF_PBUF_BGID_MASK;
+		return io_pbuf_get_region(ctx, id);
+	}
 
 	switch (offset & IORING_OFF_MMAP_MASK) {
 	case IORING_OFF_SQ_RING:
@@ -274,9 +285,6 @@ static struct io_mapped_region *io_mmap_get_region(struct io_ring_ctx *ctx,
 		return &ctx->ring_region;
 	case IORING_OFF_SQES:
 		return &ctx->sq_region;
-	case IORING_OFF_PBUF_RING:
-		id = (offset & ~IORING_OFF_MMAP_MASK) >> IORING_OFF_PBUF_SHIFT;
-		return io_pbuf_get_region(ctx, id);
 	case IORING_MAP_OFF_PARAM_REGION:
 		return &ctx->param_region;
 	case IORING_MAP_OFF_ZCRX_REGION: {
diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index e688720b9e3b..fb7b49d227bc 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -13,6 +13,10 @@
 /* Largest zcrx ID whose encoded offset fits a 32-bit page offset (mmap2). */
 #define IORING_OFF_ZCRX_COMPAT_MAX_ID	0x7fffffU
 
+/* PBUF_RING base occupies bit 31; only 15 bgid bits can be encoded. */
+#define IORING_OFF_PBUF_BGID_BITS	15
+#define IORING_OFF_PBUF_BGID_MASK	((1U << IORING_OFF_PBUF_BGID_BITS) - 1)
+
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
 #ifndef CONFIG_MMU
-- 
2.43.0

