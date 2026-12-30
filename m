Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632838;
	b=4dNJ3bsM0ef1pQwLyFn2SeIZfVqz5vkFjvwfpqU5hoZCmFB9B3D9oCkUclR+6fKlCjdu
	 K8dSMiU69hsu+NQ8q9BpAI5NxHep9PqqI3146pmNlr7A7fewKttx+deAITczifTJeCC8P
	 PC383LNGBRXvH3kOS4+auG08HZi9UeKHQo7FDmnMi1X/dH9W5e1Jd4DdG+qMUH255oXDW
	 obVuXCq/RGP8JN8a1VNrOa0+MvsRjnnoB30MObRSCTCu1mQzfaOTF5SIaB8yUDQAVcnlx
	 hyBMJg6sHObDp5za8+399xfipZOAZzCdVvMIUZlzLnt/WqyMEWUs+MM+W23BsWaHKBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mDGEbpjNRkQr32UT6a4T14MhvQDyB0pToMva6HUa9FQ=;
	b=WYeyFa7jSLV/MRsM/UVNLF1LgEScw7z6YgweHYw9V91/1qEZ3y2UT0hFWziWP4Ii5HNL
	 udc6XUOJLWBRFgV4oj+WI9Rnof1FpEHJ15pYo1R88LHX7iSuIbZHv9NMxWxqev5Yf9L3M
	 Ox5zvJjMyDLt0W7q3CzBtSm+Shfyk7HwVySdMLVSBHA4L+ewJ9RUjJJznlhZT1m+YSsQu
	 McBelIlGjUhWEPwcjiaQV9BqIvsib0HypGuU0mblzhTVET/+snRl1ceaXRFx5JzchwGkz
	 iqV5qUPXjz4mzQCQQYSsEj1okFOr7Nnw5vrI5c5PCabt9/xYK+6DbYZ2vnFWRKWiHdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t25Ih4n6;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4754606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4754606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t25Ih4n6
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so3101315b3a.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632837; x=1799237637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mDGEbpjNRkQr32UT6a4T14MhvQDyB0pToMva6HUa9FQ=;
        b=t25Ih4n63gXWTd74uAwO6wsb5xZlQ/G8b8T32bD/19lalijoZePoJMQeSuflorQeDo
         JCV7zehm+Z4a9mJQQDGOVKL9uuoPee/9oqugt+vVQjXs0Yl9J8TFIiW2PMUEcwe5oeQ5
         2uhR2LmHHIzcVjidN2QVO1PmdEmBO7ByRAGHGRSdfbISaK+gS4iGKMYUNXXGlb4UKtWn
         apw1oH3Zm0TVeSlKWMVLcENsHyBAR4InQSM5FUdZEBn5SpgzVenOnJzfvwYOGWpt76aY
         9cl17np8G51wQYazWG/xodiecdtLOUmuBsfvj2hZzlTAgqmsVUUFEDq1Rd8qX6JI04uo
         plGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632837; x=1799237637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mDGEbpjNRkQr32UT6a4T14MhvQDyB0pToMva6HUa9FQ=;
        b=vczmacJTk87o1/SU13mgUTbqes+1yvi+ypbHomwq0Qgrh0AC8k0J/RXMugCOP6webN
         jPdh669BCno9VmgzeKUKrtaU3nEaOsRjNA34TcIxSrHXfDWSgxl1KPHnOK7okePXNTjN
         PdnwfWpvz0wm7mNBg6arM2hNZ+K+7IFMy6Px61GVlOUz1eZ7yFvUt3edny+NIwSwHqJP
         JNJfaguv1jdO1ITMfkx3Tw1chcdafmhAs06r8vMz8t3gYzmkknr0J3oL/Ijpe7xmv8VL
         SOIN7fNa9hugiOEInry0ieGLP0A85FUrjCimUV5poGgDnZe5+pL0c4dsZ2w3ktY98c+e
         AohQ==
X-Forwarded-Encrypted: i=1; AL+hErE4gs58qtAKmsWC7VuclAdjaZB9jut9w66oJT1L5WPrMzd1bDpvjaw6o+s4ydkshCK2VhEbdg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEpE02s39IV3YNiiPCxY8kcpnRsQF8tVNJx2G8Ji5BDqQDBDNQ
	H0vxF+ytEePSlX3oS24I80ju1LnVULY+7E3cX28uS9mYAIzNBE3/kwR0
X-Gm-Gg: AZFdTZcoymSG40GvRuboJ/e5Vxr+cXqSWpKN46a2dTgR6nkeYaVBZgGuaLUAZweCyUF
	kmKtWyDCr//jL24Kx3/F1mBta/z/9aP+1jUTHURNTpXRIgQ8Al1VwvAv7qXWTSaK0+SaPabHozy
	W6/W2wz0Fk1Vg941WPg4jmbW2OGYWO/paTNQwymvG5gGwJkmLsBTxfMV6gcpIOMwvyERaA6Km0J
	PMBiUUidcPREk7CRipItD4nZZV0XYoHftZDI4c+LozDDOgm0aB5RbV4ZcXAZfvVqXZO7BFaMxtT
	54j4J87vwKX+c5gGWHHyx1IVkoJlA8cNGfu14EKX3dLHHI+OlKZHQ+0rDlJbEhIBoxwmzUKlihG
	D8r9t5I4piJL16kY5ZI6E/X499WL5rLATfJBU8MPDjIuLoX0H4Hr6c4ux6HXoIkAQ21eQjWhAbM
	NoN71roi499kXO9WMuSNc5J+Ld7olWypJ1KbBpV8W1tTDYZ4iy7Pgtqt6uolymolzgJzGIse/2p
	ArBXe5Xh5jq3DqVhGhQSsaQenVtNil6ajgGdUN17EBjUjJoKPtVldwqVAaSvsycc9FZsV9UHkYS
	ithBhGHMz2QVcspU8pqE76VsXK0NauBfmJCJ2L3zG1TQSbOyIeUSJJcQL6ltli6V50bw7apTe6r
	8CGQvNJopfg+12GyPJQ==
X-Received: by 2002:a17:90b:1c11:b0:3bc:188f:d86f with SMTP id 98e67ed59e1d1-3bc188fdbfcmr14969857a91.9.1798632836880;
        Wed, 30 Dec 2026 04:13:56 -0800 (PST)
Received: from power-NF5468M6.. ([202.120.234.6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm5616730a91.16.2026.12.30.04.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:13:56 -0800 (PST)
From: Yiming Qian <yimingqian591@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Yiming Qian <yimingqian591@gmail.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH] net: core: add shared-frag marker GRO regression test
Date: Wed, 30 Dec 2026 12:13:47 +0000
Message-Id: <20261230121347.672-1-yimingqian591@gmail.com>
X-Mailer: git-send-email 2.34.1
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

skb_gro_receive() must preserve SKBFL_SHARED_FRAG when it moves shared
frags into an aggregate or chains the incoming skb into frag_list.  The
frag_list path otherwise leaves the aggregate with the marker clear,
even though its child retains shared page-cache or user-backed frags.

The production propagation is already present.  Add a KUnit regression
test which exercises the frag_list path and checks that both the
aggregate and the chained skb retain the shared-frag state.

Signed-off-by: Yiming Qian <yimingqian591@gmail.com>
---
 net/core/gro.c      |  2 ++
 net/core/net_test.c | 53 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 55 insertions(+)

diff --git a/net/core/gro.c b/net/core/gro.c
index c093fe388df..7ff101a82af 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -5,6 +5,7 @@
 #include <net/busy_poll.h>
 #include <trace/events/net.h>
 #include <linux/skbuff_ref.h>
+#include <kunit/visibility.h>
 
 #define MAX_GRO_SKBS 8
 
@@ -230,6 +231,7 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
 	NAPI_GRO_CB(skb)->same_flow = 1;
 	return 0;
 }
+EXPORT_SYMBOL_IF_KUNIT(skb_gro_receive);
 
 int skb_gro_receive_list(struct sk_buff *p, struct sk_buff *skb)
 {
diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6d7..905da0594d9 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -5,6 +5,8 @@
 /* GSO */
 
 #include <linux/skbuff.h>
+#include <linux/netdevice.h>
+#include <net/gro.h>
 #include <net/gso.h>
 
 static const char hdr[] = "abcdefgh";
@@ -25,6 +27,56 @@ static void __init_skb(struct sk_buff *skb)
 	skb_shinfo(skb)->gso_size = GSO_TEST_SIZE;
 }
 
+static void gro_shared_frag_frag_list_test(struct kunit *test)
+{
+	struct net_device *dev;
+	struct sk_buff *p, *skb;
+	struct page *page;
+	int err;
+
+	dev = alloc_netdev_dummy(0);
+	KUNIT_ASSERT_NOT_NULL(test, dev);
+
+	p = alloc_skb(64, GFP_KERNEL);
+	skb = alloc_skb(64, GFP_KERNEL);
+	page = alloc_page(GFP_KERNEL);
+	if (!p || !skb || !page) {
+		if (page)
+			__free_page(page);
+		kfree_skb(p);
+		kfree_skb(skb);
+		free_netdev(dev);
+		KUNIT_FAIL(test, "failed to allocate skbs");
+		return;
+	}
+
+	p->dev = dev;
+	skb->dev = dev;
+	skb_put(skb, 1);
+	skb_fill_page_desc(skb, 0, page, 0, 8);
+	skb->data_len = 8;
+	skb->len += 8;
+	skb->truesize += 8;
+	skb_shinfo(p)->gso_size = 1;
+	skb_shinfo(skb)->flags |= SKBFL_SHARED_FRAG;
+	NAPI_GRO_CB(p)->last = p;
+	NAPI_GRO_CB(p)->count = 1;
+	NAPI_GRO_CB(skb)->count = 1;
+
+	err = skb_gro_receive(p, skb);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	if (!err) {
+		KUNIT_EXPECT_TRUE(test, skb_has_shared_frag(p));
+		KUNIT_EXPECT_TRUE(test, skb_has_shared_frag(skb));
+		consume_skb(p);
+	} else {
+		kfree_skb(p);
+		kfree_skb(skb);
+	}
+
+	free_netdev(dev);
+}
+
 enum gso_test_nr {
 	GSO_TEST_LINEAR,
 	GSO_TEST_NO_GSO,
@@ -1929,6 +1981,7 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 }
 
 static struct kunit_case net_test_cases[] = {
+	KUNIT_CASE(gro_shared_frag_frag_list_test),
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
-- 
2.34.1

