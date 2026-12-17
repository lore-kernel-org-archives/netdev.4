Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547475;
	b=xMYNrLoFWQcRm5PUy5LgJxpvuNlpu3RaJlaN5Sj5EfGZazgJUUk4S3SqrytpE2BjZLMs
	 pPjTSpzuHoJl70Nx4q/r0pR9cQmDVmzQFmZ1m8TysxvXfmaCWXMvNFqOi/HssKMGLmRdi
	 sN39AvkfX4NYL/YcMWfzIxQzixHt2Uy+R87+ypc/S+nL+4aQ7yDRuLSz2Yvui/waCNlPy
	 GpaHUcYWng0N5pNJKT5thr0z7ZnnX5pfXRz41caZEWUZZYnrt9g6Cqr+8pI9JRztF7CV8
	 L9xq1PT+hqIsUhJ+gZW5eUY0Y2R/qT/IhQWkJ1c3sxq3Nq056vc1584Gg+bdQMJd+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MghnnXef4qsns1seic6hcImpVvqQRTv9ys8WyDMKbfM=;
	b=l8mf2HmF88rOW/5HVSzdjHImYBCHvPIbIH68LyeVW/hg2cTe4elb88hA3v5gV+0BA/5k
	 xtKox4OB6lBHE3FZxQajGLNm8UhCnbpqOxQL5VznpmSHufZciGAZ+R5TUWNJDZKHEEopn
	 /x7SHHWWzK1g2Px1+FbiVDNdOsrGEoGBBhbfP+urz7RBbMio74lSsDf+gKnpe6K5aMKYD
	 6KPdZWYw+QpO6Tepx2osq5ko+HdCEwoU7trbjR5rBUZbM0/kgZSya0HQBvVTA3RWxRxTl
	 YYwojrFRyWh4YprahSdMKBg8Xicsk4ylSU8Kxm1cO/OyGIuLg7jPyNAgD90ZZCrgDjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=FElUIFUu;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEFE606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CEFE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=FElUIFUu
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so1463039a12.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797547473; x=1798152273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MghnnXef4qsns1seic6hcImpVvqQRTv9ys8WyDMKbfM=;
        b=FElUIFUu+L3yEiHDZVaFKi3D7X4uSert0ALOKCNYlEcWcNwVrSMWXnQ+PA8m7JEF8u
         szP+jYVXo8ziGmQ/AF/2hGmcx+EDLSd+vEZ9dWVDBxYCLlKVPwzpM/pVFYsPkG2gljRU
         C2AFYFAox00NW7T5SSw5S9dGRl5OE5mYhzNzIstQJ4dDj/HO3dEyblf3s/ZxALgjcFjJ
         FOVaiku/y8n1BZ5Q5eTvR3FZdHVPRGd+a9p4riwmHRNN/VpibKAeWhBU/jXHza9m//GF
         KU6nQWvmKsSTKhSvU9YDT9xDgJKq4pdMYwUCu32cnb80ulGhQoeF8bRiYyvzNty2mfpK
         GqsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547473; x=1798152273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MghnnXef4qsns1seic6hcImpVvqQRTv9ys8WyDMKbfM=;
        b=lfCcykl6QeZqOSnzZeZ18wCN5NlifDcmoeSG96/JLDSqqfcxkBHZOFlVlh7D9bfjbW
         KLND/xNdQZGxy72Tan3cGZzQO8CWQsBHpjLr6W7T3HDsSxeodhL1LYszh38SNZzLkM+I
         6+9zgBwO7wOCcik1LgEgNl30oYDNQwWksHNpA0RN/hzJYGfFqXL47mg5Upjb+OY+xmLH
         H1yaTJWbMmL9Y/l9V1ItvoMKVAtBdTJDBmF/KtLajzWRBcuWdyK7dxmqInzeX22XiapM
         RbUWP1E8tCX/KCevGjo0/dHdp3LZfQqpojaaFiGfUgjL9cfzY4I3xP3C97Kt3h9EYWIr
         4qDg==
X-Gm-Message-State: AB4q+uFdJx04CS7MEZbbQdelDuTYcphs7aEXVlA3/WakmyX2vg7Sqj0h
	AkLJe/VIxLWQaNxjWLDyQOKgqspfeRcu8M2Ct5k/RFhbhkZr5s5e64G/MwM3k7MSc6G+ey54KHd
	ZI5CHJH0=
X-Gm-Gg: AZFdTZcWtnLKg129sh3j4Yg2gfPGgBJpV5wnBI5prCGNhkdSBLwl7mqSUpsuvJd9KPv
	4awoG2G848rZcujb0cTkhwgIbPRuzNjXsyYoL15UMN+EdrCQ7Ox3yj4H4G3Ee1JEYrV/rR3XW6V
	/pxE6KeZOO43KShlOUUhw3CXwGSuAWw8TjOJtDzTZHgyjsuoHeFS9Ifz4tIsTR/Wq2H/GXwPfQB
	s5VhqcUp5Gd2c7thxCw0dcRVRJz5bsEfidbf0EmBy36S4hbMisTzVS910jW4vD8l9T375FfEiKz
	wWkmUaoJuAcLd9b8C3IrpOQhvHtsPyZ4G2qlDXtL/BBqSPX7etuYY4h9ioXlcg0AtmcgvczOX5F
	C5xfS4i4/IAZO2w3+N23wWPWu1v9+r7Cfv5dftHP12AJkYdzfNZ6WKWD/QyqXQjmWFItL072Nq1
	kyzaK4WqsEEovayEf6YoWvkv5fWXk9LPS5Icj+vsQOZGG4c2aMZODSlbhZtp1XfRWQ+I5Jd8Pvf
	XiJ6A90q4AgvlfliZYtciZt8BBfyEOTP6O029ObrbFC57MvTBE1+QK+HwBH1SGV5P1My+KhBGdZ
	TKKpKIdg02JFdmCu65Dsh13zkONyTzuHqkwe5b4THMS7r7YfKC3BgrmakbtAlIsX175J
X-Received: by 2002:aa7:c688:0:b0:6c4:4db9:1306 with SMTP id 4fb4d7f45d1cf-6cb3557cae2mr1502467a12.32.1797547473015;
        Thu, 17 Dec 2026 14:44:33 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm3368558a12.4.2026.12.17.14.44.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 14:44:31 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Bryon Fryer <bryon@fryer.io>,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next 1/2] veth: use the peer's NAPI for every skb
Date: Thu, 17 Dec 2026 22:44:14 +0000
Message-ID: <20261217224415.51884-2-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217224415.51884-1-tianyi@cloudflare.com>
References: <20261217224415.51884-1-tianyi@cloudflare.com>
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

Commit 47e550e0105b ("veth: refine napi usage") added a check to avoid
the GRO overhead for skbs that GRO is unlikely to aggregate. With TSO
on the sender, it keeps TCP and forwarded skbs off the NAPI.

These skbs go to the backlog of the current CPU, even with threaded
NAPI. GRO never aggregates the forwarded ones. They also bypass the
qdisc backpressure of the ptr_ring. A flow can move between the two
paths and be reordered. The check depends on skb->destructor, which
other subsystems own. This makes it hard to maintain.

Remove the check and send every skb through the peer's NAPI when the
peer's RX queue has one.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
 drivers/net/veth.c | 23 +----------------------
 1 file changed, 1 insertion(+), 22 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 601019ea1e82..549047275e16 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -345,25 +345,6 @@ static int veth_forward_skb(struct net_device *dev, struct sk_buff *skb,
 		__netif_rx(skb);
 }
 
-/* return true if the specified skb has chances of GRO aggregation
- * Don't strive for accuracy, but try to avoid GRO overhead in the most
- * common scenarios.
- * When XDP is enabled, all traffic is considered eligible, as the xmit
- * device has TSO off.
- * When TSO is enabled on the xmit device, we are likely interested only
- * in UDP aggregation, explicitly check for that if the skb is suspected
- * - the sock_wfree destructor is used by UDP, ICMP and XDP sockets -
- * to belong to locally generated UDP traffic.
- */
-static bool veth_skb_is_eligible_for_gro(const struct net_device *dev,
-					 const struct net_device *rcv,
-					 const struct sk_buff *skb)
-{
-	return !(dev->features & NETIF_F_ALL_TSO) ||
-		(skb->destructor == sock_wfree &&
-		 rcv->features & (NETIF_F_GRO_FRAGLIST | NETIF_F_GRO_UDP_FWD));
-}
-
 static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
 {
 	struct veth_priv *rcv_priv, *priv = netdev_priv(dev);
@@ -388,10 +369,8 @@ static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
 
 		/* The napi pointer is available when an XDP program is
 		 * attached or when GRO is enabled
-		 * Don't bother with napi/GRO if the skb can't be aggregated
 		 */
-		use_napi = rcu_access_pointer(rq->napi) &&
-			   veth_skb_is_eligible_for_gro(dev, rcv, skb);
+		use_napi = rcu_access_pointer(rq->napi);
 	}
 
 	skb_tx_timestamp(skb);
-- 
2.56.0

