Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560222;
	b=qRHYgBX0i8WdbVZJwPZOp9YUt37BCilMsg8Clj5Ujbnr7KwffnHHgV2WXI7Pby6N1E5c
	 eNJPAKs8ka+0IzMU1hqn2hYL+lTcy5lM9GqTGWnZi2ufH4StBi7dTi8efDn5BOFlqHaRm
	 Y0WSUmc99UL/+m8ZrHCyN0v9FAT1gM3J4vDxOqnpv/bonjP7JtiO5aBwebLins44PmRr1
	 DhVpWxBpv38idByL/NjqCfdAIHAYMgb8OBLMufUdoRcRNv9Zc8zFiPnCdK1vOf9xsvcUL
	 ix6jSnQmxAbQvITJIKoWZk9eLhYRvFgwIRFg+fokNq4k0OBNZRLjdU/YTyF9GrSSqTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UJhxZR+TAFqbvg7MDLnnxUSdSXyv3RR6jytr+e5BhkM=;
	b=pVLAz7zAx2c58PDhXMJP+kuU02y6XcgmBIRuspC8jiPmCkLri6IJcDHgvofD+rESicsJ
	 JcBXg0Xuiu7By03uKP3A5Vet3asOBEUKBmoxrxUtyRITQkp9wGpMiDz3whd6MVatEAD1E
	 JEcuyRyrPgLmrDnzEk1CuaBmynb7w/FN3RtshuzuzmivIYRe3pujXegUn9K61CfqHD8Ui
	 O70MgE+Up4UxN9T/OvebVE+UhzV5PRtYL6W1SSONhDKeuwQoQPukR11RomoOIxMunwaSl
	 XFQl6b1lfhxTxEb3Ozbj8zMSQTpYaxWfuQLziHmbWNPELTpcvOTSLpyjBmHFT4IRA5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TScVqo7U;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAD5606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EAD5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TScVqo7U
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1271029c88.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560221; x=1798165021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJhxZR+TAFqbvg7MDLnnxUSdSXyv3RR6jytr+e5BhkM=;
        b=TScVqo7UOoHSPCJunxzLuO3eTWnx0lJG5zMnaZg0zmtd/kAZeFQOtAc49VQaLndqYw
         oD5QA8FAmyTqUpwcTcYorC+2NROS9CFn1SJS6HPhEpyu3DJRJQdhlGyRqhdDRUlJa2qg
         zsvQ9rjQJrAfLJ29Uhb1NxgRC5y9DezsO3Wda2iO8J7+rV/wk2/Fd3IW2h1u82RdMeES
         nA+03N4VMQ8gubHvCE6Cr3Czb3FGtaWCKU+5p4XSbKeZYnon7Oljut/4LOJRD5ifhr1Q
         mkeRLiiCjZr8fqem9h0r/8FNpAa3qHhImL+FqpGqr7/4bhP9jJTe49kX+2l/fjFFlo2d
         me+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560221; x=1798165021;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJhxZR+TAFqbvg7MDLnnxUSdSXyv3RR6jytr+e5BhkM=;
        b=UkBnIKKadaJRsZNR6NOB5r/7JdrqWEtrY9UHIwVmxLWIJLqRIKxtRbTYR9FWc+Qu2p
         S0hX6Nw8Z+hivEf0cQZlxooW93fJ9oHlh16FRp8akS2qtx+5xm8nzxLeBgJ9CxpH47m8
         36Hgk7WYtdJ5sO+7eHHdNTsXb52aXOuD0haT1Ne1OCk+iNlm5ggZ0rAtI+e3qGNpMaSP
         mwwLCjOcPzICP8SHB6BXE3xJqJKU074FtUeOohlaQqBccIFydIBVqQAKTbNaZLYnb3cO
         3otX9rA5QvGOEe21BZAIbFBJnsrpjaeCrWbFDiSVDV88ZdZQG3vyxUl9RksvqOz3N3l5
         /MZg==
X-Gm-Message-State: AB4q+uHNG7Z20NbAoVcxa5As50y/JDGhOruzmQhk8sBNoH8lislcRB6I
	hPiw/j+xxnTVVPjgxduyJhgu6hdDEf4jtv/OZDD74fCZ8adR3UrMgKa8
X-Gm-Gg: AZFdTZchi5GoCa4iMfGQ9jGZsP9YObSwwdM96NTm0b/u6cj4MQZ9pRUfOXkFcyREx6j
	3vmYkTlOWijQRhTF1TkB3eymvy6TowOvhKDe5EkMTcFUkK/OT9O4yVFu6tNoly7c/oaJOqrNTa8
	8tvw0HJ89eY3+nQ49VTcYLLuJAfMnCRqQsz+cJP9Y/ThofPChnPX+ywknaMLfYu7+OLFHZNgseP
	m9mpZaMgeBllx1EqTVk/CYU3o31PrZRWblcgjkIYgYkMGRKgMCBR+3ExVZJmhCV8KRpwIJGGUER
	o7qhleEWTL00wxf9X2RYldeJXVdbceDz8rpBNLnNNiA8fz7DvCZOEaIiXCmClHYeFhwNy5scJ+P
	jdNggqZghb+xD7LlB6jj7eyfrNwN+oYIOlCt7hv9FJb1aa6ehHnADdHFU5AUd2PH+kx3HZbjyef
	ShvYF0h8c4s1JNcV0QGZAYGB6kFeUWtrB8ZaGwWM5jdKcpnsbdO4NIkEC199zROtzlh6pNJIsxG
	Y6EIqJrwy0vFKlw95rdt9v0vfs7uHkcJAFPBltE/muonxPc+4dCXPxjZDBOnVuYptf7Zt2MXG8C
	i61/nJ6w4kkiv+kTIOnb8JuuXJmztOZY35BJKQ2pWkLd7EwzMJtyJlPXAdX167DbeS/H2SHjA+z
	GTRInh94Lld0+EbsYnsvyOpVM7pF+cq+0LoUqrX+VHyx9gTK2rNNDmOnqdTtCYDlyu0bal7dJja
	5EYd8ljM35VI69xyStUA==
X-Received: by 2002:a05:701a:cc61:10b0:1ba:9ee4:113f with SMTP id a92af1059eb24-1bc0b0a866fmr3566864c88.19.1797560221256;
        Thu, 17 Dec 2026 18:17:01 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.16.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:00 -0800 (PST)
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
Subject: [PATCH net-next v3 2/8] xsk: group control path only members of xsk_buff_pool together
Date: Fri, 18 Dec 2026 10:16:39 +0800
Message-ID: <20261218021645.7963-3-kerneljasonxing@gmail.com>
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
index c27fb62f8687..172282bc19e2 100644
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

