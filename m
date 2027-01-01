Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811491;
	b=eqCr1kLEJxYFRIggNx9tf2vMK7lqE05oUHRcxUFkxfHDJo+C1uov8mRfx+U6c1N8Z3ee
	 KZfYnRW9E7fGs+J7yQABV0qCTsG2dvlWrne9MJ6cZqK3JA6danb0kboxvsVx2VBVeor5h
	 mEBciThaT3nx1j9TeyKvv8sSZ88aM7UgH+lTagDO6e74O32Dx+IQ7odY3+TMJmWhHQnGp
	 Y4ZzVuh1vZ5Opyzs2Viui3/Nptz8ya2ij9dhxa9uePV6kCETOpcLDKKnnvLpfnJjhsTYI
	 wt6tf/h6A77eu1+wNnPWF4JqGGdpGcSig0JR0muNiCxkQ+r0yivQPNmfl69r8cA7/8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YpplBNsu/MmqrQLoV0WowJJbOS6s/kV+RgE+J5nfDTA=;
	b=rs5/ZZgdK73bc9V3eOUW8dkmqnii469XFR6HMiSTROzAFHPtf/2gvYXGU0Ui5kDph2Rx
	 GQcanHkLGcOpl6nRveNbSUIUtosGj2iRiY2zVNdssG1ro0spoZVj7yEdYEw5Kb2mQ0MA/
	 ptblF1zA8ZGeAfQ8W16421zsxQbvhy/6uRriSbnj679jgmBMhzhDPycXjLzYuzEzvv/Rg
	 0LknIdJqtnQH/2Ye/hgz8leLlRwPpKFr9VcsgTAmMIrtYiC/eFCXiRCLjjWXxH0TNxjow
	 W9X8Kl1tIgVkGvBPerny9ucsPR3nfb8GTO+hRXzEyvuaATYcy4ua/3mVDBvSG3Zb7gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpmSsZjZ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26723606A688
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 13:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26723606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpmSsZjZ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf49fea8a8so7927165e9.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 05:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811489; x=1799416289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YpplBNsu/MmqrQLoV0WowJJbOS6s/kV+RgE+J5nfDTA=;
        b=VpmSsZjZAtIuYwHHSmTSCP6UliE1nmH6IwPg/Jqy3WjVogqcNp/BjDdWxb1ZvILLME
         hPxN1iay+bhGgKgmFEe0QgTd4LecOenGChui31NckMS6icmCl9sIExSnD49wk5HDqfUs
         NlDTuvFomU+I1+b/14jhjaKzbhMQopUpse1T4/6nbWIFI6vFSMesB+fWNy8RxU3vQ45z
         YMWiZy4a+VK+1ezPc4PGQkznwBPjN2FFMrcLf/heSmqKKflP1eNARByHU+9g6qyAiww6
         /0BNkim+zHEPbDSHGD6hP3vGCtLEt6is/Y9wU7n0UQZ4sNmXmVK/EByzceF3VcVtuIE6
         Pufg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811489; x=1799416289;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YpplBNsu/MmqrQLoV0WowJJbOS6s/kV+RgE+J5nfDTA=;
        b=YKcqm8JmvQeYGSx1jRNQmK6vMip2pCdMcDn06Po5ec1Pes/ZtuMMfVsqFsl11eZ8zX
         3yaagaP6ADxj4vfVPPF6LaGw6bTaz2epBG1c1+FKFeSYrwOOegDeRlqcwzSPHYRsH/ll
         wRelE6noChxwwLZadA+ySeigsun3h0qjIRRf6VX+/5dygLYRjPD+njPeYHYjycbr/KKY
         z/oKNXq6elYvo9PiAZgKO9yHW74gBudLSAOVXdAaK00OszBz3w4neckk8vnxS+p+62L+
         Bg8omRX0JF0XGs9sZFJ/iMeJWIyeahZCFM60maFuqn/vXUDjIGVF8dfG5TFzik3M/njn
         6bHQ==
X-Forwarded-Encrypted: i=1; AL+hErF9XhPj7dmGRVs+xF9Q9dAFCFiLZwWT6RaVCKsmqCIiQT58WQtI9Iwu3rIRUEpZ2fVqHCKXVVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZwMi5+kbVH23mt4x7xlDI3/yYkVboGXHutt/ndNQLBHriXJQJ
	qlFw3ifu5Dlwqu0p7WspCIb7gQxrFfasf3IPOLG9jnDadkGCdliag04V
X-Gm-Gg: AZFdTZdMiDOIo1vz4YU/hNQPGnLOhSV6WLvogzP+t9aWXh3Bd635IvbZaw9BYjRWLgX
	RcfSx2kqLTRcitStTIIid+2f+FbTFOoPwgvAcPXiVlRowJtmxo+xuztobaqOG0YWXbAHKoFOWc9
	3WLiW3DGWze/P/QWwnYAe5tx7uvEs8PW3ra5Z7JksXptfLF4Ney8W/kLPZY7fGn1ZGlUGSZioOz
	ViSKlNgLEkggGTOyN4mQM7SwdFOs781TE6OCL6g4tTD2szqF+7JxJ7CbtANAUK57HzSIlHfNRtV
	HFIGBjpKJvwwfD91SSVz92ekesvfw0NJwX2VwFwh+h508/swUAeUYu7fRs82Md2RV2lSuC7jYDS
	LN2QYzDKpAeELsxZfVEsYouR8gMnivgrGt2JGQF8aM7B1wHniTctrxTP4pOj72RFNjXGL0nG3Gi
	uIu19+E5TOeCMbmszXKCg5qpmRYJ+Y2LP1mH+HsOsX6iNZOAAWgGqAvA0pTvmFLh/z0nQx2aZ3y
	F81MEMzcvxAu8g9eU6Q/rkvfJD3jEPrfDj1e5C0SMb+StJKBqf9+C+ouLGPo173wVJeouy4XgF6
	qclrPqS4HL+3gT8FkiQ2+BW9tfWRBYNiMcXl22ONhj/Yfk+vew==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr536107255e9.13.1798811489418;
        Fri, 01 Jan 2027 05:51:29 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1053155135e9.9.2027.01.01.05.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:51:29 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Cc: stable@vger.kernel.org,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net 1/2] veth: clear stale skb metadata after native XDP
Date: Fri,  1 Jan 2027 16:44:21 +0300
Message-ID: <20270101135056.525311-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101135056.525311-1-omermetekaya0@gmail.com>
References: <20270101135056.525311-1-omermetekaya0@gmail.com>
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

veth_xdp_rcv_skb() only calls skb_metadata_set() when the XDP program
leaves metadata behind. An skb that already carries metadata, for example
one redirected from another veth by tc, keeps the old meta_len even when
this program moved xdp->data or dropped the metadata.

skb->data_meta then points in front of the metadata area. tc programs read
unrelated headroom, and GRO compares it.

Set the length unconditionally.

Found by Sashiko. Tested in QEMU with KASAN: tc
redirect of an skb with 200 bytes of metadata into a veth whose XDP
program moves the head. data - data_meta seen by tc was 200 before and is
0 after the change.

Fixes: 948d4f214fde ("veth: Add driver XDP")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/veth.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 482100bce..62017adf8 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -838,8 +838,8 @@ static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,
 	struct bpf_prog *xdp_prog;
 	struct veth_xdp_buff vxbuf;
 	struct xdp_buff *xdp = &vxbuf.xdp;
-	u32 act, metalen;
 	int off;
+	u32 act;
 
 	skb_prepare_for_gro(skb);
 
@@ -928,9 +928,7 @@ static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,
 
 	skb->protocol = eth_type_trans(skb, rq->dev);
 
-	metalen = xdp->data - xdp->data_meta;
-	if (metalen)
-		skb_metadata_set(skb, metalen);
+	skb_metadata_set(skb, xdp->data - xdp->data_meta);
 out:
 	return skb;
 drop:
-- 
2.43.0

