Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527504;
	b=TQBnnbKAjC/GQzTR2H1mZga2eD03VTfLWs7M1VhG/cNntJO9kaCkyrGqm+uARnGy5AbC
	 79Tc7NXrML11fOXIlLa66OKtUnN0pnBXYwsHKCapP6GPhx5QCPCpCj372MxxR7OUEzW0B
	 9cVU+uNIXR760gaP7v4veC2sqHLgeue4P9gmDFSmzfQ0+zfj0KzKPGOTDNSbIJuu1GN7P
	 IarhZOMbrx/Y3V7FCNtM67gD8RE5kzPCZpLU2AK9/HShTZSYyawY994FSqXCbRA08iMa4
	 t2OExfljYE3Hs4t7ONI7I1bjfRAKNcpMtmvln/5yzzIGq4t8pCGmKHEpA8QK53RFbAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VgeCWe6I+gyvfrPXaJKOzteo3sjtOgODMCRWdnTKc3o=;
	b=qUfp2Fv3xr9EeWw6GMtgeS9I6V/DvWOT/EivlBqsO6q7laJ1Hfbem8ScoVKjoXVpPFCc
	 YrOtubu1KJx1pz/dzgOYBW7sTeVq152ZgkI9jZ0HZghheuWKwUf2HsckzRJDZ1ApRbJkr
	 JqMqOgxBza5BXZIxdov32/EcUJ3dS0OAox7dRav7ZxDmvugfdOxPOUsNDEBw8RwiI0QT/
	 ZFMyDEUlo1VD0oLLz7QpBlp2yzXKlCDwfvhBaXyHqZzlid95pkqxtAtGiaYDIcjwsobuG
	 aMhIwpeEBpCDbb/cNjK8i4nqbGVbrGQRQdo5WcFnFTo+t9W2hZ2eW79cteiKarQ9XbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JV3BAMEu;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052CB60A380C
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052CB60A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JV3BAMEu
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso9735385e9.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527502; x=1798132302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgeCWe6I+gyvfrPXaJKOzteo3sjtOgODMCRWdnTKc3o=;
        b=JV3BAMEuzxkSu4x2y7t466apGZd7yb7hHQh4+1TAfmIfhQ+MvPVzOyjlgtfNLfhrvj
         DoUBdKwt25UIu1/BQOE/moN5sfVWRREckYBo30Q9xCJbsAFyOr3mIsFqi6bkVpVtfMdt
         Ns9doqr1SV0i7UPmUd9+Rds9TQWu7TREpgz6fSz4O4nOj5PIVnr9ZEyFvH1C2PTfiGIv
         6EcUx4ktMTsZhw1pkwkPH5+ghK5CNi3dmGd2B+OuG3Id0gKqNngbj6LDzOLIPYhUypPT
         kBo7mt3u1VQgPvwzE6YycuKTfA3iI1yzBMx8AGyKrUcbozEy/mlSr+UwTOp02JmEfKdB
         X+7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527502; x=1798132302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VgeCWe6I+gyvfrPXaJKOzteo3sjtOgODMCRWdnTKc3o=;
        b=eZjY0UvE4CrXWZegxLNrIz2y9i6bz4ovFaR2BLzMZL4IkTIEAFxBk5DjP0UnwM+OMp
         2ZPxJtyAj2a886KkEJnwurhsyzPoU17Yz7N0bwHWxoJZZSddApQmIxh3GbP2aT2seeS3
         3iVSMK1eCXk7P5LBntSadZi3bwVf1Ysu55e4cZ4X5HFAnSO2gwMHcLFi2CUVa4F/cK5y
         7OUNr7+ebJJYXYdt12lTsGqWiC9G3omQgQdfFJUYhFSbLFWlDXcLSiQw9R/rMhjX2cxj
         LoELir9Uf75ZX1zKjPwhuwrTtKBwG3RLjYq7CoonhuZCbSGjjOYkUzZgpUuh61GMInOw
         KnPQ==
X-Gm-Message-State: AB4q+uGjNYgN3knQ1rVenRMcDSImoUwqvkU1oeUk0T5TP/qc2upbOVZr
	fg0JH4JciBO0EsiHA2D+CLJVxZYQz8coM2TDmi74qp8/6q7se194sK+yxXyQeyRa
X-Gm-Gg: AZFdTZcspmV904ICtySdk+OOkcH60EfPvEe//tXZNyqbgiz9eEj9bRpIxsXYcveckXj
	ukY9DP7y7rUQVJe+dCvNLUs21ZMRDbVX42OdrF4Hh4P8gQ7/HtvEmzc78WwS4+4f6+VS/mjltGk
	/uDduIzBlRsUUfUs7vehDPrt81GCI3uyGpEBNYD2RvFMG8ED+0khZtWmK5HWtG3yIa+wWGFaMui
	jMX8psfYEFsV2VYGDfv4Iw2MDgh4YITxfPyVE7hhtAAA7lt8Fp3p4o/xVfYqEtDveN48iEy3+YX
	4z0pw8dUATEEXSQMavmyarFerkEqSlK1vFCcvKqQg0P8RToaaqsY+igPzojTsGlv4Ckgyfq7/ZN
	UTiz6c8E5INGEljNHvtgsPZ7VBMTj5sza3dDc5ZlMnTRYt+GPbQQ1PmVrTUYJ7GMFZkEvZvhG4p
	JFWycnAFmwenVfP2E/EFqFFKe5du0koZuEt4peuP7Ax1wWaqsLkCtgG+mxfgsgwdrI+cK1uAgUz
	MWbdCo4F92opgNk8KD8TugJNNOC2C+NaA+1X6c3tsOkt0YhSL9cd1/BGCuLvn7dK9uOQ/jPDAoP
	GU0VxFn4F1aEFheOWcYR9uK8BjKF70q5Ah7L71JKay6UrnT1++h9/0Zhh2Qn4xwS+U7wlIHvxh7
	X62K1hPQYukg6F0mqznygo+LINVIvqW7oLscnog==
X-Received: by 2002:a05:600c:8283:b0:4bd:867b:6955 with SMTP id 5b1f17b1804b1-4bd9e0cc2b5mr48694765e9.24.1797527502172;
        Thu, 17 Dec 2026 09:11:42 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm2896567f8f.50.2026.12.17.09.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:41 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next 1/3] net: skbuff: Add skb_peek_data() for typed access to linear data
Date: Thu, 17 Dec 2026 17:11:12 +0000
Message-ID: <20261217171114.1457818-2-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
References: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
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

Casting skb->data to a header pointer leaves callers to check the
length separately. A check against skb->len includes fragments, even
though the pointer only gives direct access to the linear data.

Wrap skb_pointer_if_linear() at offset zero. With
hdr = skb_peek_data(skb, *hdr), the size and return type both follow
the declaration of hdr. Callers can reject a short or split header
without copying data or changing the skb.

OpenAI Codex drafted the helper, kernel-doc and commit message.

Suggested-by: Kees Cook <kees@kernel.org>
Link: https://github.com/KSPP/linux/issues/140
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 include/linux/skbuff.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7..704f62a72 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4390,6 +4390,21 @@ skb_pointer_if_linear(const struct sk_buff *skb, int offset, int len)
 	return NULL;
 }
 
+/**
+ * skb_peek_data - access a fixed-size object at the start of packet data
+ * @skb: socket buffer to inspect
+ * @obj: object type or expression, as in ``hdr = skb_peek_data(skb, *hdr)``
+ *
+ * This does not pull or copy data. As with skb->data, callers must ensure
+ * proper alignment and reload the pointer after operations that may move
+ * the data.
+ *
+ * Return: A pointer to @obj, or %NULL if it does not fit in the linear
+ * part of @skb.
+ */
+#define skb_peek_data(skb, obj) \
+	((typeof(obj) *)skb_pointer_if_linear((skb), 0, sizeof(obj)))
+
 /**
  *	skb_needs_linearize - check if we need to linearize a given skb
  *			      depending on the given device features.
