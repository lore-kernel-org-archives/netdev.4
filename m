Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864048;
	b=3DXd4MUn8evT7EqK1zFT7ieVyz0q6IncmG24ddddtZlnFS/QotdGikF27nEwXK9XOg+L
	 bQZlzF1zrTgbCbuiA/gjIGP/yvC08PyrpYg3KRvu9P8RS/HKgQ0qaNdKGOA6sqqNUbZIg
	 NYD+PqOQrikvfyTfyoKFFZWBF3arHbqVuPoKkR94BJT8wOX0D+dYWZVAuYBMXvgxwolO8
	 0VebQ1tlLlaQTR5gcoNfwz9pL4IgYgxf8+hCTolUXUPyxBkb5JQsE8UMPd8r70oCPBn93
	 KYYl81vZwNeyrNudfosXKtdohwMG7bf/0KhocyWK8XbdIsMI0Ysy/fZ0QcmxRtt7tLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=i405EwIHbQkDlBw8rty9QvXPc+aHT9XfuRchMNoAomQ=;
	b=fLO8iTj21iNOLo0sitRdX3ysYHLs+Wa5+R91SCcr77dYItjap4JhCM4rVVc+ybsPY3jN
	 +uIWZ+jKKL1LCPac+Jg1Nxyebg5erAwA6H357FjugK7zT+nLj36pucxlMv9e2qXmn1DDH
	 Q39CLSjX8LJJ02mFe2BFBkMdxK4nI34aZ1THaTjE3FvIKLF6Bjomlwi6Aa3x2PrSDhqVP
	 nOU5foDKLZruUNQAyfp/JTSH92byH3oF/bpbBc0pUxX1n7hDinU+pXFCnhjyJqIdyoNMD
	 o4TnX72QCa9MQV48X0I7DxdRmhMw/K1tepC6J+tODkThbzXDvIbk9DFmVpal3lMjCIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oBQxgjhU;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC09606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oBQxgjhU
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so282094585a.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796864047; x=1797468847; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i405EwIHbQkDlBw8rty9QvXPc+aHT9XfuRchMNoAomQ=;
        b=oBQxgjhUJTLmuq3IuSkJOj9T+/5/BM+eAspqAELy9NCQ9KyNyZAxzbhl56qmwoKKoX
         PYSI2NDu3ddxiApt5xq6L8vh0ILkD0W4BGiBhcgsW8OS0pB7VL/ieANcbO9yyLxR+FJp
         EC+8mNQx1vSKnJ7crFd7x6BZhtJiLNx3noyXzoHjDTzvp52y9tUM5QaD/8Cuu/GuPHjr
         RPcAvtIH0YAi5sF7pfsx04XuEqu8kxX51vZ33ExaDWodXczsgw64ojMCXlbtEHd4Z21X
         3wZTuxY7GGJTi1WN5srkAKnmkKrwLC/mMx05swIdqT9mj3fYk3qwRPXuiUYKAvYjgL2v
         O4eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864047; x=1797468847;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i405EwIHbQkDlBw8rty9QvXPc+aHT9XfuRchMNoAomQ=;
        b=AYKaJ72Y20qOkzCWuWfTM5YZDYAKHdjCyCVe5zPWgMkA7SUlI2ii6/jbOU0CEGlYVR
         YctOOqV1Cy30Z9J8qXiW3RUhmZAjhKdDmaZyPyEtf7/EY8u3rqrIJhdZn8WXwZb/o8vX
         UJ+a3k/3sIHOMv6gY8dSqI78U6VTFHvfzP7pQQJWsGweevPtMvOOTDP5AbtVQAt7XtsX
         vaMLly3B82IQA2txGW8EOzy/0IIEE8X06R6X4gdbrWcaNkt6/ABAvdzdlf6rllddJk9z
         VoxETxnHZTzz+4mQd0gaq3qbBiukdRG/0CqjGfZI76peywdgwkra3wq0bQT5VCXOszls
         6mrA==
X-Forwarded-Encrypted: i=1; AL+hErGvKm7wwOH23EkvmbLyYUoVV94tS7M5075xyxVwDuecDia5Z0PWyhkvuNB6Hygzro+s1O8Bqbc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rk0WHUaOo5cNGROG8ngmlsy1kAQcPdJoOb0RSN8nmDj+vltbj
	2CQllWnSJ+HVZlweXIKjBu0tSpiBRRlnZjTxb4Vf657KWaPvKvYyZ/0WwfCLihwPFpXgpTBKGxU
	kOs4/jZRGRw==
X-Received: from qkaq11.prod.google.com ([2002:a05:620a:aa0b:b0:93f:37b4:3bb3])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2302:10b0:93c:c2d5:1ae5
 with SMTP id af79cd13be357-94ac2ccbe7bmr594728885a.7.1796864046654; Wed, 09
 Dec 2026 16:54:06 -0800 (PST)
Date: Wed, 09 Dec 2026 19:54:06 -0500
In-Reply-To: <20261202033609.1934503-1-yuxiaozhang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202033609.1934503-1-yuxiaozhang@google.com>
Message-ID: <willemb.676995e9e131@google.com>
Subject: Re: [PATCH net v2 0/2] net/ncsi: validate response packet and GMCMA lengths
From: Willem de Bruijn <willemb@google.com>
To: Yuxiao Zhang <yuxiaozhang@google.com>, Samuel Mendoza-Jonas <sam@mendozajonas.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Paul Fertser <fercerpav@gmail.com>, Simon Horman <horms@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Peter Delevoryas <peter@pjd.dev>, Patrick Williams <patrick@stwcx.xyz>, netdev@vger.kernel.org, 
	Yuxiao Zhang <yuxiaozhang@google.com>
Content-Type: text/plain; charset="utf-8"

Yuxiao Zhang wrote:
> This 2-patch series fixes out-of-bounds reads in the NC-SI response RX
> path:
> 
> 1. Validate minimum response payload length and pull the common header,
>    4-byte-aligned payload, and trailing checksum in ncsi_rcv_rsp() /
>    ncsi_validate_rsp_pkt() (using size_t for ALIGN() to avoid 16-bit
>    wraparound on 65533..65535), after unsharing the skb with
>    skb_share_check() and replacing post-validation hdr->type uses with
>    nrh->type.
> 2. Validate that the NC-SI payload length covers the fixed GMCMA header
>    and all address_count * ETH_ALEN entries in ncsi_rsp_handler_gmcma().
> 
> Discovery & testing:
> - Originally found via automated LLM-assisted code scanning and verified
>   by manual code inspection. Not observed in production, but both
>   out-of-bounds reads were reproduced at runtime on netdev/net with
>   ARCH=um KUnit + KASAN (length=1538 in ncsi_validate_rsp_pkt() and
>   length=8 / address_count=0xff in ncsi_rsp_handler_gmcma()).
> - With both patches applied, all 9 KUnit + KASAN test cases pass (0
>   KASAN reports), covering <16B headers, payload < 4, length=1538,
>   length=65533..65535, GMCMA address_count=0xff, Ethernet-padded
>   length=8 / address_count=3, GMCMA payload=4, odd-length checksums, and
>   shared non-linear skbs. Also compile-tested on arm64 with W=1.
> 
> Changes in v2:
> - Split into 2 patches in response to Sashiko AI review: move skb length
>   validation and pskb_may_pull() up into ncsi_rcv_rsp() and
>   ncsi_validate_rsp_pkt() (Patch 1/2) so short skbs with large
>   hdr->length (e.g. 1538 or 0xffff) are rejected before *pchecksum and
>   ncsi_calculate_checksum() read out of bounds.
> - Simplify ncsi_rsp_handler_gmcma() (Patch 2/2) to check min_payload and
>   address_count * ETH_ALEN against the already-validated payload length.
> - Include discovery method and runtime ARCH=um KASAN reproduction
>   details in the cover letter and commit messages per pw-bot feedback.
> - Note: the pre-existing ncsi_rsp_handler_gp() bounds issue noted by
>   Sashiko is separate and left for a follow-up patch.
> 
> Yuxiao Zhang (2):
>   net/ncsi: validate response packet lengths against skb
>   net/ncsi: validate GMCMA address_count against packet length
> 
>  net/ncsi/ncsi-rsp.c | 43 ++++++++++++++++++++++++++++++++++++++-----
>  1 file changed, 38 insertions(+), 5 deletions(-)
> 
> 
> base-commit: 76fca30e8d34eb151fcf4f363b51c21b7e8c4709
> -- 
> 2.56.1.839.g22a8290db9-goog
> 

Please address Sashiko's unanswered Medium finding on Patch 1/2 in v3:
ncsi_rcv_rsp() pulls only 16 bytes before calling ncsi_aen_handler(),
which immediately reads offset 19 (struct ncsi_aen_pkt_hdr) and checksums
up to 32 bytes without any pskb_may_pull() check (reloading h after
pulling). Please also drop the inaccurate ALIGN() 16-bit wraparound claim
from Patch 1/2's commit message

pw-bot: cr
