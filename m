Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704096;
	b=N9HYtfJHyVgQHI5Vygw6UHMvDGO41WA1WM9AMJbjydQnBR0x2ESVOp5FBTgZ9bPwM+v+
	 wD6WCy/ynBq+kvSI/RUJIymggXE1hjyzLMTVk5jvK32xxWFUJRo9HryJN5rrZzUHyVeZ7
	 TICJzbUCPwE7SOJvwrXFBHsnyv/8F/iFaizilUe2p5JBbSbtBoYnwiapA5qPXipOJbRXp
	 /UAr5DEu9lblxL0lJ501YfmK6TwxISQhVkeCJ6iJ0G+4f45GMHM7VVpeZYkkbHq+R5LPe
	 aXCBBA05Ihx+10dBt2SwIKGZZDIdg4T6oXLdTVwBlFVpiL7fjHyPg5UdLK5bJnjjGQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GAgzOTKs22s4q+w6SxtiJaYxdvFuPPatbosg3oI/1Ic=;
	b=RiNKTy2ZAh0cagZUAj7UDv066DvnBRq2n+Jz9ovOofyZ8A2kHP4iBWqOzc3TuBr2yZwa
	 +KHaiePQnSnKJttLRRuBLLG0E9T6yiY2ryPSQ7H6RexGw2mLPG3BZpWRqVplmHp0NSs3b
	 m6lSM95twMfU/6DBe6pVAsSFytJ+M47LmQTM+9bTQqxEtaRzhBfR0YefaJI7VbzUGp0AL
	 bg8hv72RJSr3NEnnKxgCA6OwcJuOH5oZumBqrLwDq0Qgvxr9SJ8W/F2MFZJLWeODBx4kx
	 KTmwVThcXYYsiMaIqpA121UTp0QicI9lNlmK9KD6tVdQS0ZFZgRmZ6mZLIhN8WCYUgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrxqR9mZ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20526606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20526606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrxqR9mZ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a4e434818so1502411eec.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704095; x=1798308895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAgzOTKs22s4q+w6SxtiJaYxdvFuPPatbosg3oI/1Ic=;
        b=BrxqR9mZz3tP0bm+4o6P2O+uVb23bSq99Is/w0usMpaq7X9NxsllwNkW6DfQEkvJ+8
         SN609TIBC5XJbIYXVp6YbBEh4Gnt6ifJSNMQr5rjyL5d67zEPllJduhAuDewGzwGKcN3
         xmVv98HTPnjLZ9nLEFJ03pfpGuL0SIOWSGGlJ9/6XQFwtctA+gOEQQSvRalCP1TvGbOo
         LuP2cJPqmhSmhMF0wOLjarySrWnsSidrJI9v7Z9IE+Z5jny3pzJrGrzQ+D+GXxS2KE+I
         X/UCWDFOBNf+7ic2OIgQ+CAtT7wn4LT13RcTtK/0KMWUGT8zOKLg8WunUbAVZbi+AapA
         UqSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704095; x=1798308895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAgzOTKs22s4q+w6SxtiJaYxdvFuPPatbosg3oI/1Ic=;
        b=jDNSehxO/0/4YaLa2OTI0Jc0xLgNFqMQwi84HOJ8YF8gOn7aBBrHWKTPpc8gKrkmkh
         NKjsbfONE/ctGYmdiDwdgf2xLDJ+L7kYr9uqW3VURKYy/lTvE6NHPHVNvtujFNW1eKAX
         MSlWQ3k3UNlvarpUb1iDYzfrpkW1YPIi7CgwEx//FaQ0K0o9RPGU60VlTbcV3w0dd7mf
         +T7Bjo3h/QM4stoR8hWDE97a8caZD2LPw17FuK6dVL8wP0DVcCz4g3BZbmzu3lZg+DPf
         zuRyokSNVYjiTcHvACW7Ma6G6h4KSNCxse9m/hDJKIpF67B2Y6etw8pWMawbHk/kEQrZ
         mVuQ==
X-Gm-Message-State: AB4q+uGNx5sA3gzVWHunjvI+Ed0EyWg0/AqNh1UmWMYiYKpZRuqdepi8
	Qf75qb5K64WhofEP8ez2Ys3S0o66ibxGmNbq1Ep/yVDmk9iA81884TaOGHSNsaf49jU=
X-Gm-Gg: AZFdTZeMS2apRlHzEosr4Itx5gE9YCeYKNZoVnA+fto3FrOJgO+LY1JB4PCgQ4Tbm8V
	GtBZmgsv2OZrCDEpvE9X/jYEO05xJNtIZcLegpf8fXNp+VXAsqygpohP8+hwg6SV8VYSdGN2MgL
	46aKhkg6/0iOxn8MhWegSwNfcD8uQp4EOixowM65Fp9vB6z7N0ftK3lIaDLno/bazX2jfGzBtXo
	V6QWEhUQcgY2PnXL356QWj7cPRMlkvD1TMMdralBkefL93YRbku3kE+F2F5STEQ8AE5TLMR6Thp
	nkOaaTB9Uk5i6XWLT2KhZzF9nqDfdbVL8X9JmhaGD5s4NlTDecUDNsy/PXzKFhyvWt8NJri9F0p
	8trlUdSs8he6CFlcff9YpMwkThvLTrni+A6sA6C9ySgdHpo49hvKOaHq997+J3cHhFEopFs7m99
	c1tGFe5pVzGHbzbhorgAKdGxrMVFq9I3sz6C/MJxSH3lEeKc+tjqFXiGmCbSOArZmA8ldVKPk/q
	/V7CSVziJX8ckKhDSDo+S+B2JcmLsKyOPtvVIwVsxaZqEAZkCzPr7PDOtk3TZbh1rhz9uU6Xg+h
	jwT6uVLhRDwYOsNJ5y8jfVg6yVkORwwK3iHW0Uj0EK2HUBIYiRj8Z3zQB+gLjkBlPzsJ8tBvqCE
	VARQZmrkSKjoFXApkn2QvJZAQKXGgfl+NuKRFcOIHRsTiv4XifZgIfQ==
X-Received: by 2002:a05:7301:1926:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38a9a30abf9mr3526393eec.14.1797704095275;
        Sat, 19 Dec 2026 10:14:55 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:14:54 -0800 (PST)
From: Jishnav Somisetty <deepspace185@gmail.com>
To: netdev@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Harald Welte <laforge@gnumonks.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	osmocom-net-gprs@lists.osmocom.org
Subject: [RFC net-next v2 1/7] net: skbuff: bound typed reads and pulls to the linear head
Date: Sat, 19 Dec 2026 10:14:17 -0800
Message-ID: <20261219181423.3038-2-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219181423.3038-1-deepspace185@gmail.com>
References: <20261219181423.3038-1-deepspace185@gmail.com>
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

The total length of an skb includes fragments. A direct pointer at
skb->data can only cover bytes in the linear head. Check that length
before calling __skb_pull(), so a failed request leaves the skb alone.
Check the full size_t rather than truncating it to the width used to
advance the data pointer.

Add skb_peek_obj() and skb_pull_obj() for fixed-size objects.
Both use the requested type for the size and the read-only result.
The former reuses skb_pointer_if_linear(), taking a size_t length to
avoid narrowing sizeof(). Neither operation implicitly copies data
or makes fragments linear.

Exercise both operations in net_core KUnit tests. Split an Ethernet
header at every byte boundary while keeping the same total length.
Check the data pointer, tail and fragment accounting. Also exercise
offsets, exact fits, zero length, oversized requests and result types.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Link: https://github.com/KSPP/linux/issues/140
Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 include/linux/skbuff.h | 35 ++++++++++++++-
 net/core/net_test.c    | 96 ++++++++++++++++++++++++++++++++++++++++++
 net/core/skbuff.c      | 12 +++---
 3 files changed, 134 insertions(+), 9 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7..e36a0e32b 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4380,16 +4380,47 @@ skb_header_pointer_careful(const struct sk_buff *skb, int offset,
 }
 
 static inline void * __must_check
-skb_pointer_if_linear(const struct sk_buff *skb, int offset, int len)
+skb_pointer_if_linear(const struct sk_buff *skb, int offset, size_t len)
 {
 	unsigned int uoffset = (unsigned int)offset;
 
 	if (likely(uoffset <= skb_headlen(skb) &&
-		   (unsigned int)len <= skb_headlen(skb) - uoffset))
+		   len <= skb_headlen(skb) - uoffset))
 		return skb->data + offset;
 	return NULL;
 }
 
+/**
+ * skb_peek_obj - read a fixed-size object at the start of an skb
+ * @skb: buffer to inspect
+ * @type: type of the object, e.g. struct ethhdr
+ *
+ * Return: A read-only pointer to the object if it is entirely in the linear
+ * head, or %NULL. The skb is not modified. Use skb_header_pointer() if a
+ * copy from fragments is acceptable.
+ *
+ * The caller is responsible for alignment and for checking any variable
+ * length data following the object. Reload the pointer after operations
+ * that can move the data.
+ */
+#define skb_peek_obj(skb, type) \
+	((const type *)skb_pointer_if_linear((skb), 0, sizeof(type)))
+
+/**
+ * skb_pull_obj - consume a fixed-size object at the start of an skb
+ * @skb: buffer to consume from
+ * @type: type of the object, e.g. struct ethhdr
+ *
+ * As for skb_peek_obj(), the entire object must be in the linear head.
+ * The same alignment and variable length constraints apply.
+ *
+ * Return: A read-only pointer to the original object, now in the headroom,
+ * or %NULL without changing the skb. A subsequent push can overwrite the
+ * object.
+ */
+#define skb_pull_obj(skb, type) \
+	((const type *)skb_pull_data((skb), sizeof(type)))
+
 /**
  *	skb_needs_linearize - check if we need to linearize a given skb
  *			      depending on the given device features.
diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6..5327678d6 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -4,6 +4,7 @@
 
 /* GSO */
 
+#include <linux/if_ether.h>
 #include <linux/skbuff.h>
 #include <net/gso.h>
 
@@ -663,6 +664,99 @@ static void ip_tunnel_flags_test_run(struct kunit *test)
 	KUNIT_ASSERT_TRUE(test, __ipt_flag_op(bitmap_equal, exp, out));
 }
 
+/* Typed skb access */
+
+static void skb_obj_test_linear(struct kunit *test)
+{
+	const struct ethhdr *peek, *pull;
+	struct sk_buff *skb;
+	u8 *data;
+
+	static_assert(__same_type(skb_peek_obj(skb, struct ethhdr),
+				  const struct ethhdr *));
+	static_assert(__same_type(skb_pull_obj(skb, struct ethhdr),
+				  const struct ethhdr *));
+
+	skb = alloc_skb(ETH_HLEN + 1, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	skb_reserve(skb, 1);
+	data = skb_put_zero(skb, ETH_HLEN - 1);
+
+	KUNIT_EXPECT_PTR_EQ(test, skb_peek_obj(skb, struct ethhdr), NULL);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pull_obj(skb, struct ethhdr), NULL);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pull_data(skb, 0), data);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pull_data(skb, SIZE_MAX), NULL);
+	if (sizeof(size_t) > sizeof(unsigned int)) {
+		size_t len = (size_t)UINT_MAX + 1;
+
+		KUNIT_EXPECT_PTR_EQ(test, skb_pointer_if_linear(skb, 0, len), NULL);
+		KUNIT_EXPECT_PTR_EQ(test, skb_pull_data(skb, len), NULL);
+	}
+	KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
+	KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN - 1);
+
+	skb_put_u8(skb, 0);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pointer_if_linear(skb, 1, ETH_HLEN - 1),
+			    data + 1);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pointer_if_linear(skb, 1, ETH_HLEN), NULL);
+
+	peek = skb_peek_obj(skb, struct ethhdr);
+	KUNIT_EXPECT_PTR_EQ(test, peek, (const struct ethhdr *)data);
+	KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
+	KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN);
+	pull = skb_pull_obj(skb, struct ethhdr);
+	KUNIT_EXPECT_PTR_EQ(test, pull, peek);
+	KUNIT_EXPECT_PTR_EQ(test, skb->data, data + ETH_HLEN);
+	KUNIT_EXPECT_EQ(test, skb->len, 0);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pull_obj(skb, u8), NULL);
+
+	kfree_skb(skb);
+}
+
+static void skb_obj_test_frags(struct kunit *test)
+{
+	unsigned int i;
+
+	/* The total length always covers an Ethernet header plus one byte.
+	 * Only the last split puts the complete header in the linear head.
+	 */
+	for (i = 0; i <= ETH_HLEN; i++) {
+		unsigned int pulled = i == ETH_HLEN ? ETH_HLEN : 0;
+		unsigned int frag_len = ETH_HLEN + 1 - i;
+		const struct ethhdr *expected;
+		struct sk_buff *skb;
+		struct page *page;
+		u8 *data, *tail;
+
+		skb = alloc_skb(ETH_HLEN, GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, skb);
+		page = alloc_page(GFP_KERNEL | __GFP_ZERO);
+		if (!page) {
+			kfree_skb(skb);
+			KUNIT_FAIL(test, "Failed to allocate fragment");
+			return;
+		}
+
+		data = skb_put_zero(skb, i);
+		tail = skb_tail_pointer(skb);
+		skb_add_rx_frag(skb, 0, page, 0, frag_len, PAGE_SIZE);
+		expected = pulled ? (const struct ethhdr *)data : NULL;
+
+		KUNIT_EXPECT_PTR_EQ(test, skb_peek_obj(skb, struct ethhdr),
+				    expected);
+		KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
+		KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN + 1);
+		KUNIT_EXPECT_PTR_EQ(test, skb_pull_obj(skb, struct ethhdr),
+				    expected);
+		KUNIT_EXPECT_PTR_EQ(test, skb->data, data + pulled);
+		KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN + 1 - pulled);
+		KUNIT_EXPECT_EQ(test, skb->data_len, frag_len);
+		KUNIT_EXPECT_PTR_EQ(test, skb_tail_pointer(skb), tail);
+		KUNIT_EXPECT_EQ(test, skb_shinfo(skb)->nr_frags, 1);
+		kfree_skb(skb);
+	}
+}
+
 /* Netmem & SKB fragment refcounting */
 
 #include <linux/skbuff_ref.h>
@@ -1933,6 +2027,8 @@ static struct kunit_case net_test_cases[] = {
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
 			 ip_tunnel_flags_test_gen_params),
+	KUNIT_CASE(skb_obj_test_linear),
+	KUNIT_CASE(skb_obj_test_frags),
 	KUNIT_CASE(netmem_ref_test_page),
 #ifdef CONFIG_PAGE_POOL
 	KUNIT_CASE(netmem_ref_test_pp_page),
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 074058636..dddbdfdef 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2790,20 +2790,18 @@ EXPORT_SYMBOL(skb_pull);
  *	@skb: buffer to use
  *	@len: amount of data to remove
  *
- *	This function removes data from the start of a buffer, returning
- *	the memory to the headroom. A pointer to the original data in the buffer
- *	is returned after checking if there is enough data to pull. Once the
- *	data has been pulled future pushes will overwrite the old data.
+ *	Return: A pointer to the original data, or %NULL without changing
+ *	the buffer if @len exceeds the linear head length. The data is
+ *	returned to the headroom and may be overwritten by future pushes.
  */
 void *skb_pull_data(struct sk_buff *skb, size_t len)
 {
 	void *data = skb->data;
 
-	if (skb->len < len)
+	if (unlikely(len > skb_headlen(skb)))
 		return NULL;
 
-	skb_pull(skb, len);
-
+	__skb_pull(skb, len);
 	return data;
 }
 EXPORT_SYMBOL(skb_pull_data);
