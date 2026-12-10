Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946490;
	b=I7Q1Io1suvwYNBVl0lowHlZiumpjlVuMjo8fH/+0KLjCezMU0vlKnI4CHp9qAReA6Voh
	 CtmySIBbygljArSzpON1naefxf41+JA0XNk2lCUmt3CperhTzm4cjyV9co2zIRXRw9JfJ
	 qhyBxrqj6jtq8tKUgFmE+Dk42uxvQWnBeRulNVQoRq5DI0Zc95PaDp+mEpgX8dKkeXnEr
	 uS9dH4xvDBz+6opSOrleKl0xn1R3/HJAXOWbKB8lu0BIm+eMG+hV2JUlzm87m5aBI/ipx
	 BLtB6lwgG3KQ42oq4MYCctd/Y7ESyfnfqXhAVB2Xutj0XfmIalPPi3kUUEEoTvh656g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=m3o4Xlo1PgW1GQ0xXfwHX7LaqD7gdUpsJ6SN5bCpzkk=;
	b=nVnBxy80LAPn82JEDLI70J92W3nw+SbCUJXAqSdtRYwlspi0dumWkH7EqaxKPpB8dr5B
	 ndVfqDS+saBWIiGGbHo4xYoWof0DqovGNPLMpJmytjEoCDE85gnOUcR2130KkA61/MogL
	 Mp+CDXcaUI1lQAEUzpIHiu7NdomSpGsbk97QHcOekNxObAGl5u5YJYYMny1EN9gHQyDld
	 jPCtV1IkOkHL09VqNcsIZgHaF0aA65x3AqtheJ9fVa/yExuza//Scj2+/RpPtY428Dv2b
	 SY3ZHLUoVHUfUkg8vvcueUK0+1IhJY+6KjcLZKC2S2dMGhIusAjPwCAmmOriU+tJoAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5Z3CuN1;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BF9606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5Z3CuN1
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f07a960666so2425615ad.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946489; x=1797551289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m3o4Xlo1PgW1GQ0xXfwHX7LaqD7gdUpsJ6SN5bCpzkk=;
        b=e5Z3CuN1urKeWkGiZIIz1LBU7+ejuxgG0JryaxNKwVmMfXQb4J8Pehv8R2HeW/+HHY
         PdZWxfp4BvFI1jcHA5SpvSHY1gKDDXOGwFcyD3+ymdz07OU5cY1840iBl4/DQMLtxBmz
         8JfJIrIAIux/onKYmPLks2kO74rMigfDgW3X+AeqQUusXvjW1HdLYiAx5kwQCQYWTJCX
         tHRqAcMBgfszBsOSlvXlSQ3YGI8kp1MKQxpT1kDlRaJ7y3gpt47BgBZLj87CxLgIfnOD
         LVCmlrTIgW4JG2WELeFJHrN0YajXtDrmWWM4BWZ96IjCi90zwYSLAZTp4wz64tmN1YJH
         mpkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946489; x=1797551289;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m3o4Xlo1PgW1GQ0xXfwHX7LaqD7gdUpsJ6SN5bCpzkk=;
        b=OcDTFrqOB3yBa2TCb53pmvu2Hw/0FPl+U+CeiFOcyFo/qx4+eWYC7v8JnJATTnfiaq
         nbgZWi83bONWpCveoLy2IQ3d8gNeV1PjqEl4w9XXhS3h7/s3t8nXvnAdT7sB87c9jPTC
         y2pb9MJ7BEDz2fUyRA9N4RUrhtlEeisW7g2G7CHNWEnW38UrrVZwP670gGeMeL+CLBhn
         GN3GGvJ4BMOcfd8fAxAEs84PoHQ9MCG1X4dV0MZi6r+0zjUZpT/3OmCY4kx5cPfDRNOw
         rvxTEAI+louJrdRirASW5qKy3Xkw2QhfD2mEnZmd+jNy5TGN4V0xvANtu7vS0RCsgs0G
         8kkQ==
X-Gm-Message-State: AB4q+uFnq4JTsZy/13Xet/nXNmEIdAhgg35HFo7Trm9BP8UYGZsH89wl
	unugAj6CXEEKjTKrxomG4JsAXSGTGh0tPXv4jEzlJthLuqP01FeND7vh
X-Gm-Gg: AZFdTZdpl+PRpKBKsXdeqJ/pBjD1+TsAmAKZjJTOeFqrFCG1Ap0wykvm+N63uICeTfx
	ws9sBJTelvL1C6WP6HZiqce9KKRQomO3l8y2OmOaCJj4xrwNYcJbRZwsQ23UGHuks0EQNptOrso
	kbrm7n34v7Bi14jAfD1OLL3AsEgAmf/FH8fGjhHKx4ItpY/eVVKyVbr58cmvf4AVIxAXipNP6tb
	Dfu4ttKvnibx82BzDLS3Zq0rc6hEdyMmuZFqF75KF5+ogm0pgoW8ScWgPqJpnUbLDEb1OXJwKWt
	dxYCUUNgAzT7x7AUdOYb/NrFdDNcnCx9zDCtc/DoIz7ZLO9foYKCA5Vy1hEaKTksGrkCHMeCGjV
	ytExN56JzqvZBw66lsNOJbkSmeby7niKL2MQEWCWY9dZi7RbY8riks0Q3WLMM7f9dAtaI1Rf8k/
	r2uLg9R1FtpqCZdJumGclx7jYJQN76+QLe4y5R3I6wE4zUTd5uqcUeG7M1RahLfG3AmxYhha9oA
	zZ9CZ7zy4elLR9ceMW73EAqZuUR3xuy3acSBEkhMKzQh3ImmJOu1XCMWNIU3IIxHNkXyrOMGPCC
	Msn6q5XSVOW/vJTbYFwgQ5fO+Ex6Ptk9I+0q7pp1j0iWiuHOLcvHxAVYT/C3SjgjhnwlW7+zuBl
	qE/nkz2stTUcY7uKQo+1XZRr9w+9bBm2RmX3Rexs=
X-Received: by 2002:a17:903:1ae5:b0:2ed:1cf0:4cda with SMTP id d9443c01a7336-2f47b587829mr8797475ad.8.1796946489384;
        Thu, 10 Dec 2026 15:48:09 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:07 -0800 (PST)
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
Subject: [PATCH net-next v2 2/8] xsk: group control path only members of xsk_buff_pool together
Date: Fri, 11 Dec 2026 07:47:37 +0800
Message-ID: <20261210234743.71506-3-kerneljasonxing@gmail.com>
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

The "Members only used in the control path first." section of
struct xsk_buff_pool has drifted away from what it claims to hold.

Put dma_pages_cnt into control group because it is only assigned by
xp_dma_map() and cleared by xp_dma_unmap(), never read on the data path.

Temporarily move the following six members down into the data path
section, which will be reorganized in the later patch in terms of
performance. All of them are in fact touched on every packet or
every NAPI batch:
1. dev: xp_dma_sync_for_{cpu,device} and the dma_dev_need_sync()
check in xp_alloc_batch
2. umem: xsk_build_skb_zerocopy() reads umem->pgs per fragment
3. xsk_tx_list: RCU walked by xsk_tx_release() and
xsk_tx_peek_release_desc_batch()
4. rx_lock taken per packet in generic receive
5. free_list: updated per buffer by xp_alloc()/xp_free()
6. xskb_list: updated per buffer by xsk_buff_add_frag()/xsk_buff_free()

Now, we have a clear map of what the control path only group is.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 9fe60f94c9f7..c5fccc8fc222 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -44,26 +44,27 @@ struct xsk_dma_map {
 
 struct xsk_buff_pool {
 	/* Members only used in the control path first. */
-	struct device *dev;
 	struct net_device *netdev;
-	struct list_head xsk_tx_list;
 	/* Assigned pools, including deferred releases; ops protected. */
 	struct hlist_node dev_node;
 	/* Protects modifications to the xsk_tx_list */
 	spinlock_t xsk_tx_list_lock;
 	refcount_t users;
-	struct xdp_umem *umem;
 	struct work_struct work;
-	/* Protects generic receive in shared and non-shared umem mode. */
-	spinlock_t rx_lock;
-	struct list_head free_list;
-	struct list_head xskb_list;
 	u32 heads_cnt;
+	u32 dma_pages_cnt;
 	u16 queue_id;
 
 	/* Data path members as close to free_heads at the end as possible. */
 	struct xsk_queue *fq ____cacheline_aligned_in_smp;
 	struct xsk_queue *cq;
+	struct device *dev;
+	struct list_head xsk_tx_list;
+	struct xdp_umem *umem;
+	/* Protects generic receive in shared and non-shared umem mode. */
+	spinlock_t rx_lock;
+	struct list_head free_list;
+	struct list_head xskb_list;
 	/* For performance reasons, each buff pool has its own array of dma_pages
 	 * even when they are identical.
 	 */
@@ -73,7 +74,6 @@ struct xsk_buff_pool {
 	u64 chunk_mask;
 	u64 addrs_cnt;
 	u32 free_list_cnt;
-	u32 dma_pages_cnt;
 	u32 free_heads_cnt;
 	u32 headroom;
 	u32 chunk_size;
-- 
2.43.7

