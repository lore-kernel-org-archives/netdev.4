Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798413311;
	b=hUAyaoDYj8jkegmH3T5YKvwd56t1v4fnfvULo1B+nFpP6wlk8TTtGN0A2JDCqjLgTbuo
	 kqH4CnjRtD3lw9z/vVAErgEE044pDbDUSc71QCiJbH+3n2zqwtDvYFHUDn9aCcsnsCq6n
	 2aKhzJgNdgAzmofrwB9SsrBbJlC8BnWiUWyULDOYb0pxQRKVlHiOjNWJE1V8ZRkNFf0LA
	 gOE7eW+sPLuOQJy+wee0AKs35jxyXVxxOoZRZLxKh8IBl2spru0kDu3DPyHpmSSLbdsny
	 CoGkPDliuGLA+4vKesKxuCjKSODQ2spZ9Vv2C4d1EDCSwjlwCb2DSL65msxj4uj9RGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xsqWintYFpZYw+4FKKz6fuzCtgI5tRNs+AaKdyVj/Qc=;
	b=sY3bMNu9ejUVHwSbkFEiOs0BAAAKGyyo/S5/I5EYOSHGsQ+8LJ2gqAo8XaUM61fd2TET
	 iklYz9n1eSQRdiZuoIWxF/+MISJqPEhxuSpLTSbXjCI07+HgNIF+BMomgQVuXvTbsSxim
	 L3Im/rL3vFUjklncGZpS9u7HpYY3ZfA1WemaB2uslnluBFuZrjhRVDbF0sC2THqs4XD/h
	 hfhQjvkT+pH7HCopF9yMT4v+dir0qycKHrLsadU8+solfkIRsCKRw4akqPMcBMpmeLiVV
	 hyUPUxKDyp1Ptm54qQgXpkCJeCPcOaPr4HHkpfE8GyiPHGmjZQmnFYSqxDBidUZIByg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="etUY/lKJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E5E606A32C
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E5E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=etUY/lKJ
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c3a4fd24eeso31437191fa.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 15:15:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798413309; cv=none;
        d=google.com; s=arc-20260327;
        b=Y4KKJLEuCddjy+kv4Cw5WJimeTNnI1WJ/pJ7UG4/FAfDvBrbd7JpK+y8CaElONyOXL
         jFJVVDigjNlz+w/HELEXCTZHdCgS86CZB/NPIl3GP+4a7iWe5poNAZjxTxaL/SdFJWEf
         fBiMLjCjm/ROg20oVUUloiINQ69w3QlksjgRx94GRhywYUB/xo55vGkT91zbSvQjgFJL
         P/stJdXmqhbj+hJ8WdM1xWv7lkXtGRTmC6EzeChUh5mCOLhM4blRJX+49li2+jVFrToQ
         gK1Nd5/aAUVwJh8Mus1sTzF71IIZqEnQWtZcbmf+ynJCeciZKOEigCtTihulZ90vmXOO
         skjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xsqWintYFpZYw+4FKKz6fuzCtgI5tRNs+AaKdyVj/Qc=;
        fh=brB2pBAQ5tOn0yPzalHBAIoujf6U4qkTkFTiz8tcvpM=;
        b=clorLRbN+18rYjQPfdo5w+AWnHr8mo+PRR+lAEGH3fe9opNUubtJeUtSwtY+PGC7xt
         acmYhooBKH4m4gqWJx5X5jTSDNOBe/zo5RBhWdRnq+ihRaapF5UCFLVIlUD+GeASIihQ
         XDNl9ppxBzBnoYBVi8ivftI47L0ypT7MXTKz4sJu6wPAiw1AlBcgiqKusqPDH5wuWjTC
         fh0htqO1dn8mza9cA291XHQjB9mhmuhf6j5y0y5LrwrAIfUNz8agx3JZnupMb8qw/2Xs
         xt/JQGXTYyhhKIF8wP9OsrmTiwN5HgiFsPRw4c7vLlGx045CmMzRDgFA/5cP43HStauL
         TBTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798413309; x=1799018109; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsqWintYFpZYw+4FKKz6fuzCtgI5tRNs+AaKdyVj/Qc=;
        b=etUY/lKJPf2/gTf2PaDDGxf/yn2QQlQDJWI2Z4FWRWZQbQ/XDKg17FiwJgSByTH6zT
         UOBye7WeMcpGX0q2GnErzbHzSKKmW8v7tXhlx+p+xgDlYdZp79yXuxfyJhqL74lBwCZ3
         7UQH0NWiJC7/V4fF8EhRJtQpkA+/OxlBqVRUs44G3yX/pqyTOd2P1cos954PwflX6HS0
         2fFotKLNa5G4HrcfTlUxAiNDw5AgOokGh7yaFPPothl9KvOwyXYWVQj+IZ2psu8DVV3R
         ffqGC4EusJrMV6npDfRFJgY2jHuVf6o+/mOxuHLv0NRliOd2+5LcTkDTw1IKqBtSmpL/
         ANsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798413309; x=1799018109;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xsqWintYFpZYw+4FKKz6fuzCtgI5tRNs+AaKdyVj/Qc=;
        b=FwA0p1Fwl2rzpT4IWImpJqZaMfx4Vono2lB3gxed6pzw0jJyCz55RA38Ni0zDD5RAB
         nDXABVD/maGcI3XmlL76ye4tBa0r+mFNZVq0Ht6bohKhlYC7YDu1YfLy5uG4PPOlTU73
         cJ2qmHaTW/EBJU9vy2nLPlIi8YoL/Y3wbNZ2YbBX44Om94AUNGv969Bwysv1IKbKTOc3
         gge2VkGatykZj9IUEG/4p45I2prajCyiDqwXjaFqjL0NZdpSCTRIEM8pMzx5HQwvXYgD
         UQyimd61zICfaUqR4JtcbYStjS0wXtKwLPrFHwFlHNoOMDvYW1y9z2EalROpqwmwowkJ
         GdFQ==
X-Forwarded-Encrypted: i=1; AL+hErHA9+PflwROTiU8QxcaLIe5qwa5fpbrg2WfNOpXJgaLold3LV/F6Bk+IkkfNsPbPfncTxarTdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZsl89HVQX94ljckBav+WJ8MVQiEcZXlPMYAQoL4E9JA8XwZCW
	SLarVyAAFD3BMlrSKxdxRbwu4qgQoYeqcZrJbZXd2nzRs5JWJv3J2pdvzRvdUD2TxkmzJbk7CLO
	KmTuwm8R+/wuOZCF0C+OEiviHu3aJsLcN6R9M
X-Gm-Gg: AZFdTZeuY5sjpF99mfifrEe9paClGI4pj/mB3gkZyLjx9EztzOuzzIY3yErWtlzeFmn
	/am4ea/OAYQ+MyFxWyU0UVqXOmEG8znWljTv0igRPXoj4X9pWG2HsSUWKlfCkEeEc6FV+bpLvrv
	RiuE6mmBVAhbAWzS8d14m+y5Blw/we1oxF3bIL8Y+JjgS2hRmqH/mICr5hWd2+qo0mF3M8XJsoi
	dyqTMmhg3LxQiJ866RHQEz10nkCSF25u0fdJ7uITOG+FRfMGiE+TPw8oJsMWoXQnhomITPpOyOs
	DowVYhKVF1ZBfd1VAItqqaOVu0dGiPa6qo2+cQXFXgD3/VPzRscOrAwsVMBu9JeO0aZcqsfiwID
	0R3z4ZxiYhDClGrbVgMEH1TeH/iQ2mBBGN/KdBlsUo2qB92scnjt9imWJF9BHgui9muwTQGOccL
	rTTq8DXyBkYxG48iEw1NsZ+lsAa79lxXVEZo4Ekea4lwY7+gLpSbyJhLt+FMeAyzH2JcV6avEF
X-Received: by 2002:a2e:9a10:0:b0:3b0:298d:3b56 with SMTP id
 38308e7fff4ca-3c25413f2bemr38805401fa.18.1798413308627; Sun, 27 Dec 2026
 15:15:08 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <276f2d4-ee8f-83ab-b10-b568535c48a@inria.fr>
In-Reply-To: <276f2d4-ee8f-83ab-b10-b568535c48a@inria.fr>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sun, 27 Dec 2026 15:14:57 -0800
X-Gm-Features: Aa3M54rWI1n_r5Lurg-9C1RbfnH-KPLZTfkZZOgZI48WJtOEKiIVbhc-JWRm46g
Message-ID: <CAOQiBWMxNbA9oqUpbs3Z9TsonVwQ88PLg77Q2O6bKfps_4cA8w@mail.gmail.com>
Subject: Re: [net:main 91/117] drivers/ptp/ptp_chardev.c:27:1-20:
 ptp_extts_enable() asserts &ptp->pincfg_mux is held but lacks
 __must_hold(&ptp->pincfg_mux) or __must_hold_shared(&ptp->pincfg_mux); check
 prototype (fwd)
To: Julia Lawall <julia.lawall@inria.fr>
Cc: Jakub Kicinski <kuba@kernel.org>, James Clark <jjc@jclark.com>, 
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, netdev@vger.kernel.org, 
	oe-kbuild-all@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 27, 2026, Julia Lawall wrote:
> Using __must_hold causes clang to check the call sites.

Thanks, Julia. Clang 23 confirmed that annotating ptp_extts_enable()
also requires passing the lock contract through ptp_disable_pinfunc()
and ptp_set_pinfunc(). The caller paths already take pincfg_mux, so
the follow-up leaves runtime locking and the lockdep assertion alone.

The PTP core objects built cleanly with context analysis enabled on
net at 38541e187605. Compile-only controls that omitted the lock were
rejected at all five entry points: sysfs and ioctl for EXTTS and pin
configuration, plus event teardown.

GCC 13.3 also built the three PTP objects with warnings treated as
errors, and 100 modeled teardown and shared-PPS runs passed. No
physical hardware was tested.

The separate PTP core patch is now posted, with both Reported-by
tags and links to the reports:
https://lore.kernel.org/r/20261227-ptp-extts-lock-annotation-ahmadexp@gmail.com/

Thanks,
Ahmad
