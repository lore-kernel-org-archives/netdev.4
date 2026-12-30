Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658398;
	b=16ZTbbcl+Hi+wkTibs7OK3oliBimIKIWjCvVMbCAhyj64wUjo+T/Me0FI7DYQLbpxB/Z
	 Wm8NY0x3K0atz/R7XxV0AppohgLs6fb9IdmhNNqHLkdEJ1R5ljKQQo8uESrae7uZIrsQD
	 Xkk6WUHvsMM8KRbYEe0BXufzOoKlTdCdCetdFkXWF+8e+nltyZ95lBQRzExjPy1e3Wafk
	 noBNDI53FoFQPUBjjF5bqb7jnaFVCwpz9gzv1t9PZbnMBVKMqY34CZM/y0NEvTi+AJl3X
	 kkL0eqSwzVN3eL0Z0Bc1p48nR9jbzREOiMWDL2SsSVyC6M4KsS/N7YX8otV7ZWYKkjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/EJ9iZcCv5mnG+T6jZL3e8BROoJf36lf8KkW3eWUpWk=;
	b=sxLopj1hUMyrzbexkipcS55SLKdqXQo0Wu1ZFDPsQV5XvERVPR3wVD6jO8LwVkq/WUMN
	 KkeFRe7+rY5gngihQca814xKKD9P0DD2JcxyY9KTJiLt4G8tN4742lJp4xGqZfwnUMBEn
	 tK+j3SFguFwEVoy9g6Gl9/dqlXNp9EkaPIPCBRS78zjDYQzZHok15eZI9qnHTXZC26M0M
	 gw9Q5fJZpGSlvzgBhwtwqEfZYbqi0+yytPVqFpJeKL+SBPvR8gV/hcifztmo1X6se7fZW
	 XCBY6Z6kggROKTfQhQu8SM/a7vzuLSvxQ7Sq9NTD0GLzCZrAWC0GkQpHcUSWkGIEQrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B3r6CKY9;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EEF606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9EEF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B3r6CKY9
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95266775625so1470871985a.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 11:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798658397; x=1799263197; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/EJ9iZcCv5mnG+T6jZL3e8BROoJf36lf8KkW3eWUpWk=;
        b=B3r6CKY9uqLhPpqkPru8w9VDUgL8AIRzi2sQrbn9/NLlgcyv+2ZXKG+JsLhxCt82NS
         m1efEG6b0Sx62+HjuZgHs/3eQyf868IlYI87/cBSCbep/1+tnmKEPVVGZIRtg3NmLVYH
         Iv5IkJ/qd2wj/01oHqv5q8gI4ac//r2Y6eb/+yhAw5aXzWzRYurequBjNwU5l4K1urpD
         xdF1OYP6vB3QDCAoEqYBV0CY6ADVzKFlWkq93q/HLzitjAydLnvn31PXfcpPRtHyN9mT
         TlRREkbbBTHcenZIwHPGh7nq3RZEZKEoQOByGmU/qjyiUwCIOLKE8QfxabvdcNwvq8XN
         vkdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658397; x=1799263197;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EJ9iZcCv5mnG+T6jZL3e8BROoJf36lf8KkW3eWUpWk=;
        b=cd5RYeSr9m5ES0SuLpymQRvN5U+1yzHF8ydcGtbD+BT2IpDqbCzCHr++YwH/eK2MWu
         iWtd+GYB7OaWwre5umwW+fYapY3SOv+6TOyHZGCfhsOqX0PHD+c01DIwqzLYwTzKGUpx
         2XF8+4Wi5P5bMRbaE73s6xYWyHVPLLJZR6CF8Q4VmzkTPuY9XYrUtAS1GBcchmVhqxku
         YNez8q6U+ocB/5XAFn8V6hb9cXPuJyuC1MfqG3hIN86V4K3YzWf/ucvKoj6d32S/beev
         2Rpn37+nKKjL893jT6PcuDhmOxJUjvG9PaHfZgkZgd8aOiqCRB1sOElwLWHvJrpfEsnS
         0evg==
X-Forwarded-Encrypted: i=1; AL+hErG2YBXXuClIE3N1dr+G5+F/piWojWhfI+Gor0jQgzs7c0jpD//14VfGR8jJNcguCjq9uqliR7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwluNACoN8ZLKEBOXTd1zDP5lqL7QY3gvajtCG49A/L0qLzBeQ
	BPMznIZkvLsN+6EGFJJRNouKHvQPefvv+9j5yxrL6PCphMu8Y3DeQBSKduJhh98MSYkw7xkR/cN
	qhyPAnKg8fA==
X-Received: from qknsn3.prod.google.com ([2002:a05:620a:9483:b0:94c:ac8d:6073])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:8f82:b0:956:30f6:818e
 with SMTP id af79cd13be357-95630f681f1mr3263880185a.10.1798658396581; Wed, 30
 Dec 2026 11:19:56 -0800 (PST)
Date: Wed, 30 Dec 2026 14:19:56 -0500
In-Reply-To: <20261225103914.2552772-1-shawnq1@163.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261225103914.2552772-1-shawnq1@163.com>
Message-ID: <willemb.35e1095506d1@google.com>
Subject: Re: [PATCH net v4 0/2] net: bound IPv6 checksum extension-header walks
From: Willem de Bruijn <willemb@google.com>
To: Shawn Shao <shawnq1@163.com>, netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com, xuanqiang.luo@linux.dev, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, xen-devel@lists.xenproject.org, daniel@iogearbox.net, 
	idosch@nvidia.com, justin.iurman@gmail.com, almasrymina@google.com
Content-Type: text/plain; charset="utf-8"

Shawn Shao wrote:
> Bound skb_checksum_setup_ipv6() to IP6_MAX_EXT_HDRS_CNT and cover the
> boundary with KUnit. Patch 1 keeps the done check in the bottom-of-loop
> guard, so a packet with no extension headers does not increment the count.
> Patch 2 removes the CONFIG_IPV6 guards and checks that a long nonlinear skb
> is rejected without being fully linearized.
> 
> The long test uses a 65,534-byte Ethernet frame: 14 bytes of Ethernet header,
> 40 bytes of IPv6 header, 8,184 eight-byte extension headers, and an 8-byte UDP
> header. The checksum helper sees the network-layer skb after Ethernet
> processing.
> 
> Tested: UML net_core KUnit passed all 33 tests, including the exact-limit,
> one-over-limit, and long-nonlinear cases.
> 

The patches somehow were not in the same mail thread as this cover letter.

No worries, but for next time.

I applied the fix on its own.

The selftest I think needs a respin. Will respond to that directly with
some points.
