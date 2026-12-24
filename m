Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081325;
	b=3RCdCG7Nec6WrnSsBoRj/kBNoeQgPs5LUX/ZzyggXyoaPtXOTDUNcIWr9AqCTOe/lutY
	 Pr/9AKt4YWTC22sl7jsv3hKU/z+CWj7NN/PRNLvXfHS1uq23XF6K2Vs5vlZ1T9wfr36q8
	 5fRc3+w7xd5uMPFFct/pvnImlDPB4WVpFQ/hzr/G4LDXVGjm4+XBGuEwZIK48msSkWPUi
	 vEvgIyQQm+aQ9mW6rZ4J9jckf/bdbdEzwX5x1K6iTZYD/FW/PBSTpHHAbV5hp0fnDGjtI
	 QQwWL9OccmiwAYdudDoIq9q14zqAj6WmO96vvtqDrUeyYReqzQWBnN/L5chllsBJTRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081325;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ECd7oS7gY7SFH3cdVaO0ioreVVnzHfD7IsQFC6HQp7k=;
	b=V6CyeAA6oD5lPQHz70qZ4puWPbtCCzThk1wyaobEqMWNoEQrV8dT9TdKQLn2cgQ8Qg9T
	 WIi4qGjjXXtun8VtTgAm7TEILsKrN9HBuuHf0XuBg7QQjrDCQyQvEocG+5v41k1oKRVvj
	 Y+H686MeUTRhhp4rKO8bWXhi/V5HkVLhMFPJAoYZc2LuQoeD1FFf/+8WaO9WQqRWfEr6n
	 yAcELUaF/RbuLGtbT9QOCQ+p3XFn77KYKasfqg1JghdWTHeac+TVuB3/VoWK/O9Vgti8x
	 8V22jh0f8yAch2NK+B2mM1l7hALyVBvoNYNFQ1kK9a103Zour1FOGMu/Yjt1tR/Na7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PanRDYe5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25049606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 03:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PanRDYe5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43A561F000D9;
	Thu, 24 Dec 2026 03:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798081324;
	bh=ECd7oS7gY7SFH3cdVaO0ioreVVnzHfD7IsQFC6HQp7k=;
	h=From:To:Cc:Subject:Date;
	b=PanRDYe5FVxC/6Hco8p39CtZt2fk7SDqs3lRrt3b116HE9IwNDCFsAohdxS1vDhB5
	 NbVm7vBhGGSNhEJATlT4f4ZwX67AmX5DgA0zQanMp6Luc081Uh0EXVyC7fs1Y+FDEq
	 n/4QnhH8owvrOENuuG2sQWQrRtd7DS6vNZ5zV8mLyP5C58cbsYPHz7EwcChooWZrwI
	 QR3gUHARz8UQ4PiZy0XP6kP3ZNJe2VNTpImMsq85le7qQjRKZM3rFhNfV6I5xMn5vI
	 eTZCaQwSyeu4qh/5/n59FHtLrogrXdcUfWdclGezsBccdKvdbSIzZsZQj7PHxmmBAe
	 spjgkT61Vv8GA==
From: Eric Biggers <ebiggers@kernel.org>
To: netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>
Cc: Simon Horman <horms@kernel.org>,
	Josef Bacik <josef@bacik.io>,
	linuxppc-dev@lists.ozlabs.org,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH net] net: kunit: align build_skb() sizes in gso_test_func()
Date: Wed, 23 Dec 2026 19:00:47 -0800
Message-ID: <20261224030047.407161-1-ebiggers@kernel.org>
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
Content-Transfer-Encoding: 8bit

gso_test_func() passes misaligned frag_size values to build_skb(), which
places the skb_shared_info at a misaligned address.  This causes a crash
in frag_list_non_uniform_sg on ppc64le due to a misaligned access fault
when executing atomic_inc(&skb_shinfo(skb)->dataref).

Fix this by using SKB_HEAD_ALIGN() to compute the aligned frag_size
needed for the data and struct skb_shared_info.

The two misaligned build_skb() calls were introduced by
commit b3098d32ed6e ("net: add skb_segment kunit test") and
commit 4688ecb1385f ("net: expand skb_segment unit test with frag_list
coverage").  The crash was later exposed by
commit 7d02a2b23764 ("net: test the skb layouts skb_segment() refuses").

Fixes: b3098d32ed6e ("net: add skb_segment kunit test")
Fixes: 4688ecb1385f ("net: expand skb_segment unit test with frag_list coverage")
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 net/core/net_test.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6d7f8..ef696305e2281 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -374,7 +374,6 @@ KUNIT_ARRAY_PARAM(gso_test, cases, gso_test_case_to_desc);
 
 static void gso_test_func(struct kunit *test)
 {
-	const int shinfo_size = SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
 	struct sk_buff *skb, *segs, *cur, *next, *last;
 	const struct gso_test_case *tcase;
 	netdev_features_t features;
@@ -388,7 +387,8 @@ static void gso_test_func(struct kunit *test)
 	} else {
 		page = alloc_page(GFP_KERNEL);
 		KUNIT_ASSERT_NOT_NULL(test, page);
-		skb = build_skb(page_address(page), sizeof(hdr) + tcase->linear_len + shinfo_size);
+		skb = build_skb(page_address(page),
+				SKB_HEAD_ALIGN(sizeof(hdr) + tcase->linear_len));
 	}
 	KUNIT_ASSERT_NOT_NULL(test, skb);
 	__skb_put(skb, sizeof(hdr) + tcase->linear_len);
@@ -429,7 +429,7 @@ static void gso_test_func(struct kunit *test)
 				page = alloc_page(GFP_KERNEL);
 				KUNIT_ASSERT_NOT_NULL(test, page);
 				frag_skb = build_skb(page_address(page),
-						     frag_size + shinfo_size);
+						     SKB_HEAD_ALIGN(frag_size));
 			}
 			KUNIT_ASSERT_NOT_NULL(test, frag_skb);
 			__skb_put(frag_skb, frag_size);

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.56.1

