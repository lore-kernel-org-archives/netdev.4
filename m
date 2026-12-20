Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791150;
	b=QY2+vUH5VJT8jzXU3kiKoJ2Gnush2is7OV5sqzfbSDcKAhawT1gtqjsvBd+uL4781nVE
	 t7W/g0dLovOAmtQHyqdEXCBD1ekyOL3Ct6vqZv7SSLuLJnFUm7N6Xr8VrU2dQgTLHW0qk
	 eGRedLM4xTIcUyqwe78Why4aFPJWLlohpg1PIvEJ2KCbH3/cqDz1Bp0vdCFRf+dDnq1Gq
	 1bKXbuE2YI9EiUdpRH/vXfj2gxiJiVFaK4G22+1aFg1bPOlszulq4arbjhDvsdXZxH2gZ
	 5mofiN6oRNvOljiWzgapP9gkNIxHpiuMt/Dkha9znnRBhtO9H1Mq/SADdM9Ho4Ga0rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w2Z3G98W3oBy0eO/wL6F9XXaFG6ubmRiBWC/TboV1OI=;
	b=Rx5yOWOrR9OoLE6W+YuiqDL8VPpK0CZK9XgNw8Mpu6tljYrpKk02rVCJjXagQGRYsWT9
	 /WhaEa3HMGIW0Izo8iRat9z/DM3xlnZwSoKyXV9aznx8zIlVmqrgbcAQoUZJYcwZxJOzv
	 OlUwt98iTJmvkszu/q4t3DrWsi8d3dM+fzBtqk2KhM0Ig8OGPHxutqG5rVTn0KVTa/uWG
	 2tLGBXzpH0iWhnXhd/xOXE6YqYlSLoT6QsjRRHXW3PayAKdeQC5A6V8kN7uyOiO0xZNzh
	 v+VN2FEhmm+j42MhJGg5ASuh3Ufb3PbhVr+zjmsx5rcueljk//TMwi//SggD3/89nbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsWz4moM;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6972E606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 18:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6972E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsWz4moM
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab5b0184aso1262472eec.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 10:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791149; x=1798395949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w2Z3G98W3oBy0eO/wL6F9XXaFG6ubmRiBWC/TboV1OI=;
        b=xsWz4moMFlffoV9GgcKPg1YmixlBPJ9cDfxYrCMQvFa2+lv8zeA7eda4NGo/sQjO+O
         +Kt14mYpLX4NKj2tpIwe5CVwNu/wA9a08pPnFsK6vXSlIGCkMgT5lXJ5F5shvVSlwvW7
         r/Wbj9v4xQnRhtsshLCzSN/Nj33lvq2bUjORq8N31BXrT++saYbI1ecEsyFeTI2I/BAp
         YQotu2KOuqWhrFI8/Qn0dEOdZ66eRzb6orymkrWUivCFbGh7VwQZtl8qSVpNDLVvXJxF
         hfruRSFxSltYgOA+tvJbBygjITvPzaLqEmRz1TDxEwIaxAqoQjCsd/L0aN+sIoQX719T
         UIWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791149; x=1798395949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w2Z3G98W3oBy0eO/wL6F9XXaFG6ubmRiBWC/TboV1OI=;
        b=ncMCvdENLszb3/csiHrFrfSloBf0btL4e6iAJoTtLHiLm/TyOCzwpkyKNgc2xF6fNa
         kIRXscVBf/e6unMpqW4+eJUSoveFAxg3apczieUCpfxWKM49MLUjD1eZeg3NQ05BcQcJ
         i03bsxoL6JwMdY/JGhn9QfwKmLyzqxvkXzeUeNqFb9V1NQCRWYNURm3Z24mbqz8bpfwg
         1f83WWK1EjyCITb7HjjU0lfuK549jb5tujt0ArYk6loscxK4AGewXjgnRjYegNKydtKz
         u+SP0LWbc2IAdkPhiUT76UOZnpvRB4bBUamGZtpQ14HMcrf8pwe10Bfp1Fha8bmmQR2j
         ZFBA==
X-Gm-Message-State: AB4q+uGHRi1p4Dq/sF8qtsSpuMyfFTZoD4/Waro3dEzYH2c9aHULikWJ
	/Vbmf1EbJTKNKxwE1Op2C0BN8xwU2qmz9gJkYfdf86Kv6qRVDea3AYKVJLx7RuUKUiY=
X-Gm-Gg: AZFdTZdIQj6hNwqCu8Jb/490UPxTxCuc+TzLqnBDm4kDrixun7yA07hyvHXl8iVxHt3
	GVu9FAvtSSlv5QPBwO3miltAJxwukHQrq7zeKlYPUR/t70vwfELWNyu+n9BHhdE9bHLREFHJq3D
	tnTiCynQjHVdO0yClvqCrCBSiAglj/vIomWipECqEQnIGr/4DutkV0EKIW44GmhVogCDNLB8Egi
	snQp3x2k+FXZUN0vo0tdNgWXfb5EMG7E5SmN4LtCvVXcjMq985CZXFRxdMBADCmB/87N5tMk2IL
	h0i5sGqPITsVqtAwhgMbZjhiC7iXrlzftmxqe7NHM/TJzfrcae7/GLiLOsopi8QXkht8lotlvQg
	d252ifRz9y7Ar22qm9JGQlu7TAgQS+Gquxq7i1YVNPrm00qGP9YGhcTT0mi5opXky893oS9MEZE
	YedU6RTd2g+GgYl3TUdkPcSWUwQxEwCdZY9L5dskDMaqGMGkjD9OeGKRsdh+fFrNfgge4a9L+qg
	ADNsmUulQNCiVuAha+VxFdLH8rmY08cSFiL+VnEfyQMVCwZeYXJ+DNLrAGER40U+6smIL0xfjkv
	g9XN6QuS1uGzMXeYGAoUH3dwIr4Xt3ka9V+DnW8vBHTfhPnapF+02ezUrIVszkFuPhu5uXuzFGa
	I7UyeEMKl/ZS4jfimn+0BTh83gu1zG2pQ
X-Received: by 2002:a05:7300:3b1f:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38a9a0878e0mr7451333eec.21.1797791149354;
        Sun, 20 Dec 2026 10:25:49 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm18135713eec.9.2026.12.20.10.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:25:48 -0800 (PST)
From: Jishnav Somisetty <deepspace185@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	luiz.dentz@gmail.com,
	marcel@holtmann.org,
	Jishnav Somisetty <deepspace185@gmail.com>
Subject: [RFC net-next v3] net: skbuff: limit typed access to the linear head
Date: Sun, 20 Dec 2026 10:25:20 -0800
Message-ID: <20261220182520.24-1-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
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
v3: Split patch 1/7 out of the v2 series. No code changes.
The Bluetooth conversions will follow once the helpers are available
in bluetooth-next.
v2: https://patchwork.kernel.org/series/1249025/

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
