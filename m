Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527507;
	b=nzRB2QnYD2YGCDyxtNIDN4Te/wPIGVaLyqT1YTeiW+++ngEoa+MtaR3KrlVL8r4DBWFH
	 IFCET5z/64V7AQGMGofrf4lyE0oQP2p+8DXMa/5JYI6vZZD7fNF0ialQJaC5qmfMZEvqE
	 A2IvQs4nDySreVapFcWedqzYpSATXVkIyrzUjQpmY+Z0o9/P4rmApgt7iulB7uumpXTun
	 t2Eq1d7B8zXswjTO8B7fUwQKMxbiM0JzT04USY+pJ96n0HO0SDrQiITZFDtk8y+v5JCeM
	 vwJet0+y8xT0h6F3gUV52Txuq6UYfkFRNm53FjtmNW4n9dZ3m6ee2zOP4xEAKjadCIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8iTVLsX0IyhZyGA0tlaWc8EPI0Po+N+Pc3LJ011FoJA=;
	b=kbDvNCLls09Gf2UIV2emE+d3ko44yasLzbTOhfyXaGroXVmFpxXkXOMkqOWSNqr8b24b
	 jKSurE34ukpHwVfITCIkg7zJ4R2olID0/t5QFsInBR3TtCg9INrgKDo2tsiFMa8GnPE6U
	 wIwAcaU6w30aZFxvHWyRB85ZLKcFy97YOq2DenP9rhaSA3ACugBfgoOZnawwfvenQFYM/
	 3rU45M7qPVtzZl06p/DbUjx9D94/HfYSY33vnG/QFx+EXxaNjfrq2r48OAB3zoFYPK4Hl
	 PvdBjromv38pH6ibaVddAxEGYLULKSSeCX7GQPjRfEVyVKh+l92FXbfobuSivQHMf0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4xkRFEY;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAAC606A339
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAAC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4xkRFEY
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec721089f9so623560f8f.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527506; x=1798132306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iTVLsX0IyhZyGA0tlaWc8EPI0Po+N+Pc3LJ011FoJA=;
        b=y4xkRFEYB7O1txQWHCQvElAWtxcXAEImC45VEG7EKbNGwrzGsEsRAz5hFDpfCtLEAo
         piYeSKpEcEKN/6ff2H7dApFikglOzNwkINwiJ4mOnCOHn1y1i4iL/sVvbHr8FEG2PGLV
         fQZzTiPeWAw4WL3jI7GGvdBH1TR6StheRQ+VadoHTMlXoF1qp8KrqgE64Fj8ri8YgaD5
         92PwqfR+tEhSlOp+NnhBesba7+krtsLCsLMqjEulbYc7SXWuup86VzDSG3HNhffdAtaC
         cu+EPquxnFr2JeyfaAh53Jbu+C1A31jBiJ2EWUWhO9l4jQHYpuNYRTyhYBq0oLk8cxCx
         m6Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527506; x=1798132306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8iTVLsX0IyhZyGA0tlaWc8EPI0Po+N+Pc3LJ011FoJA=;
        b=USxYSnXU0Ym7jQWOTpH8eNku0s2H9ETzdnPjJKar6DFxR8lRhtFAddoSdd9peisB4P
         mOLmmCvaYO/au/cUkp7Oifdn7ROuFiKWYYatrZwQyHEb3ZTnS20G4y6UvW9MTsXhTk4K
         TXS90mFU4AA2gbuk1knDi+SYh8JHNSecHxn0QNs1ZxHwH8wTvjriBvWCIWjMhs9rKH+o
         tG7G8NfRa4FzPalYexVDYv6p8bTHTm4EDATq1S4qv5ryLHFIbOxZKHA8lyPjFBfyHRZz
         L7OSFoE8t5tRZTZqAhNM2UPCCZPbkvowZJHrihRJ/KbDMJKuviUArsgRO1JzSo8Wl769
         noYA==
X-Gm-Message-State: AB4q+uGMrbqDxplJlg52D290VzRSsnHpqk7MlxItxHaM0BHG2+gMZPE0
	+J19MeF2+BIwh9qN4n0Uc/QDXZLLbxW+np256fmbrwmHO4HYPqO4Rl7lgeA88XNd
X-Gm-Gg: AZFdTZd09RpXyxnTEWycOyrRoiAhYTgYg9CEDZJAX0CgHD66y88zckQn9ETc/A2y9Td
	NFvMxH9TQC/cznVRTAv7VjaqUfkTDXh4ySD48Jpb9IWdAPPHRGBR1yulwijPUAninvCL37AdtSO
	yiNaFtDHanWA/AUA+H8klDjNpyH+JBpq+Jqkg2dO5S20Jj/528bDwBJzUriH37eiDxPRqGb0Xc0
	3v5UFjdq1zbTIjCE+7eVzP3jOkrEhZ2o7rT30lgvx33xKCb9QR5QHP+l9vhKZMBXxR6LFT+hk+h
	kyMkDe/WYUhY6Hr5c16erm7I7MVgF+UX0qvZCKPpBUCCACipRFByyb0zrj9LQdrRvAS/i66SVOi
	rHor3e+dfE6U2e8HogOcLAxoOx4vl3uExdzmbAUlkEzlh4CTZWrpK+k+Z8bUyiXt5p+5CI9hdNc
	PSLDRiZ1v8kJUQsYJCBplUmwORBx8T9H6cfbsYG+ylCOax3/NWcMDhZd5BcDdCyknLhoWkt1dE+
	cBWAr42TyVGNr5vOUjeg6VFFOUHExI92Vb5l7Sf5t0BauVXbYaGQhxooZLNQrH4GkF0Wd8CVEnR
	HfBm8hHsfSkL74r0qSAjRy6SAtU5ghXneRe7c+AlaCw8PmGDQ2kiquekATHIvYTkGC1nY2DRmVl
	G3RzKi7a4c6jvshUi4Q==
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4eb8483ec17mr7223992f8f.19.1797527505876;
        Thu, 17 Dec 2026 09:11:45 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm2896567f8f.50.2026.12.17.09.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:45 -0800 (PST)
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
Subject: [RFC net-next 2/3] net: test: Check skb_peek_data() at the linear data boundary
Date: Thu, 17 Dec 2026 17:11:13 +0000
Message-ID: <20261217171114.1457818-3-christian.sagstetter@gmail.com>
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

Use an Ethernet header to exercise a head one byte short and an exact
fit. Add a page fragment to verify that a complete header is still
accessible, then pull one byte so only the total packet length is
sufficient. Also check the return type and that the peek leaves the
data in place.

All 32 net_core KUnit tests passed under User-Mode Linux.

OpenAI Codex drafted the test and commit message.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/core/net_test.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6..86f893063 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
+#include <kunit/skbuff.h>
 #include <kunit/test.h>
 
 /* GSO */
@@ -1928,7 +1929,38 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 	kfree_skb(skb);
 }
 
+static void skb_peek_data_test(struct kunit *test)
+{
+	const struct ethhdr *eth;
+	struct sk_buff *skb;
+	struct page *page;
+	void *data;
+
+	static_assert(__same_type(skb_peek_data(skb, *eth), eth));
+
+	skb = kunit_zalloc_skb(test, sizeof(*eth), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	data = skb_put(skb, sizeof(*eth) - 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_data(skb, *eth));
+
+	skb_put(skb, 1);
+	eth = skb_peek_data(skb, *eth);
+	KUNIT_EXPECT_PTR_EQ(test, eth, data);
+	KUNIT_EXPECT_EQ(test, skb->len, sizeof(*eth));
+
+	page = alloc_page(GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	skb_add_rx_frag(skb, 0, page, 0, 1, PAGE_SIZE);
+	KUNIT_EXPECT_PTR_EQ(test, skb_peek_data(skb, *eth), data);
+
+	/* The packet still has enough bytes, but the last one is in a frag. */
+	skb_pull(skb, 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_data(skb, *eth));
+	KUNIT_EXPECT_EQ(test, skb_headlen(skb), sizeof(*eth) - 1);
+}
+
 static struct kunit_case net_test_cases[] = {
+	KUNIT_CASE(skb_peek_data_test),
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
