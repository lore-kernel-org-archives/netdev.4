Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785399;
	b=kjvEeHxuE6hebZS2dPlXv9s3elAaID20RiU+SPu4g9TKc0RbWAP1LDm2U2j09JppJdu1
	 HWwreMYaf413/VdcHrbJ34evKDuBtpIeqhu6+4FdYl04TgU09D9wO7thr+hNlIqK2S7Xv
	 zWzrNtG2gV24dvGbcFxiD94P18ViUV/Agw/4uv9/ef/Jhv8+wn7oBB3knUvk4yRJu5kTb
	 NwcS43Qeew9Hqkad1/LsmyNk6zt50wn1ijvS/SLfPQfvqOBSDBX99BUSBzLbZt6Dx2fMN
	 zShcEXi/PCaEzJ+aMCn76mshniwsOjnalu6wV93uD9i3pUeshaX4XP2YqSjVh2A0/eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HFuSRAH1MMrFXLynunZIpqbigxsntcuQsWkdSD5B66I=;
	b=SptvkeCycORsdpkgJNpEj3Y5HIBTcuUsg8qxogs5LXbi74NwgsQtaKT8zEoMQr+lzKjw
	 cZB7nNcdmlO6tE+S7wsKoqEoea8pGWXjnTBIL+xECtd3oAYvdRRw+QK3X62RjMHQKsmVy
	 4EPwr7IOrkaTnd397RlTcOpQf1AGeZ9VQhwDMYvGCbZBILDNy31ANV3Vd4utn/eVQK+rH
	 lZPYKZJUgprrfLMFI41Tm2NgVW1osop080mX6/8f2h95J/j0TOfhQu3X9Ib+ZsjsVvClB
	 anw/88tY6I84hT4z29xQfPFbIZBGzx7H0KlcLqOfyIx5WxX2v4McNtu/c/QTz2F8u1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=W8AppagT;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C27606A697
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52C27606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=W8AppagT
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-33fb4680717so1002044eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796785398; x=1797390198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HFuSRAH1MMrFXLynunZIpqbigxsntcuQsWkdSD5B66I=;
        b=W8AppagTLPkoPEGXvP/cQm7wl1YRKE/nmj80qPCBQ3qN27sCNvhAuWP60ipj5uRI9I
         z93nDt+ga9UZ1lPLq0eQ6EYhU/WiCb/arSs3VfrJla8aYwlojZLAwJNpAuAt7STAkej4
         IQzUbVDL0TV+UpiPC8DVsLeYmMrSv3CO0YF9oJ07YF3z2ZUYDqA5F6CdQQb5++cSEvmh
         0ij15q8N7q7ree3V6Kkrc9JjMWEeIGcyR71DWIwvKaGuKmdWMwa1fbyL59DhvXh0fda8
         eY7lmEhCw9j8f39GJU48dOfsajUGpUZdKTrKG/HAg4rGjmSpOrkc/Ajzfi2qxZEOwCds
         uzBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785398; x=1797390198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HFuSRAH1MMrFXLynunZIpqbigxsntcuQsWkdSD5B66I=;
        b=24tmW98jiKK8uQoxBE0niUyVEh9nVYme1/RNONygk4fGPj5KZbPqWGlluCElMrfsIy
         5UsuFhCsIfA9eRWpqiztdsv9Z4P2raHFlShVYoEYfrHGaiZXyJuFD1dZ5Yx4Ayt+2oO7
         wxdlff886F0h2fumqkzbkU3K+a3u/rpIiNumP3oxTTWWcVqDAW2XBJH2+a/GVlOW29CS
         JRfJHlZuFarlIlKm1A+QjlDwkhp4exJRKDuAsTrjCCwLQnQ3LGC3diJ7B6WQu8m5FBKE
         huzG6eNQoQWhCoQNPbVoALwiwS1ljf5eC3WbIVvosCzc6JNkE+VMXKveEOiP0FQQhtri
         ER9g==
X-Gm-Message-State: AB4q+uFTyV+f83Mfuk40KjE7NuCOVLb4gveAIIRuvUjw7/fzFtChZ9Fq
	jv7YqY6hgjkmZSpfLBpBjxQgeK67jKZCf6AOy3syIxgZOknOMzzQuE5U6H3SunT6cTqZRq9sRy7
	9kdDoFn9MOoBbg/iGgGxdFLTNrXZ87d7wQi+BvxumBTuzuzXxG4/Y
X-Gm-Gg: AZFdTZerHBEcRVG+naig8xNFLtb5YlBfBL317KTxUkq+t4hs9xkLYGItINN4koJP8z8
	1Z+ZygLxocmVjcgcDdR/DvAKkuyF4TQUfGNEYoXBWzJotAhhhHPlwgtUBclyNBBr9AKyl8x/G9i
	HjIDBlIpCYXO+UGv8Bvzh8Zp3848togfuwbgWTQeAt9PzKHEshDSBpH6mXZm+Uqdjm12VH0WL9K
	ieh2orF6n+nPGq85qScI3F/pzh6nNL5wmIxC1zo41kkqzK7BJ8i092NRw24yo2qbBqz3JinpS9R
	Y/VXJcSJF+cVWwIvKugnSbGkr0Sro2DbUy8HF8rAGFSXw7suvV2mioWSemCX8Ewz6dSMC/tZG1Z
	LOSVupXcns1929UPavZI=
X-Received: by 2002:a05:693c:2201:10b0:386:8bd2:da2c with SMTP id 5a478bee46e88-389bc2086f8mr1306432eec.2.1796785398234;
        Tue, 08 Dec 2026 19:03:18 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389beea5731sm148667eec.19.2026.12.08.19.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:18 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 95ED540117;
	Tue,  8 Dec 2026 20:03:17 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 93211DCE148; Tue,  8 Dec 2026 20:03:17 -0700 (MST)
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
	Rishikesh Jethwani <rjethwani@purestorage.com>
Subject: [PATCH net v4 3/7] tls: device: remove the dead start marker bypass in TX fallback
Date: Tue,  8 Dec 2026 20:01:13 -0700
Message-ID: <20261209030310.1207320-4-rjethwani@purestorage.com>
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

Pre-offload skbs now bypass tls_sw_fallback() before record lookup,
and TCP does not merge them with marked data across the start marker.
Remove the unreachable bypass and its special case in fill_sg_in(),
and warn if a negative sync_size, which only the start marker can
produce, is ever seen again.

Keep the marker itself: record lookup and ACK cleanup still count it.
No functional change.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index 42afbe7e60b5..c46851372258 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -231,14 +231,6 @@ static int fill_sg_in(struct scatterlist *sg_in,
 	spin_lock_irqsave(&ctx->lock, flags);
 	record = tls_get_record(ctx, tcp_seq, rcd_sn);
 	if (!record) {
-		spin_unlock_irqrestore(&ctx->lock, flags);
-		return -EINVAL;
-	}
-
-	*sync_size = tcp_seq - tls_record_start_seq(record);
-	if (*sync_size < 0) {
-		int is_start_marker = tls_record_is_start_marker(record);
-
 		spin_unlock_irqrestore(&ctx->lock, flags);
 		/* This should only occur if the relevant record was
 		 * already acked. In that case it should be ok
@@ -250,8 +242,17 @@ static int fill_sg_in(struct scatterlist *sg_in,
 		 * on TCP to retransmit a packet that doesn't contain
 		 * already acked payload.
 		 */
-		if (!is_start_marker)
-			*sync_size = 0;
+		return -EINVAL;
+	}
+
+	*sync_size = tcp_seq - tls_record_start_seq(record);
+	if (*sync_size < 0) {
+		spin_unlock_irqrestore(&ctx->lock, flags);
+		/* Records are contiguous, so only the start marker can
+		 * begin after tcp_seq, and data from before it never
+		 * reaches fill_sg_in().
+		 */
+		DEBUG_NET_WARN_ON_ONCE(1);
 		return -EINVAL;
 	}
 
@@ -394,12 +395,9 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	sg_init_table(sg_in, sg_in_max_elements);
 	sg_init_table(sg_out, ARRAY_SIZE(sg_out));
 
-	if (fill_sg_in(sg_in, skb, ctx, &rcd_sn, &sync_size, &resync_sgs)) {
-		/* bypass packets before kernel TLS socket option was set */
-		if (sync_size < 0 && payload_len <= -sync_size)
-			nskb = skb_get(skb);
+	/* Drop the skb on record lookup or sg setup failure */
+	if (fill_sg_in(sg_in, skb, ctx, &rcd_sn, &sync_size, &resync_sgs))
 		goto put_sg;
-	}
 
 	nskb = tls_enc_skb(tls_ctx, sg_out, sg_in, skb, sync_size, rcd_sn);
 
-- 
2.50.1

