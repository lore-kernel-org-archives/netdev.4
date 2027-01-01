Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810842;
	b=HjuQ/26i7j0qKnT4qmWBOGQ9gEe5+stFUqg1VoxGMqP6Vjax64MNO43kwGq2mJHfCzbI
	 lXnKFcnlxNXcL7SGrG23Ho/54q0t0eLVXGBWaF5uVmkK92eLH3MNNMeW3dkxTgceY+lMQ
	 MdtrmWONZMjNHY2m3g1YGzMhsbh2n7gOeEJeEkVtiJDOUBTqt8LTbHE8A+dwyFysoG1OW
	 qeKcexUT73d/cGamBY4mgeHg12jUfbVGqzNjS8Hv5KSvUFcTmChMUe0L8Vs54NAUOBpOO
	 0Hk7A+Bt97eQ57rsTC8yroBgQl7aVk5ZgafedgQosmR74jmprDAfnW1NC+y+opdHNcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RMwJNHnrCPSGP1/HMMN8I1TpD+zeCPGlr7hzyUDAncg=;
	b=dMy/pzth5YEn82HDt8028YJ0ogf7t34Sg1ST7IwNzJtoHx3QkS3pMH6CMAG7OfqESwXy
	 hsU/cWgerGaCbgoJO8ndmI1THxzs1VIG40j0Np+cvtBmNn1kkfLU4nBnujqtbm1cYOGP5
	 xSk408i875IBl2GMFwt6eCwJ9wtlRZAtmaPlaGFfXhupSC0aQpSw0icB6H9OH068/T14I
	 MX2fGM9eQC1815jsmxvhSJL58qZTJBHmcSrQmgQCprNynXFBWMEv1POFjIS3OvnchsDR3
	 nTeZrYZ7B/sX0EaR49n5Lq/SZ5CMS1jrLuz4p//IIRLqMvHUSwoBNEkO0CL6uZ9uSqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAX24Jn3;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2061606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 13:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2061606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAX24Jn3
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f5a03b2257so52380335ad.2
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 05:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810841; x=1799415641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RMwJNHnrCPSGP1/HMMN8I1TpD+zeCPGlr7hzyUDAncg=;
        b=sAX24Jn3MECNcMD+LjpyhI582o4COlqYqscwaQShSF5fvst9s0Jk45Lty0hIuAGe7v
         4yho0J8tX75WI6V8Vz15Ok7yAI8dAiZSSWO4Ntl9wEj0AV4UjJUyacflsujTn6MfHtg5
         vMGG1DBQYu1dGu62riVKtGVm7a2IyPP4fICx4FA+MFAiiu88fHJGKnatYP5CJVVfP4ls
         aRcE9fcjpUL8mDmULVXboTBgzE5N5tACJuc2L3/LT/Jfo1aB+WQsT8kYVbw360dxWReF
         takh+rH3VQKI3d0/bds7EmPfkRVQEnJOKrx9dro+l2k7llhiKlA4AEg3idQpwN6C1fpn
         RjEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810841; x=1799415641;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RMwJNHnrCPSGP1/HMMN8I1TpD+zeCPGlr7hzyUDAncg=;
        b=ivwMUDX19Gsv4zEV8A2WWCzrWGj+IDMQ57Uzc6STAaLO+LkywMOgmlfQeAEFHmqpxZ
         wypKnjnNi2IrKpOEd15v6opfPAalRPgTdjEFq4w+YFEHxPcgT0eQkrPVaShkgo/ZdEkm
         8E4awKmToxlQkSwSNQWlqcd6Ene78hZ0HU7Cg54yCi2Eoz9bR7gv6O3ESrUz+XRUt+ES
         B516F4OBwCtJhbP38VKKuqJhj7NJRj48V1dj4EoZ8AIogHBuyax9jCyo9G+gLw/OXIZ3
         Ysa0GQeAEUXatk+7fOel03ywuA99bG3xua4dIEY0BjyMEeMWeF0mtdxk62kWqQYMuShz
         HqEQ==
X-Forwarded-Encrypted: i=1; AL+hErGPZ4EJEH33uwqV5e8cKLrqVxRvVzRqsTJJ6VjA0VP3S1zxlpuLtD+rPKh8KezTT8iIyXyMqhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl+P6T2CuhdGaCqOVnMaLdz3O+2yLDiLkdZgXCvjTZAOyrno0Z
	/cruVLZhwNW8gUfoPNPPGxcFZ3pYvcKg66OtEYbNF6WVf/1e3bpYBKA/
X-Gm-Gg: AZFdTZcXIIDAWCuzblIHnuvHDFTglC0n+NZ35UK3Z5MAK/atLdcgiTeG3ppJK03NWkT
	JfIQrkMV3Gf3XcHq/3Yf2O8DKUIkMZ1YsRWGPr+4VvStmy3r+TLhHx2GGCkMDqfFKmGEGazcB6T
	HHFqWssIUrYH/+sovFHx7Gb6EEzVmAmQ8YWz8TVtaggC52qi+C2DxxfyV43xV57aapqtNQwBHFv
	Ffnq0vrVioPChh6L0eaIU2tGzVEHlfKtpefA9obEPhgJKzDflv+Ldp+tAQ8F/KZ/9fg6dNNEJmb
	HYIZT9JhjBuGdjdJLtvWIY1imiUU7dqikutRqEiGq8S8mWVf7puZy+w1xvTjZCBKWKsu8kzRf6d
	pm/lKrVIZbHr8J20cHVH3oVf6PXEyrwAVeIPDYAUTdmA8R6a1vIZp3hpD7DfrDf+EUJQ4Qie1Vs
	7mvUra/OLidKOtAFBmI2oM8PzYwpun0AJB6Aqr4nrge3Lq9yhwykYeSj4Sq2LIN+DbZyNFhqDMN
	zkjsdf6FGUTRsHSNTDka3Hb/1MoCaqIbH/XNMP55RDfed8yYGVDAm63/z6w81BVM9fxt6X1UL+C
	Bx9mA3BlgYGfJ2m0aPOcOOu7FCRfHRof/OKjR5xqFMIfsDo=
X-Received: by 2002:a17:902:db0a:b0:2f7:6018:ee85 with SMTP id d9443c01a7336-2f771b06aa4mr271350395ad.0.1798810840900;
        Fri, 01 Jan 2027 05:40:40 -0800 (PST)
Received: from dbg-srv ([188.253.12.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7e3ea3a54sm144800365ad.66.2027.01.01.05.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:40:40 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@osdev.it>,
	Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] vsock/virtio: trim consumed offset bytes in read_skb()
Date: Fri,  1 Jan 2027 13:40:09 +0000
Message-ID: <20270101134009.45637-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A partial SOCK_STREAM read advances VIRTIO_VSOCK_SKB_CB(skb)->offset
without changing skb->data or skb->len. If the socket is then added to
a sockmap with an SK_SKB verdict program, a later data packet triggers
virtio_transport_read_skb(). It passes the full skb to
sk_psock_verdict_recv(), which ignores the vsock offset. With SK_PASS,
a 100-byte packet with 40 bytes already read is delivered as 100 bytes
instead of the remaining 60.

Commit a463f55c791b ("vsock/virtio: account only unread bytes in
read_skb()") fixed rx_bytes accounting for this case. The skb passed
to recv_actor() still contains the consumed prefix.

Trim the consumed prefix before calling recv_actor(). The prefix can
extend into page fragments, so skb_pull() is not sufficient. pskb_pull()
may allocate memory to linearize bytes that are about to be discarded.
Trim both linear data and page fragments in place, including zerocopy
skbs.

Fixes: 0df7cd3c13e4 ("vsock/virtio/vhost: read data from non-linear skb")
Link: https://lore.kernel.org/all/179172875205.434549.8636973340087490564@kernel.org/
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
Hi Stefano, Bobby,

Sashiko pointed out this bug while reviewing my earlier vsock
optimization series. Since it affects sockmap, I'd like to fix it before
continuing the work to reduce CPU cycles.

Thanks,
Jia

 net/vmw_vsock/virtio_transport_common.c | 54 ++++++++++++++++++++++++-
 1 file changed, 53 insertions(+), 1 deletion(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a4..ae59ad2 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -11,6 +11,7 @@
 #include <linux/sched/signal.h>
 #include <linux/ctype.h>
 #include <linux/list.h>
+#include <linux/skbuff_ref.h>
 #include <linux/virtio_vsock.h>
 #include <uapi/linux/vsockmon.h>
 
@@ -1921,6 +1922,50 @@ int virtio_transport_purge_skbs(void *vsk, struct sk_buff_head *queue)
 }
 EXPORT_SYMBOL_GPL(virtio_transport_purge_skbs);
 
+/*
+ * RX skbs are neither shared nor cloned and have no frag_list.
+ * The consumed offset does not exceed skb->len.
+ */
+static void virtio_transport_skb_trim_head(struct sk_buff *skb, u32 offset)
+{
+	struct skb_shared_info *shinfo;
+	u32 headlen = skb_headlen(skb);
+	int i, k = 0;
+	u32 eat;
+
+	if (offset <= headlen) {
+		__skb_pull(skb, offset);
+		return;
+	}
+
+	if (headlen) {
+		__skb_pull(skb, headlen);
+		offset -= headlen;
+	}
+
+	shinfo = skb_shinfo(skb);
+	eat = offset;
+	for (i = 0; i < shinfo->nr_frags; i++) {
+		u32 size = skb_frag_size(&shinfo->frags[i]);
+
+		if (size <= eat) {
+			skb_frag_unref(skb, i);
+			eat -= size;
+		} else {
+			shinfo->frags[k] = shinfo->frags[i];
+			if (eat) {
+				skb_frag_off_add(&shinfo->frags[k], eat);
+				skb_frag_size_sub(&shinfo->frags[k], eat);
+				eat = 0;
+			}
+			k++;
+		}
+	}
+	shinfo->nr_frags = k;
+	skb->data_len -= offset;
+	skb->len -= offset;
+}
+
 int virtio_transport_read_skb(struct vsock_sock *vsk, skb_read_actor_t recv_actor)
 {
 	struct virtio_vsock_sock *vvs = vsk->trans;
@@ -1928,6 +1973,7 @@ int virtio_transport_read_skb(struct vsock_sock *vsk, skb_read_actor_t recv_acto
 	struct virtio_vsock_hdr *hdr;
 	struct sk_buff *skb;
 	u32 bytes_read;
+	u32 consumed;
 	u32 pkt_len;
 	int off = 0;
 	int err;
@@ -1947,10 +1993,16 @@ int virtio_transport_read_skb(struct vsock_sock *vsk, skb_read_actor_t recv_acto
 		vvs->msg_count--;
 
 	pkt_len = le32_to_cpu(hdr->len);
-	bytes_read = skb->len - VIRTIO_VSOCK_SKB_CB(skb)->offset;
+	consumed = VIRTIO_VSOCK_SKB_CB(skb)->offset;
+	bytes_read = skb->len - consumed;
 	virtio_transport_dec_rx_pkt(vvs, bytes_read, pkt_len);
 	spin_unlock_bh(&vvs->rx_lock);
 
+	if (unlikely(consumed)) {
+		virtio_transport_skb_trim_head(skb, consumed);
+		VIRTIO_VSOCK_SKB_CB(skb)->offset = 0;
+	}
+
 	virtio_transport_send_credit_update(vsk);
 
 	return recv_actor(sk, skb);
-- 
2.53.0
