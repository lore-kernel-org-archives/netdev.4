Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946530;
	b=ndasm23AGZEf4kClA1qfFzMers1inyMiOsL5OYL7RS/U/8KC64f90T+qZ38aHNPb46tv
	 GB6rvY7r67tBllLqG5OYLQf/up59uNJ+aWZK84MIg1V4xE6voCeFn56/8nPwT7ccGAeXY
	 13sqvUO2L10sfE+Jyt3HZK0FnIHkwN3djSO+4kPqAlyCCgQoQiZ2lIYldf5CciZ8+rxdq
	 HCgtHume4/35if9cpQqtMVeVItKqd644mAXEZ6oZF3czzx8yWnBSCmFa+0b/R6KQ2cqq9
	 MlFDuwDxPKTWqWsN/uALF4v0bz5q/gkIAG3s+hjRnS2hLLYHTp/cZD4cBfxD9t0mlbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9+3IlzpnNx8FQk4bBgwsyHGRYVuj5xSMuaZ+BtJO7Y0=;
	b=yYuNsGaIhWH8yWfWQphXYtKLWRkvjyZLyr8wK/Z3d2yCH2Jh/G4LbOOOYDlJYlfqtf8m
	 jjheMmOJZQlBNmjkh6LVyo0lRZzUvh0vWE88E/GZkji+7qSjSTahmuaOwjGxhTHv+FmI1
	 zvoLh7zHka+B0BoQBJpu2XUcR8D6gna3L/VnqjwmR/Zr/EHZnzOAe5cwifKBaMgnPSExQ
	 jrjSJAVRWjeYDLfP6s/XYvNTjVNJph7KFRuhY2GGYLfpAlqAvMgRfkuBcMYacHh2BrzpH
	 0Jp/tZwc/B6tphAbNj9sEV5frWtJhuwdDDt7e/6sii1GYpqXrJI2+peAd5tXdwTRcNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhPG0qm0;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF24A606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF24A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhPG0qm0
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f47a86637fso1351775ad.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946529; x=1797551329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9+3IlzpnNx8FQk4bBgwsyHGRYVuj5xSMuaZ+BtJO7Y0=;
        b=RhPG0qm0rVvw9/5wJb89KeFFXBHSUlJ0bBfKXROmOPSnxc1GYfHsNUeJPezKzfppc6
         VA6Wbwa+5VvBnF9rPlhvCMhMZMrgCjq+eBBv63y6nHFDofLDAXblFozPU+Qy5vgLlNiu
         vOJqGTKlSxbZWzg/tNVHnFb50QtaxfysBMWtlWTrTTXzmDP3u9KksYmDS7YfBPlYj2oN
         mLbHIp+7M2QwShFK+lc/aCB2nbZyIRhBThcKOI8gD12ouuhUvKPeQAyuBdTMYa9jw7vT
         5he2ajGe6BKy0+j2tqi+jkoYQKzENPJXT9kVdvyZpbJ0ksAULqOocsH8HDjh2DEKsSrS
         9vYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946529; x=1797551329;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9+3IlzpnNx8FQk4bBgwsyHGRYVuj5xSMuaZ+BtJO7Y0=;
        b=FMMM5wTFtpG45lz6bwr4ivvsulLUZ16wzBYc+Ya7WzO5Olm/P9U6W7sWuWEKwPq49f
         g48lvxjv8QWGaHqi+LinnjVf4RxsIBbAlfLliKmjDURVHCFUmAxk8bdeXc0rniZ4eIMe
         JtkT58VscK1tCfabfw1XiZEyXTB8UIXkPQxd2HQ1rOWSn587bKtvD4efzrg748ztKxoA
         TTqWXJBgY3Fzz4OISjs0AvDXTYdwid8fgzK5M3iW+CWHnSACSnoMe3PaQHlthVZZk4k0
         tq+NfHuzXtZN82iLYDVzzSYWbphsUlUKZxNHhnRe8um660mMu4cKaBEwRFeD59PexCyC
         qgOA==
X-Gm-Message-State: AB4q+uHqkYYVZPzXyNSsUXnVEa6j2XMm8l7wdcXBtL7YXI1Z3QOdAwS/
	cTCx3ZoDuWdNvakeKC8s16Pb5lLivzFZPF/rmoH/1NMvNtBNubBSaw4y
X-Gm-Gg: AZFdTZd2wd1DEVlefrveHAfwGm+fAI3j3Hy0UWzY9+hJ1ypADGlWzEplgi6Ur0W5ZzE
	bcDK/njdSHtuKLnIhEwGMte1Bu0RakoptLWKT/516G6hJxb0iwIfIqUy9C6cUhwQurzigZnTXTl
	iMGywWM/xzrYoLeIkzlDa4mKBhqms2gN9MxCGJ1QR0H/8E9RAJ2YNQJaGB+vHFhpHklPOspSFQt
	UGDxVLn0WW4lk1EFbe1fACluZii4eNnysctbrbGpd0wElWEXVak9D5iotGPN91yOHFxdpkVSbYT
	boiUprrur+yygcxIKAjBzCzu6+dCl/auX5hPfObjxFQm1NrUbuLgM50MXVhgsCvAYYPOglR44hu
	PFey+/b2JXCZSVROLBKXZJM60WYRMHqgpnmKvpP58bjJ/0xm//nDStpc97xRUrAgThPct+REq8g
	o5P4/woGoVNqe6rIv8AVmzyZBMqfSzEEszkrOPIWPtvrn7uQ1TKjCtJYcVj5Wo1qndvTNql8RSz
	+4tOzcatcrCB3TpG0Jt8a6DnOU1xXA9wvlWlm/p6jq/KXw9zGtorvC3SenOXZ+heIkPBJmnfdh0
	e1P3tCpHIOpLTjU96/73NG7cOhKA5dnnbomHZUijkV+i3YEJInqsLHem0oLZMWkgBH5p95r/aEk
	R107fzzzod1dRW00QUmMNxTO6mBclxRel/X+bxMBCM8DjpmDEt731iRGUcvb+
X-Received: by 2002:a17:903:166e:b0:2e9:4b65:369f with SMTP id d9443c01a7336-2f47bc531f5mr7828745ad.34.1796946529045;
        Thu, 10 Dec 2026 15:48:49 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:47 -0800 (PST)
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
Subject: [PATCH net-next v2 8/8] xsk: group the Rx read-write members of xsk_buff_pool
Date: Fri, 11 Dec 2026 07:47:43 +0800
Message-ID: <20261210234743.71506-9-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210234743.71506-1-kerneljasonxing@gmail.com>
References: <20261210234743.71506-1-kerneljasonxing@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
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

