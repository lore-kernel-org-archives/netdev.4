Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560229;
	b=ifBe4smZAeTZMNsTxDJF84JdDRzKJP0kKW7mmW9bqovcK4f5lY7K+89kchb/Od/Dk9Tr
	 u7VcoJkAYNSXe+xj+juWfbOvQg0Os2U0q2YUqB5ClvZajRDHLveXcbItnIkbQyctdbJEY
	 3h28K9TQnVcR1ZwcNeYdylgRA/RHncbrVygQuFaqeN/GI+pvRK3PFBjYyxDAUUJRA5Cm/
	 rdpVRbqk1JS069NuOxohbO1skjmJBAg7BUAH5QxSJLuHHnK9YKlLFUZnz8b9b2X9lNH86
	 RaKOgIfrmu0UnRb/X7f9iriLYZGdvbV5WvyAVBIChiH8qBlTz299IbxxKwqpkFxR2Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0rbV93ExRc4Mhjf28VvhSVFLnwn66LTd9QWaMpBKpJ0=;
	b=pRqoTG8gk3KkO7yNNYoPWUU5LyNBIilfTrLv+Y0teA37+X86bKo58OEhRpXcqNz2ykuR
	 vflcRvlZ14WYmd0YNuqaMLlyWsGOAQ4uUEvBNucz/Ck5Tw8i2sj23qGLNSH3yE7oiQp8f
	 dVs+Y6tC7BzSBaOKP84FD15fNAhVfzJLLDOWNvSbhbA3QyxmJO+y0uXA5szv0UmPz6krK
	 8uWu3EB+N7AjHDWY4ZHkN8V3gnSDB166NAQGX/0II+XeapUPdYVhaPRjig2dA+aTa0Vok
	 qibiTimOi59CX8WAOcM0gdXx4QKLOjhDyXCzTRgxQC1JNXzwLj76rQVwR9vpiKiJ0Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcT6LMc8;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2930606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2930606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GcT6LMc8
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1915722c88.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560228; x=1798165028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0rbV93ExRc4Mhjf28VvhSVFLnwn66LTd9QWaMpBKpJ0=;
        b=GcT6LMc8O8DfaWAUQt8AlmvZ6mvIrF2EuJD2TFxMoi4hZIT2ry1WmnbKT0NmNGGR2y
         zmOUpYw2W9E9sOdNuiBBB3uil1IHKeqAG78CWYAxqomwsjJVN65fxhxw077sZ/Nd5qIt
         h8vYkEZ1c97TnVf3qsKBT0DJqY37lf0i3qoTLB64EYv6I0JuGEwUV1+seFB7YaB3gkct
         eCYvjd/EJIaz2uf801bclmm8BosT+2iEUAV4cXxx8AczlnX2zfK5fR/ZS9zICJcT+3c8
         ViZbdMfJO+Y/tLZ6ffhWVkV7teGm0ofvUctcJJJ+nY3zXPKyR5cLqDFnyFtavmSAVl4o
         hyPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560228; x=1798165028;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0rbV93ExRc4Mhjf28VvhSVFLnwn66LTd9QWaMpBKpJ0=;
        b=Fm0fYYHCrWo1TP9uQKhrS76rmBhu6uf0lpw/g+I1+5nH9N4bP7OcuN/+4WdRNb/ixD
         M/fzaEvfoKTsX3+ph+Ib7cgPuJ3UZDGpum7pELnAbpdq1Mu2MPtn7ak/RaUz4UsnNsYG
         qwKqsHItn5CUUIKtptbruplZK2iWsRXJjm3uq6t3tB3nGy8GT8q7lzsNN4iTumEMVTQ0
         zre4vV4/jL7qffxVIkFXKeEjlzUs/mzer5eKQtP/+sL1D2rFFrOO59sjLluDEKlCh91a
         hmzS921s56DfcVAW7oIqHAC0uN6rZj/6hzeC72RFhUyd3gfN0SHIVXm31jI0rboqFIzq
         fQWw==
X-Gm-Message-State: AB4q+uGzW1azTmCVQaeIbEB7cz8erhIvpAay99oUlWMBtnUbqmTOVDAJ
	NQ2btzZOZcBGOm1qEHWxvJQ4sKE83O9iAbL/5hz2YuPP3RRGYrv4JLPy
X-Gm-Gg: AZFdTZcSeG+n8zLexoYWkvlATm2wqh9fKxMJtncVH9Yad/9IVFMooA29Qs5l8PkY9DW
	NEcggT6E1yVfKWu8ahxwluGwqrKSgeHg+jl9+rAc2jPxEutyumUZDopA1LKQ99rwvSWkZVPoCkN
	Ide5ZItWZObZQKpti51orepYi1iYrDGikPPiDeGamqMsLfoNx1zKarSv3mU6XLJpWMNJ5XfBAWx
	YrwVDh1XKqU7V99wgWsb6k8ZpAQR5v9tIDleaqUwMPL+hjQTBfJeqhiz7M/dl+3Vir5k4Zu7Sv6
	h1bEL54No/jew5CpIlyETToJ543IkGmyMpez5y0ZkkSBHlH2hhQA6C/RSZteTqSLaXWmxgtv3SI
	XcoAns5hj2U1tlexK657qsXY7VYyuYMFpAjxmFqvhUAbfz1Q9Sck70EApW0/hdAQaEfmS4XAXrH
	3pJ/1ElanqX8EGY7tq0Fjpa1xFX8MCmFWzhOJ70h9Yc2Jk2EgyxfnGAfaY4BX0UMCWJJYlvYIpu
	SqFWUecOUVUygq62TQ1EaKusi+Wu9om+YQOIZXnC6MqGSZeVW9UvV+nRFgqnpfz1ikHK8UKWf0J
	95VLSHW8lZbBfA0CBeptXYNbh79h0d0SCRqDMh/ckehimYy62K3L63g62z7/vDlvXIlUngHq3Pe
	D1qHuI/9QgTJtD8Lm0Rp8n4zd7mkubB/65UUDjfYaLT59klIEhOT8sHmFwY/AGeqw+YSLb7uyGc
	5rdx8GC/NCYn4NPxyPRw==
X-Received: by 2002:a05:7023:d212:20b0:1b5:6e71:3f0b with SMTP id a92af1059eb24-1be982dae67mr570528c88.18.1797560227895;
        Thu, 17 Dec 2026 18:17:07 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.17.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:07 -0800 (PST)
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
Subject: [PATCH net-next v3 4/8] xsk: group the Tx read-mostly members of xsk_buff_pool
Date: Fri, 18 Dec 2026 10:16:41 +0800
Message-ID: <20261218021645.7963-5-kerneljasonxing@gmail.com>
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

Collect the members that only the Tx path reads into a xsk_pool_read_tx
group:

  - cq, tx_descs, tx_descs_nentries and xdp_zc_max_segs are read by
    xsk_tx_peek_release_desc_batch() and xskq_cons_read_desc_batch()
    in zero-copy mode and by xsk_tx_completed() on completion,
  - tx_metadata_len is read by xp_validate_desc() for every descriptor
    and by xsk_buff_get_metadata() in the drivers,
  - tx_sw_csum is read by xsk_skb_sw_csum() from __xsk_generic_xmit()
    in copy mode,
  - the list head of xsk_tx_list is only modified on bind and unbind,
    the Tx path walks the list under RCU.

None of them is written on the data path.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 16 ++++++++++------
 net/xdp/xsk.c               | 10 ++++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index baecd6e1fb8e..0c8a5b9eb89f 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -71,29 +71,33 @@ struct xsk_buff_pool {
 	bool uses_need_wakeup;
 	__cacheline_group_end(xsk_pool_read_txrx);
 
-	struct xsk_queue *fq;
+	/* TX read-mostly hotpath cache lines */
+	__cacheline_group_begin(xsk_pool_read_tx);
+	u8 tx_metadata_len; /* inherited from umem */
+	bool tx_sw_csum;
+	u32 tx_descs_nentries;
+	u32 xdp_zc_max_segs;
 	struct xsk_queue *cq;
+	struct xdp_desc *tx_descs;
 	struct list_head xsk_tx_list;
+	__cacheline_group_end(xsk_pool_read_tx);
+
+	struct xsk_queue *fq;
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock;
 	struct list_head free_list;
 	struct list_head xskb_list;
 	struct xdp_buff_xsk *heads;
-	struct xdp_desc *tx_descs;
 	u64 chunk_mask;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
 	u32 headroom;
 	u32 chunk_shift;
 	u32 frame_len;
-	u32 tx_descs_nentries;
 	u32 reclaim_descs;
 	u32 tx_zc_pending_descs;
-	u32 xdp_zc_max_segs;
-	u8 tx_metadata_len; /* inherited from umem */
 	u8 cached_rx_need_wakeup;
 	u8 cached_tx_need_wakeup;
-	bool tx_sw_csum;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 665d7d588c9f..b2585b534c20 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2346,6 +2346,16 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, unaligned);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, uses_need_wakeup);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_txrx, 46);
+
+	/* TX read-mostly hotpath cache lines */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_metadata_len);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_sw_csum);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_descs_nentries);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, xdp_zc_max_segs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, cq);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, xsk_tx_list);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_tx, 42);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

