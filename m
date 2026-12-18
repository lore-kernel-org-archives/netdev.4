Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560242;
	b=FqV4tnehjXnThfTsO4VrjBNHzMwJySxaC5FQko6+nHbb8hFQt1GTTzR5bsmkgySQVJyj
	 Z1xjUtSyO/u11O1BRQZJtYG7eC/t5FAuU/np4ckYFl8Flw7lrhgDEWpviUrde2gHe5nrX
	 Lsx7x+TF6uLyUSX7wPWmx/oFewXePXmkIZqfL7EyhyJI1EET96jdSRFBRosN05surSufA
	 RKrm7m6NdgkTNzj57LkZD9PVukGlL15bwjSFQQsTxjGA+7S/Ci+1BjfbJB9LCCpNOC42g
	 0/8rH1AN+MeizklDiV94OQEM6R6/pI5/cc3So+15+SxtE1qd99VvpH6P2PYiDOPylRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=6elo+jH1rOx2jfyeiFAQIns4BQsJGqXromiPTx4OiXs=;
	b=VTLmBRlqcBWLtkDd/YgJ5RjRpSB/oar1VmUS38//nNRztjzDP1w4J+TUsJQUHFziSW+z
	 XbKLCRf4boq+MBdmL7yzRitjE7ESWeX8fcQsDNEq2OAioIuYDMoBSlmeV8f+Ase11wMI4
	 NgJKD4iKt0WA2f9EtICCmvTzoXqf9hQfBfR9SATq/+dId2XnyiVn/Dy8aEnR/uVWbx4aY
	 +MWE1d0uiJsSlRCkauxlWDizzf5AGa4f2Anfakyfn6C0qYpS+SHz/yaptPWjTRTe9FePQ
	 5/ntpFBjGEexAJ10jJy98xOPsbyjfTmrDSkiZGOmLH7+TOP5F5NgjgFuYCUKmveS/ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hhl+zQa5;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A16606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hhl+zQa5
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so3620145eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560241; x=1798165041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6elo+jH1rOx2jfyeiFAQIns4BQsJGqXromiPTx4OiXs=;
        b=Hhl+zQa5nNxEMOzuvD1O5JwqV/Rm8jfRRzLcfWCtIU74OKNgl8YoU3ECdWTjxuiY2N
         Vgtw88yHTuRAHc7X91e39WqVE1dLjtVQxulrP3b4W9WcRlv2UjZq3CQtDFQnKktSMoC2
         mya3+zwTiCt+gjBNlGxCXY7XDKkTAeMDCDGlQN8ThrsPzo5kyApc/PgrGcEi8gsLacFw
         9pA/RQ3auVwUm4EsHVUE1/xnnU417w7BGCoqpUDKgsSZsL9okw+lGNcLe7V0w/t+nkXO
         uyoBgnvH8Dy1QWLGvlkhH8sGIX6gg95WWpkZdlKbnqYuITopH7QDPnYg3pxrLyavtYGX
         aUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560241; x=1798165041;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6elo+jH1rOx2jfyeiFAQIns4BQsJGqXromiPTx4OiXs=;
        b=WrBTZ5QlD6PpCi9dXCHusoHJJiFNG/mFcqzo+iQtSyUZF/Kh96FsKFOikPX3IFw3VX
         z1nyBt2gwMFu+4fqQXqJ4BPV0fvGaGSH3LF04/D3VKC+fAdrZwfEwEm2ibylThaP7neI
         YR84LgQSgfbDXV9zGGWy3QbOeC/Ew/lw9+Kpe62mPsSs0S+slw70OyOfGQ20zHsfTnl5
         7VmU9FzWay5wnrR84vIEJZedc7dpER1jvwZpwaGPSt1TpGwo1gtR+Mz8ybOuCUxxg2Zv
         oZ+kFY5laRLxK6fkse8Dlc7wKA4DjxMwr1/DHCWH9NrnBIHGdPQgmy4g+NkaEn+dK7tW
         cxJw==
X-Gm-Message-State: AB4q+uHTQG+mmb8ukhVk+DU93CrPL5OmlTg03ddrDS3pG6El8aioGhwN
	o5eb3wumQvJPGP8YzCl7YGMwU8gGZNMUwqy4CBtDCUMsSIPUVDdhXxJh
X-Gm-Gg: AZFdTZfT5JgxgpvF2DmQ2CscA4n85gi61GkulC5BJb0N6fSKXJU0oAivxjhQLdtfbBj
	4ibK+FtS3/tcV/3RC7dcXsPUeZBHxZjL7M3hkAHD9IpcX81XiPRudH2TzzRbT0rkESqDdXL5do1
	C1VfwyUavNPBpYPYLYQ0sLF016Y1C+nDjw/Og+ECACLL+6gD5KVq/gk4M+wGv71DRX4Gy0EenNd
	O8BAhZ/YqyMjesActZCWoc62JAAm5SoAi5SDSPQwTMW915Y9IeqRkDuCDaaOjojiqzDcOu5Kehe
	N87ObXYoz9k2JZfY2o3DKfTC9jz0kvMuVlIciSPtib4FdeODzNimpNHSojU+wN0jxOg+qMH/vm7
	MAGiTVPY5fBdlifpkDAAat3xeOXWDbQrK93weziLesQjuYldUiXvK+iAPhki+OGtuuVJk9a+K7l
	NdLMCj52H86+1OYwBAA7nogCMAJp7Q2w1CCNpWQxsY0hrrdxHWwrUFVX0x4BbS5AauSiZVKIMof
	zUgJhpuQeXZshSH4lOpopK/Yr0p2LT3xhAOB6HtnUJRkssrITwj7UsQE11pUNa2cEABPjCECAWU
	lGyeYA93BoTB3SD1kT9mGvRsmefLVcFKj6qN7SJNgIAsTF1E5KJr++nUuAe3K1f4xttBkvoj/YQ
	lnv8JBPBud9GKcYNfw1hr40ksPAeqVjeqHGumnvaq16wdqh4f4h+nladRU02SilRa5jxggA2i3o
	91OTQStatV6vm3oYYHXQ==
X-Received: by 2002:a05:7301:6783:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38a72628b8emr4577404eec.26.1797560241100;
        Thu, 17 Dec 2026 18:17:21 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.17.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:20 -0800 (PST)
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
Subject: [PATCH net-next v3 8/8] xsk: group the Rx read-write members of xsk_buff_pool
Date: Fri, 18 Dec 2026 10:16:45 +0800
Message-ID: <20261218021645.7963-9-kerneljasonxing@gmail.com>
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

The Rx path updates free_list, free_list_cnt and free_heads_cnt in
xp_alloc(), xp_alloc_batch() and xp_free(), and takes rx_lock in
generic receive.  xskb_list is updated by the same path when handling
multi-buffer packets, by xsk_buff_add_frag(), xsk_buff_free() and
xsk_rcv_zc(). Together they are the last unsorted members of the
data path section.

Mark them as the xsk_pool_write_rx group.  The two list heads go first
so that the 4 byte members pack behind them without holes.  sinfo, on
its own cache lines, and free_heads[] stay behind the group as they
have the same writer.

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
index b176bafb0be0..ebb13ba92ef7 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -106,13 +106,15 @@ struct xsk_buff_pool {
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
 	/* Own cache lines, as zero-copy multi-buffer Rx writes it per packet */
 	struct skb_shared_info sinfo ____cacheline_aligned_in_smp;
 	struct xdp_buff_xsk *free_heads[];
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index f5497e1e934b..f1a85c593000 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2375,6 +2375,13 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
 				      cached_tx_need_wakeup);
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

