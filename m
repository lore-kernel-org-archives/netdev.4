Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703865;
	b=5t74CgC2LG8dwUo0ARPUScXyxDP+OF6BbVWSEnn4tp1ehrpR9qLyvZo79wwUyp5iXDqN
	 31v8c3A3/wepNk7WkZL9HTTk+b/3FOEjjoaUyAaB+Hr5Vol9jxMMIlRIiqVHGdPglyd1W
	 kCE6+AGILZ8+6t4SL07A9FkSH3AKxJgmj/8XQ1/x72+jia82i0atglSAt7PGI0sx6Tbfp
	 L4tq+PcV+Lkv2x6tvqAgvAU34yIVJbhIrqcKcbU31RCVa0iukDC9gm+k/7kLdhcr4OCmw
	 K+Ba8I4fvw5TF00wQqm+tl4iv79eJu0HSbuBzSXzl1IaRnrGc4bcyJsAoRxdep/QpiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=TJQYG0EKmaWv6vSl7dile1D3qj9bCyAkz0NAMiF63VE=;
	b=QwRcMGwhBp9n6G3fvnLRPYsQTWpEBBTJMsuGbOYqEJNOpZU2GgHicsXBMqC8JI1Gpv/T
	 mAm132VXVdTUNdOAQIUZBRjKUeboWRnrBgZ7YaDD+BZEh0oDGssrskvXAx8CPIeL+EnTF
	 7s7tq5iwj+9EoVx6eNWaSXEUVw7v4V3M/flZ3tcLfiB5xnCFAYhMw93+x4sTUVwuEtlKV
	 BCcGMdRR+glpEo3qRCUInLJcbNFoaqYg0HkL4JqmS4S2dvU6V8EO3M6bjkrj6dZcGMpVz
	 Dkg2g2yCr2zrHTXVShfIqB43sFO4hPpN1afnr8ZcTOVW0lmOSLU2R2VPoKfmWH9gSGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2L+WYrU;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF88606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2L+WYrU
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1658007b3a.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703865; x=1797308665; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJQYG0EKmaWv6vSl7dile1D3qj9bCyAkz0NAMiF63VE=;
        b=g2L+WYrUSJABZVjtroNrPJvGSyrsK9ICkONN825S0FUbWVtL4nen2L6FDFR93ZC4K2
         51J/V9teXJZnEN78z2kjE4Ds2wl2/5zG+fxrnh1avoOOlN/Aw1Ft/s9KFzXn1a6H2XLB
         UrjVMotcK0DLyUyyWyr0/vJrJjhWsnZFwKKMrBknAOwI3gjY4PQOoZSLrpUo5P4G4LyP
         t2zpPnH7GH7eXH/vFIj4LfPtKY6SCQdVmRlfPXxNe8LDhmsR8DvShnT7+QH9MK8w9VnX
         c9E/ZdSrDKRJkwJDFw4my07CMNnNbixhXf+sfY5zCCPDjiomTz0upFwJPrxFhCgX10u0
         wbXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703865; x=1797308665;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJQYG0EKmaWv6vSl7dile1D3qj9bCyAkz0NAMiF63VE=;
        b=VCabWFJ46G/2+1/mFCLMjx9Zhb8YBhI00N6ldgIVfZQ1eKpWvkJNKU6OfUoLBIzz4H
         d0Bjtjeutcaywc8F5RZ6ozar19qCDd+s4oNJ+c/FKtVm2Qm65YuXbvXS0K1welJ0EtW0
         AsK5oeWJhNxERt/3w3OfxENwzeYrTg+PNmLEqXSWnZIDS1TSaxVbrRFVQEWsHng8/PV8
         Z+DeQBlaH4RIQsKa08HmFoWCQXTanvM5wyEZHz6jNUMogb+YGWTFFAO/QoSRHCkJ0FUT
         Bzpzs8+aLm37Y9LIfGgDxLBfz12dzHIz9H/YhjiYZS2C5pElcKrSV67BDbG+Gi2q9XJJ
         LsQA==
X-Forwarded-Encrypted: i=1; AL+hErFU23gQYFJhFS9tKvbIkwHP2AEf8dNd3+S59udYggS6girXsvDTWPzUMVIo1qEhLmtap80Y560=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+hE2ZKvY6VzhSnljHWF4uUJ+CgJ/1eYRV8GvtCMYXAZjgIxpf
	XPY5QHlYhFZh362NKgevcjzfbff34g3Mm8ns6tMkLqAoEwv8Qv6rdQ0+
X-Gm-Gg: AZFdTZfTdN2uoiAhQONEkuGL+fcoA4D93KFpZdovMH/lP9Dtlu9hNzNXALbRE+eFZEu
	X6UxpF31ZEvKs/Fq2EjuW8yRt/7CjS3PAOGlOSuni+7lCOdBYgut3NdZleZBHTSA//+lSLRq7K4
	wKS67Zi2qm9+0WgqiB8uyc6oPf9CL1dSsBP0I5QQMvchz+haZknVev25gsrUsvFFaJOZ6xZnY3f
	1CxQL2UzwKNTH+ATeUAQ4AgQI+cPt5W2B7FIR+r0xiw4SpH0E+jPKlTb2WV4KRVuUxGZFq0R8sp
	HJv3VNVrSY9L1WXaGZM92YJz3LKcZQF3dOekX+nubl/JpzNg1NSNoUczA946bUt5LDLlyCWzdY/
	pfE17Q0f2wWh9s0WOFWuv0f1g2mZ9rtWQzFAE3fvAMQRiNbKkvKOTw4d42oXhJaP7BlI3m8KCVo
	08xX1H8Ek9UYoOGFm0PxM46l1sSCsFV8B+sPBpAqMYOvQ047Cs8Np9zgk9DGrWd5z6nR6o0tmVi
	h7keaTHszdK6BmRSzhlNxvmwDMn04oX7+yOB6a92p2SvadRv/lgn0oVYWDne4XZYTOvvimcegEu
	E6m0N0F3sGAwFJamzpgLm4hlevbcBFt2plCnhWhqGzIQwtO/1IWse867/dW+Q+pmKi3R7Ufp7cX
	BjRzjTWGxA28Qi3RnXTegQb3NLLsmhr44vzs=
X-Received: by 2002:a17:90b:4c4d:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b5e067c394mr11744895a91.60.1796703864586;
        Mon, 07 Dec 2026 20:24:24 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8dfesm1987225a91.9.2026.12.07.20.24.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:24:24 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:24:23 +0000
Message-Id: <DNF2D48577GJ.F9PR4C2036BP@gmail.com>
Cc: <eddyz87@gmail.com>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>, <davem@davemloft.net>,
 <edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
 <willemb@google.com>, <horms@kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf: Restore transport_header from csum_start
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <bpf@vger.kernel.org>, <netdev@vger.kernel.org>
In-Reply-To: <20261207213431.15950-1-mason@kernel.org>
References: <20261207213431.15950-1-mason@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 01:40 PM Chris Mason <mason@kernel.org> wrote:
> GSO packets are dropped on redirect if a BPF program has removed part of
> their TCP header and put it back.

Looks like this is just a broken prog that doesn't crash the kernel,
so I don't think we need this patch.

> Two kinds of programs that work today can break.  If one removes TCP options for
> good and then adds bytes behind the IP header, its packets can be dropped.  If
> one puts the IP header back and then cuts the packet in front of the TCP header,
> bpf_skb_change_tail() returns -EINVAL.

So the patch "fixes" one odd prog, for a part of its packets, and breaks two:

  prog                                     today    with the patch
  ---------------------------------------  -------  --------------
  cut TCP header bytes, add them back      dropped  ok
  same, not CHECKSUM_PARTIAL or a tunnel   dropped  dropped
  strip TCP options, add bytes at off      ok       can be dropped
  add the IP header back, cut the tail     ok       -EINVAL

pw-bot: cr
