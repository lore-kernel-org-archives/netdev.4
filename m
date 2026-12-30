Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632966;
	b=FMgqvc67yfXpoUu6PGaZ6svDH58csKDRj5fjFg7ZUUQMoakgfXf0SP7Z3gIxSzQfbwkK
	 efYA7q+1XS4TpqJ1tw8Q/+ufWuAvjCbZXpKIxBjKJCVsMStn7PQ8AUi1vmXRJCU9bjh84
	 hLgZxIhTiR3COWY5ooOYHWyCT3B/4GoUeJ8jJ1EuvqkEIg29wocZExthrDxrrqknkEubV
	 KHhxuFJXtWPCW57RvaZKwb8tSM9p1rDmdRwayhEcYesR4H6R0CWJau0BIc/USgfdh7DMb
	 UBpcZjSBufevzfHd+Q2hERWRYB+I5WFGj3gp3VtBWOiOA5tNMP+88osm0X2kUiy/dlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UTl0iNng6+rRr8fHuEXZYVZ6F34jYaPlDHvY6nTtIb8=;
	b=cjrwsTR0QKIIsizIsMvC5C4bVph7V6nHLG+EorT9ymR835hcWiFrJMkU5lGcgz7OwgIJ
	 59SKkYIbivV4Zl3f89Y+kPn5K4nwWLO1zxpZMY98MPy6227wUXXKuPi/U6prat9jjsetQ
	 A5DUG78xdAEGkUkb4u0PzgRFT2mYdyagOswmILk3O+27RX1Ju8m9BpzT9lUeEYTcCBstl
	 zBcQDKU93cKov98JiZKNn2O9V9tY6jjjie1tU3XLsCQDx/+d+E6mFtbO8Y44PMP9CAUxa
	 jIl2XyHkWVcK5RBokHjNy5E8BSttxMC5erL0aheOJWhYyCunhbheC4mPZJQesQmKgNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFlEbZoX;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26249606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26249606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFlEbZoX
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f717c96531so43023405ad.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632965; x=1799237765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UTl0iNng6+rRr8fHuEXZYVZ6F34jYaPlDHvY6nTtIb8=;
        b=vFlEbZoXTyztJR63BDb4AVMiKneZwhy6pN2lxfHVCYXkTcQvIzvMKFMRyad6qVKy/B
         scwOytnBInDDUN6LfPQw1qDnWFBRKLjtcJEVhB/57Gc+a2opWyAIP0vJXLMzzB2s/ske
         9GJWP4NWJW7asZlN5chz75X8oFT/B0+MxuRDMD4LBUJ8vMrDlj543dsrF+jHaArgEWnR
         0GRJrpYZjbJtW9hCei4irGZOcK4ciMlh9VQWTeKkZDvgayBv1rRmmA36hDWfZgOLr6Oh
         NoZpaRymLQblNNVZOmVdEMOB8uNUh4kFrohK7u5qHvnUO/78zhBatithc9cYR7ExXsns
         XIBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632965; x=1799237765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UTl0iNng6+rRr8fHuEXZYVZ6F34jYaPlDHvY6nTtIb8=;
        b=QNOjdQwByaFkY9h6qLhA23o6aWwQdMMeQTjOngEFIt13fS3r6O9xZl7LtMRvgHXVjL
         OO1C/dzX9l2SaqWjio5bnNwAWR0sbwx7BpoVFii8SHe4LFIXu6VgtDM2lyQ9LAwBxSVk
         ieNMB7LlMWJN8NXXcKbXfExUkQzKM6zobOnEsshEZtLdaqCoz+LfXAIVvu9GCX5x51yy
         5/Q3ESRtSAJLC/PaCLiyL+PBpzpYA/Emb6/t4pWfI7ZU3JFOXexTk1QQYDPVIBn3I8/X
         LgRl4unPQE0xV1tttOFlUbpm8gIsaSCq4MLSFR1701phRj9LU29rQziw0d2HZ8fsCgpg
         1aKg==
X-Forwarded-Encrypted: i=1; AL+hErHhE1+hGWip2vvETLi0kQK/4o+7ozaM+ha7IXEyhfnYj9mcUvI9/sMKJi/LZI0/IFmAzlIpFag=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrj0yNGJ+AgjQIgH5hvWKAfVljSXdezJmZ76vXTFjq1csYl0Hd
	ON4tvPN6I2bjPZdLEROQDoqE5kQELR9BagYRjCO/7VwdwH1ajPVPdohg
X-Gm-Gg: AZFdTZfw2MZlm8kseMQpSyAyi52JJJWevCNgjplAXssZaGvS3wG60dwDHt/ZYBGRf20
	J7V8Bx9Kmn9M3M+u/Irx6Js+ULSq66Obte53OXAy+Wh+2RlqVmFlf0P/QPnNYFvlJbKfG4/Y797
	BRpFk+m/nSaaNzr/wHrKhJeqAfNvQMpflXBaxLRfhF9ISAP7OD1my9NGfPFp1cKoBGRnZuBGSLD
	V7vfPuRe3QFtppbpRiyVYXUp8Q1s+inbxBnFL232hWZ9JADWCIalSjM0VhQgX1uN5aLVAkEaMnD
	XXXyPJHrRkT034cepcX4FDkomTrnOaAmrZqJ9+l9GfxE0Uz8Fr/tdKG4pPboC6Nmb1EDse8PI8E
	eEcwEX1Co77B0A4zCmCe01BBaYFxfeYRvzg7V9Qk4OfPaP4n2KW3fy5rFIrF9j3e8qD3o1RsW/y
	3xLmPZV0ZfU6/mqGqlnJxKuGW8fz5ON9OxPXCikNo0I3YHP4xX5ojHC3rx5BRt6M97i6XEBK+hK
	61DCFx4RLobR3wNOR0NJbByTTwFdXaPa25rS0c13g+rFfeFn1Dxwbj6drEUYok/J/lp3bYQrvG1
	NSeTL1rnFiYPFBA0KmyVGDfvW7k9B6e2yDK679AauAvOmoXOCgACgNX0Hvsc1kTzYa3wnnJSx7h
	QVUjp4KiMVtZ0
X-Received: by 2002:a17:903:191:b0:2e9:6788:9381 with SMTP id d9443c01a7336-2f771d456c8mr199752975ad.7.1798632965291;
        Wed, 30 Dec 2026 04:16:05 -0800 (PST)
Received: from power-NF5468M6.. ([202.120.234.6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm177092405ad.18.2026.12.30.04.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:16:04 -0800 (PST)
From: Yiming Qian <yimingqian591@gmail.com>
To: John Fastabend <john.fastabend@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Ayush Sawal <ayush.sawal@chelsio.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Yiming Qian <yimingqian591@gmail.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH] net: tls: preserve shared-frag marker in device records
Date: Wed, 30 Dec 2026 12:15:55 +0000
Message-Id: <20261230121555.690-1-yimingqian591@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Device TLS can retain externally backed pages from MSG_SPLICE_PAGES in
tls_record_info.  The record stores only fragment descriptors, so paths
which rebuild an skb from the record lose the fact that those pages may
still be writable through another owner.

Chelsio's kTLS TX record reconstruction path copies those fragments into
a fresh skb and takes references to the pages without restoring their
shared state.  The new skb therefore reports that its frags are private
even though it references the same shared pages as the record.

Record SKBFL_SHARED_FRAG on tls_record_info when MSG_SPLICE_PAGES adds
externally backed pages, and restore it when Chelsio rebuilds the skb.
Existing Chelsio TX remains read-only, so this is a hardening fix that
preserves the skb ownership invariant for future consumers.

Signed-off-by: Yiming Qian <yimingqian591@gmail.com>
---
 drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c | 1 +
 include/net/tls.h                                              | 1 +
 net/tls/tls_device.c                                           | 3 +++
 3 files changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c b/drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c
index 4d645771596..3087a5486f4 100644
--- a/drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c
+++ b/drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c
@@ -1664,6 +1664,7 @@ static void chcr_ktls_copy_record_in_skb(struct sk_buff *nskb,
 	}
 
 	skb_shinfo(nskb)->nr_frags = record->num_frags;
+	skb_shinfo(nskb)->flags |= record->flags & SKBFL_SHARED_FRAG;
 	nskb->data_len = record->len;
 	nskb->len += record->len;
 	nskb->truesize += record->len;
diff --git a/include/net/tls.h b/include/net/tls.h
index 660d86c9a28..d6b218d90d5 100644
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -153,6 +153,7 @@ struct tls_record_info {
 	u32 end_seq;
 	int len;
 	int num_frags;
+	u8 flags;
 	skb_frag_t frags[MAX_SKB_FRAGS];
 };
 
diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index 8f0287c591a..8f63f8c8df9 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -359,6 +359,7 @@ static int tls_create_new_record(struct tls_offload_context_tx *offload_ctx,
 
 	record->num_frags = 1;
 	record->len = prepend_size;
+	record->flags = 0;
 	offload_ctx->open_record = record;
 	return 0;
 }
@@ -516,6 +517,7 @@ static int tls_push_data(struct sock *sk,
 			zc_pfrag.offset = off;
 			zc_pfrag.size = copy;
 			tls_append_frag(record, &zc_pfrag, copy);
+			record->flags |= SKBFL_SHARED_FRAG;
 		} else if (copy) {
 			copy = min_t(size_t, copy, pfrag->size - pfrag->offset);
 
@@ -1155,6 +1157,7 @@ int tls_set_device_offload(struct sock *sk)
 	start_marker_record->end_seq = tcp_sk(sk)->write_seq;
 	start_marker_record->len = 0;
 	start_marker_record->num_frags = 0;
+	start_marker_record->flags = 0;
 	list_add_tail(&start_marker_record->list, &offload_ctx->records_list);
 
 	clean_acked_data_enable(tcp_sk(sk), &tls_tcp_clean_acked);
-- 
2.34.1

