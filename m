Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702000;
	b=uIokDYmNyVzSQe1IL5VH4BzsvSkiNMtidLvw+MCPlAe7fgwlapjhXjWGam2eE4Zybz+j
	 2YhJHDbZVGf8A1Q/GAcsLJ6fSR3CHd3Qnv5pNLY8L0FGH4VcDD0ARnXxdm4FOQJZKmdag
	 38TfERzUd/nJJlSMCKB33MEeES78cfGISryfn1wRYW5VzBrZ4L+pmtd1TSW3DpV6tf1Ch
	 n3zf77ZdqTQwun7WmcCrcD5c1gBqHEFzIzwYN4G8Jl7gtW5Kut8uB8B1TBpD5QR+Pa8yC
	 6ormeg0aW3k+fJWscibxdgeupl9fI1QORkuR3GpzbCRHTbHFwnO+FaVVp8wGsqtVoHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702000;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=wkZHrGvzoUVLRrFRGNKfC1XHDXDTFmq0aiAOe0IcADI=;
	b=l8KLS0xGxTXVpK/ml3GQdAt/bxmMWeq5yX1Bm6glMPDKq9GmISKRIAcEE6D3g1isi8CY
	 /0804NLho11av+dEmXK4agBlj4IGQDYiBzzlr7UL/isXt7VNHdy3KET4bPR7yes/mjc0O
	 OzEuStoDmeBx3b91T2OMMTKG0it6uPAcHrPQb2iZSLyncFVOjg2He6bGcxhpqOqVM5Obn
	 UFuvyM0sqRvc9ZHqnnI71TJPU2FgdiN1Kd3uijfMVac0fIHYkktQK/7jcLuKWcTeHMlTR
	 TJBc9K0DLkUjD8rdQj7dRK9E81FAmgGKMwX+9RlgzhH2JbenMuxDlTGp7Pljf1ZRMkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=YE5uWxsl;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EAF606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 03:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92EAF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=YE5uWxsl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796701995; x=1796961195;
	bh=wkZHrGvzoUVLRrFRGNKfC1XHDXDTFmq0aiAOe0IcADI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=YE5uWxslO1okZrdIkV2BQNGkwQhN3KNQO07ZIBtQN3Bb9StapPriEckUgKsd8CWl3
	 Mi6RbycRM3VmFsqAUuCuQg4vRKgBhl93M4MUVUjJpferEs7iw+gbzK7jZ/M5qGRFoP
	 XIQHe26C92xQVc5Dz9X0Tp9h2UxGqUnplSYNZat002IdK+wRIQ5P8eTgruZSXAAXsw
	 hsuJZlhF9FA7INSp/toJMPo1V6KVjFjETLVUqy07Lha90DtVxGkg0rPDZnUfhWFsYO
	 90aWipVclfeiNFBCNstYaWm1qKnVUcUGF4SPk0ZfZtuNqWaX81+mfdOgdSPTl3hMPE
	 iDwn3/NzN2QOA==
Date: Tue, 08 Dec 2026 03:53:11 +0000
To: bpf@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, edumazet@kernel.org, ncardwell@google.com, Paul Moses <p@1g4.org>
Subject: [PATCH bpf 2/3] bpf: Reject TCP header options shorter than two bytes
Message-ID: <20261208035253.665405-3-p@1g4.org>
In-Reply-To: <20261208035253.665405-1-p@1g4.org>
References: <20261208035253.665405-1-p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: 526a0d4f1b95d92d534c82d36400ec486e422c39
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

bpf_store_hdr_opt() checks that the input buffer holds the kind and
length bytes but accepts a length field of zero or one. The helper can
then return success without writing anything or after copying just the
kind byte.

Return -EINVAL for either length. The helper already rejects NOP and
EOL, the only options without a length byte.

Fixes: 0813a841566f ("bpf: tcp: Allow bpf prog to write and parse TCP heade=
r option")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Moses <p@1g4.org>
---
 net/core/filter.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index d4c5b7715cd2..9eeb5c3ae790 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -8289,8 +8289,8 @@ int __bpf_sock_ops_store_hdr_opt(struct bpf_sock_ops_=
kern *bpf_sock,
 =09new_kind =3D new_op[0];
 =09new_kind_len =3D new_op[1];
=20
-=09if (new_kind_len > len || new_kind =3D=3D TCPOPT_NOP ||
-=09    new_kind =3D=3D TCPOPT_EOL)
+=09if (new_kind_len < 2 || new_kind_len > len ||
+=09    new_kind =3D=3D TCPOPT_NOP || new_kind =3D=3D TCPOPT_EOL)
 =09=09return -EINVAL;
=20
 =09if (new_kind_len > sizeof(new_op) ||
--=20
2.56.0.lol.gf7de81456940

