Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089847;
	b=iNq+bsMszlhDa5UWS4MNfwXVqp7dySpiskWIK9PRJ1AzCl8s5OeZLIHqdfpMsX65raFi
	 y7GG7iHS15F733goGPBXu5YKA5QDbkfgK9bsb/OYLemX5nNbQWbxEcw/ba2q0c5pVYhRz
	 5hexLU4W50WlK3eYT82JNValfPegAjSKH19bF47MWt1Np8uuDPfLgpGYYoCaAxSpOFSnp
	 7BrQxhJxUIxC0fkAJmUMRFmZKGdOb2v4qZgyctetQU/CKkBVlaFZIbnUr/zjzpFsCZT7O
	 7gs5okqE7cO63Y6rOx+tayZKVwt5yG0xhU9l1hrXbMp39zGvasAsMajHRRqmmCd4fjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VLnVmsikdFxntWaRGqYm1Xl4szEds6zUeL6QhJTyZFE=;
	b=FqrviybJ2cXgNQqMqjPGGogJLcjryHeRV3KFmHc/bak7NJFJf1G8VyqF+/Ma7wLpdHlb
	 fK0UlpLZYbI7XB/hEq0qgUBzo0N2O2b+CfyMEqREk4lvjVC3VwAlokoEupJcCCs0/PTZX
	 /+fXaQ3QLJIcbRP/lZkWgfanK/NSOg4pPliYloIUBXMZ5CFhkEWRnsp/soz5ueawrOQOT
	 EUEF9g8AzOi40g4vSqIRTygwt4LRvbe2clsGnY673MjHE5ggH/0wgLWPjfQ3d6+O3yYCl
	 nknMJZfIpMMpSS4RwQxH8R2fGOfKLFaD1Q5WhP137p+cZHfazp+Ohvkrmgk7Na3Z2yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spe8kR0j;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84450606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84450606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spe8kR0j
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso3107896c88.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089846; x=1797694646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLnVmsikdFxntWaRGqYm1Xl4szEds6zUeL6QhJTyZFE=;
        b=spe8kR0jbo4u2XwqAOBYsKYIebHXFGAXGDhP9/+lzWnKGfn68NUZ71IX5iLwDUlCX1
         Hp913s9MKzHjr7a1S1NqcFVv5jXU0iR+jU/vaieU+yI8+qRjcVROwJOCFFEZkbZtriJ4
         Sk+tD535q1bQOzLLstlz/AojZpn6x1bbCcC8yI7KZDPHE27kr6q9uhiVfhe4/SrF/iAA
         Kr2KdigZrIYLShG/SL2ejVZaVQv0jYCawg/X6/vaGKgcFicaJwd+9rChryRG+/+8TyBj
         /ukT7DjN94+BvhFxjn82C9t5AcwhzRJW5r0B3gzma/VEVA4Ya6QcjWSRHaYFyU/OTS2q
         HPAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089846; x=1797694646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VLnVmsikdFxntWaRGqYm1Xl4szEds6zUeL6QhJTyZFE=;
        b=I/cmE9fz2QOuAME+NMKuuIUcpT2wlJH16jkSsBQiLiNA8r8z0MvwCf/AG5Mq3a/IwS
         i2dyJ2DWZY+AjvnyfYGUexGgZs5Z2EiTuYBvNsSRQRDnrWfm0/4oYtaV+k8cbhG3UOCm
         uMuQ017bU2uhXs3Jna1hqAkcpv8urg2CAEuN3bwO68smqQsWfHtOeBokwgOoU4Im7cd/
         TWfi51B+XjxxBltUb2EsEC138NPzeGh/a9c61Vx22QBPbZeWNuAqSv0vLCetqxAxM5Nq
         qPnpF8/eA1Bpm27g2k5nhfKVHLNTElpcQ3i03+W+ALdZvuzmKOTAF8kpLBb5y8vKcsSG
         c+ig==
X-Forwarded-Encrypted: i=1; AL+hErFKtxyD4jEWm4eHqgXJfQXAez4JzTpN8tvvIH+CBJavtY0o4uEvSOEbzyYAF8jAl1DUCAfEhWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaacST5e7cNAnQD/k/RZmPwdPNFVu3O72RCSCL3+pjxTG28oNn
	mExQT946Q0eHkk3OdsdgDRvjf4U0h3ubiF27qR8vWiHzw0foTaNc1sa9
X-Gm-Gg: AZFdTZdq1eBfUdnjZR5GPMhSlfk2fU+t6W+qPobI8emkWzpcyHf2LbhAFdWX9O6inws
	z12MvLocflCtO/xvITmhZeNloQ8YSvzUI09n5nVrQ2luo9iBB0zuJBkVQ2MWdJoct1eOrdHvmQ7
	YP2si/pFgbhtBsOS2PEqe8pTgwhXbOHN7OvBpJY1W7h6ZND2rU5hbkFxmNKJwB2Qwg0HCNUVVAd
	F4S5YcIYOzKJdWfB8GEyivQWhBe9GNo1rKpj8YP6Z/tqtjL53p4jTlWI/6Wbd9Ivcn4J+72BEgn
	L8FxtKs0FiSCXE1YlG4YUt3Rq7rllN2s9oJIo/9DpEQCd+8lgx2w69gUxArgPhu2OvO8hB8C9Ix
	cAKKccz1ar5U5OTlIyFUuIRRM0/oXS37ilGR8/jqwBwxEWR48Kei4zTjN2qvm7uictUOc6pvmhD
	Pe+D/0w0imOwqmE9jYmWKObbCYd9Wk33JASJU/v+nkxTqU0A6T1tNd9nTrVg8AxRUIQgRqqK6Lk
	TvgjlFrbc9BmxrVQ93332tUeerHSnzb0Ctp7U91tjsn3yg71T6ZZIrUodseOs4/nX20YsiuWHa2
	nyWbTWWyACth40wd2UaGKaXlpXu4H+jxiL5czPyh8TnFL9FsjvTLLtCJBAnd0k3BKh8=
X-Received: by 2002:a05:7300:7304:b0:389:e2ab:16e2 with SMTP id 5a478bee46e88-389f631281emr2393998eec.11.1797089845534;
        Sat, 12 Dec 2026 07:37:25 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm9497461eec.3.2026.12.12.07.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:37:25 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v2 1/5] skbuff: add skb_clear_encap()
Date: Sun, 13 Dec 2026 00:37:08 +0900
Message-ID: <815ca4e705df99895622135d9a8eefab0c40bc61.1797024885.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797024885.git.kyuwoncho18@gmail.com>
References: <cover.1797024885.git.kyuwoncho18@gmail.com>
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

Several paths clear skb->encapsulation when an outer header stops
owning the inner-header record.  Clearing only that bit leaves the
protocol union and encapsulation checksum state behind.  In particular,
MPLS uses inner_protocol without checking skb->encapsulation.

Add skb_clear_encap() to invalidate the state as one operation.  Clear
inner_protocol, which also clears the overlaid inner_ipproto, reset its
type discriminator, and clear encap_hdr_csum with the encapsulation bit.
Use the helper when skb carving invalidates all header records.

Leave the inner header offsets untouched in the helper.  A decapsulation
can expose a remaining nested encapsulation whose GRO metadata is still
valid, as with the Geneve GRO hint.  Those offsets cannot be reconstructed
generically.  The cleared protocol and encapsulation fields keep them
inactive; callers such as skb carving that destroy the referenced bytes
must continue to zero the offsets themselves.

Suggested-by: Ilya Maximets <i.maximets@ovn.org>
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 include/linux/skbuff.h | 8 ++++++++
 net/core/skbuff.c      | 3 +--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index cf6a8e64b403..c5c7e5e8cb71 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2985,6 +2985,14 @@ static inline void skb_reset_inner_headers(struct sk_buff *skb)
 	skb->inner_transport_header = skb->transport_header;
 }
 
+static inline void skb_clear_encap(struct sk_buff *skb)
+{
+	skb->encapsulation = 0;
+	skb->encap_hdr_csum = 0;
+	skb->inner_protocol = 0;
+	skb->inner_protocol_type = ENCAP_TYPE_ETHER;
+}
+
 static inline int skb_mac_header_was_set(const struct sk_buff *skb)
 {
 	return skb->mac_header != (typeof(skb->mac_header))~0U;
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a1..aec663a3ff4d 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7050,8 +7050,7 @@ static void skb_carve_reset_headers(struct sk_buff *skb)
 	skb->inner_mac_header = 0;
 	skb->inner_network_header = 0;
 	skb->inner_transport_header = 0;
-	skb->inner_protocol = 0;
-	skb->encapsulation = 0;
+	skb_clear_encap(skb);
 
 	if (skb->ip_summed == CHECKSUM_PARTIAL)
 		skb->ip_summed = CHECKSUM_NONE;
-- 
2.43.0

