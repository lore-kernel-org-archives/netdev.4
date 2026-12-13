Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203137;
	b=jeLVmqHwJZxbBzCteUY9VU/fU8yIW6NvbhuiS7sXBSW1DkYPZthjlYlz5RtL6KPfJCUK
	 PsmJuSpGj3wUAGV708nbxlPRCitWihrfOkmYFKPhKreCeF9MeTDtssEFp8aBHTLAJuDWs
	 JLdDehXvoLcFcZrfUI9NPAmwsSVKOTAI4Lmz8rlMzbtF7cTGcw7+qa8SnR1xWfrR/O1kP
	 C5ak90WI24gqcoyUBcbVG99YfLwSQBSbQej1H65+zZNYlYUJ5iBc8ncDqYLrhlMGYuPTw
	 P3n2+mZa+/L6g517rIh1hdTE/4zhbEB1vslOlR4iINMwdCf0jrq3SOc8nK2vTtS3CaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PM3WqczA97WfBjrrYgMcOmES/UzrplSW0BC271mUD8A=;
	b=wb2XdOdy6WC95QuZemLovWdtA9W/E9giQEIRx7PJUS0KXb3pzl+ik2hzZ6PVt1UCVhRj
	 fmuNogZQL9sQOv7QJGq43/UUSGaPCi9BRrMp8O7iGQT5KWJzYXq7VwTLOyWhXiNWLN5K/
	 9vk05YpMHSci4AumUWSvk/wEtFDCLtOiFhM/QXWKPEuj5R+nqYtIq5jn16ORsJerqJ20j
	 M9FKHkCYhEu9Y71jjJN8Wt3St81IG+sUfABOdtHF4SKcbrt+4CGCX3hl1L2rajDuGow0u
	 y6Q9f5Kl1S1mPgb9ggpurEwZtR3MpWA29zWI1w8M959tNKZpFcGxA/N1c1A2kXPD/Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pD0KQc2v;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F33606A33C
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F33606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pD0KQc2v
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1781388c88.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203136; x=1797807936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PM3WqczA97WfBjrrYgMcOmES/UzrplSW0BC271mUD8A=;
        b=pD0KQc2vxhcbxzWr038EnIcuqVMYWkEzGp3DwA6TxsiZwTYD8eismS/eqx5BpZFQLc
         pGH4m+OkwfNZ4NEwnWcr/5lNsUf57r1poC/oJZmb3OAh0YEPCEKSGTEj2ONpDYhHPNG3
         arKbgDQZWjtuRTUCUVb2E2Tpxw6QrwWRatERi8zihrtW8r/mLhKpYuIMqjIZ3bst2AJU
         Y1/k6rzMhc5FfRIsEf1F2o0matrLu257FX7+hUVVuYlmWeOdCCdf498g5F01gQS4/UMx
         2UcqevDyve6L/k0hnJrB8J788RRPGXTM2hG+q9KOr98+t9ssPPVwOcqfsrw+EQGU5C+A
         2gzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203136; x=1797807936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PM3WqczA97WfBjrrYgMcOmES/UzrplSW0BC271mUD8A=;
        b=FgwzR+AzhIHfK6uV3YwwB+EhPsiD6jIRfc/PW8jl6rNLCruUB+2SlFLVkOOfpGRFXW
         0KxOFYVWBcjXLHc8pQlB7o9bLtg7rmLW6ZA734l6AclAgpj2M42ZVbczrmPqZSzrhHWo
         /h/Ty/k91VVu2+soOJsqpi3FBXljV2hi8+w/PHgWNunSchawV8j4nW507zN3hAo7mj7b
         PNolNu/H94FoJ7lGiFefTxIV88VOQxMwPp/KAuE23dSHYDOn2hN4QAn3sUBd7LUu8Og0
         9wjD6T4j/ZIdoCJfUIbyjVdkZnB2fc5bMN1AAwOPsd8dSzUlcvrhztJdEsPmwrTawkJr
         6JAA==
X-Gm-Message-State: APuU4Z8sDHKT7PISBa3TPR+ClbOzdymFCZUq6JWthzFr5QYn8/wBRnJ1
	lZkPnZJI9zxbX9sRXL+XRg6HLnM+rNFr1QgKegAsM3gabmlvonB9p63ymbbWyQ==
X-Gm-Gg: AZFdTZej16DNudlRA4iuxHmFYA48eMX2I89sTwHKWm2qXe/EUkeyUuc0s2uEOcbO1S7
	1gyRvVMTZOT1qIye4qE0966+6hzX7PHgSug4YRH/72QDzpVLEdZihj4nVHkMydYt4AyrTo9pZ1b
	T/7DmEtrcQg3TiTfgV9wVJU9ubgV1RLauUjsRFmhqmQdMxJoWi/V4MhkGD5MlYjTsJBxRx8+wrZ
	k9zv8eOW35sYK3UufbS+gBWMOGDV/nH9LfCKjKG2UCKwb4pp4Gk7YU88mvEAg0gjmBJfC8adYJP
	Oj0sRsABz44isXIQibNMvzPPz0DI59RtNNQpa9wQexw0O0ptW6FEfBEdBTAM/xCujUedQTMF2tE
	T+vJxAEc0Ihir40uJ354BXubHeggDgJR5dkWDlKZ0kjYeq1Ux+DxnKh0zGr+FEKVfT0SZPolxu/
	TOr4NVGrolhdkdg3mMTxd9upwfdK/R38rs+J3DDcuJyNouubJJphwBS/bYoStWddWevVGGt8Wkc
	NP19je9BvoYlBYhWzRETuBsByxSK8SrX8KErQ0qnAm6KhAppHJXMoohQ7iXqcyx0oBfM37+FZzr
	khT3DjzB+4tEzE2V19vKTPhIRE5G3WVoLVFC7FEPqF2KogVPrRfbpTinxGZ1nySut5MncitXdSk
	RKZwGAaNgLFvH/cc1SZRRKaLGtg4xLeNJ9IG/FQXiJGTDWX9rIVckOySsjwbt09mVVE8=
X-Received: by 2002:a05:7022:438e:b0:1b7:741c:6073 with SMTP id a92af1059eb24-1b7741c6551mr945261c88.33.1797203135765;
        Sun, 13 Dec 2026 15:05:35 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:35 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 08/15] ip: xfrm: match the whole GRE key in policy list and deleteall
Date: Sun, 13 Dec 2026 15:05:22 -0800
Message-ID: <20261213230529.2107201-9-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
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

A GRE key is kept in the selector's two port fields, the high 16 bits
in sport and the low 16 in dport. The "key" filter of "ip xfrm policy
list" and "deleteall" compares dport only, so it also matches every
policy whose key has the same low 16 bits:

  # ip xfrm policy add src 192.0.2.0/24 dst 198.51.100.0/24 \
      proto gre key 0x10005 dir out
  # ip xfrm policy add src 192.0.2.0/24 dst 198.51.100.0/24 \
      proto gre key 0x20005 dir out
  # ip xfrm policy deleteall proto gre key 0x10005
  # ip xfrm policy list

Both policies are deleted. Compare sport as well.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Before, with policies for the keys 0x10005 and 0x20005, a list or
deleteall with key 0x10005, 0x30005 or 5 acts on both. Now only the
whole key matches. A key whose low half no other policy shares, and
"proto gre" with no key, work as before.

"ip xfrm state" does not use this filter.

 ip/ipxfrm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index 29b493ef..71af0330 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -1409,6 +1409,7 @@ static int xfrm_selector_upspec_parse(struct xfrm_selector *sel,
 			sel->sport_mask = ~((__u16)0);
 			sel->dport_mask = ~((__u16)0);
 
+			filter.upspec_sport_mask = XFRM_FILTER_MASK_FULL;
 			filter.upspec_dport_mask = XFRM_FILTER_MASK_FULL;
 
 		} else {
-- 
2.56.0

