Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807387;
	b=Ct7gDTkl5v5LHhsXdF+EHdX05UQmfR3cNp8OhwtSuoafeF/7SlS/Bun0I4buqlov69Hu
	 c40dufcZ9Y2Up+17CuU5FKUUal+pY/8JCakGZpvshn1QmO1wRJQ3xRvSeYJfS8H18P+i/
	 JxvGXK1Hfnqb0uI+iP3nvduPEzlZ1gi6n3w/UqJQBqbCPV4aW0zLrhwmOWxQj5wK1i4Py
	 HLu/cMpEs1LyOuRihOkJWQOCwt+9lmP9N1J7C4ExUB3BuRD6h265xg2Dcx51htP/RUQID
	 sd9urOmLKcvjlA13mfXZdIYHQTdy8Qq6+ZSEjRA3HMhFRWxIgXkHAP/FAeypORPJ1qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rmv8nlg0LRM7jHCC9SHMyAfd178YxLAsEFUl5Nt3DvY=;
	b=ftP32vRQVRCHVQZW34vbnu2406qREhKw0NJNX9vEd++YN1ZVB7bIBM+ZCrJ0w2uZYBkJ
	 oWl8pN/PCL2BfBvVtyJtVdqfv72PTAIKvfBEYGlKdTqPy5xBx7aXHaVs6tHzU1KW+voai
	 gxLOQOxEYD0s626EwtCtLFeWLRhDM7QNYNlDFXw4ThUAzq88/GYvdwV/US/iUPZS0k5d4
	 VetjFWNDUdGH7S8cCSlZL0qFS7rapXGihKzgfS5Rrq1rqFVBQ1zy8NCzlXaO7L69XzYbT
	 LneEFPoNmcpqstspZXwmSEbTFQ0XanlDVKT0uuoiUekRx0ulXA734Tq8ODt/Flm47eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dwubbx8j;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12414606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12414606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dwubbx8j
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3866a784546so1012351eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807386; x=1797412186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmv8nlg0LRM7jHCC9SHMyAfd178YxLAsEFUl5Nt3DvY=;
        b=Dwubbx8jC13cVy5CvSV8EMz+1tBnwZ1RGHP9p1F8Mj5uXTIl92O8MdChRtgHh7H4e8
         APVkKhdxdS7F4/qsyYhVh9YwGbewe24MDmQUvKOmFnZsfk+WQvYJPyuMvMO+jyAx/NDy
         tDFvnp+PNXZGVjiP9wNr8Ym5H9pYFeptZJqHwAPkL0qr0mA16Baaq6fwovpMibxy/8jd
         F6NNmBI4UKUVtouiMlY74foAsUxS4fkINQOVq4mg382WgX73x4hvaJ8lYD78wO9TszN0
         YjaNsUlIrSvcV762kTAIiXOyAwqw5elCZwxxWx9oO2IDGdueu7Lj7SuwCO3LGCCyXZRx
         hItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807386; x=1797412186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rmv8nlg0LRM7jHCC9SHMyAfd178YxLAsEFUl5Nt3DvY=;
        b=z2z68B+q8ByzjtMNsaf/VkldHsdbfDNcQp5hYw6cNZgl6FUVdRSCXBR0ghIPzsi31e
         Xff/e0T14iqXmdNrxBO3RhROq3MY643p+ts8p1FTUSjFCwaqWbX4haycfrWYwi1z77c1
         enY4+6HmlJ5I9MEC2fXIdv+AnhBoHkSgWcaVKOqPodI3bCr2WnMX9G2W1diIlaw0Tl8P
         83xEC9zmpCBcwhZ9vPGkeD3XHhALhJtNA6rbpDj5eEqLraQYv6ptf9XO2wDsC9mkkoN1
         +hnpaEvQsPGzjMKnw3KLzO5SL7KBsI99BldkVgjb85NU8uF6YsW7wH/u0k+Jf2Qnvfxh
         3FHw==
X-Gm-Message-State: AB4q+uHLjaWvqBAlcV6LgNNdpVvOvla67jVRnA3OQ++18tZNT3TaWRSe
	/ppnhGnVRyo4OqqHlr4he0udP1VAV+ylegZ+y1o8UnziKKBPaQmxScDn
X-Gm-Gg: AZFdTZexpmXkEvZQZNZyZ4hNSiJN48j09xVkbR2RYyNvDyGeVLwsJa5QXujvv+ylWKA
	id4aosFNCE0c3M/rroZNesyKI99V9f1h1BSHMbcBwvu2kN5ZlQAH+qGNaxGA4MdgRB9ck3posud
	Uesm0iqQHtUXJenSsT/bcALVqhwB21/4VWKc4RM99PFmpDJBwPnKzk5Gp3odNgjg3Z3Kzfu4INC
	aZUK6K2XUOUB9mWGIZroxsWhC1OudJ96NHhy9wjFSje8zPPiV0aS2TOcoI+xK0K7YzCrIfd/QZJ
	5oFJ3QB7kdb5w1/ShDuv7MjbdOR+c93PS6EubJPNzTKKr4hUuDdNKDf1lTjY4IH44kqjyAJC1IL
	akYRujOWGpvo+XKpeMgwa2AHzCn6pU/TlW9y0QLQOYKysR7sSntbOG6eeQxwJHNxM/iQTCP5S92
	Oo3T5XDMYFez8tBpO9elX5Fx/QFU7WUGm/oTIEg4GTb9rjLzAGgKNxuoG8m5tQNyyZZO/n7vWGj
	ro/60kxgDyrzSwHJXhY4J7bBPYwO8cq3Ex1CJymspbWh0GDNgCrdV8Zf1PFrb9R0o4LS1tSyYV0
	VQqwSbzXeXw7tNL2eN+Br5hhZrXkzZhy0cVyBuJiPmvKK6qojjZcpDsK5egolbl7760BuujRwyb
	l/362XPe8oHTDXf7+owtQ7soHcsFFfPJI4My4Y+Tl7qjCQl2wbZdDDQBjpDFJELwgUJeWE8oGbw
	==
X-Received: by 2002:a05:7301:7d11:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-389bc376e1emr2042079eec.24.1796807386203;
        Wed, 09 Dec 2026 01:09:46 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.09.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:09:45 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net-next 1/8] xsk: drop unused control buffer fill helpers
Date: Wed,  9 Dec 2026 17:09:26 +0800
Message-ID: <20261209090933.58563-2-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209090933.58563-1-kerneljasonxing@gmail.com>
References: <20261209090933.58563-1-kerneljasonxing@gmail.com>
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

When checking the users of pool->heads_cnt and pool->heads[], I noticed
xp_fill_cb() can be removed.

xp_fill_cb() and its xsk_pool_fill_cb() wrapper were added by commit
b4e352ff1169 ("xsk: add functions to fill control buffer") for the ice
XDP hints support in AF_XDP ZC mode.

The only in-tree user disappeared with commit 93f53db9f9dc ("ice: switch
to Page Pool"), which moved ice over to the libeth_xdp helpers.  Nothing
calls the helper anymore, so drop it together with struct xsk_cb_desc.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/net/xdp_sock_drv.h  | 17 -----------------
 include/net/xsk_buff_pool.h |  2 --
 net/xdp/xsk_buff_pool.c     | 12 ------------
 3 files changed, 31 deletions(-)

diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
index a40ad3f90f13..cb81f5fdc95b 100644
--- a/include/net/xdp_sock_drv.h
+++ b/include/net/xdp_sock_drv.h
@@ -16,12 +16,6 @@
 				 NETDEV_XDP_ACT_REDIRECT |	\
 				 NETDEV_XDP_ACT_XSK_ZEROCOPY)
 
-struct xsk_cb_desc {
-	void *src;
-	u8 off;
-	u8 bytes;
-};
-
 #ifdef CONFIG_XDP_SOCKETS
 
 void xsk_tx_completed(struct xsk_buff_pool *pool, u32 nb_entries);
@@ -83,12 +77,6 @@ static inline void xsk_pool_set_rxq_info(struct xsk_buff_pool *pool,
 	xp_set_rxq_info(pool, rxq);
 }
 
-static inline void xsk_pool_fill_cb(struct xsk_buff_pool *pool,
-				    struct xsk_cb_desc *desc)
-{
-	xp_fill_cb(pool, desc);
-}
-
 static inline void xsk_pool_dma_unmap(struct xsk_buff_pool *pool,
 				      unsigned long attrs)
 {
@@ -427,11 +415,6 @@ static inline void xsk_pool_set_rxq_info(struct xsk_buff_pool *pool,
 {
 }
 
-static inline void xsk_pool_fill_cb(struct xsk_buff_pool *pool,
-				    struct xsk_cb_desc *desc)
-{
-}
-
 static inline void xsk_pool_dma_unmap(struct xsk_buff_pool *pool,
 				      unsigned long attrs)
 {
diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 02e89350faf9..9fe60f94c9f7 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -12,7 +12,6 @@
 
 struct xsk_buff_pool;
 struct xdp_rxq_info;
-struct xsk_cb_desc;
 struct xsk_queue;
 struct xdp_desc;
 struct xdp_umem;
@@ -142,7 +141,6 @@ static inline void xp_init_xskb_dma(struct xdp_buff_xsk *xskb, struct xsk_buff_p
 
 /* AF_XDP ZC drivers, via xdp_sock_buff.h */
 void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq);
-void xp_fill_cb(struct xsk_buff_pool *pool, struct xsk_cb_desc *desc);
 int xp_dma_map(struct xsk_buff_pool *pool, struct device *dev,
 	       unsigned long attrs, struct page **pages, u32 nr_pages);
 void xp_dma_unmap(struct xsk_buff_pool *pool, unsigned long attrs);
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index 5ec092f7cb6f..971aa5bbc983 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -130,18 +130,6 @@ void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq)
 }
 EXPORT_SYMBOL(xp_set_rxq_info);
 
-void xp_fill_cb(struct xsk_buff_pool *pool, struct xsk_cb_desc *desc)
-{
-	u32 i;
-
-	for (i = 0; i < pool->heads_cnt; i++) {
-		struct xdp_buff_xsk *xskb = &pool->heads[i];
-
-		memcpy(xskb->cb + desc->off, desc->src, desc->bytes);
-	}
-}
-EXPORT_SYMBOL(xp_fill_cb);
-
 static void xp_disable_drv_zc(struct xsk_buff_pool *pool)
 {
 	struct netdev_bpf bpf;
-- 
2.43.7

