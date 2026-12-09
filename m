Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807391;
	b=tThNdw1+nBicU7iysNlgglI7BWQ2gD2aysTR1LXrd3YaxOzibKvFSmHVBVKzQsBFJTXi
	 Q01kl+fJbaiajjHvix0IgA3V+x8HL22IRhvHjNnvJxXGVwx10sDc+mssSWmoF3SxhM5LP
	 4vKLbFzg/mh6QQPrlP+VES1dfa8fHzJHGNm3JJNTb5KF2Rv4+9ExWDEeaYvF0Mj9Hk0nS
	 krk74W+jivzRm2OGPtg0IVGp0b5EsTTc5vaHOk9wNZYTXZZguN7ouSNkvEl2dD3aZC4Wk
	 SrHGsDjmMB5twXS+/pFXCJa70WjS4B4giLsHA6L+DHxif9lr/52WJBM27SIpQX3+c2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oUAz6DIWbabRdoRaZ6q68HSQB37CBrDWVM6f9v9zm+w=;
	b=in/hvNObsThUfrE3yHNn/pWVkebqU8VwR25YZGo56FFfoRz10XuiEqDdwpSsT/IHRlKr
	 Horx6CYIcUpoRHLldUEY9xxeqQzO6DlkyoS1ry/Lr5RGU6j+Klaqrb9a2rZD5wWS08vQ8
	 GvPrICNEkTRafLlerBZqu79LxmeQTcthnDWS0lH1xsQyhifCrNCNbxH+E1N4HrWz+S5+M
	 3bMucWTkzOD5goN5NVQU/UD2zuGf5rcj2dxyo2i4EcXKRny83pvwGeCEtPnzZhiNz9moo
	 M+1yZCSDFTfY7lHi7QdBo9lEfM+B0HTXKouBjiLN2IqI+kGYialIvFvBLBJxJMQdwuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t5/KT38N";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50894606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50894606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5/KT38N
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387609bc451so1578236eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807390; x=1797412190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oUAz6DIWbabRdoRaZ6q68HSQB37CBrDWVM6f9v9zm+w=;
        b=t5/KT38NqDoPEd7TPOSEUHhoQyxd/Vzd5ntpxl3/H1KyGf/phIwNKtcpI1J1vxwAtr
         k6qsDE6KITqILoJA7ywGeEcskQ4TexzWwG3gkMI3CYszsXS9B0BEOYmww8/Gt3GQibLS
         jodd0L7EwI450J6kimxTnFGm7zXkGklrAHE/5nWACSj/Nx7pp3bMqKrcn8doJ5aq7jt0
         1wAzhfcuMLWE5e91NVOwLSFFYqiRSA3AQDEhzfP/qQ1r/9HxIFqSRBHve2tOsgixHnxP
         7O9SPeOQVSv93Ow3Eskp1MA15CDPqTmMjOHBVgH2MxvBN2lOH3fIBB6pxIellciqPyMW
         VQpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807390; x=1797412190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oUAz6DIWbabRdoRaZ6q68HSQB37CBrDWVM6f9v9zm+w=;
        b=asyijxOXLGW3Zv3eu76BUkL/qjn5qFajFds/gvoJ5IaNhVF1U0qDh2iJQ4HSmC19I5
         lrf6+WB3SPZXt05PFOq7s0DteRUhFQocsi/Y9c+jOfuAlE5uLQlubHTERKBcf3KncmQR
         sIuYmO1f3TvXmv+znhOmfjWVaWGHC7Laf7Mv/mHEW/dVn7JvfQxnx8bAOCrqQPKmDyPL
         1rA4ZzqPkxw8BAxuCf8A1p+EeCHcieaxnpRne6/gJaaDUVIBbQQZIfX9loIjR4U55mDr
         kaEpACT7O788JManNUdbmpAvw52bVzFg97bpmi9W8Mi8+n2THk3SPLhkewxLPFK1skr1
         bjKw==
X-Gm-Message-State: AB4q+uGntJZ6IOmUPrA45IXRMp2qxmwx7vpAc4uwH9VGwTBpzAKee3pA
	6H1iJvuKhjH61BIeTF989qGJ6SVbW25l6BRgXdLBAc6G1oXyUAZS96/D
X-Gm-Gg: AZFdTZcAAtj5M8jx7JrW9cXguBR8uD/W58LqaSMjfin9QXIlXUxL3RE0CXaCSbpQxcW
	qNM18BEldwLdfopogFvpwC7LBxbX2gJq4AeOKIRp81JgDZd92aSps5umQBN62dIECBr48WIeF+D
	QFEJ7fofvp/vnK5E8roseD9MYjBAScnr+Upjop6X7E6mlM6pjQ36Sb1qtMyzcVrTDap3d1MID38
	vQwHs35ULfEqqVaLxv5s8b3/sjCbYm+XrsHiOOcQ7Jy7wqb8nnht5ySSZYryfAFqIkghjY2rdQ0
	AFm8P6ZbJQcKQch2vvG9d8dlKW8/mj86zU1N/RFooSN/oKtMA91J4cIturCQZHc6uPWBoIJ5+MV
	5n/h+egHA6ddStrN/jo058I8lGM4Au87OTzvl5CativA6kRS0dyhfFilwxWau0Nyl1QIa9WPmCm
	eJYhaAFvyjebmJtdOTPHXBgXQr6Z7CHqZoPADmvN/AostNcfC2euEn4Cz1tqwNGTlGtKK/vZYyb
	i1fNP6/J/WcxrmgZTPtLYMM0xagYHtJB2WifEYGP/bCpezljfRVztm/3Wt/euaegkXyR/t9mLSF
	P8jlkJIB7Knk79etLN+hfAD2TVDjXw8hc4gYTcw469XxJDsOtogtTtgg9Bqgjw7Ce0XGRkhGAKl
	NELKZXKeQyMDz0MI41jNcGtttDKfxGG/kGoJ1jJTXRanYOwmy2Lu+uTV8T7UwOIg1jz6K13as/g
	==
X-Received: by 2002:a05:7301:dd8e:b0:386:6685:1492 with SMTP id 5a478bee46e88-389abf362aemr5015483eec.12.1796807390238;
        Wed, 09 Dec 2026 01:09:50 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.09.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:09:49 -0800 (PST)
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
Subject: [PATCH net-next 2/8] xsk: group control path only members of xsk_buff_pool together
Date: Wed,  9 Dec 2026 17:09:27 +0800
Message-ID: <20261209090933.58563-3-kerneljasonxing@gmail.com>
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
5-6. free_list && xskb_list: both updated per buffer by
xp_alloc()/xp_free()

Now, we have a clear map of what the control path only group is.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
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

