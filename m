Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583151;
	b=nCTICafR8SRkCGB+TReXVfVCEgLhegqkrFS0vCwH/jhChHmc9G2o0se8npu6/ZB1tAYi
	 mXPvRnv8bHYlu2d/35qPcpdNeTGqNLp+qkXzDbVJJAW3AmJ30uIVzvbVe3HPdxpew6goG
	 toIHog6bosx9tUxn6uJACdIMP1VR4N+ay8eUb+9rMnw9ycWwJYOowtMRBx68TucKjkVNs
	 z0xDbaAIHNbbH2gnsTWTXWe8hys+ku6IpJOZM71D7TiWECKn86ErBcMkABDCJGhwbThJP
	 TO7jze9RQ4LrKazhiexL+FJ5P3AhGg5ZSlMKv8ZYez+0C52UahcowzEcWog7FVdECVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cKUMMRLK7n29A7Y+TWVwtlzhkOl0ytz/P9OLS6L7RvU=;
	b=PobCZJGcd0Spas8i9XBqC9PAT+ZlHdNKKegcRtiL3p4vAHRsmlljYos3qZo0/A/z5NV3
	 rdmEraTmboUKYeBO4ipIdj4c/TtRah2/r5iy/I5GnSFfrb1pSWdZeTy9761FsBWnMO9kW
	 RZTgebw40UD1BW8wMqmnm2/ueJl5EDzsAOrDc1MvPnHQCMg4Jl6PUsyyWSvkCsy/TR/Vd
	 QKHMnxPd97PGfGGGVNGDT8ClJjDjZ0hIvAPQGSiJTUdcqz+PFE5NsblmYhJopzJ3crBeW
	 cYoYaBWwCw5WNvegSOosZaMr047ABnWvEA2yI5MccmN82QLmK7wD7/XFO+u66/OePeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gomEqPuj;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36CF606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 22:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E36CF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gomEqPuj
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so41084675e9.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 14:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583149; x=1799187949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKUMMRLK7n29A7Y+TWVwtlzhkOl0ytz/P9OLS6L7RvU=;
        b=gomEqPujIdYYa95j/U2VTnWNJ/hlafW0T/k9UOVJNUYTtxfilsKV9PgS4AqBBRPEMa
         vaNRYGL4RlEqrNd+J4BaQJqW7cG/22+jaIs27q56zz5Z2x5oKWis+mMp3PRd3XnAkfSE
         ku/GfrxdD41T1H4lv+jZFAcX9oy2cENpNu/Gz1l8GJ2Tzv8hMVTUgIvKawODccIqvUNY
         TEfyNVEAILzbmMFUxk338wAf4kqVjhDZUwxNSjo7sN+LgijBtE0CdQRVoCuUO1cjT9Ek
         N/yOB+3awcOFk4nasUkEKI02gcdVOcKkUw6LAsmQceIHtjff9cEBN5mBF4kDHLDoS8Hr
         zczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583149; x=1799187949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKUMMRLK7n29A7Y+TWVwtlzhkOl0ytz/P9OLS6L7RvU=;
        b=jxBHgY5YHzz4JUPj3zkifPhwqA+eyAU7t0jkHw/JYcLB7mc+Y8vdyvL/3DZggfXzzr
         A17K53COWeNb9MFgSowuJMZYBDD3cAjKvtOc1CQoBxPNG9M9xh6QMiIABiZlp9a3X9gL
         zbYYc/zSStuvzUptZMvKVsPNO1MPsNto8bQEI6uPLKUsi01Uu7szetnlOoqYffYJrPrY
         ingKhqH+jQKculvb25BerIwamojXq+9JdQ3wLddabnY7DHnRhIrgcYOC8RSi7/lWK9wH
         FSbtXSgV87U1CcIUK2Pcv0zBIeGMcHUv1VRPaw3TLzW0VCkpBEg/sAkQ0tezifyqTZ1a
         CJAQ==
X-Gm-Message-State: AB4q+uETXMAdJdO1D1RHGx0i2KgNXppsTi/ewvpWKF+YSvsvrtP0NWop
	oGrto3GAsoIKuWQM2DrUwbmxDXEGjnbBa6PAjwJhqF+4x2Uqxk0EWyuNNjs0Pw==
X-Gm-Gg: AZFdTZcrxNjGDPj5gwbjZVwy2Tr/u2wxruzX+zPDCQdSUqlO3lkLOf+l8YA+SCSgv1B
	Qr41OGn3iBvQwi4y3zc7wwl5r/NVMX3Dt2K3SwM9Kee+2SnCLJ7NNt85cGQcrAECTdSYsM4kDod
	hrvzfZbcr7rOukbpskyjCyUtDIPVuSG+CUaadBIVRmryCb3Nd+v1ne7BnO2/Z5zJoLQj6jqYf0V
	324vGmEW/woN7ZmB0QigKuNEtXvBvCGZL7mhon88UIxSJmcCW48GthfXdIp+mI2D9Kr0CJBuhGr
	Uv1GdYo3tFIBKYuWKx1kyQZMvfph9P+cDK70HBX3bCLQl8gR1zxGXQ51nH8KcDixSNF4klL/kIQ
	AxF2xK2NwPZtepkmH7mCD0SYe0TpjIKCRIIUO2LY17rJm3SuPHQCmp37UXZnmTFRCqqQE4igpqF
	8jPwrwwd7riIE3PmPUbYC0Flpb4EER7rLu6kR6pNl2evoMfHrVDknkZqQ6f8UyLZC0a2OlwnVDg
	nHQmcK1LS0keDM2tl4CGnFV8Lv9MgoOkReAzqWxcQXE0M5nJtiJJireFrli4o/czQsb/81YpV0s
	UDE9wHc++rj5nf2hFyhaiG9yJRr7ObV4DKUL1UlmRCC+jqx+xbvCq3xHyroROj8HSerCbMPKvWj
	OeRLsw+GyqHZXZxwEs87NZl0jlEIOZwMFtLY=
X-Received: by 2002:a05:600c:34d6:b0:4bd:b775:74e8 with SMTP id 5b1f17b1804b1-4bdcf8bec9bmr385580735e9.12.1798583148971;
        Tue, 29 Dec 2026 14:25:48 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm695122625e9.11.2026.12.29.14.25.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:25:48 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ipsec@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: dst: release the child of an xfrm queueing bundle
Date: Tue, 29 Dec 2026 22:25:45 +0000
Message-ID: <20261229222545.1239716-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

xfrm_create_dummy_bundle() holds the original route twice, as
xdst->route and as the bundle child. dst_destroy() only releases the
child when dst->xfrm is set, but a queueing bundle has no xfrm state
and is marked with DST_XFRM_QUEUE instead, so that reference is leaked
for every queueing bundle.

Use xfrm_dst_child(), which already handles both cases.

Reproduced in a VM with net.core.xfrm_larval_drop=0 and an output
policy without states, sending 20000 UDP datagrams to a multicast
address so that each lookup gets its own route. Objects left in the
rtable slab cache afterwards:

  before the patch: 20000, still there after the netns is gone
  after the patch:    101 (the packets held in the policy queue),
                        0 once the queue is purged

Fixes: b6ca8bd5a919 ("xfrm: Move child route linkage into xfrm_dst.")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
v2: resubmitted as is, at Jakub's request. No code or commit message change.
v1 thread: https://lore.kernel.org/netdev/willemb.26ccdb186d41b@google.com/

Found with an LLM-assisted code audit, then confirmed by reading the code
and reproducing it in a VM.

 net/core/dst.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/net/core/dst.c b/net/core/dst.c
index a1b58850d56f..6f0fd7f4ce2f 100644
--- a/net/core/dst.c
+++ b/net/core/dst.c
@@ -99,17 +99,10 @@ EXPORT_SYMBOL(dst_alloc);
 
 static void dst_destroy(struct dst_entry *dst)
 {
-	struct dst_entry *child = NULL;
+	struct dst_entry *child = xfrm_dst_child(dst);
 
 	smp_rmb();
 
-#ifdef CONFIG_XFRM
-	if (dst->xfrm) {
-		struct xfrm_dst *xdst = (struct xfrm_dst *) dst;
-
-		child = xdst->child;
-	}
-#endif
 	if (dst->ops->destroy)
 		dst->ops->destroy(dst);
 	netdev_put(dst->dev, &dst->dev_tracker);
-- 
2.55.0

