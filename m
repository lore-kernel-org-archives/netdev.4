Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625194;
	b=w0OHAr2rLwwOVYf8pnU4LuW2TaH4cPV6ZJyDyQjm1/7YFCE4ppu3s7gZ6l7K1tjgeVkl
	 f9m2y/xuIpEwj5A42XvjDolaXDP8DqlAVpZsEnm+H/fxQpHzcCD6T+JOuh1MG2HPaYnk3
	 AeMxccDLG7qSW9pNO0Hu0N/7gqMAijScHA6ufz3C4Wsh7OAWpEL/puZAOYjLOGgX88mZD
	 RU6bShU4AlUcD0eVCVtt3Fw2w62dqCXla5gcJ6htzme+DSOi3X4VisjHd6yOUX+6FQ9vh
	 glSmg3xWhD5lRIjmGnH7oJwTwTWC9wEVZ/n5+48cq9zagE+XaXWqJ/GfXRSvr3pOcXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LVarnUuGH7k0zNKf0CdfYrf1/6J/oxp3bpEMytq9NOU=;
	b=YZIaCKBIzs5lTzUCt40Bl4iMc1u888KLfRu3Ii8AlFHnLVBYrr8nf/NfmiibIxPOV8MT
	 73SsVIzaOCNlUcQONpZYu8FU7FxTwgfAmMT1uEN7ZSkdO6KH/zTHb1iEPw5LVouFh/yK4
	 F3IhlL2QUetomTuQq5xmv1La3odXTCxYq/sgYbfMEg+HJa/fWfVYYtUkpNS6BYZddA8Jn
	 avsWz6QoIvcuKglktAeinEzB3CqXpz34+GzxB4x1Ee57ZBm9ALzDm5NI9otP2RzmzBlrJ
	 D7lmxbeWO9rgvmwhCdHf1Ky55AiB5X73j7YTsBnxmRz+KLUh/3U2uoShxC2Ud4xdPkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7I9uG8V;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A08A606A336
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A08A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7I9uG8V
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1640856f8f.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625192; x=1798229992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVarnUuGH7k0zNKf0CdfYrf1/6J/oxp3bpEMytq9NOU=;
        b=e7I9uG8VKiEQxLqwOTEgtNI192mlEFmkgpFFRZRHh5ihbW/pVW4/uJda2WcF+1Jpku
         MAHer80ndabk6mG22EU5xpkPEEZzf+Nvh5Dn3b64XxG6gLmuLGJDoKnVH/Dvq4xriTQG
         OCR+FYdr/D8Ttw8yS9zvackSGvGggQNuh6wcwM/zutirrZUs2UaxjMfPrDXbv26zX0bN
         5TS49i3DGPCR/69fZPlltdbnyQAMK79STTcdhFrBlR8/3UBGDoYb8UMaM6BiGRYnp9Mt
         ChJhwYKa34vkmf/Qf1zr0JwCsT4oCkBCgCocBPenJycJ284T/ELpk0E52mhF1lKLOryj
         /pPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625192; x=1798229992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LVarnUuGH7k0zNKf0CdfYrf1/6J/oxp3bpEMytq9NOU=;
        b=XAF09AcX8JTNbrPTHzw26YXSU8gAMJA9JIiJcMUCYU0nZAsf7pNbYm+cZGX+qVznJJ
         WV6bdHe6/nJd5/NwLg47LN6yuyvilscCtHRUMel3xg0syOC4Vcny102SHcrkw8LP5h4D
         8WaLO34/5FzHtUK8UtxLV6ArsEJHAR3hfB9C4o/7YWEDSZ+3NuANXhL0dOA91KLnDuDV
         DKOKY248ULiXGeBk6hrZTVd8V2ZaHg9Ft26nmiaBOUvJSeyxnkXsfGGsln7CBCMIpf7z
         N18boZYGyIeNRn3yZUF0k8FkWqBcm+WCx3emTvx2rN0xuNYz9VZ8YaQ5pGKNn6pbyPIe
         2DAA==
X-Gm-Message-State: AB4q+uG+lBiO39ZN3HVuaCU/5yj+ydeEeeK9tBJ8KqCwwcBGJtTRuCZC
	YSBBjhktoJNyDbnkgzXMiWbKwlzmVrQjL/L1rpWBBRPFcGMJG62diDLzKQLhlcVo
X-Gm-Gg: AZFdTZcfL9pMtWPPMMN9wlsSfCcalcagpSe3jfbGSo9HCWGwFPsZkFAvGBRbVuNzBod
	a7oJoFoyZrloCXqMq2sehj+q6HSp+iFFpPKbU6kKpCL64ielcTuixZpZfzTpRIdGMNAuGz/Z1P4
	mKd9FFjI3F7YvRYiB8Ox/a3ObumVkYYu/knmh3NSJ5kAXGnBRTfvIvYnwTULBWwax0eCWHov5aO
	z20pULWiCX+96+YtJ1tTRvfFK3G9nmUQx53usB9Erg1boRWgdcc5WsBno2fjlSFaF13LQIPZDAn
	T5fPgC0Nmw4N7nISbvgUKSJPMcq9N8p+d+Zcany3nO+3pbpJUMTC6cOX6kwBxgEjKj7HzLCSmOW
	AkYastKZMbcnK79DgzhzUr1NcSp4gFP+oEYhNmbk0x95ct3FXnl6nzkFWea5Pjr/cgzQW4H3r+N
	3rVB7J2xuFWlZAb+lnC3UClwqvlTcvQ3QwasvSzAep36H9UEpkoBqcWRHkckwASZ9INmmH4sr0Z
	OWbzaBAB+zFuqoyzYE+8zJiEGtiOL0P6/nFfWKVRwuitzGrVnNpq4EAjOfrpIfbenpsTqlWfvxj
	LfIUosGPu0ReFgVU34AfcFZXIndA1zbVlxZI1ygA0EF+JzRiFWaFZ88IbAprlxVAIOf0h4o+zKR
	2hlhPDdjhlB7yBCWxUtuSwqIq9idrDi6RpDp/sw==
X-Received: by 2002:a05:6000:288d:b0:4e5:3ff8:841d with SMTP id ffacd0b85a97d-4ec1df53cc3mr12055808f8f.15.1797625192449;
        Fri, 18 Dec 2026 12:19:52 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:52 -0800 (PST)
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
Subject: [RFC net-next v2 3/5] net: test: Check typed skb access at the linear data boundary
Date: Fri, 18 Dec 2026 20:19:25 +0000
Message-ID: <20261218201927.1956829-4-christian.sagstetter@gmail.com>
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

Use the same Ethernet header to check the return type and bounds of
both helpers. Start one byte short, complete the header and append
a one-byte fragment. Pull a byte from the front so the total length
still matches the header but the linear length falls short.

Check that neither operation advances the data pointer on failure.
Restore the byte and pull the full header. The returned pointer
must refer to the original header and only the fragment should
remain in the packet.

OpenAI Codex extended the KUnit case from v1 and drafted the
changelog.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/core/net_test.c | 47 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6..15da3ebf8 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
+#include <kunit/skbuff.h>
 #include <kunit/test.h>
 
 /* GSO */
@@ -1928,7 +1929,53 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 	kfree_skb(skb);
 }
 
+static void skb_linear_obj_test(struct kunit *test)
+{
+	const struct ethhdr *eth;
+	struct sk_buff *skb;
+	struct page *page;
+	void *data;
+
+	static_assert(__same_type(skb_peek_linear_obj(skb, *eth), eth));
+	static_assert(__same_type(skb_pull_linear_obj(skb, *eth), eth));
+
+	skb = kunit_zalloc_skb(test, sizeof(*eth), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	data = skb_put(skb, sizeof(*eth) - 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_linear_obj(skb, *eth));
+	KUNIT_EXPECT_NULL(test, skb_pull_linear_obj(skb, *eth));
+	KUNIT_ASSERT_PTR_EQ(test, skb->data, data);
+	KUNIT_ASSERT_EQ(test, skb->len, sizeof(*eth) - 1);
+
+	skb_put(skb, 1);
+	eth = skb_peek_linear_obj(skb, *eth);
+	KUNIT_EXPECT_PTR_EQ(test, eth, data);
+	KUNIT_EXPECT_EQ(test, skb->len, sizeof(*eth));
+
+	page = alloc_page(GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	skb_add_rx_frag(skb, 0, page, 0, 1, PAGE_SIZE);
+	KUNIT_EXPECT_PTR_EQ(test, skb_peek_linear_obj(skb, *eth), data);
+
+	/* The packet still has enough bytes, but the last one is in a frag. */
+	skb_pull(skb, 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_linear_obj(skb, *eth));
+	KUNIT_EXPECT_NULL(test, skb_pull_linear_obj(skb, *eth));
+	KUNIT_ASSERT_PTR_EQ(test, skb->data, data + 1);
+	KUNIT_ASSERT_EQ(test, skb->len, sizeof(*eth));
+	KUNIT_ASSERT_EQ(test, skb_headlen(skb), sizeof(*eth) - 1);
+
+	/* Pull exactly the linear header, leaving the fragment in place. */
+	skb_push(skb, 1);
+	eth = skb_pull_linear_obj(skb, *eth);
+	KUNIT_EXPECT_PTR_EQ(test, eth, data);
+	KUNIT_EXPECT_PTR_EQ(test, skb->data, data + sizeof(*eth));
+	KUNIT_EXPECT_EQ(test, skb->len, 1);
+	KUNIT_EXPECT_EQ(test, skb_headlen(skb), 0);
+}
+
 static struct kunit_case net_test_cases[] = {
+	KUNIT_CASE(skb_linear_obj_test),
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
-- 
2.53.0

