Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560232;
	b=qAHqASRHJOhMECBqBBcwUyko4OHMYoJj01AmycwXGeJs+BdpsG14YCILsd0EX4/S4ptz
	 OGJOODOr1uJT0jevIo7/KrrCqYF70VpTtwIU+IvdMKwzpcN34Kp2rI0x3tRJzFP/UaZDj
	 HtQhbSrRFVWC/cVUJHZbBh2kflzq/hKHIZvXoJ5Dcc+k3r2cmi5zyoTS/4uRyOnBvTzj/
	 +4lPteA2nPVSPhX2dJ0x380ovQ6AhnRuydTPWpseq9jqBWWr9cgK2sH5W/HHq6bKs+WdR
	 F5zWNqznPeM2Ih4Cvkxtji9653qAxOIGRWkq4JcP+LrE4B84QPXfIt4ffDTPujCNW3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jVT5szGJ9juFbBsVXhVIBuyVGNFGo9l6vDvkPfphx5I=;
	b=dIhlUW0IKeszskcKNzOQa4706XguB7gEAuMkzlg58zLw6Z9OxM5lCLMpmz7rercxd6TN
	 /UITFShfXEAUYMrmeg/rKrAxbosinRTZZiyb0j6+k93u1XuqdTzpmyyhP5DdO28Qn9kwD
	 tZTre8VtXLpdllXKctPqqPhzCQbvnkmmyfiPVO+fU0qv0vJi0VEJq+rFYLEN0IkDioUUp
	 07wO2j6mKbrbg++ncMdYAojbgf/ycEp/+DNksVBUQF7m6KktXHl7SjuCQIDm8pJ6ND52r
	 mHka7o5p0M7VrRJJ+VmhO38I4uB8RFXl8DQo81M4FCZK7nRfHy8FqJ/aBOdZpGIJVQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEG+hQF3;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5C0606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5C0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEG+hQF3
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1983613eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560231; x=1798165031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jVT5szGJ9juFbBsVXhVIBuyVGNFGo9l6vDvkPfphx5I=;
        b=YEG+hQF3UHhvJV1zoO3oniyikwOx4O3cdnbcKX2OX0j/F5C0XKFDn7ctlawkhmfavB
         hyptluOpBAB6whPpJ41D1ESaUeXWCaR6MN8/oCIeUl2KyFnZ7JECBkwIHaSCMHF4kd0X
         hzsJWuL/3YgZ4OOROpA/OYLr2QzScsJ6NXdME64va9pVF+NA3CpmtaGkcpzJrBmgFh3H
         ELt3P+uj3zvJM4ujLCr3eNu5UQAqjZA7VHEUQvBS3QuJrRSvWglUdCIIXX3TqwzFcajg
         SCKYE9uq6LaC578J+MuHWEUt7WXYzHUQkbt4MOP1zx7WY4HoXQZuEjRSFiyIE5qngEpg
         AuQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560231; x=1798165031;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jVT5szGJ9juFbBsVXhVIBuyVGNFGo9l6vDvkPfphx5I=;
        b=CbWiH/20/UH2WcCNm2yPm85tP+djqVeRvZtuW+moGfRi8CDkx1yoVSjmD/RxDhw2U4
         zT7Hf8albGL8RZASdaD1vZup9O+AvUvieD843ipuvze57gxEldVTReHm0gFQeWA6LXS3
         ADMbsm1NSJKp/T8iIRJbyR5YGNiUradI9iOfwS3ftp/7R0AE9nUAu0RyYgztYaHTuEqr
         iX0OhsavXaz2DDtIfat5EBjpUXOXVG1RxTMcJA8Yhab/Dnk3ifA+OdVv24RE3d9y2tCB
         qJ+LYFFxhm2DKKrJcuBmvmNnMRByMBIhSNiOJeYqiGIqY4hpYAhdQgAVCyLwiVAjauiW
         mG5g==
X-Gm-Message-State: AB4q+uFgC2E0Rr3zRuH+3/+UPLDuZeQV7f2ZaIlSQl8nBCGsjWlm8nqc
	h/k6g8sEFCuI/5288WfhS+Ln1V0ta78nArTeVSFI+eKMZFxzON+ZIZji
X-Gm-Gg: AZFdTZdqM2FG9kzXKItUnbUEbUwcmD6UqQoDTvPMb8gIoD1QRs0mxAalizrkgCQ/55A
	G2vGLQz5E7ciSO29/cYWzKEq2Pyl4FX6u5MyXUL5XlM16Fa25fIkV5TfWEAJzEx94grppCMo7Qw
	6Wo3nQH6KKBk6Ne2uvSsKP/5ovieL10UM2Z8QL3tFupWyVqg1KQhqf6+rjWlxIYfjqqU7AAMaEw
	HlNDpA52lFnLRNfeBGqcv8vpGtw9iQdoZaU6NqggcUaIp3DTDqcCmQ2hdC3zjJ5xsm25+ASpNN9
	BO81qs0D0TietxCIFa1Nj0SgX/+dwMZWRJmuI9TXe9XrraqiDbarovup5M6TJjee4JXrlV8NgD4
	mYXvImxGtNxQVZk6MvkxNoOBmvhH6b/9zFUaxt9ed2nli4sy74iug0t1uK5ClzcPFnJULlWo9hn
	q5Rx61YzqBMK9d7MzElGJsPRVbsbOQBkuGRe3Rb4EzTEWhu2SNM6Bdp0mbOfKIzXDbNULctesSe
	0RC+9mufOhxrW8tN7Sb4ZqFvIUHUgfrI7oUx+KnWLGncUIta0XYelXOCabRy1JbLhz9wnJsL0JT
	KVWpnIiKFXu/+yL1FjdJoXExS8AgyF0cg+mH2sTR6P2HKK2PeqkAcromkVw+oDGqYXG3SaSVr6F
	kp8X2D72H+sDlzWGhsCk7CfD3DD10PNz/pCPVnzt/FNpymNk02urcBjjHA+Li7PAERycz22adMf
	5Ki+xTkeAsC9ZiejXB2Q==
X-Received: by 2002:a05:7300:1159:10b0:389:c27a:e550 with SMTP id 5a478bee46e88-38a7262296emr3155319eec.25.1797560231135;
        Thu, 17 Dec 2026 18:17:11 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.17.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:10 -0800 (PST)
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
Subject: [PATCH net-next v3 5/8] xsk: group the Rx read-mostly members of xsk_buff_pool
Date: Fri, 18 Dec 2026 10:16:42 +0800
Message-ID: <20261218021645.7963-6-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218021645.7963-1-kerneljasonxing@gmail.com>
References: <20261218021645.7963-1-kerneljasonxing@gmail.com>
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

Collect the members that only the Rx path reads into a xsk_pool_read_rx
group:

  - fq, heads, chunk_mask and chunk_shift are read by xp_alloc() and
    xp_alloc_batch() for every buffer handed to the driver, chunk_mask
    through xp_aligned_extract_addr(),
  - headroom is read by the same allocation path, by xp_get_handle()
    for every received buffer and by __xsk_pool_get_rx_frame_size()
    in xsk_rcv_check(),
  - frame_len is read by xp_dma_sync_for_cpu() and
    xp_dma_sync_for_device().

All of them are set up by xp_create_and_assign_umem() or
xp_assign_dev() on bind and never written afterwards.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 17 +++++++++++------
 net/xdp/xsk.c               |  9 +++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 0c8a5b9eb89f..2d1b39203932 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -82,18 +82,23 @@ struct xsk_buff_pool {
 	struct list_head xsk_tx_list;
 	__cacheline_group_end(xsk_pool_read_tx);
 
+	/* RX read-mostly hotpath cache lines */
+	__cacheline_group_begin(xsk_pool_read_rx);
 	struct xsk_queue *fq;
-	/* Protects generic receive in shared and non-shared umem mode. */
-	spinlock_t rx_lock;
-	struct list_head free_list;
-	struct list_head xskb_list;
 	struct xdp_buff_xsk *heads;
 	u64 chunk_mask;
-	u32 free_list_cnt;
-	u32 free_heads_cnt;
 	u32 headroom;
 	u32 chunk_shift;
 	u32 frame_len;
+	__cacheline_group_end(xsk_pool_read_rx);
+
+	/* Members written on the data path. */
+	/* Protects generic receive in shared and non-shared umem mode. */
+	spinlock_t rx_lock ____cacheline_aligned_in_smp;
+	struct list_head free_list;
+	struct list_head xskb_list;
+	u32 free_list_cnt;
+	u32 free_heads_cnt;
 	u32 reclaim_descs;
 	u32 tx_zc_pending_descs;
 	u8 cached_rx_need_wakeup;
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index b2585b534c20..fc1e9883f7e2 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2356,6 +2356,15 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_descs);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, xsk_tx_list);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_tx, 42);
+
+	/* RX read-mostly hotpath cache lines */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, fq);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, heads);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_mask);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, headroom);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_shift);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, frame_len);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_rx, 36);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

