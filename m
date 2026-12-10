Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946522;
	b=LlT127F4aOT3z7nYMpeG63y0XdS94PteLB/ZKtH3wftmNjo6cKxXQdb9PyYsENmsqOeq
	 h07sVlTB9ahVvAa8w+a6ImBkmAY/hrmKKNMF3KrA/k1vIMJKrR9DbBe+TKOCtyHU8sOW+
	 QLHOa6HQBupP5C0vLBJUyIQjDE4yF8sqLX3GMDu19BVX07kJ6Mpl4TPtty1hoCxlAhjEX
	 iZwlqQKIe2hfSFKftyAnqC72LJcYGvW7wJgviKHRSiT4btlMYR3lFNL/ViMeWdBmOMmz5
	 fm1EAnF5RIuYADiMu8sSgvlv8GBoK+xoqv3AZXIfoAUNpicuGx6cwv5ldyCAPZ2a5dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bAgFqs9bts65hck1Va8vCxeTIQTE7Z4xLENWD5Iqa4s=;
	b=At0OssMXuE4GqoltfMP4XhBcPYnS0kQxVbpL4x0vJDaaycU+scYWFar7QcZNXUSeSo8n
	 CKb3nea7JQPg/+LTHGE8VA3wBpY9zOOky3eUO13DpJXpm8Kq5qzuQUFuWuST3UEClcETX
	 hbcCcODQnPcv4mfaVPntjrpZsVgBUeGivD5UXCELOXyrUdg3EbkJrUYn9P6IWklea32o3
	 w89ApdrcC+wgMFOpMjaXhkS2UPvBeXljkhPMiP/kAf3y/qTb5/Fxs1BYALo09JiN6p8BC
	 8BvW5WaGhu56SoeenJS/GQGLTtBkG7siUTzvT+whNvvmDUsV4QyXUdEa+3YiGdYojCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJk7zfgQ;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCA2606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCCA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJk7zfgQ
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f47b6d9f93so1948745ad.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 15:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946521; x=1797551321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bAgFqs9bts65hck1Va8vCxeTIQTE7Z4xLENWD5Iqa4s=;
        b=fJk7zfgQQlSX2KuwaK/gZVh/w5nuXn8WDET1PYmmGwORTlFTceDJXvNir3rahRcJQ1
         6Mfw/ZI05l9x1USG1fc/z1YgZJBRBwFehQRee/ieH24+WzNsFx5uLgCx/M+WjCxj2TEX
         EY6ueg0fXtY9w7FBQocJezn3q3sF+91Fdib/bqWN/D9wFy3xPqtTKf35qxsFIfipzfc/
         WgfyVI7XQ4fJ5rkKS4W07hK0qyOOeerFC/E06YDRBupI7NA4dqV/AJ/ScqAbGVVlvVaj
         ZHJrvl8PgA8oDCaPsj17lU1jnKyLEAe2vsgufl8e9CCVJIOm5qDenPxDSt25LBDLqvsy
         NNkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946521; x=1797551321;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bAgFqs9bts65hck1Va8vCxeTIQTE7Z4xLENWD5Iqa4s=;
        b=bg11f44cYx0CTGjqEXPLls5H/kCMacx9nzXKx49xiQws3stV/vjn9AnLCKrnCxx8Zo
         xUXhLjyEoMe+QPng9CwyjrJpP2RvfelJCn3xM0YvPplu2oZ/7dKEonmu4rSo22XlTIC8
         p5I9HW9ho0hWu3aTYxCH/PRJJZAycraYEHJGwAnsY+04orC4wpVGF8KRJ4IL5+IMd8lv
         leaqSoYrEdJm9VO7/hWHqslcUw0jjZRMDyYal4AXxBUMiXnPYrzdLxLwS+YR14/d/Gsl
         oJ/yg/O5dKf8N+wJVMqtWTTwJXX6b0a+IdKInV7deDktfI3YZOvVvOIHDkukEuIlfAY8
         Irug==
X-Gm-Message-State: AB4q+uESFBY1HEeCLrYfhzfnhQNhBdDrlu94Gz9CJUDBL/N4qXDC+EA8
	dKDmQjEEXX5uvSKkOheFKjgkXHxL+NE2YTxjL3Ml7qdAmIE3PIp/WZXK
X-Gm-Gg: AZFdTZdpuT53kuWueW41/kyS7nP7c7F04MBwpffXsAZ0BaTUniprbcTW8YbACzZoW3R
	55QjGc3SC0JewxAPO6nLRDaY/FF8HcEFGDJMAryIxPoLKkHoz+nBplcSFyWrNwkJQkI1O59Tu7z
	oWfEiHHzI6UELk1edSBYvmLgoJAeTDdNzV/QiVV23ud0W7aID0DPLLIy7vk4HcBArBOeSlpYqnX
	bQuqeRP5QlecM7UN7cqZcH3Ss+YCGVf//Gt5HcWf6fNa5tM0LCMd4IC3XuLqxGkZlREvbGPZ84G
	GBGJSLy2MrGsxTYGPQ+GDMWlmHSWWldcHRZVo+MIiKpIqBqXxE2mdEJAtQwvpxzm0w/TxMK9CIR
	JpfpbYVSRnjTBfaCl5d0gOsskrDwrSJ5MMVFzsAIYy1f4X4tD+dImkF7M5YmAF+glwNyNeGP6/w
	dSWYmLpGBl6Ttw+L6BRFH+jLP3IXHQzromBxtPo1G6xJYdhsxtYRZYm4lWW+D26ZVHwT9wNgDxT
	hMu+/x9NJXNsXbaJuMY5VRPZ6p+22YnNCrn5roQinJg5r7M7mDVU60CevS0jSq7Z/GmkHs5GeWn
	ZRhEBIucLe0VfAIY1Rh9/qrg7s/uU69VXy4LokEr0ldsjvo+8zU8BWIlhE6J0YSa9NYzQeybM7k
	xTo5Iq8PfJPO0YWEVpEvzplSSGTOimAtM8mfqkjIkxrN+5pmojkxmVbyS8MMg
X-Received: by 2002:a17:902:ce11:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f47b7e1b17mr8581475ad.20.1796946521406;
        Thu, 10 Dec 2026 15:48:41 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:40 -0800 (PST)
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
Subject: [PATCH net-next v2 7/8] xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
Date: Fri, 11 Dec 2026 07:47:42 +0800
Message-ID: <20261210234743.71506-8-kerneljasonxing@gmail.com>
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

In copy mode the skb destructor takes cq_prod_lock for every completed
packet.  Which CPU runs it is up to the driver: drivers that
skb_orphan() in ndo_start_xmit(), such as tun, loopback and virtio_net
without napi_tx, run it right in the sendmsg() thread; virtio_net with
napi_tx runs it from the sq NAPI or from virtnet_poll_cleantx() in the
rq NAPI; veth runs it when the peer consumes the skb, in a softirq
scheduled on the sending CPU. In none of these cases is it tied to
the Rx softirq of the bound queue.

The Rx softirq takes rx_lock and updates the free list for every
received packet, so the two must not share a line.  Nor can
cq_prod_lock join the zero-copy NAPI writers, next to
cached_need_wakeup which sendmsg() reads on every call.

Give it a ____cacheline_aligned_in_smp line of its own.  It is not
made a group: there is nothing to group it with and no size to assert.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index a05ee71edb5d..5e0dd5992209 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -99,6 +99,12 @@ struct xsk_buff_pool {
 	u8 cached_need_wakeup;
 	__cacheline_group_end_aligned(xsk_pool_write_txrx);
 
+	/* Mutual exclusion of the completion ring in the SKB mode.
+	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
+	 * destructor callback.
+	 */
+	spinlock_t cq_prod_lock ____cacheline_aligned_in_smp;
+
 	/* Members written on the data path. */
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock ____cacheline_aligned_in_smp;
@@ -106,11 +112,6 @@ struct xsk_buff_pool {
 	struct list_head xskb_list;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
-	/* Mutual exclusion of the completion ring in the SKB mode.
-	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
-	 * destructor callback.
-	 */
-	spinlock_t cq_prod_lock;
 	struct xdp_buff_xsk *free_heads[];
 };
 
-- 
2.43.7

