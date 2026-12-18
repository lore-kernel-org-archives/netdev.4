Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595416;
	b=4gc8jiA8LG6RM2by6je3B2tU6e6a0hkxj0BDf6cDjVlVJFP5XpOkqfiIqpK+TX0aevln
	 xwI7i5oHNJBZcOINjqeGILXPAlWRJiUxW45zE/om44xhmiHtGD7QtI3zC5jLpJd1UaDXb
	 ltdq4mmey41vaQ9sY9ib5Pu3lQ+dG4RdSoJPtBy0ja0mqTMf1wcQ3/HA/vQVySFN16jSu
	 8PmTecBCHTE/JoDrn8Bu6z58tdDEFWhLYdG0W2gPc11ZeenBp2j4781zHw9DaYFhJjwpy
	 Ec3qCdQcCsw88TB0NJtw0eOc4wr7u30KVkiplrjBLoflYYKor3VLa9ksdXiEIhe5svA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=pkc9teFxhmoJlVejt2/9yqx5nv68JJh+C5+TlajGeT4=;
	b=FS9pWMBSo0ZzFS00wUCnDeGDiiFdIa3P5kFszWyzcqJQF+StQuJJoUwNCbnxIsgvc3Kw
	 ij0402r+mrB/gLDE58dAUfu3NCU3tGp29Mm3391hKiVkjvOs6H+ke04LT0DCShNea8SKM
	 8lkuiQfqwpLsVmrXeHv+4HE3XAENvvMJi8v3toIi2LGItLrunyYfgEu7BLAGf+3RAfY3Q
	 4h4R0WhoCHEFir2Q4JuCLmKwn+CPGEkkOpE0su6nECEDOPsyrIFiP3c0VPR11QzfhlwG0
	 W33IW7+QeB+BuFNNMJxV81DhbvTNn1eiUbPq7QguEmGhMbmChS5CPsbFIYY5GhMyPhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=laYEw5yO;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D96606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D96606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=laYEw5yO
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so428923b3a.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797595415; x=1798200215; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pkc9teFxhmoJlVejt2/9yqx5nv68JJh+C5+TlajGeT4=;
        b=laYEw5yODAHUuDYA7Oyy1muq4WIo758K17Je1+i/uoj3bqipb7KN9pqB1mx9YYjJ+M
         UQ5t9oTAuU2Sa4t9Z369C0vTn/xWEr6DEbLxknjN+u6iU627iTpKI5I7jWrNfcwBMqgh
         4ZLN7ymjN3mZWbimsVaXjTNYBZdxsp2O8F/hvPdTuKat5E0LHHn5uSREOey5CiylXCuF
         lpN95fH8fJuy648+9uBkWXb/mMmYK164xg8OsFW/cv8YW9/h9Yz7oaf7AER6ysoH8mWt
         hWI8BIXwHG77QO2an819pd5DJipPv9g5uy/IIvYuOHRmjFaF6HYfMAsgHiqykwHdXFqW
         9Z3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595415; x=1798200215;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pkc9teFxhmoJlVejt2/9yqx5nv68JJh+C5+TlajGeT4=;
        b=zplKtK0JOyT32NELIRXnpVBDcKlbslIXT6e2RDUnD+hV3tDYSMfjQOjNRxfTgakOcU
         vbnXcPCBpINpkcsMMqIiAPhitsOSDwV5heQkbGKVYLdxA4E3gddipVQ01Q5K97AimoTR
         gWPt1Prkv4ANJCvfrLlTefQzybFC1NBVydDlTDDIqkGoS0oOESgUmZa4agGlMeMbxWyr
         lQDlnMApuioIcyklxEQfxqBSMrRL04aKToLOA4yiBojxntzXPIGIyaaQcgrwjZsM1c3U
         iUGZIXF3NQVipzb67h/TMEMh9yIx6G6B7mlmWLGXFC0cHTonQmqWwtwLynE3EYVPILzD
         ggdA==
X-Forwarded-Encrypted: i=1; AL+hErH9F6wSaXM3BF71svaj9PHKEkJWxUgrqfzx4pFd3U2QaAMluMSQ7AS//ahCaO4luwx1BZrChc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAh8oyQtJe1Mc1hvFzUCwUk+jaw5h55fzV2KggtAFZrSjqxkto
	UuvRyMSGGwbCXu1TDlOkrMhpSHx7rSyy/2KoIawUCHMy4/ljxijHfKFKVpvyZh3k+Oxl5v32Kwc
	OKgNxCA==
X-Received: from pfbhr18-n2.prod.google.com ([2002:a05:6a00:6b92:20b0:8dc:c8f6:c5b4])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:929e:b0:8e2:e23e:7031
 with SMTP id d2e1a72fcca58-8f21112e17bmr4416573b3a.12.1797595414928; Fri, 18
 Dec 2026 04:03:34 -0800 (PST)
Date: Fri, 18 Dec 2026 21:03:33 +0900
In-Reply-To: <20261216120404.199298-3-edumazet@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216120404.199298-1-edumazet@kernel.org> <20261216120404.199298-3-edumazet@kernel.org>
Message-ID: <ayUhDBh9X0QtFB1e@google.com>
Subject: Re: [PATCH net 2/2] selftests: net: packetdrill: check
 sk_forward_alloc after ooo replace
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Neal Cardwell <ncardwell@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, 16 Dec 2026 13:04:04 +0100, Eric Dumazet wrote:
> Add a packetdrill test for the issue fixed in the previous patch
> ("tcp: do not let tcp_data_queue_ofo() drive sk_forward_alloc negative").
> 
> A small skb is placed in the out of order queue, then a bigger skb
> covering it is received. This is done twice, to exercise both places
> where tcp_data_queue_ofo() frees covered skbs: the replacement of an skb
> with the same starting sequence, and the removal of following skbs.
> 
> SK_MEMINFO_FWD_ALLOC is checked after each step, and again after
> the holes are filled and all data has been read.
> 
> The test passes on a kernel with the fix, and fails without it:
> 
> tcp_ooo_replace_fwd_alloc.pkt:32: error in Python code
>     assert 0 <= SK_MEMINFO_FWD_ALLOC < 2**31, SK_MEMINFO_FWD_ALLOC
> AssertionError: 4294946560
> 
> Signed-off-by: Eric Dumazet <edumazet@kernel.org>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
