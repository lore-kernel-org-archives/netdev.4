Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832813;
	b=FkaIeRDdTC0+Tk/GNhaiwzcA0kFUHjoZJQuFA1nZFjZh+T6gh1Q02VC0XxLkDj1YwyPf
	 28kiQwnmazporfhuLQtlhQ+Yx6TjNxAQiFmm5LC03tCXv0Az6F3wchEPPKdiYPkkqRsNz
	 dhrNSf0GgbmEkb3ozON6NwVbpmzXXfc2clKbJaxasQlB9VRH9mEuSJm0O3uJSUtge7noz
	 5Kx/obqBDFntI3/yP/ZzGuFkoZdxP1GSeFwSf8eBbVvmbhkU5A4I9TE2hmMS7GQ5+dv2W
	 ZHCjhPVxUSUYo/h7DAJfa9JKmO93zbqkPC5VRFzrT4Vz1NnWWsubvAKk1+eztjD8Yrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cj8RVelNpfzdwQXoWzh34nzNMBGWSf8uJjukmJFqYiM=;
	b=e4bdbCPe7Bw6gYmiZcxeyoH8lYVeJX55mwkulTg2nH+FQVArSY582U+GUyKoG+CN9htc
	 S/OUhbPMHTjvbVeXdJaQbhHbnYRGWmq3M89+RvQDFPePfs1bfdOLtF6ls9e1l2SaAVCkU
	 0aiP0EUeqb1PtwnfmF7Q7sQDgANWD5ZPh8nzb5P9MQ40b9OaB+JUaVXBonXEJLWa42Idw
	 KfO54W2+vdmNqDPfvSZJyKl0Kv/DUmkcFeVAwnhqjY4i7TkKe4p/3w8TM9+qtRsk6loUD
	 eJrYrAKQOB0SVk29tFH4XbE6t518qV4J2tRyvOpETqAhB7C8Ewv5pywms+pcW7L/Mow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xCS4An//";
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5ADF606A685
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 19:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5ADF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCS4An//
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3c50f9a4c51so43572321fa.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 11:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832811; x=1799437611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cj8RVelNpfzdwQXoWzh34nzNMBGWSf8uJjukmJFqYiM=;
        b=xCS4An//sjac9bEL3LcCR34k86aeaHJgut9ZGAaSbxVuOY820oGHxjGLkwTpxDGrIP
         h1QJMgHz2jSZqlf6rlhlV3VetM26eRmaPX4SQWMFjaz32aqwuqWcmpozK2LjVi5wRSN7
         c2S0CJ+eu8aoVPiyxKmBhJztpLLXS6i3HR7yLnVqEp8aiN6ixqLozlNJm4S8FdgVX7va
         EuIWe7cf34KPGzvKviyJeXdUtORYwbKQRYCMTiiKRJpGwE+4znn11ll0pdmQtOb4CJx8
         S4AXsdj24VcmKk4DwR/ftidP1juu1CkN+xJaCY7vzuUZmabLUberw85eM26YM0/GslU8
         dl6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832811; x=1799437611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cj8RVelNpfzdwQXoWzh34nzNMBGWSf8uJjukmJFqYiM=;
        b=NWGZqs7n3gTVitmc9xoC69SP1U0Nfc7jrkKZN/LuSk5uHvuiSAYKBfRyaKWkZmJm6y
         vD4i0LWKOle8woICc1V3OV1JyFA569G0hhJiUJ3IY1WrF/OpKXuyRABwgd2xn2vRIj2o
         /JCtpW9cZo9wfuYkI7oejChA2CxHFyhmE04SiN6cUf4tArcJsG4gVu85dpXFkFO+ZEdr
         D7VaEtKfQT/vi2JbpYlmjdPa1hHJJg4cOxTt4mBMlPTu+2oYuQ7XClaNJW4O8ItNiFxu
         BDy6QzvXZzRvxpj7PlRTOOMiwHX+ubJ0FPZuZQoB/MiWCuOXjlw0s9FZNCvLOvWy/W/0
         vXUg==
X-Gm-Message-State: AB4q+uERBMWOabuVkosIRCFpwyoeOQAvFw14iM5nBP+SBiaJbB7CJud7
	Q+UTaZI+6Qhv5TgkXwRdH8O4u9x7cLxK4I65Oeh/CsBEGXBlvhzP5FuODIr9MExv
X-Gm-Gg: AZFdTZc71DBxhHzroYCyhxt7AcOR15ikfzQIm2L8jmo7C4ofc2/dvpCCz9T7YLEgT4v
	qzE/c9wFZqz9UHkrTgkPIOTsk/NttGeec0uUvG0UKONrfporwSxW7jRA/oN9rDqnMdcck4/BTMv
	9K8QWzxsXmqmEFXX4WCWFLC/xtGQkZUNhFfsYIm1Tj9ey9CbtMeWOMoSF+ZElEIYApTNRk96ZUN
	v0AR6iHOM2YgzixmyJywFcBtGlgR06Zpccr8BnRbxKF6qt8TAVD2iug49krdkl8Y226b3GaxRpJ
	kR8DvOrsXa0818Xa4rSIn9n1JXZpzAN+cYlRdhBtPXeEv2d2bo946FkLG/HCO1CiBf/4at/ql7v
	suN4jcy5jUFgHYZXdWkIUhG9B8UQhtJHgBvLyGQwkhhBPnqQbwkemWoEx8SlsyPoPwgr2GkhgUv
	xcTG16dyjcH+JJi5j8QORD2hJHuVJDkI4CH/WvKmuozhm6VzYWyaFuEknxoU7B5ggYL9oVaeFyW
	H6QGk8S2mDhl15GWxvK8VJJOkmtptXlSCyDAlUUqj2I/B/l15Z24voi8uAdPGMTyWvyDe0uO2aW
	p2mtcVDeRkupeRoEYhNnCEDPaOSYxecSPAYPBH1OXYjOblL3b7YTRNgOHxmKJhJTjETw7OyvV2W
	8YkBXjZvwo5XAVjH2N/deJsynbqP/J/KZIlc/orn+6s0MrjJ8+v303XyEmwFrTv3slTU=
X-Received: by 2002:ac2:51d6:0:b0:5c5:7a60:92ae with SMTP id 2adb3069b0e04-5c5a3d2fc3fmr6467953e87.43.1798832810846;
        Fri, 01 Jan 2027 11:46:50 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:49 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 1/8] xsk: remove DMA requirement on xsk_pool
Date: Fri,  1 Jan 2027 21:45:31 +0200
Message-ID: <20270101194538.934666-2-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Software devices like tun access UMEM without any DMA mappings.
pool->dma_pages requirement prevents such devices from supporting AF_XDP
zerocopy mode.

Remove this check and leave DMA mapping to the driver.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

Instead of having an exception for software devices, to me it seems like
having DMA setup is the driver's responsibility and this check is
redundant. But I may be missing something, if so - please let me know.

There also was a conversation about this on the 2024 thread but it was
left undecided. Link:
    https://lore.kernel.org/netdev/75b6f7686c03519a1aaeb461618070747890143b.camel@redhat.com/
---
 net/xdp/xsk_buff_pool.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index a1951582e5f7..36e5985f25a0 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -262,17 +262,10 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 	if (err)
 		goto err_unreg_pool;
 
-	if (!pool->dma_pages) {
-		WARN(1, "Driver did not DMA map zero-copy buffers");
-		err = -EINVAL;
-		goto err_unreg_xsk;
-	}
 	pool->umem->zc = true;
 	pool->xdp_zc_max_segs = netdev->xdp_zc_max_segs;
 	return 0;
 
-err_unreg_xsk:
-	xp_disable_drv_zc(pool);
 err_unreg_pool:
 	if (!force_zc)
 		err = 0; /* fallback to copy mode */
-- 
2.43.0

