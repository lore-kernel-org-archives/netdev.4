Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235167;
	b=nk2RqwqmR/VZBuD5BCUAoR6wihJqw1WATp1mu5A7QKXWMJHrOjDWVNAC2Q8DbKgv2RQn
	 JVevzCkbS02L7zfcsI5UTLl66MteGDnFg74yZK3N0j4ndJrHzitiZQN8Uaze6Btl2ldbL
	 Qwco0CpUCA4SeTDB/PUd//6Exf7yjO3UrGHRqCN6784P3pssmq+ZVA6R92oO1uth0+4gT
	 i3PKiN5GDHCtvy7Erz5ELUA2J5WCMwX3n49iiDSyu4YfQcamh1qD2Q1OTJ9ih4u0G4Kf/
	 mP4qFMwiljPV3iGWtDxnhqMMc/dCHM5we4ckot6RvZoNicOEe019hXD1236A+Inf+4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6ZTeK3jaGZI/QiYd4El64AsT7+hiFsDYwJoZVW+9pFs=;
	b=nWbB/zT3CjVF4kzqCMIhZyBGTF4E0DUucif07K53wAOMS40cjnb+28BQ3nU7Gh1bchh8
	 isKqpVq284f03r6EXwdulqnODGEnJVQ33dNqWM5iBRPirFd0OKKB2iwsvuGEa76wNeKk6
	 +SjbBCsSIntV18XTf/q2Pn4ck07tOTTATY7uHccaM4fKRgaHEHYUAp7qHEJa3GY1P3GXd
	 FadEBrHA6rKBZpFYtuAAesOH/c9jUo9VgHI8ZrxPglSQgkHZI7nJhKGz79YUBuT3YUzak
	 pqcpwIOlzNaGnyGpD9nIe4bgyjSkijeJzdWT6AFBIkgLwiaCPx76o6Jv08EzS2ZZjTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S48e57gW;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66C4606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D66C4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S48e57gW
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc28257948so28081725e9.3
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797235165; x=1797839965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ZTeK3jaGZI/QiYd4El64AsT7+hiFsDYwJoZVW+9pFs=;
        b=S48e57gW0QHtt0N4q7bfBjXqK+kYjw3DXaF2PiUrE5B9JJrv7L+jl1sqxQb2YC6l4h
         CdqMGYufaV+TF9ifzIuLmpFlhPMDNBNebh5IE1Iw6bWJo5MX1KdN5OeDcu3rM6De3snN
         pLteYn4L8VYreQ/7ETbplV+C7rQH3Dro+HmBaReDhYNIkUW1oD+T90V9UdT23jvZqu8e
         vPvMHLhxbFy2UWljoiysNrtC/GeyXroA591O6u17RqVfttpm2tmR3SZY1sH7h0xQbbGm
         0KEbX6RAAld03bcdOGxQu0qOxUGpWVBeYTDYSpuj2U4p4sW3lY2NbSlIKe8oUSJX6Asi
         41bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235165; x=1797839965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ZTeK3jaGZI/QiYd4El64AsT7+hiFsDYwJoZVW+9pFs=;
        b=sZavBLb/cYtytxb9rlW6bXmgq0PRVHBv+0DLbAPhAbK0l3VqN0uWlhL22IV+WYbD+P
         QuBjmXpAleLwxvpt0HlSvjvE7tQ/xKnWGx865uADSGDDqwP/3cWRCGQj1MVslGaylb0t
         /uRBwBwbaDyK51+EHP2fg9aS+mDDENMwgEoSAC5mUIgpO9it2iU2jJ2QkUTb+x6VkH0B
         ixgbfbgGnJx8zeD0d6PgW/lPjorc5COhuD1ldi6LxLtiseFJ7piXZQRSTkQ/kvWlz1xe
         o+T5zFhtD6ImH4/ZgcqArHL8qn1ckFcQjH0GRXRP6UNmXd4OL7cdd2E7tx473vckARzY
         IgCA==
X-Gm-Message-State: APuU4Z88+NkRlLcbP8acy6FGSbs9q+8jz+g63N8CHU3pqbyJIAm8Zgmq
	B5I4YGeMYE1pL2rattfJC6SHhZAyDdnRvkbFTPKPyxxjrDAOUNlXJWxV
X-Gm-Gg: AZFdTZeODXwjaoAl4aiWZAKWB5d+eDp8P3KJ0gRgYrcssiztj0zE5NyujT6KE3Ofqea
	AtO9bP49SjwImHDY66/SNb33wmvwyrvUxim1criOql9wMY7RB1CG6XVBLHkukOCPK4Eiu6Gz7v/
	jsOmMZYWQ0Af3tBrEYJGewxsN2PRnwgpi9RiQEYqc8A7DUGP70Ki7/7/y8Kt/jXRkLhYGrEtcMP
	vNFb+lsLNhW1mectqMSvIS+0vVeJ0znHVWnOKIKgM5BrK/UlMAhOH7XrG53VpVoLgbBhf3GHvXq
	UwTIIjEe4l3WhlEo3/il5FBvukR1REhrFAoU7Wbi9Phjq+s6d/Y0hZ1jqYI033niahk7oL5SC9U
	wFI/Ium8a2Uja+0/j6o80FH0gelsT8Nwtl8TZzczvBildf+KmwvNzZnvt10hQMwblDuIQI6/ZGD
	UdkeL+wj/YG6jBivNmx4f5rso5R3tf1J/r4J6LBrHZe3gj8gxqKA3P1CSWpJdno3WBh3jeKqBnl
	SEGmnbhejDSGlBYLe9DITKveJo/cZ5sx5Y2Abdy9ckaHPHhTzg3NWGAHDqjGopim6HP1BeWgTXD
	qs/lyNl7kyznBa9TkNWXggni
X-Received: by 2002:a05:600c:3f08:b0:4bc:3b44:deab with SMTP id 5b1f17b1804b1-4bc3b44e488mr66814205e9.29.1797235165076;
        Sun, 13 Dec 2026 23:59:25 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8000526bsm85796435e9.5.2026.12.13.23.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:59:24 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: skalluru@marvell.com,
	manishc@marvell.com,
	kuba@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch
Cc: netdev@vger.kernel.org,
	thinhtr@linux.ibm.com,
	jiri@nvidia.com,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH net] bnx2x: fix SGE page leak on 4K page systems
Date: Mon, 14 Dec 2026 08:59:12 +0100
Message-ID: <20261214075912.712564-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

Commit d27e2da94a42 ("net/bnx2x: Prevent access to a freed page in
page_pool") made bnx2x_free_rx_sge_range() return early when
fp->page_pool.page is NULL.

With 4K pages SGE_PAGE_SIZE equals PAGE_SIZE, so every successful
bnx2x_alloc_rx_sge() hands the whole pool page to the ring and sets
pool->page to NULL. Once the ring is filled the pool pointer is NULL
and bnx2x_free_rx_sge_range() frees nothing: each unload, MTU change
or reset leaks all SGE pages of every TPA-enabled RX queue, together
with their DMA mappings. With 64K pages the same leak happens whenever
the last pool page has been used up.

The early return is meant to skip repeated SGE cleanup during EEH
recovery after the ring storage has been freed. bnx2x_free_fp_mem()
sets fp->rx_page_ring to NULL when it frees it, so check that pointer
instead: it is NULL when no SGE ring is allocated. Move the NULL check
for the pool page back into bnx2x_free_rx_mem_pool(), where it was
before that commit.

Fixes: d27e2da94a42 ("net/bnx2x: Prevent access to a freed page in page_pool")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Tested without bnx2x hardware, on x86_64 6.12.117 (bnx2x_cmn.h and
bnx2x_alloc_rx_sge() are identical to mainline): a test module fills
one SGE ring with the driver's bnx2x_alloc_rx_sge() and calls the
inline free helpers from bnx2x_cmn.h.

diff --git a/drivers/net/ethernet/broadcom/bnx2x/bnx2x_cmn.h b/drivers/net/ethernet/broadcom/bnx2x/bnx2x_cmn.h
index 0bc1367fd649..ddf361805245 100644
--- a/drivers/net/ethernet/broadcom/bnx2x/bnx2x_cmn.h
+++ b/drivers/net/ethernet/broadcom/bnx2x/bnx2x_cmn.h
@@ -1002,6 +1002,9 @@
 static inline void bnx2x_free_rx_mem_pool(struct bnx2x *bp,
 					  struct bnx2x_alloc_pool *pool)
 {
+	if (!pool->page)
+		return;
+
 	put_page(pool->page);
 
 	pool->page = NULL;
@@ -1012,7 +1015,7 @@
 {
 	int i;
 
-	if (!fp->page_pool.page)
+	if (!fp->rx_page_ring)
 		return;
 
 	if (fp->mode == TPA_MODE_DISABLED)
-- 
2.47.0
