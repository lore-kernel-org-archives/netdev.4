Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930957;
	b=eWNMnFRvYYok1MA+XxN+VaFjn8HH2a/tgR9SZHyg3YEVzKYT69Uu7jnhlQquW9JvGQKC
	 /svZhvuaWjrjOO5VlCgEkDuqaCWeeI+LWh+iMMB0Yt8bdmkPQLQoTKa/buH8m6bgRgYRN
	 OZaLFhVgHH/Uc+WbYaJDqZoqEP/RaGgwFm7HmGcDGCw6jGJdqvG8oRjY+wGkA0qCoFyK7
	 yoVDx3eSJfcqFBisLsXnH35IOghVrLHulR9nXyH920zF9IgRV+gP0VvXhUed9bbMInMfM
	 UOUeSdVXOODndfElQ+mTRI2Z5I06xmd7EYEfee0ShZe2yjIkkDtCZ5tq5npTKarujqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mkM8rvl+ftkRlMmwtPAQ7IeNzjKVZIusJG5RaHZbD90=;
	b=ueUvufh3PtGZHsshLsg2A8gmW9q9jbkEdpmrNBrB4ssMPP5lpT09yE5Aln/gVm6ujkZz
	 9+ku5gS3Y7r8zbuzXtsDE9aejoBxHu2sbF5nnXtLswvUwz4mlNz9O0Vzg/JPX6DdNkYFP
	 5qJjR6ti5eMX11CWDvc0P9PaGSQbgzQjRgUW+FMxoFgS28qoYxR0JHsIXLc1x0G6EG5OP
	 zjx+Ydy6pt8nW9HrKPExPEyqmbTOq062ouyEPvbKH+rAsmSleHhg0FzBWaqkRiLlhzGcW
	 g8qNCf0CewdrN5gWuJXNmjGAfex5UNpYbTmX1CPIlpHc3OGfDQpuPFpk4NiTpDbBkpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZKHDD9Wj;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D807606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D807606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZKHDD9Wj
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b2d1eb484aso529321b6e.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797930956; x=1798535756; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mkM8rvl+ftkRlMmwtPAQ7IeNzjKVZIusJG5RaHZbD90=;
        b=ZKHDD9Wj5yndgh+YANg7hhECplYBEBNSw0HwhcPAegvRdDukOdqVHWYqsSdSObsj9i
         1+bqcjmy1IrwnXp0fX1/sABD4+qlft4nCnRH1BedERJEgsDzL3dfp8/QQR/bcduU83FI
         jCUCcptcSthYpxGBPlaMJeuFwJlP+0crv8PTtvuFixyK1YSl9xBRFgfqmwb32Sw68QxQ
         /kdojuwb3g3ZDHpdINWEIkN8rnsIK+9b+jN3ik0il8WbImhRUd5Sw5nB2MADb7xFVgQ0
         SPV9myzhzt1uChhrPRdXWdjRcaqaKivPBPVJhTUOemVi6UcTkSFU01N3hn808zoY9C6y
         lMXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930956; x=1798535756;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mkM8rvl+ftkRlMmwtPAQ7IeNzjKVZIusJG5RaHZbD90=;
        b=ua+I0UK9LmHPShh/67ULn9ZyJCwvVFfSDUGG5L+P94ieR9UMMZz/oHZKkxT6iBMd7O
         FOSsEUKpHooY/+LdHWFNEKviB/RmLBE7fu9W8nuxEeOp5n0Y0zg0IifxTzAL/cnArPxp
         xRpyMXtCS1j9RWfoMxXi6UZiNu1+mSoGrKx/0mlFoT+bfbRf7qx3+Ca1JE9RUDKu8XQU
         gOmA7VlfK4eixS+7pUN8p6uOFjaI6RuEPOuaqzIv1dQnR+Kxc8iSl1M7ecBXHiyzw993
         AhziY9Q+BXofAbuOo6Qv4dY75+6wKZoUhCvCk2gcII2eCnR4qGI45GUfZq2/+srI/9p5
         S5+A==
X-Gm-Message-State: AB4q+uH1U1CAiq3am6xBn4Z/imT7wWi2Dq6ysVlBVT8SrcvTcdwYFtog
	ZauimXUb70zt+Bqdw4NQ5I2vg3SthOPJtOTfnnObPBChjacXnKsBsXKfL0QRnems+B7iXevu5k8
	SjEf0bDtw5C2hUY745Q==
X-Received: from jabay34.prod.google.com ([2002:a05:6638:4122:b0:624:e10c:c439])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2f18:b0:54f:c850:fa53 with SMTP id 5614622812f47-5899d7afa7emr1285781b6e.17.1797930955918;
 Tue, 22 Dec 2026 01:15:55 -0800 (PST)
Date: Tue, 22 Dec 2026 09:15:51 +0000
In-Reply-To: <179772738464.3147.14700195299737192752@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217063105.1117356-3-starchang@google.com> <179772738464.3147.14700195299737192752@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222091552.3736021-1-starchang@google.com>
Subject: Re: [PATCH net-next v9 2/2] selftests: net: Add arp_no_learn_l2_multicast
 test
From: Star Chang <starchang@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	dsahern@kernel.org, idosch@nvidia.com, andrew+netdev@lunn.ch, ja@ssi.bg, 
	donald.hunter@gmail.com, corbet@lwn.net, rdunlap@infradead.org, 
	skhan@linuxfoundation.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	starchang@google.com
Content-Type: text/plain; charset="UTF-8"

Thanks for the review. All three points are valid; v10 will address them
once net-next reopens for v7.6:

2/2 [Medium]: Agreed. v10 drops the arping dependency and uses a small
Python AF_PACKET helper instead, avoiding the iputils vs. Thomas Habets'
arping incompatibilities and checking send failures directly.

2/2 [Low]: v10 extends the selftest to cover L2 multicast frames
(PACKET_MULTICAST), conf/all (IN_DEV_ORCONF), IN_DEV_FORWARD + proxy_arp,
and pending INCOMPLETE entry resolution by broadcast vs. unicast
replies.

1/2 [Low]: v10 clarifies in Documentation/networking/ip-sysctl.rst that
the knob protects IPv4 (ARP) neighbour entries and does not cover IPv6
neighbour discovery (such as multicast Neighbor Solicitation with SLLAO).

pw-bot: cr
