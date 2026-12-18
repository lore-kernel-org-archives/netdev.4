Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625191;
	b=eSqH6gpq0w4ljgDDy+bOwnO6cqbIj9UNDaiDoZl67iKU3cjS3PjB20K1KImntKfWsiXC
	 1LwSyGsGEsqnjqlOc8op69sn1RdDU9ZlMVWVAxxvgGCM/i8/MO3eh2LBQzQ4xqR5Mj7Rs
	 UkPYYkDQueUPmYjkC4BJ/NDDCXX+WPzi84R4Bwf794kZ9/cblY2jsFvTjysssfQ7r0JVH
	 WVvbSWzcOO3Gf4AT0si3Wa0cbYLuYd1mHYli3hyv4oLQFDuoz+W5ckOR22U+u0R11j2Wi
	 Z+41vSbmpjWjLpLTQsK6272+AieOMQnzgw6JyMQ6oznE6s+0v1biQXgTiKMCxZu/x9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aZ/tTqnwtLLiZYsMjPBHpGE4yxbfRf8R3mLCH7jqfJg=;
	b=e7nIYh54hniZOdUrMykxSU/FhvVTG0WYHrCUTEFw3lb3dHo2CWzu+RYUDmQ+e993eq7i
	 Nl36oLy5Mkh9qG0D4DTSRG1yk1XgJMT3HJ8PYgO4jRrf2xYf7xDosOrqLPJMJvguGoclB
	 CfNVQdqnaaKwzyChtmJq0T+VWhbSfjLaqd4qlt0YkeD/xOxiyCA/F7mEXPiMaYGK3DUpB
	 85nMx+ulbBu3OxqB+JFw80bRCRmofpPQbMOF22s3znCX+md136RmB7+laKWcuhcKBKJJk
	 +VAJsEAe66Brq38YrqnVpco5Yk+MB9N7YnnHgr/lBCypxr8+iBvEpWVcHjmQaXoXkfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1fTG5OV;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B3A606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B3A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1fTG5OV
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1529601f8f.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625189; x=1798229989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aZ/tTqnwtLLiZYsMjPBHpGE4yxbfRf8R3mLCH7jqfJg=;
        b=l1fTG5OVZk6zr7axdH31O9W0RAen7fpsB3lD2ckHwvsO5dFYXtaDWpioJ08GhkOVfJ
         YGP+voAzh7J+9S+gvHsGoIyL1bfGNbsBLPye2q9BOjTEiB/ZXQnaCVTTc6myjB0Doqp2
         Rfyw2t/gVG2p+TYeqdWqMAWaMA9AQshvN3UAUu8lXHIOxZ6XBdSga5XuDsYKRD+RyXHM
         yXicml26CGA9P8UtdhujExpX9n53AskI1yDDZInMQCK7hIzNAAQ2cFDExyKIjhGhkYM8
         WgraRjWTaqQe+g2s7x9qx57MMMOdSf33wPc7dBK/XgCp5G5V6I8djKulx6jR2YbPm/ok
         57EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625189; x=1798229989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aZ/tTqnwtLLiZYsMjPBHpGE4yxbfRf8R3mLCH7jqfJg=;
        b=ACvvQAJ3cZcXGAVIVXabS1rRNV2/Er993Sxd+Z6IZB+zavVIpW6rFiKGvE4VuGQ38I
         x+1CASM0zBrKRaRb5ZBecM6FylMxka+zxF7mvSzf3P7CIfJhNWqLI4II90AOmLmdGe/Q
         zO5y6zrJpajcLSjK93XI2Mb0mQdNP2YA+VHTJSiQ7WD7TtBHJ51UL+UWi9ebPlyg+exz
         EjrZa/N71pVxJsI/oZSsZW31CNpUkAA96zmgHjA0UsvbghDjQQSSr6sURYUg4H5/i1yZ
         0yv27CXgBxrqA5QikfqgC5zGC39nzZPl2qaSlu+AB/y7kgqUHLrxLVvXsBbR5vjezvQM
         kVmg==
X-Gm-Message-State: AB4q+uExdEnsUBcf6T4i9FDV6NDHqF++Te/DTqBsKv6BPWICjJn5NxMH
	S88xMewUydbI0fOEFfh7DH6/5llqcYzACZBNq/CsqHeoZhWi7mdCUBuoe/u84ra7
X-Gm-Gg: AZFdTZflSNKlSmTU8nEJbJH60cVuBqpNmqNimk/lSBh1hyfazQuUxfSN1U536N4j/3f
	NKfixRLGS+Ni7CGmAhleTVoVusDwgA2Ce0KdbupWIV4z+CWoZQazjH6TzuY96cR/UxjXlpfo0Y3
	ACZ5zdEEkLbH+qVZ5/so3mV9fXRbfCvJFzXLYk8S7fTy6TWf2q48TSBQETOSfYXKx7rlzDP8fFM
	teK1xxjLa/8nHGiy+iCnvkGBEbadKjG9yad8vwXVrYntKj3FQ/weC9Mct8PiQUKMAzSB9TH4SAh
	ukYNSTt7w2AXOZX84jS4S1bHCQrOk0kHC4GQrixBsz0JuJEpNIYwsTyElJ3gRPTVz2QqUcOY/RG
	VKweLitJhXggNmxoWu1W7xw1c9rJXUu+m/TGctDAeq6px8gdHz7IIC4ezudGfzYN+HUi1UTO9Pa
	QHsKw/iU7BJLp/FJD4ofYEW+KTED2rBm5pDBPAyfrc41q24npL/B/sQ9Uh2uMH0QoKIHGdTla3Z
	sT1Th3enymAR3bX8eFN2Jj0aXMqJ5Fk/4mdGpr/sGBTChfQ/FxkyTCPSxINLaUQn/m8+SkGYGW+
	g0o/jqKYgcEmo5UzeFgAbXlThGZ9IAycnn8K8L7cRxAFs22iFl9k3Y8bFvUz3J+Jk1YSviAQIss
	ngg73z+kyhiq/oNGv
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr7774191f8f.9.1797625189427;
        Fri, 18 Dec 2026 12:19:49 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:49 -0800 (PST)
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
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next v2 2/5] net: skbuff: Add typed helpers to peek and pull linear objects
Date: Fri, 18 Dec 2026 20:19:24 +0000
Message-ID: <20261218201927.1956829-3-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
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

Checking the size of one type and casting skb->data to another is
easy to do when the check and the cast are separate. Derive the
size and the returned pointer type from the same expression.

Use skb_pointer_if_linear() at offset zero to peek at an object.
Use skb_pull_data() to consume it and return its original address.
Both operations return NULL without moving skb->data if the object
does not fit in the linear head.

Make the linear restriction visible at the call site. Callers that
need to accept a split header can use skb_header_pointer() to read
it or pskb_may_pull() to bring it into the head.

OpenAI Codex drafted both helpers, kernel-doc and the changelog.

Suggested-by: Kees Cook <kees@kernel.org>
Link: https://github.com/KSPP/linux/issues/140
Link: https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org/
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 include/linux/skbuff.h | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7..cd2099184 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4390,6 +4390,36 @@ skb_pointer_if_linear(const struct sk_buff *skb, int offset, int len)
 	return NULL;
 }
 
+/**
+ * skb_peek_linear_obj - access a fixed-size object at the start of an skb
+ * @skb: socket buffer to inspect
+ * @obj: object type or expression, as in ``hdr = skb_peek_linear_obj(skb, *hdr)``
+ *
+ * This does not pull or copy data. Use skb_header_pointer() or
+ * pskb_may_pull() if the object can span fragments and must be accepted.
+ * As with skb->data, callers must ensure proper alignment and reload the
+ * pointer after operations that may move the data.
+ *
+ * Return: A pointer to @obj, or %NULL if it does not fit in the linear
+ * part of @skb.
+ */
+#define skb_peek_linear_obj(skb, obj) \
+	((typeof(obj) *)skb_pointer_if_linear((skb), 0, sizeof(obj)))
+
+/**
+ * skb_pull_linear_obj - pull a fixed-size object from the start of an skb
+ * @skb: socket buffer to pull from
+ * @obj: object type or expression, as in ``hdr = skb_pull_linear_obj(skb, *hdr)``
+ *
+ * Like skb_peek_linear_obj(), but advance the data pointer past the object
+ * on success. A subsequent push may overwrite the returned object.
+ *
+ * Return: A pointer to the original object, or %NULL without changing
+ * @skb if the object does not fit in the linear data.
+ */
+#define skb_pull_linear_obj(skb, obj) \
+	((typeof(obj) *)skb_pull_data((skb), sizeof(obj)))
+
 /**
  *	skb_needs_linearize - check if we need to linearize a given skb
  *			      depending on the given device features.
-- 
2.53.0

