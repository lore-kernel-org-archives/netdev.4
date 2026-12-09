Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807414;
	b=wbp2xvIH9uYCPaOIhnBWiWBQb5K2MXT92AbN8i6UwfLQjZlmpBAQNUMr4EzYG+L+Q7dC
	 c9TGcZFGjFGxbQUEuBng3pW4sRYfe+TSmJ/Byuk9g+lR20C8uAReLpS/jq1JRnTiOW6jo
	 p/Vm5CyDJpdulBrcnS8pSqA31qIioGBjNuvD6QOjJ6OyiSi3g55DwVkR0WKIp81fQ0ni3
	 zs8IYTdSmu9V8HE2PRu7l3asKpAEYZfdlioFiO+jKbDBEycnXcNyJZEE4u5KJZBSxjTWs
	 KemWBg9VpIoAZFc6smevSAmt9hr/l28DSF+8WLjQk6azT/LbCSjGRIQRdbiQcNpKCqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2mw8GRkDc8mb+jJPRwueTlh4PfBDt6RHlQPbkZPyDdQ=;
	b=R9znQx3hGa5DhIw072uDzqj+FX8kyi8/3erFcUrReXXWkq0TxmBRLotu0WLFM5uhHSMq
	 g2WYOkEkpBd4MZO/IVZUHiSTHE2oUCS8z29qshZ0T+ydGeT2/8TWAYMhjGxiE6zogYlCD
	 Ry+YuUHXtocmCIFrvYT1tUmLO5xQVoURjhLfj50ddKySl9f7QzZ42eCwISZddPVmc3G1q
	 YuQ4h8x8y4utm3bIFGurgjzS+ABExJgxDwqHFXC+kqZPPWdMjSJPhgC/01CRt0NsRQ578
	 N63wZOwuDX10XKo1NnkhwF/8pkyLQUqTjU0xt50leNNbJUxqR/Xjn/m8S4/8cmtbDCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9RGXQkz;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82007606A680
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82007606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9RGXQkz
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-389b2887035so782466eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807414; x=1797412214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2mw8GRkDc8mb+jJPRwueTlh4PfBDt6RHlQPbkZPyDdQ=;
        b=I9RGXQkzCF8bN5LY3pDmRr+rXH0Ipv/kwRFNrlhOd0l6vYhheG85MXmCDOqKdp+Vtk
         Fwf8oUyGd5lURw/9eQ5yn/YmQZySVYEVnvcjPw21fpKIn60syEspuf7o8Cj+u6dhc9cy
         ISlRUxP2EmyJ4vAvixdNAF3YJtAsnj0/XROpXvieE7xxqQY+B0TkDAlbHUdrzjouajQh
         IXJA4S7AVHsC+5cmtfXw8z8t1UMkwjkpfSHd1d85IiYNiWghknpzpqVvsiEw/XAdSjEM
         4GCCnLSbr3W1a8ziZfuFIFI5GtG9Zy56sDMDZquYZ0zW/SriwlOkvg3qPLga9VgdlBAv
         lcaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807414; x=1797412214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2mw8GRkDc8mb+jJPRwueTlh4PfBDt6RHlQPbkZPyDdQ=;
        b=kC5A9KiK+n0n4l/6LEDxYHKOrO1dujiY4LfWX8v2KmFuvg5lA7Jk8IOD7itvi3IuJU
         XvbzAca1TeTjsDPGOs+qGO4w6h/laVuyu1TcHnVxqz7joH05Wta80GJdddYSBrZ0atb3
         7nQBuK/jyEfwhUKbFB8LlAYnukoQhNJI6qcobMV06e1tuVyc8YHO3eVR9cr0eQwu98f8
         FPaouNLXCi3ka8qdo+ewyMf3I242j0iJNy5epwNhZU/aC97cnNCHYXNjskk6w+PELliA
         qOc/+jqDhm1vBuBNuc8YKNqOKeWFS05O0qyDfVER9jQOlJKM+SbNv1zb6pGZCfPFw4TP
         NtsQ==
X-Gm-Message-State: AB4q+uGVsyVKqQOipg+O6C5an6OCsArN3Zbncsg145rYpT11P7JIBJdV
	G5yjHtvRV2U59apjQKQOP4sbmVmsKMPYrfc/d7i8wuq0OlG4wwWoAE1r
X-Gm-Gg: AZFdTZd7W6I5VNpZfavwllrXnumelulQFJS8Tv7RuPk3qy2u6AQd2aG2rN27W+ACX8r
	k4Ncdamd6Uh7TDYMLWC59huZ/1GZk0CXAUx/rQHOcH7qPjuMz6W9Y1CnQBLRhDkEQid7RT+T7hc
	jNLe9ETkBIY3RVC8hgeVYvdmZLwckafOa8B48B0nNeF/IxW52vAyQ3HFW+3aIBdVlrEcNdLGZNW
	LoOu30jULFkLhPFMH6eKKXoEZKTogLcbRPn0U4XpyygVnkW6oMaInRsQHAKb8oR5fimybjLkCEv
	pd86HoGt1G1arrriPePVMJqWrEHhvwCikifSqg4zasvQYPR4QouJn/QkO41PW5a8EixdQbJQw2v
	1lhiXBeCzAEawIWIqM+dNtM2tw0Pfc4hJi5gsQUsyKwl2wm6Caudm+h70ajJ0clmQrQ5actn4Qn
	NFOR60C5N8JQTe3mcSsarPpvQxre5biQ83RCJOsahMGEyMiDbYze7/BTaQFdNA2GO9hQWPOfDdm
	Zmt3kyZ+L+BUPhORX+MbpMWl3cF/5Yk419YUXhF/9Wrh170sIfuf6WEy0DRtR4YPAEBx0qRWU5d
	rFE15PaFnq2XffSdZ6ThfQEcRqNVT1zHKBXGXZj681FyPkSN87v0KmM58aZKN5ad2+geCgmacW8
	J8dx0sEoWnyZxmg5PAsFVbQppjdTKuPeGEhrFPq3dqJyAs8Ocs5Yd+ayShYGwYMDcJflcJfN6Tg
	==
X-Received: by 2002:a05:693c:69dc:b0:386:a70b:75dc with SMTP id 5a478bee46e88-389bc54f4abmr2113766eec.11.1796807413671;
        Wed, 09 Dec 2026 01:10:13 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.10.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:10:13 -0800 (PST)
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
Subject: [PATCH net-next 8/8] xsk: group the Rx read-write members of xsk_buff_pool
Date: Wed,  9 Dec 2026 17:09:33 +0800
Message-ID: <20261209090933.58563-9-kerneljasonxing@gmail.com>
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

The Rx path updates free_list, free_list_cnt and free_heads_cnt in
xp_alloc(), xp_alloc_batch() and xp_free(), and takes rx_lock in
generic receive.  xskb_list is updated by the same path when handling
multi-buffer packets, by xsk_buff_add_frag(), xsk_buff_free() and
xsk_rcv_zc(). Together they are the last unsorted members of the
data path section.

Mark them as the xsk_pool_write_rx group.  The two list heads go first
so that the 4 byte members pack behind them without holes.
free_heads[] has to stay the last member and follows the group without
padding as it has the same writer.

No size assertion is made for this group as rx_lock changes size with
the lock debugging configuration.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/net/xsk_buff_pool.h | 8 +++++---
 net/xdp/xsk.c               | 7 +++++++
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 5e0dd5992209..a46ec6e1cb32 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -105,13 +105,15 @@ struct xsk_buff_pool {
 	 */
 	spinlock_t cq_prod_lock ____cacheline_aligned_in_smp;
 
-	/* Members written on the data path. */
-	/* Protects generic receive in shared and non-shared umem mode. */
-	spinlock_t rx_lock ____cacheline_aligned_in_smp;
+	/* RX read-write hotpath cache lines */
+	__cacheline_group_begin_aligned(xsk_pool_write_rx);
 	struct list_head free_list;
 	struct list_head xskb_list;
+	/* Protects generic receive in shared and non-shared umem mode. */
+	spinlock_t rx_lock;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
+	__cacheline_group_end(xsk_pool_write_rx);
 	struct xdp_buff_xsk *free_heads[];
 };
 
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 5d67824d63b4..35664d58693e 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2299,6 +2299,13 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
 				      cached_need_wakeup);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_write_txrx, 16);
+
+	/* RX read-write hotpath cache lines */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_rx, free_list);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_rx, xskb_list);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_rx, rx_lock);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_rx, free_list_cnt);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_rx, free_heads_cnt);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

