Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832819;
	b=AW8RtQ1uTWSgyjsNNMKI9icJvwNAJz3vq2jAqgyIpnedMjwX2LceXIp9BHntYX7LLUmW
	 vS7cUnoCFlr9kG3o2S92Z7xgtIl9UDVtbq8L+YDlaBsTs1nbmvMZMBBUvIR0xMCbNV1md
	 iYl1FUWez3jTuUAWWZc2nQejbpH4ELnKAmWNxhJgO5KUJsM+MVH62vpDe85gWR8CjUrkP
	 rFJgFZnTe/8dQ1S1j4qr/dWq3JQf5ij74kjpm5A+uC6i16wHtMi8CfqyVo6uNbARQtJRV
	 wT5jEr1lDmtZIKMcFEVUnj8Hf4mIys8IQJbDmbsBH5O6COmIth0EDtrNaE9U1OB6vJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sufRtX2G0BntZBvret6GGSSZuDElGkaDnIgJ0+eaOpw=;
	b=FjhmchT80ur06PX4NfyrJMZQVUv6+lvqDLFntiJ+ONc+Nr2Bp+jza81fkbVY3SmnUwlR
	 5wcE/4aZqilNGjK5AeG/VPZk6N8qrMnANVuHklgdgsvny9tTsvErBr/v3aYmwz0vvstxK
	 fGhUvvNhLyRmrozTYeyA4B3+68HqfXI69QQSCvuNLo8dFXMqeP4/1Qu5yZXgjD8Y2OnVz
	 +3zsOH//Ve+5ox3nKdHhqyyw2Ur8knx5NF444yaHVo99zGQ7JNz8MqRWKIdAIAuPacHhv
	 VbwpMBLA0OZ+gTTKHYTvWtHMwyHvDAj/uQUC6iaLP5ohkPtKuFIG+6N5L28sjf2oH+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEaJNSge;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4220606A685
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 19:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4220606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEaJNSge
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3c9992c6956so40117291fa.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 11:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832817; x=1799437617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sufRtX2G0BntZBvret6GGSSZuDElGkaDnIgJ0+eaOpw=;
        b=KEaJNSgeEJCJlx2BU+WQDPc4M6GKJgZHUryokuN+VYbzwUDwbZlN/yX42v6myJdHnR
         egYryGm6UZtPNKuGFMKTjWCsNhgceccOmG3+XfoYXcWalZJ+h/JKMoBChFMrT+z871DF
         OPCf4fAdycngYpY4w5uwxtHirq8DvspJGTDTvXX/LLKJvzcEwzJVzHBONY43Lse22Hso
         R8PFMSHHDlyn17LCY9um1bzoOvAJHzl36RPu7iAvN68Nv4DvvLBa1ce+z/RNPXHfq/lo
         t1Q9OQpIxpBU37HKp8FBp+nCDqflzAvpr21XlZBaa/j4z4LWwOqr9PWwGuRaQ6JHZBQM
         VI1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832817; x=1799437617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sufRtX2G0BntZBvret6GGSSZuDElGkaDnIgJ0+eaOpw=;
        b=VYAifnBb313ocxiuqJKG7v9uHHghlVJ6mrCoY4tQP2LDz1GTLnNa3026oZYwMrFuZI
         LxlnI8lizBvT7u7lL8h9a6vV3bwXUWdfNpWMBhcGh+OjC//ZAhaFwoDXHbXltark2qED
         HxZveyWdm25LWOhUqSqlVd6pv7LkWM/q+oWnyHSheKfLrFsdltSVVCxqEpn9kK2Wawlt
         GVvR1DWRF6X+kCuCqv+4zYjuDmBHu1TiElcDRDqNEMCSD6LHJKACWZbgacNsQNvNcESD
         ubkOl4vL01I/ORUYCE7kumUTXId48v9ZoGvPg1wEwAG+HeO/p53VntVyRfRJOpwUNZvi
         xQlA==
X-Gm-Message-State: AB4q+uH2q75+qPrlwwceicc/QhWVNCHGZU33l7hdU5uKrcBY17xKAOv4
	XLwN5Ql0xgOWq5tmSyzB5IFqxszWuZuwU2VO1pavnDWUsFSTCxUJSnvUpJiNTjqY
X-Gm-Gg: AZFdTZfMqM9paIYt4SuRtkiaG3fCW0vbNBcxZo1mF5hApuWJT7Mkg90qcqwC2a2w+Eg
	OwwqxFnxUogqddgGySEgvWRJUZh0bpE4+UwG8zdY1gXDVP6jaaYgy9L824q592gwNQcP4hZQV6V
	kKlWY1RkPhugv9+cETEfqmuznTVtDigFoSZOMHHmczfBq55NsTSH2xisu+2LZYgZm+h+2Pqp8w3
	e3Ldc5MCllZrwxjCiAiuErMk0TqKmHCqXSmJiqmXLUVlT6NKCAdfGnTzbUNo9QbtdrbgcTLNLsY
	G/MAa7OeicbsCnhnoQRsIMK1j6dAko0qnvNZXXIdW2Sbl31HpvDoqRQwp3dfYjHF9jongQL74to
	NJvYi3Lrt/tRyTbF7XSf5wyVRTvegl66wCH4zVSlF1czBLNXtS5ELCgAK3pyFR9w6jguoBji3nc
	AO0oVpA9BZD6/C6pZQ9lfUoBUylJFdjr2OmeFNxxeSPX8M2LEm+lbWGS7+gKmZI5jp7ol7uDXqj
	IBH/cq8AZGNvZGQL86EA/vJTgMYh+Riz9u4B+mMmJOizV6XGwC94FIXAXXwCGQtodVX3N/rpJnQ
	aP4QGQA5q3/ltzG3Z/SpIAbVPE9XQV71TWrV0RFbQBw9CMaTYj/x8fQBm3g/ZOqn7tPsJnwn4xc
	nNnV3CwXrunISk4zpnJgXyxQF3UbSgodzJH+gmlWpBKF4eVLKAFzqKBDaJA0DerZqn3w=
X-Received: by 2002:a05:6512:12c5:b0:5c5:c6f5:b603 with SMTP id 2adb3069b0e04-5c5c704fd24mr6180501e87.21.1798832816717;
        Fri, 01 Jan 2027 11:46:56 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:56 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 3/8] tun: prepare for xdp descriptors in the ring
Date: Fri,  1 Jan 2027 21:45:33 +0200
Message-ID: <20270101194538.934666-4-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Right now tun supports 2 types of pointers in it's ptr_ring - xdp frames
and regular SKB pointers. This commit introduces the 3rd type -
xdp descriptor.

Introduce TUN_XDP_DESC_FLAG and the xdp_frame equivalent helpers for
xdp_desc.

Add struct that holds xdp_desc together with tfile that owns the queue
where this descriptor is located. This is needed for tun_ptr_free()
function to be able to return the descriptor. xdp_desc branch in
tun_ptr_free() is introduced in a later patch.

Update tun_put_user_xdp() to take data pointer and the size of data
instead of the xdp_frame for reuse on xdp_desc's. Update peek helpers
in tun and vhost to support the new pointer type.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---
 drivers/net/tun.c      | 11 +++++++----
 drivers/vhost/net.c    |  5 ++++-
 include/linux/if_tun.h | 40 +++++++++++++++++++++++++++++++++++++++-
 3 files changed, 50 insertions(+), 6 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index a177a35eeb49..304adb21c6ca 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -2168,11 +2168,10 @@ static ssize_t tun_chr_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 static ssize_t tun_put_user_xdp(struct tun_struct *tun,
 				struct tun_file *tfile,
-				struct xdp_frame *xdp_frame,
+				void *data, size_t size,
 				struct iov_iter *iter)
 {
 	int vnet_hdr_sz = 0;
-	size_t size = xdp_frame->len;
 	ssize_t ret;
 
 	if (tun->flags & IFF_VNET_HDR) {
@@ -2184,7 +2183,7 @@ static ssize_t tun_put_user_xdp(struct tun_struct *tun,
 			return ret;
 	}
 
-	ret = copy_to_iter(xdp_frame->data, size, iter) + vnet_hdr_sz;
+	ret = copy_to_iter(data, size, iter) + vnet_hdr_sz;
 
 	preempt_disable();
 	dev_sw_netstats_tx_add(tun->dev, 1, ret);
@@ -2389,7 +2388,7 @@ static ssize_t tun_do_read(struct tun_struct *tun, struct tun_file *tfile,
 	if (tun_is_xdp_frame(ptr)) {
 		struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
-		ret = tun_put_user_xdp(tun, tfile, xdpf, to);
+		ret = tun_put_user_xdp(tun, tfile, xdpf->data, xdpf->len, to);
 		xdp_return_frame(xdpf);
 	} else {
 		struct sk_buff *skb = ptr;
@@ -2850,6 +2849,10 @@ static int tun_ptr_peek_len(void *ptr)
 			struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
 			return xdpf->len;
+		} else if (tun_is_xdp_desc(ptr)) {
+			struct tun_xdp_desc *entry = tun_ptr_to_xdp_desc(ptr);
+
+			return entry->desc.len;
 		}
 		return __skb_array_len_with_tag(ptr);
 	} else {
diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f76..b8e2ef4661f4 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -212,8 +212,11 @@ static int vhost_net_buf_peek_len(void *ptr)
 		struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
 		return xdpf->len;
-	}
+	} else if (tun_is_xdp_desc(ptr)) {
+		struct tun_xdp_desc *entry = tun_ptr_to_xdp_desc(ptr);
 
+		return entry->desc.len;
+	}
 	return __skb_array_len_with_tag(ptr);
 }
 
diff --git a/include/linux/if_tun.h b/include/linux/if_tun.h
index eeb9ed3c5a23..d11345e0b431 100644
--- a/include/linux/if_tun.h
+++ b/include/linux/if_tun.h
@@ -7,9 +7,16 @@
 #define __IF_TUN_H
 
 #include <uapi/linux/if_tun.h>
+#include <uapi/linux/if_xdp.h>
 #include <uapi/linux/virtio_net.h>
 
-#define TUN_XDP_FLAG 0x1UL
+#define TUN_XDP_FLAG      0x1UL
+#define TUN_XDP_DESC_FLAG 0x2UL
+
+struct tun_xdp_desc {
+	struct tun_file *tfile;
+	struct xdp_desc desc;
+};
 
 #define TUN_MSG_UBUF 1
 #define TUN_MSG_PTR  2
@@ -30,16 +37,31 @@ static inline bool tun_is_xdp_frame(void *ptr)
 	return (unsigned long)ptr & TUN_XDP_FLAG;
 }
 
+static inline bool tun_is_xdp_desc(void *ptr)
+{
+	return (unsigned long)ptr & TUN_XDP_DESC_FLAG;
+}
+
 static inline void *tun_xdp_to_ptr(struct xdp_frame *xdp)
 {
 	return (void *)((unsigned long)xdp | TUN_XDP_FLAG);
 }
 
+static inline void *tun_xdp_desc_to_ptr(struct tun_xdp_desc *desc)
+{
+	return (void *)((unsigned long)desc | TUN_XDP_DESC_FLAG);
+}
+
 static inline struct xdp_frame *tun_ptr_to_xdp(void *ptr)
 {
 	return (void *)((unsigned long)ptr & ~TUN_XDP_FLAG);
 }
 
+static inline struct tun_xdp_desc *tun_ptr_to_xdp_desc(void *ptr)
+{
+	return (void *)((unsigned long)ptr & ~TUN_XDP_DESC_FLAG);
+}
+
 void tun_ptr_free(void *ptr);
 #else
 #include <linux/err.h>
@@ -64,18 +86,34 @@ static inline bool tun_is_xdp_frame(void *ptr)
 	return false;
 }
 
+static inline bool tun_is_xdp_desc(void *ptr)
+{
+	return false;
+}
+
 static inline void *tun_xdp_to_ptr(struct xdp_frame *xdp)
 {
 	return NULL;
 }
 
+static inline void *tun_xdp_desc_to_ptr(struct tun_xdp_desc *desc)
+{
+	return NULL;
+}
+
 static inline struct xdp_frame *tun_ptr_to_xdp(void *ptr)
 {
 	return NULL;
 }
 
+static inline struct tun_xdp_desc *tun_ptr_to_xdp_desc(void *ptr)
+{
+	return NULL;
+}
+
 static inline void tun_ptr_free(void *ptr)
 {
 }
 #endif /* CONFIG_TUN */
 #endif /* __IF_TUN_H */
+
-- 
2.43.0

