Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264799;
	b=fWB/3f35RNLy2aiZQooN+/r/9vsfHv2h3d4kNpxIYJ0XR6diLhwCwYBYyznkm39y6TT+
	 6Q/VjCfKdx5ARO7Nf5LxJJkUMKK/UxuHwXXPAf6PCTi2rcWyn7sBv3lRLlaU4Kwiw7fSx
	 T68tDdWnZrhk1yb9VyR9OtvNr0UptLVqidL1S5HLV1BUIDByEkEfxvwuHA96xZMlyASGW
	 C7SkOf8hBLEuquFzWvR1vLJcImWRLG5ZKY/EzA5O/V+18/7Zf8KyXEYqM4ZlN3BY/2EfW
	 ekZ05w3CcIqntYf8pT4oWHl+0ux0UfbWzkyGnSnkp95El3NsOeb8QVvxFblIQZGE50Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VLnVmsikdFxntWaRGqYm1Xl4szEds6zUeL6QhJTyZFE=;
	b=IarjgHi2+HBUbxWjayx1Hh/wRP2EusKxoOHs2DI6l2eRXMnZdxzVBpqmnQm7AxI2lagR
	 tTmQjAvaJzE2w4F5aPQukAovjlWX7qQVIRmP9bGYlpoqVeBt0P3AsQmy7ZMqaOwF4rzMs
	 opNldd9AP53aBkYWz5I4Vwur04wfn9uawANpolHTBX8t/bkBROWStA8SKCDZojD+CAKuy
	 wbnwkilkuu6qd5G2yy38bdPdv7DOCeXlaHiTuc5HmvbSC7hZwhsZFsAXhd27AMSO/DV3r
	 lOpX+WoVE4XRdNDxSf+kxdwuAcB3pYGQ8pD2W7Ll6GQ20jRImT4VXtiEjPI3UMERBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMPpJm+h;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A260B606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A260B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMPpJm+h
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1794505eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264798; x=1797869598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLnVmsikdFxntWaRGqYm1Xl4szEds6zUeL6QhJTyZFE=;
        b=iMPpJm+hXL8IVDWNeJmwQCF6TIgTEddpVq62v/I5uZZhTzGwb1dSFpwXDFEzu+3CgT
         G8ZGG2JpneQXNfsGb3ybbrBRADFiMheKr+NPfx+FN4hE+kJ18SRkkcDIsCJegeFHdHEG
         FVgQ7v2D1YH4bklmOVxOKDZ7hNsv7Rew0iI66ICpWvxKoFYeEesHxZyBzY1Hc3LAoszB
         wiTxD70wnuiw0suYX+Os6s/WoqJZQ9QMa1c0mzco8BFNzC9gIRej3GxnoT/IDzlf4+KD
         ZAU8kcx67fgNl2LJI2lMmgtGp+mU7LSkdmDtEpK1V6XasZmUc1/EPe704BLlN/iW0y2C
         +eYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264798; x=1797869598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VLnVmsikdFxntWaRGqYm1Xl4szEds6zUeL6QhJTyZFE=;
        b=ha1hZc7VYyLQ4RUPAyS2bvUl41aUDiyKWzi7cAg29ck8vY1lu73wwXrBtHmZVFU34K
         NGXEh1qpmfKbARRK32r0exOUqc/jWhpAm7IbZZrVtZGobkDk2RKNrVgOy7jUV3/GVSQd
         gg2/0VvEPeGr3RI5AwxmZfcVC394T120cU5kusNcTilIoii2pQ5tHrxX8kepCF9ZWjbH
         8ru8vkyZcNB2zUyPJBenQZMIxVUUfI0vlZcMp7AF2N+pn3zDP/h9/VXKoYsMaoejy4sq
         aQG6Ef8/sdDSeoVUH4hA9lgoDzlarsDf+MIiV9tldvh1TVExB3tiRY4sK4frpFaDCUe4
         W9Ng==
X-Forwarded-Encrypted: i=1; AL+hErE5FFjfc5wzTvMScInQ2A8hqdM4HETtHCRL9L6xwOIkzBzNV1uBTWlm1XA0DmQHjTvUkOPgKYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaErDwydWbyBJQjaFogsj+Qh5UC/YofEm5GEazZSXKAD4C7cTk
	wPI7ZEOgyLTBkGo5RMo+PbUWOAEifqXwp9dfih+t6LMB4kHLeax4xlCo
X-Gm-Gg: AZFdTZfugXy6tMDTp1ehili++f9JbAP5GeS/MpLp+FTJYRM4IwBpOisIJx0z8jFYlBj
	HoamqBiLa+a5EOG2bKZEmPXx+Ijpe2POFEM+9vBbK6jVyq4i8VJMCeG+NzFPrpexXE2sklCXddJ
	Mei8KKNSshrAtMBaxu0O+Jcl9dZiewZOWUIhJL1VcpPR5jrMB+9z+4rDiE0o9QcrV3ZafNd71NG
	4BKkiDfBdFANHUrwDML1NhKfltdxzRqCdZyoJv3mNgWjtkN24sSIWtlbIblhJeOVmvWFRienl6i
	gQowCv3A+IbtVVcYFVNOnTsHGIOCH7sgm3vDBXQegHS6ELYoTCeTWBxNkCgu++Uou+jcMNGI57j
	Neyh5xolRMHgcGujzRZ9VfTiWVcYlwhqKPnhC50v4/SyDqgavfYdQ3c5ALuB5JeEeRXqTVEvYqZ
	VNXDDnE0uQL+7ZmZUDQ/AEQb9/ewnRIw2nqj1eFnJTjVqYGIlGR8pxSfpVsDrKALpPzvZDEa5pW
	qYLDgD8r1o8jOU6P7hxHOn6Xx9NF5c4gDZoaVO4sT5anT7Va9GgtjJClEhUQBLk2lnFkvxKHpZy
	ohou/RO9EMDzC3MTfeLA+rcHa3HWUlSRRUtNzFqTcDmuNd7HUMG4dbkA05UAEGvwDKw=
X-Received: by 2002:a05:693c:a7a1:20b0:38a:36f2:2331 with SMTP id 5a478bee46e88-38a36f22796mr359640eec.6.1797264797670;
        Mon, 14 Dec 2026 08:13:17 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm25985135eec.12.2026.12.14.08.13.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:13:17 -0800 (PST)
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
	Jesse Gross <jesse@kernel.org>,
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
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v3 1/5] skbuff: add skb_clear_encap()
Date: Tue, 15 Dec 2026 01:12:58 +0900
Message-ID: <ff5d1c5c2cde5e1296dbdf2afeb02c4bc127b284.1797260836.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797260836.git.kyuwoncho18@gmail.com>
References: <cover.1797260836.git.kyuwoncho18@gmail.com>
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

