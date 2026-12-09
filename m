Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785396;
	b=2S5n225eYvKA+14awH2/yuxVGBYweO7I1kNM6qvkQ8XgX7SSDniLqk4SVa9H2+KDWC+D
	 orfwue97DK8V8irZdExkFJb6HBKl5vX2R5GwQ+evGL3+tEAGmWSSxHq7OnJBdY2aw3GcB
	 CoGkENqeAIGCz11S7hQfC+NHhjoUDddwz/XNC4hPDQ9CAC/PT2Lg8otMJMKjd41JB1UPu
	 /uE4lQPvJxt4U3X5GNFdysk55aUdInBGJI+LpcRh5Tm+V1Poo2rCYqSD9qLRtw+imW7ni
	 /38mcri+E0bCqppP+p76ywI6rOvsQlq1Kf5UNTlzwZSfzSOQmrxTVDTh7YLM4HcpH2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=a4QcpBdCr5GSxLatZUPrH7560U3uQjstH7tENVD6kr8=;
	b=bfxaBPmG12P1dk1rvd8yWK4wvZEBmBST2dMVXiMKkwHvvnfKk563kYUy+KaLBs2LEJm9
	 2Zf8ieD/J0D1h8lVsx13dk6L5s6YltyCst9OTYf70qv2p/0jdNG+hmOx+yebY6ti3nE/8
	 cOxH3pPIvXUb2ZEs6mA7/lY/WmGq4b2pIREVzxh6/ZS/V+YyAxxJMfojbdu+XriyLgpSh
	 GL3KEaw5jpldQuXVVQHtv85tbeRovp5L3oNUu5zKzFXn6Os6Ki+aAMqFNBl21s3MvNkvp
	 x058KDSTBBZyyGmq+dvD1DUUUxCt98ywF6rOPybR8GnQT708CYdDFODkrRukdhxRNcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="bs/ntd0M";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79539606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79539606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=bs/ntd0M
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so249048a91.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796785396; x=1797390196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a4QcpBdCr5GSxLatZUPrH7560U3uQjstH7tENVD6kr8=;
        b=bs/ntd0MK6IVOR8ZjkcaCpJkQll8mFv0ZAVasmlbXKIBsO4WVVC9RLZ9PZfEm5o3U1
         KJGwIKsgVyrs2GvzZckpmx9QtnjB2YWcvF89Vi+wo1BXCoxRVRr1YkN0GdEZypaqBawE
         1Jh59+G63L0zDf64H9alWZzjPvHZ2iw/q54/xiol0lHlqHZpKUdVf0MMRf5+Ulr39qfN
         yBhDlsMxSkTy6yZ1Jo3+O1OPMeiHZAyGG4fvLIG6zttbqoH1JgtN/AwjBg4u43oyroUX
         AlddZnmUVbHsC7lZUAjlhIUUAn4MDErQxuICeKxS/oRoi8UeOudr9MNLV5KwSEweYIAp
         pnRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785396; x=1797390196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a4QcpBdCr5GSxLatZUPrH7560U3uQjstH7tENVD6kr8=;
        b=eOQUd7cUbapZ/cqs18w5j8aS+RonhOJut/a2qRJWC4kX33rx9650tjLJH5A+vTyGe3
         USSijlQqheoKKYfMwb/EBwt1zZCJI7TkZ8bM/q5bG2vUniGXL/lbdY5832Z9/hV9c4TU
         oE524jnRQzxRCwaZ6l34oJU8TshXIcZENHL46nLFcjX8wIpJ3mNfWjmCupSTv86XGXHb
         i9iuq/WiY9lhncH+/LusPkGS4xUXaWhmvfjMORPiciOQ4r81Oh8xek6i2uA8VP1vzonh
         Zo+iEwnQYA+qnzZMMLCwL5HDGok1U0Sp7kqa1qwvLKOjvZiG4YsQh0HUIGIiaRRKyD42
         eQaQ==
X-Gm-Message-State: AB4q+uHPGp9Kr1T6o18hcASrmtxvUZLtpjtHK2aPIKniTlct1D/iIRJZ
	9koVe+yNHnD4AuUqrBNVKkgZ9sMReiaR/o+EiphE/1iYC5Pcwvq31DMAQ7TOD1JzWflpHxs2VP2
	EgdRJPdo9Zl1xCFLLxW/ZdDPLt/j0s6gViOLuXL9WhZcenyepP3G5
X-Gm-Gg: AZFdTZfXznqO46bjR1Vm7uVgMH//2TfUH2lzLcgyLOuqZC5zH84hUxRw+F2RhyKONd5
	LA1zCI7/QHx3wow70b0lkN05M2cwBYdPIdHND3YEcPFbeIUQNVC6z29Y3mhp6uONM6EwP4scqg3
	hmY5Wjwpsu2et2xdd4Z+n7Cx78vH0uGkKDn31CAsT7XEThuViYFD5tiVNDO/dn0IdOfhXyoJDlA
	TCR92OTWDCqnVR6vBxWJxhTo5TEZO4bUH6ZNmP4GyPN0CwrfgN2kxth9Pt738W1PrgmFBt7L4Oy
	yJTjANH4SbBr4H8CUCOXJvG/6zvaWjULelxpo89AY689rtU4PY2SY8/fjv1j5lUC/UQTuXEWj9n
	i92nna5UwtyD0bbIHP2OQ
X-Received: by 2002:a17:90a:d88c:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b86f370f77mr1714731a91.10.1796785395872;
        Tue, 08 Dec 2026 19:03:15 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bddd45asm2643782a91.8.2026.12.08.19.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:15 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 3EE9A40117;
	Tue,  8 Dec 2026 20:03:15 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 3BCB2DCE148; Tue,  8 Dec 2026 20:03:15 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org
Subject: [PATCH net v4 1/7] tls: device: keep tls_sw_fallback() from encrypting its own output
Date: Tue,  8 Dec 2026 20:01:11 -0700
Message-ID: <20261209030310.1207320-2-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209030310.1207320-1-rjethwani@purestorage.com>
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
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

After the TLS device goes down, tls_validate_xmit_skb_sw() runs
tls_sw_fallback() at both the bond and its slave. The second pass
encrypts ciphertext with the same keystream and can expose plaintext.

Make tls_sw_fallback() pass unmarked skbs through unchanged, and clear
skb->decrypted on its output. Backport commit 7a4b2f431908 ("net: don't
fragment decrypted skbs") first: otherwise fragments of offload
plaintext can also arrive unmarked.

Found by manual inspection. On two mlx5 hosts with TLS 1.2 AES-GCM-128,
both the idle and in-flight bond bounce tests returned a mismatched
echo without the fix and passed with it.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: <stable@vger.kernel.org> # 5.10.x: 7a4b2f431908: net: don't fragment decrypted skbs
Cc: <stable@vger.kernel.org> # 5.10.x: fc6d80eb5044: tcp: prevent collapsing skbs across boundary in rtx queue
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index b547027cc879..42afbe7e60b5 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -192,6 +192,9 @@ static void complete_skb(struct sk_buff *nskb, struct sk_buff *skb, int headln)
 	skb->destructor = NULL;
 	skb->sk = NULL;
 
+	/* Ciphertext now: don't encrypt it again */
+	nskb->decrypted = 0;
+
 	update_chksum(nskb, headln);
 
 	/* sock_efree means skb must gone through skb_orphan_partial() */
@@ -371,6 +374,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	s32 sync_size = 0;
 	u64 rcd_sn;
 
+	/* Pre-offload data or tls_sw_fallback() output */
+	if (!skb_is_decrypted(skb))
+		return skb;
+
 	/* worst case is:
 	 * MAX_SKB_FRAGS in tls_record_info
 	 * MAX_SKB_FRAGS + 1 in SKB head and frags.
-- 
2.50.1

