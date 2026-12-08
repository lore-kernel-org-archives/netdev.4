Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739765;
	b=eHo1gmP0pipDf06ErU2Q9jn7TSzjRUZIOzKZBpMr3d2dnZX1iTZpMaTVxyuQlsUotO1C
	 N6qo4RZ8FsHofvG1ZKIfkp7nNAWvjvOi4p18M/D39b7bNpB9UyUzmxpBIcrZVhmfntRPS
	 W0xWzD0XBK9A1fOHU6ZFHIV9Hv4vMN6qk/YD/YBHA39/o+KW8Cg9gDGL3wyvVFv5pXO7h
	 /2zk9CfgEDJUhxDaWMJ5gs6puJ93JOY9bSCbDiLQPsk1hRIfbxVgpcisEL9QjzIeGOC/T
	 z+I1Hcya/KiQMovyHTYB2xSRGFx/nLDsApZ0Kl+j9s9xueYtedi2EXKHqJ5eNvLr73A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2bF9mqageoaH+p/rzDOsArcJIA71hU3Tr58uIKol+uU=;
	b=MprZGywNmfxXaGMmruLsCFuF5uLoNYut2N78IrpNdJbLE3zttaKes3qFoP0lUgil4cc5
	 6xZ+2bt223bSzAPevviA4HIzwQteY6rt4h0zHTP+YN/gHYMWLUHiXPKUArokfwXn0IO6C
	 ruG1nOb8fDWwwkAoHDg9zy1yXokpCzt2rqD2MrrEb9BRjDkI0M9AQPwhC+YTyBiwZYPXr
	 6V4HCY2Sy02w088MreNoDp+LSNzE62G6DBblPG56Da7ZXett03G1NIqomqwpbVRw8rr63
	 eieSbhi+5NRhPLLuEDnFCcoTK6tiQqRgQTP2tfDdyNQoYeYf1yw/gt54Om2kuXanIGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkzLiPWI;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF30606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF30606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkzLiPWI
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso29562535e9.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 06:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796739763; x=1797344563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bF9mqageoaH+p/rzDOsArcJIA71hU3Tr58uIKol+uU=;
        b=GkzLiPWIGGjPJiLrKQJhOrgzbhIw0BYpzrTDWpeua5jtl35uKZ2wkckliBurxswTdy
         IfDsznDvnmD9QLfdf4B9fEdTJqU7T5D5KsRjYSS0iB6kd8OWus4rBecyUTICQFnwxGFX
         /6YXI4AnXLFlKuaYpSKah/CtTs9TBI3pklnVZyBB5CUmfYfqK88Iz7EDM/l/9CjU41hf
         eN5B1H+2FLI7qYODGRy92wdrEXd9+1oEoW0a2ED4M+exUBs6wnAqMFxFKbfiOYzDmbHK
         WzZ9NIVcL7CxtkiEeM0zlbGdJL0dzxRCBNoKuIhn604eYQJth3QM7Vl/y/C7fAxJdVZi
         tj8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739763; x=1797344563;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2bF9mqageoaH+p/rzDOsArcJIA71hU3Tr58uIKol+uU=;
        b=W3vhvOVdEes9lyVw4qAiO8oGkq91feXL8l7uv+9aV9pv7eWHq0N8bemdO629/kyiqG
         UjoJo13wEiNCgapyAd8s0OVO9yHEUfidujOEviZjcTrynnHNgRcEQydMVd3o/haThmKV
         jdBerUsM2Zu/3q146dhoMa+Dxg+yrQoqMDGHef+gOJIOr0BgC0LNVJlGZeqCZCOY2LSL
         9u+wkYQSq7KKXMn47uihihR3LIshFjAnBfzZQkJwr4sf7CsBXLskp3Eh0LHY8lD85VU5
         b3AH5vUeFsZsPsxhrgNP3G6tFkS3giDldkC7YnwiMYPTDuur21TRbmDKtzaLQ95tp5YO
         lY/w==
X-Forwarded-Encrypted: i=1; AL+hErEprLk5ToWl49T+7lpVjbtXdkl6vAiNPZ7yPmCQzkL5Zi+Nxp7ISLG5e9OU+9L8L/FmTlEnNLo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DmG6N9+sTeyqO65EYTlBFE+7AarwaLryr+/PlqUeTQcF4mcMf
	/OwicoEgLKdCMhV0anzWx9n4f3eI3L1tshjCeU2N9hJSjhHz0wsFbZwM
X-Gm-Gg: AZFdTZdLETfRZ7qiCnIAQp10FjNB2V8/o9kvXwIT6TVuuikhwc1hbiLHUsNxsRYwjE1
	0JmRrsr8RdkSO+V8AOuY35P0YnuvCxgp8OLOyqbJe8ZcWx7AU0upYAYltXHYn2c/FtWYAxzzW4B
	Kcu32ooEGE2vnuVKsYSl+lO400JjfsHqihmpoRC80sXsF6+3Bn8vDDd+8ALueEOi4Y5vw7+fJjD
	lujZfFpFak6hQ4KoeqCerD4tAnCD4YPv6a9+xud8MMj1rhpSG2GiZYg0xpCsyrVwmfAKqL7Fb8R
	ukNqmeTw5CNt5SklcJ0r+lzKbYIdTFwR5oA5NLtD7Qubi7xU9F2+mWZs7fMqYtNbeYatpjh3gY9
	VvWLbEPH6iciZgpXWKVKwZ8j6LcrXHDx5DcTDFqXDRbySPHmaTDOj9+6Mh2hjnFlSbEW8yB0KEC
	kXUCMi905Dh0gHlrxGAdWgJGObhTuV1VUZlmejRWCGIxTXYN6hrhNiXge8EiL3E8fF3n5CT8gY1
	bVk79CmLviQRdHln3QiLTEys156/x/6dKcrc/RNtQiWxVrSAmSrLki0ehzFziq9J0GrlNJ7IdVG
	mUTG0PIBhJI/n1YWIlCK7ZHD2w==
X-Received: by 2002:a05:600c:3b28:b0:4bc:3ef:fddc with SMTP id 5b1f17b1804b1-4bc03effecemr93847155e9.11.1796739763336;
        Tue, 08 Dec 2026 06:22:43 -0800 (PST)
Received: from metepc ([46.197.185.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm32088282f8f.52.2026.12.08.06.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:22:42 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
Subject: [PATCH] skbuff: annotate skb_peek() with READ_ONCE()
Date: Tue,  8 Dec 2026 17:22:23 +0300
Message-ID: <20261208142225.866279-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.56.1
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

skb_peek() reads list_->next without READ_ONCE(), but skb_queue_tail()
and other queue writers update this field under the queue spinlock using
WRITE_ONCE() (via __skb_insert()). Callers of skb_peek() that don't
hold the queue lock race with these writers.

This was reported by KCSAN in the rxe driver where rxe_resp_queue_pkt()
calls skb_queue_tail() on qp->req_pkts while get_req() calls
skb_peek() on the same queue without locking:

  BUG: KCSAN: data-race in rxe_receiver / skb_queue_tail

  write to 0xffff88810cc353b8 of 8 bytes by task 578 on cpu 0:
   __skb_insert include/linux/skbuff.h:2325
   skb_queue_tail+0x80/0xa0 net/core/skbuff.c:4128
   rxe_resp_queue_pkt+0x3e/0x70 drivers/infiniband/sw/rxe/rxe_resp.c:53

  read to 0xffff88810cc353b8 of 8 bytes by task 65 on cpu 1:
   skb_peek include/linux/skbuff.h:2179
   get_req drivers/infiniband/sw/rxe/rxe_resp.c:62
   rxe_receiver+0x140/0x11a0 drivers/infiniband/sw/rxe/rxe_resp.c:1602

Add READ_ONCE() to skb_peek() to match skb_peek_tail() which already
uses READ_ONCE() for the same reason.

Fixes: d7d16a89350a ("net: add skb_queue_empty_lockless()")
Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=96410bbea3c2f06f292f
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 include/linux/skbuff.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index a3ff380d43f0..dcf6c81585ee 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2176,7 +2176,7 @@ static inline struct sk_buff *skb_unshare(struct sk_buff *skb,
  */
 static inline struct sk_buff *skb_peek(const struct sk_buff_head *list_)
 {
-	struct sk_buff *skb = list_->next;
+	struct sk_buff *skb = READ_ONCE(list_->next);
 
 	if (skb == (struct sk_buff *)list_)
 		skb = NULL;
-- 
2.56.1

