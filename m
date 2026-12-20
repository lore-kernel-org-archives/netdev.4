Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729622;
	b=mraeZIXOTp4PGyNJ+NrKU09QxQ75NlfmhbBMnZeC5CFLxSfKnPSq4ktAXUK7SMqC/TQ6
	 e1x4XxX4qkpKs2/IemsUpVarMUtPHdvSNqfkGvvV3ujF3pqygD415SBRu8ne15u5rSGr5
	 O39TE5haFq42r2vv5HhzskeX4D4rQu6VODYgA20cgnG6c0ec0QBdJyLNGGq80HmrBHs7n
	 UrA2Ji1ZfdgsHNi0BmfaqmQZkTMPf/fXrDv4jWipfikOHrvvXaZMrrqbVidNbqlF4gh/7
	 m8aN98WI9e0Et1VKmlr/pc+e1WQjycOA0TL8WTxtLp0CCg9BX/U61X9reL+USnlcT+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F5NKLbh5/4+rWTsR59ll7fSWo4W1HLlIy6IZXCOnBaw=;
	b=d0cCxMI8mtGghbAfjhouiTCEAUtJhyW37VYr+sj+31wspB5ymB9vgZhrhPDgIRZ7E//1
	 ASSmpeSjhOtVkje8RPNlk/4uOI8DFBff2c8nJnF35LC5RyWBcLXpxI2VObsMNqh3eAy+l
	 nSgfQ/Fr4H6i3ib+QWXcU45mxrNx0rBedyg6aot/cyxlv7aGhCNO1/6AHZbjUMrUNfRK+
	 D9wyMyzIpMbC1vpaouFzC6KVKyZTsVOz/KDn+X4DnnyH9m2pnMFcpCUgQ1hTuINze/2Xr
	 Ik685m1zGwyqJKNeQ5MP7BDS8+dz+B0EG0mas9uw30BiMS3xO60H9yhoUYvIK03NN4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzPt8p+D;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F32B606A333
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F32B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzPt8p+D
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7869142eec.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729621; x=1798334421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F5NKLbh5/4+rWTsR59ll7fSWo4W1HLlIy6IZXCOnBaw=;
        b=FzPt8p+DeKEQii+WTPIQCWyJEQTxDxg6gxMEd+Wa7r7becvZi6ZPKr7it/eGd7kD0r
         j39gE8oD9GgSu74lQitcC6tTeBUm6iZnLwLvmuEdG7Pks97X9/qY5ca5dyf6VAIUUNdv
         0F2fcYQ4rJLnePH34xLdrIVqIaKXZ+vD1x3U1ixT5qySvuqakhUVAV8zDP/8eoi5apWD
         59TTUqHUq6aQytq7FuP7KE6bVQ/dmnkO8ILXryZbO6GvZ9b1nWRmnHrcm74QERROmfe1
         g6q+ZmfNSufoS8TuLZmo1RlOEP4WVklIp8uwF7GoMT9263JJHO7Vj1awRmvMiMdC2MLR
         OD/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729621; x=1798334421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F5NKLbh5/4+rWTsR59ll7fSWo4W1HLlIy6IZXCOnBaw=;
        b=AtNup4nhJi2gQnGgRXJvZyKg324XOHOXg5ZPWTQ6urtdnLqHRsHxtomkeyvn2toI6Y
         xv+BUx/ev/PZMDjv2H2mYbKUNjThD88sPEzbKCEZOGOsks8grnJhl+Wr9z7jNrEH6QIB
         o+DJIjValhcHKJTE6SpAWOUxz4G0ONFdmunCBS18SUaUIl9MHXA1M1v+HzyyG2wZTFzb
         w+j3o+SW5EnGp2GAFFLpcoGH0/6COCdHJ0jVqfg1wZ8xwbA+TMzx6z8f1aq1F4jEjVNh
         uwG9Qm8MsFUB2ad0q7afj9KPuYrry0i3avx53ooe7xI9Js1succWgAXa058+xP/O3T6b
         6T2Q==
X-Forwarded-Encrypted: i=1; AL+hErFWZR01WVbnA5mj5W/jc3DIvpJeqT1nTn6uEoq+CEzEPNnhGR4WglUTVEP3ed5MP3RnBmjlMFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5yfFlfg3HD6w4MtsnSP5R6CDl9eE/3cYGkS9IiC90fZd8iPYX
	DBSpBIRfYVOlvDQr2fba5DUw97AehRqn2PhYcVTL2U6QysyjjNGEkfrF
X-Gm-Gg: AZFdTZf33wVVlxjsSiCsnLAzdYLiBpOOUCHW4aMHojXt0EpswtFi1VALGlKZtZp05Vb
	FmPLdVeDHDYfrcKcJk+LsCnjYTEVoZh2hYHHAhjLDzZibuAloLHRWBouALeCNayfyHfpeLT7EVA
	gMg+lHLBODkTT3xINgTLyVc/x60bWUlJZzBpkmfOff/JbheVXTT+VOc2v/qnb7UBdiFBQ8Vr7TX
	qIWQ/l/iTEkrkw3dQM1grQOla/SJUjFBBHsbyrR/vtY/6j4BMGICgdl5s3DqUAOOYck04Noy0Ij
	4qtxXSIXVh079mUX8chGBYs07tycvy7cLcYq+fteLwEjAesMV2n/U23hscriP5W7B3Knoq+bTXW
	0eyvRKYTIu7MngFBkgzCJH96eE36af1yJFv9lzrWEVabp+aN4UO9RkiQA4epYJ6gW88jCfYKw2Z
	zUmMvJOgOcsGnLZzIR9XTsFu4NQr0em8whmNYJxxdlUZK69xM7pjmm2z8PPNMyE6DhCPWiM/5Ng
	Tpt65v965rv93pgZJFJdqPzIyH/w+bHrsPBJAHF8Tp10qV4//ncbd0l+xj/4UcDJ73rpVPwy4Cn
	1YKc5jujR+SHD21x7pwplYK0Go5hjYD5Kj4OdqzR3Wjsjo37gOW8w4EpfzjZfJeY+HidkFAlTvz
	l6GUPb3zqRwkz
X-Received: by 2002:a05:7300:3b1f:b0:386:da66:671f with SMTP id 5a478bee46e88-38a9cfd5802mr4211403eec.28.1797729620668;
        Sat, 19 Dec 2026 17:20:20 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:20 -0800 (PST)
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
	Hangbin Liu <hangbin.liu@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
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
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH net v4 1/6] skbuff: add skb_clear_encap()
Date: Sun, 20 Dec 2026 10:19:59 +0900
Message-ID: <8d4e9dd04e82c0546a5b50b0efad2d622cd8f96c.1797722463.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797722463.git.kyuwoncho18@gmail.com>
References: <cover.1797722463.git.kyuwoncho18@gmail.com>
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
type discriminator to its zero value, and clear encap_hdr_csum with the
encapsulation bit.  A later encapsulation sets the type again.  Use the
helper when skb carving invalidates all header records; the following
patches convert the decapsulation paths.  xfrm_output_one() also clears
only the bit, but it removes no header and is left alone.

Leave the inner header offsets untouched in the helper.  A decapsulation
can expose a remaining nested encapsulation whose GRO metadata is still
valid, as with the Geneve GRO hint, and those offsets cannot be
reconstructed generically.  GSO and checksum offload ignore them once
skb->encapsulation is clear, and skb_mpls_push() records new ones once
inner_protocol is zero.  mpls_gso_segment() still looks at
inner_network_header alone, but with a zero inner_protocol it fails
the same way as without an inner header.  Callers such as skb carving
that destroy the referenced bytes must continue to zero the offsets
themselves.

Suggested-by: Ilya Maximets <i.maximets@ovn.org>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 include/linux/skbuff.h | 14 ++++++++++++++
 net/core/skbuff.c      |  3 +--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index cf6a8e64b403..c43b3c15be5f 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2985,6 +2985,20 @@ static inline void skb_reset_inner_headers(struct sk_buff *skb)
 	skb->inner_transport_header = skb->transport_header;
 }
 
+/*
+ * Invalidate the encapsulation state once the outer headers it describes are
+ * gone.  inner_protocol_type goes back to its zero value; a later
+ * encapsulation sets it again.  The inner header offsets are left alone, and
+ * callers that destroy the bytes they point to must reset them as well.
+ */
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
index 81d101efb8ce..e514f5d1d857 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7053,8 +7053,7 @@ static void skb_carve_reset_headers(struct sk_buff *skb)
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

