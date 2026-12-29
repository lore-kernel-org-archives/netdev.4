Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555388;
	b=BacFohuGPIJFjuLCizRA9y/NNIf5TVNi5385NTsUXRwYwcLkYdFGEFgDXyLMTV27nv3H
	 +3kq+y2W6GxCPo0/EWk84euJLYybQKQN3KJXikUCe7y94Kd5Xso/wJVtikhSOi/psqZ6Y
	 1myg9eXqq3TKoX+Ol43ruo3Q3gwsdX7Hj4OoUGvvihQE92e1o2fn5AUcdh33Ackzgyg5v
	 omfn739fLaJ0QqYfbaqkR/qYpnVaKhw5OddS21jJddyV43nRM98HPQkG1d7wztfMUSfHj
	 1xfK3+5okRqu21LJemPHGyJEsqKebU4a1/24tmRbOzvk0STiMLKkqhqvVdd4J2Z07tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=15E4mTqiG/1BSEgiYcrdabx6aeXL+l2h84W62XghSfU=;
	b=V/ALbguzc1mp6ZrLugLn9xT5NJre4kO+S5U+D/YocUz4GPLL4PoxDSYA3eZpMuSKvJsC
	 ziF3q4PikE56XfBlaUrAi1zw0ijpDCG7ASD/NfVbO7IBbwMuMu3qQJ1t1UfFGlNeK7uh9
	 kNx9aTiNLVADMj/0xl4iSYGLLpwaC1Y7N9MhCE/u/moJ5SN76SNrBXmFTSaWB9zF2Ew7s
	 qTAspvEjY2Zq012uSYTDUlzCg0oKcHPrldbe0dpyyve7cJGsHlLnXmDgNultZs7gKeEhU
	 is6SIpbZxpeIY4EZlJLqa0+f21Uzt8589KFnvSxDVeEaHz2rmBgt8eK+3VJEvEeB8Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrESTkpV;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C10606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 14:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01C10606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrESTkpV
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso3027884a91.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 06:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798555387; x=1799160187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=15E4mTqiG/1BSEgiYcrdabx6aeXL+l2h84W62XghSfU=;
        b=ZrESTkpVMC+N3dMIOoeXjMTRQtCy+Dsxtl4cJCYsPrdtsG/VEw/E3PrP0fN4PHBaBg
         C5BRpJAIlAg58acQoRELS8JKkm1EyOw83qEjuA2WV8a11flrmidS6tqqcC8gCBcYTsk2
         CVpoRczOS5YNobJ+uopu++P0TZ41bTVX0bMMRMqclbsQBCwIA0h3WAwrWM07UFACC9Wh
         SnSc3YvmWYe9fKsQnmEBonLcNalIxJPTIfy5/6YEXwz4WuB49JlpO0KqpgWdYIiQWXRj
         YbdTO26dEpN2OIVz7OKC69NXBSx5DpPvWE7LWvHDkmcTUKbQ3nvus1ZJ1DIHdC39z7aR
         O+8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798555387; x=1799160187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=15E4mTqiG/1BSEgiYcrdabx6aeXL+l2h84W62XghSfU=;
        b=eiH6FTiBun/KK5ZrodITA2iZR3/Bs6bj/owZw30+Mi8S5kKdSexzLY6Xa/plWu4evE
         daZ/0/FlzOenPiLUAUrFnKQzSXJNLrHYQNcSZDbma7FrKQrlcp/dQsd/CZTduvR7lyJY
         H17DsBqyfjTZkYPBc7HTP+RgIP7tXKVeneUX8a3k61SOretpZlpUyTZstuXC9bglSoIv
         +F7ZItrBVa/SBpdqKRdT73tVLFV0uAB1hq50zTjpdNa+DanKTw0MS+WBOkNT8m3o5GG0
         iXGccqLU0hrWaGYpHuTYwFVYvOV2llMDF2yOgSyenflR07wzzM17Qh6e31uxXbMpCp5o
         GDzw==
X-Forwarded-Encrypted: i=1; AL+hErFNdwSi3RihqOHyGVmkh2kw6/sKaP3ABLtkNnwXFKcFRQvv9bEC1ju1R0KYMhNfOa+yqD4ZA/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiKTRAC2MrvXixt7UePRzNiHq9pp5hbWh8cxG8qMRVymTARalQ
	iWK3AUVXFm94FYfo8lZsGmiA7HmnkHVDQ4xBsamW9C2tGIEGGuKi2QtO
X-Gm-Gg: AZFdTZdv0tbkrHsD7jNsU23oU5wpd6OEyexP9yAG1URRR9dPtjASWet325q+oUhpmTb
	QOzaaTkaY1wzJB8dzDEhx5lVvtkPVS/rzKBLgaIFw70qc6UvTJz7w7AQ5N2gU1w1I8hUYe7TRxf
	74EidKg8sCrRY3GqIHT1cAQpvgXsz1PPgvzwFhU4OxM69cbyYc3wqNf1uRf6Rt2i3ILR17SM3Sb
	/DRgbxWCPO+NXrqPYDMoEgvQOz+7uXk9sA4+cQWo80jaahkElwE+Hi9E+/DKshRjWl3MB1CvP8n
	H9Nc5av26D7NZXk3C59P0akwRP2SSdKSGsz7fIJ98LJGPYP9GSeiYYxcUBs4ypR6njzXpXrkNyv
	rICoYriwbd6sRVJMOpgAMjbWQzPngTrZEfBhxnsoY6qaLAgbAgeRM5SwcOD6i6V5KRZR3rkaGyn
	gsw3UBiYk325io+3URZPRytn5ordUFMjON/6m35CzYkfR3g3chD0K5FHwLbE+P4e0psDQLLC95x
	CwKRF2pOan5tqbq7MYZ+wMvci+ZPh+uRhNeEF/qcjyZwKYxT9OP6micHRAA3LwQliRLAHQhWVoj
	piiw6CcRRVcwjIIv8IV8h4EuF//yxbMb9eokRZXNyOGMKJ7NQDmmOKONaXUjVpC0zhttU3np9jf
	HIBkKbh5K1ddVxcicBLjqapiHFcYtmmJ/0IHIfq/S1x+gAzOdCfh1kbU=
X-Received: by 2002:a17:90a:e7cf:b0:3b9:bbb6:ba56 with SMTP id 98e67ed59e1d1-3bbbb452e45mr17862387a91.27.1798555386758;
        Tue, 29 Dec 2026 06:43:06 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm21343328a12.14.2026.12.29.06.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:43:06 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: 3chas3@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	linux-atm-general@lists.sourceforge.net,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH net v3] atm: fix use-after-free in atm_pop_raw() and vcc_destroy_socket()
Date: Tue, 29 Dec 2026 23:42:44 +0900
Message-ID: <20261229144244.590-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222073241.492-1-sid753855@gmail.com>
References: <20261222073241.492-1-sid753855@gmail.com>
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

vcc_destroy_socket() does not call sock_orphan(), so sk->sk_wq
remains set after the socket inode is freed.  When a driver calls
vcc->pop() after vcc_release() has completed (e.g. solos-pci
pclose() failing its allocation or timing out with a TX skb still
in card->tx_skb[]), atm_pop_raw() dereferences the stale sk->sk_wq
through sk->sk_write_space(), causing a slab-use-after-free.

Additionally, an in-flight TX skb only pins the struct sock through
sk_wmem_alloc, not sk_refcnt.  After vcc_release() -> sock_put()
drops sk_refcnt to zero, sk_free() decrements the sk_wmem_alloc
bias and defers __sk_free() to whoever drops the last wmem unit.
But atm_return_tx() just passes the "reached zero" result to
WARN_ON_ONCE and never calls __sk_free(), so the struct sock leaks
when a TX completion arrives after close.

Fix both issues:

1. Add sock_orphan() in vcc_destroy_socket() after vcc_remove_socket()
   to set SOCK_DEAD and clear sk->sk_wq before the socket inode is
   freed.

2. Rewrite atm_pop_raw() to follow the sock_wfree() pattern from
   net/core/sock.c.  When SOCK_DEAD is set, drop the full wmem charge
   and call __sk_free() if wmem reaches zero.  Otherwise, hold back
   one unit of sk_wmem_alloc across the sk_write_space() callback to
   prevent __sk_free() from running concurrently, then drop the last
   unit and call __sk_free() if needed.

Tested on v7.4.0+ with KASAN enabled.
This was found with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/atm/common.c |  1 +
 net/atm/raw.c    | 19 +++++++++++++++++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/net/atm/common.c b/net/atm/common.c
index 81195727fa1..488d309b481 100644
--- a/net/atm/common.c
+++ b/net/atm/common.c
@@ -190,6 +190,7 @@ static void vcc_destroy_socket(struct sock *sk)
 	}
 
 	vcc_remove_socket(sk);
+	sock_orphan(sk);
 }
 
 int vcc_release(struct socket *sock)
diff --git a/net/atm/raw.c b/net/atm/raw.c
index 87d136c7554..936271591a9 100644
--- a/net/atm/raw.c
+++ b/net/atm/raw.c
@@ -33,12 +33,27 @@ static void atm_push_raw(struct atm_vcc *vcc, struct sk_buff *skb)
 static void atm_pop_raw(struct atm_vcc *vcc, struct sk_buff *skb)
 {
 	struct sock *sk = sk_atm(vcc);
+	unsigned int len = ATM_SKB(skb)->acct_truesize;
 
 	pr_debug("(%d) %d -= %d\n",
-		 vcc->vci, sk_wmem_alloc_get(sk), ATM_SKB(skb)->acct_truesize);
-	atm_return_tx(vcc, skb);
+		 vcc->vci, sk_wmem_alloc_get(sk), len);
 	dev_kfree_skb_any(skb);
+
+	if (sock_flag(sk, SOCK_DEAD)) {
+		if (refcount_sub_and_test(len, &sk->sk_wmem_alloc))
+			__sk_free(sk);
+		return;
+	}
+
+	/*
+	 * Keep one unit of sk_wmem_alloc so that __sk_free() cannot
+	 * run until after the sk_write_space() callback returns,
+	 * following the same pattern as sock_wfree().
+	 */
+	WARN_ON_ONCE(refcount_sub_and_test(len - 1, &sk->sk_wmem_alloc));
 	sk->sk_write_space(sk);
+	if (refcount_sub_and_test(1, &sk->sk_wmem_alloc))
+		__sk_free(sk);
 }
 
 static int atm_send_aal0(struct atm_vcc *vcc, struct sk_buff *skb)
-- 
2.53.0

