Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712147;
	b=B8Bzqn+A/xZTH3p5D/hb+28pJ+rmCVrid/f/RU5PRitOCme4ubARRtRIzwsk4i+kwxTt
	 6NEhdEJb1z8JIKF4ZxR0NN7sz6GsyW7cpohFk/p2bQ9KHRj5QQHpw9DfS1FIdCbY19HM/
	 po/euLF5aYT3Tb4znqQHMqwZaye+8sIyccE21VtrQeaYGDiA/DOrZyF41gmpBbasHYic9
	 JqURh7HmAhW+sNcgup10tNWh0Ofl/oKLzJslvXJJeqXdXItgirG7KSuioNsVfkoZFrqeT
	 lkPZHacRz6X/iBQ6h0Nc7TUXRa5WNjThjTd/6E/XEjQKv4ysk594YVNCkQJu04tO2Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712147;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:X-Original-From:From:
	 Subject:Mime-Version:Content-Transfer-Encoding:X-Mailer:References:Cc:
	 Date:To:In-Reply-To:Content-Type:Message-Id;
	bh=XZrPwKCqWdHNJ+3UZLyiXbpp7NzkC+hwjqaNL06LRMo=;
	b=lq/i8jmeejm9Fk9BA1SGXBDRT5lhpKHSQVOf4GKzutl4JvnKJ4rJWF3wEKBC5Xy5vUQh
	 3xEAeDsDW8nBXMLRwNrcHiMvGkVCiON3ZLHEWMuYrhy1JNFMmkan3VGIcIwS2avKL2X4p
	 aQfHMI3yDXFUKeWr4TKHZPa9/sgImZjixZQMzVpaIjwNqwNV6yiX/5HFwi3xjN+nP1rmF
	 PmIyIdozSbRI9a6Nob2d+RqTN4eA8eQhiklt/NqEyxhD/DHiWIYwTenIuudENDXKo4k+G
	 7c+bDep8qBbeKKah1gIoQ+wz+tUxFy+vxVBlPA28ZwnwW9qe0vRotZxumcojrljAhhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=PvAFOUze;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED08606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=PvAFOUze
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796712142; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=XZrPwKCqWdHNJ+3UZLyiXbpp7NzkC+hwjqaNL06LRMo=;
 b=PvAFOUzeFwMjj0Mz+tXfKyG5aITZmfHm7EkY+Uju+zaYq2pnoodht9iQmJ9KdWUKwJRWmL
 ++xl1Ps5H5uJkCnNqEEpkOthWjW83L/7ESG0EUoNFJvn2DmqFf01pB2oyksnJ3igPOgcy8
 sb0jQLkDUmkYQao3UgB6RkTgCvVOeerp5jcBAJqO4+UhFnfQYATB21KdLAsv4E8Nc4735F
 8w/zjPjUjIXTVYj1vS7KlDl0g1+4lmLBIacxqs1z8fMDTZUnGDP6nGJyai0EL02XGVEz5L
 8j40eAzARCHiPwbQmH54T8ab+VrASWKo+LRr3SfRoUyLSlDEy5nu/yF/dMkHbw==
X-Lms-Return-Path: <lba+26b17a6cc+d749d5+vger.kernel.org+zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Subject: [PATCH net v2 3/3] net/packet: reject oversized skb head allocations
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
References: <20261208064041.21819-1-zhaogongyi@bytedance.com>
Cc: "Willem de Bruijn" <willemb@google.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Narcisa Vasile" <narcisav.kernel@gmail.com>, 
	<linux-kernel@vger.kernel.org>
Date: Tue,  8 Dec 2026 14:40:41 +0800
To: <netdev@vger.kernel.org>
In-Reply-To: <20261208064041.21819-1-zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261208064041.21819-4-zhaogongyi@bytedance.com>

packet_alloc_skb() moves payload beyond the page-fragment capacity into
the linear head. If the resulting allocation exceeds KMALLOC_MAX_SIZE,
the retry in kmalloc_reserve() for pfmemalloc reserves can warn.

Check the final aligned head size, including device headroom, tailroom
and skb_shared_info, before calling sock_alloc_send_pskb(). Return
-EMSGSIZE through the existing error path for oversized heads.

Fixes: ae6db08f8b56 ("net/packet: change packet_alloc_skb() to allow bigger paged allocations")
Suggested-by: Willem de Bruijn <willemb@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
 net/packet/af_packet.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index e0ebd0627509f7636289f1624ad29749e1457ac1..7adbfb36b569df2f3a42431cff9103ea8abddf9b 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -3020,6 +3020,11 @@ static struct sk_buff *packet_alloc_skb(struct sock *sk, size_t prepad,
 
 	if (len - linear > MAX_SKB_FRAGS * (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER))
 		linear = len - MAX_SKB_FRAGS * (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER);
+	if (unlikely(SKB_HEAD_ALIGN(prepad + linear) > KMALLOC_MAX_SIZE)) {
+		*err = -EMSGSIZE;
+		return NULL;
+	}
+
 	skb = sock_alloc_send_pskb(sk, prepad + linear, len - linear, noblock,
 				   err, PAGE_ALLOC_COSTLY_ORDER);
 	if (!skb)
-- 
2.39.5 (Apple Git-154)
