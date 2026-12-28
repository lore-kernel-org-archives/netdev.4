Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467149;
	b=Y8CDmTyDReXgFRYabzbDMJixIvsCicNNgKkaSUDkm6NSgD3+FKB0Mmw138W+MoHs/DCa
	 Y21Kh2SZBbtE08QkktuHufp0N4UUk9Hx+ZIw/e18POG+RvgRguuJtI6Yz/Pb4O/ZESexq
	 PuUZcKUtYLa+vz3Y3BMtTKIcWmnCYj97TodcRkQ30ohP1yaTiiUhHIwRAefuJKg7Zr1g8
	 SDuMT4Y6jrn004DpPwSQ97ylL13yWsQBBMJfZtIEAo5g/0lUBeZxAHH83ldWKFginjjl+
	 lv76XSsGXTeUfBot3ckNXfatsGaeT3YKL9uwpBzTHN0UxElB/bB9kBHrxz+86QRo3qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4k5lFUN2jJQO6/CcTjS73M70LpQ9v/9FoGj/opwFXpw=;
	b=BC2lJllX+QdTvxd5ZH/PRIbV9D1waPq5te77xOndVPFayIT36BzaLZpxCqhkS0i1hu2k
	 r90rUPti5KDgmOmX5ms5AyF04XnFddbvPHDqoqMgF0XDjioWN6pFOdY2LM3/BciuxmsMK
	 nuE24OUIWBCI4R1Kqu7GdKLx5FptuID7+0DnRTdGsc656SzvnX8x9ZeXFkHI/iP3CU+A8
	 HAEQTqA0j/ZAMy1uzaNMlYiVYOsE5gueyrk7CVs2JPNyS6zvxEqdkulYMCBrqa7G0I/eQ
	 NFfpeYOHGrVyW6YuSSYmdE5BdYuRCaIkM31LDVQCgNn7+4iIT7PajqVgL7DrgRX2pUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGhZ94Aj;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956FB606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGhZ94Aj
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so39276195e9.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798467147; x=1799071947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4k5lFUN2jJQO6/CcTjS73M70LpQ9v/9FoGj/opwFXpw=;
        b=aGhZ94Aj0k3hiG/liqgWdocx62PWF0i9VY+7j98cZm6A44p9KuyBw2/MEKXUoZ/ni7
         ndKTflC/btsOBDLoFuqCfK3SA8RZUxIhtjVtXxDNmtMw8z0S+4OqBuUCoPMJa0tHA4mM
         jVw5v8eXMv27DfPZD8XBSw0HIn7sshEbqx0Om/whNqSNTdncPQeUBf3sHL8ijGPRRlEW
         fVGHSebg8eMRE5FHRy/16jaRQobpYSAabJRhnq0fhAYW0zxSCss3SjWm0vZ3FXdLdhJ9
         /zBmrESVr0DiTJvQt4vj+FVze6oLe6Xw4ihquRjcAgu46PJ/+qkd6cInfdxMQXlYI9xx
         j/ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467147; x=1799071947;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4k5lFUN2jJQO6/CcTjS73M70LpQ9v/9FoGj/opwFXpw=;
        b=AUm0jaBmcKsqL+PaAESMubfMBu1gJAuJ09seNCo85fcaT7lsvM4ko5EEvysvP3IvpL
         MlHK2oc104cVjRlO5F6qPcQJKXW0R0P2EzG2xJ8PbzMXNgVvXSaWGg6CezZamfQx8oB0
         jtOS5edc2Gzfy2NYFsyz3lLtZahNAgAbhNS7NvyS3XPKlQU9NZLLKhu4mpXgbqB2GTAf
         tAD0Z0HGo2wBTDdgiJAZi1bpEe/q5OiCoawvlUwCUohjhWlleCesGm5s55m+9Dc2olTS
         YXqLGszLso22zMPEU1ZtCzjM3NE1/vVzxf+84SPTcepats7Q5xaEG9O+K0TFvldsUIS7
         PQuA==
X-Forwarded-Encrypted: i=1; AL+hErHUqv58Re/cvCVGD4tW+e2TcXlNdXns4JxelIblOD/urABOJn4sbjXH42aKOJbtltVM1qx0d7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGikSOE+HRd335gh88xVmecWEorqRUCcCxIF6wfJMnF14Cc5S2/
	0OBJ7YNk/CINj+XLDJ5M3r0jA/at949mlS9peX0q4qRrO0uRpuEqmpVg
X-Gm-Gg: AZFdTZelXaP5UV2ohq5FzwxAWVcMPzyyPbWQEARTAB/88eHu4LZdWvDK7tojeC2Bq3/
	HSM+QEyZpM7kkRnIf/6pcFE2GRQCVRALvS8DoHqUcc+sHR+fqa3/3ENbRpzLZ87wzfard8cxCcQ
	hwheLsmCWM+9fI249C7RihZVuuPGw5LoZmn3wOYgRyqOc8HCQ2vkqw+5xSkFTyuuzc5ObLItN+a
	CVK/yNwOeEAKbE7SRRQvBnAYh+oXHq7crXGwG1WIgIWwUpxNp9Sx3tZGFuAP399B6L76a/QDHUp
	Ao6hAaEC3z+PJpEKp04ilovSYiFfOwbZpmDRbNfPjPp2CNpyd1QLZzUaAkW8I5e30hqt0a5EVtc
	WFmeUuQla2KWYrb5C8wpGJjnj4D59CviFpUVhbwiQ2HRu3DEeq/yn+k/LH9u35cpeKujcBlGUSm
	oNO979Nf0Rv/FVUv4OK/6Lp0e5Oxv2b5FucRz0/K0GUV6DfgQ6DPxSIsmhq7LthkPLpdYQmwMCI
	Pp8gpuQvXfdtX7cIQvcDCC2/g07fUBclDNheV1yumcuqrRqvZ7436gBa+uEpeF8oILuVDXwbkYo
	Wvx8ltCGgk78FyZufCusS/mR4H90EP7MmwC/YIyl7HxtqJRk
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr279049565e9.3.1798467146899;
        Mon, 28 Dec 2026 06:12:26 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm35195793f8f.39.2026.12.28.06.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:12:26 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [PATCH net] virtio_net: fix XDP frame_sz in small buffer mode
Date: Mon, 28 Dec 2026 17:08:17 +0300
Message-ID: <20261228141159.295215-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

receive_small_xdp() passes the full buffer length as frame_sz, but
data_hard_start is VIRTNET_RX_PAD + hdr_len bytes into that buffer. The
frame is reported larger than it is, so bpf_xdp_adjust_tail() can grow
the packet into the skb_shared_info area and build_skb() then panics in
skb_over_panic().

Subtract the offset from frame_sz.

Found by Sashiko. Reproduced in QEMU with a program
that grows the tail: the guest panics without this patch and passes
traffic with it.

Fixes: 9ce6146ec7b5 ("virtio_net: Add XDP frame size in two code paths")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/virtio_net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c315963..2b58b7e4f059 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1915,7 +1915,8 @@ static struct sk_buff *receive_small_xdp(struct net_device *dev,
 		page = xdp_page;
 	}
 
-	xdp_init_buff(&xdp, buflen, &rq->xdp_rxq);
+	xdp_init_buff(&xdp, buflen - VIRTNET_RX_PAD - vi->hdr_len,
+		      &rq->xdp_rxq);
 	xdp_prepare_buff(&xdp, buf + VIRTNET_RX_PAD + vi->hdr_len,
 			 xdp_headroom, len, true);
 
-- 
2.43.0

