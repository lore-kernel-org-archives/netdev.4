Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261879;
	b=R8cFZ+4Am4+nlc5BdtUdzgyPzy6dqOmtHW1QNrye9bQxCmhQDh+06rgAhwefms2ygqJv
	 aaTNu465eMReMD+9ffH2SOB3xoEw7/1akTDu+CtpjjAJrIdpUNOa9HIIFmqMCFGDmtBdR
	 HAVXNrHXjTr1rbBrXPNSrsn8+OdVX/rWmHbMYqsoNQ1blcemrEWMe1krK+yWMxshZ8nmg
	 3ne0KQlxTDyVQSCoSwM24ttsNPrDtuwt69yoCZHK/HQmmbnBLSMMhWTYhjpV4pNMED8dz
	 K3HLkHsCPjzrYsktzGyqVxD4fAP+eLSrZNUIpa7V5aTC/wRFGrOGuAHByvev298UA/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=VeXPNGnq6lfVpd+raiwVUxErdw99MQcnXI4mnhhV6+4=;
	b=5oZfJ4XOz1Mw3UQOOzLd2xYCkRZl6g41+C433YZQkwxo09HBdQjJdxJ6/ojvgG+lC2NW
	 zbt+jr140SmRjSNxVks9Sdn2zRk22OM+X1rFNMkQ7Voj9i9eNg/a6GSbvqLEL49n3ZmKZ
	 i1D/nJSDC5hcyuKVWDnc2ejXIIANVkAZL4oElFRoytS5pdms9p0A4yqQVb8CClUb7EgVY
	 /gsaowf9EalO1Rjs1LaBf1+bl8M7YsgKLiL3IK8Z93CEsLdqXnRG/LMV31Rk+K27+L3PI
	 gARcJZBi4KrREbzYg6nhFP+yFDBhKTcYIYpyCDFT05Blai1K/wIpRI12MJHuIpKbAGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9n+WA3U;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEBC606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 01:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CEBC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9n+WA3U
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a06e79e152so6677504b3a.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 17:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261879; x=1796866679; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VeXPNGnq6lfVpd+raiwVUxErdw99MQcnXI4mnhhV6+4=;
        b=L9n+WA3U+mCDaomtTzvKnGuw4CtYJDLHDlY0A4Iqp6v+E0MaTbD4C3iq57SFOo+Nkr
         C6YVKd1rxs+KH/ouGjixFY2SnqyJcKsbVlIdCoyx4oOxXqZPXVviFJe3ZOw4jDb5JEmJ
         fChecvFMXiK57Vfc5uLcISueMELOdFVRfaaYaiXAdC2POU00prqci92bS8xXmUJl8cWA
         DFv4I6jmEP87ahoD5S8RVQa3ghXAKWAyWjbOUvoKsuVUgB1Np4aw/r8nOPiYy7leFV8Q
         Qw6fUoIVnTRp6M8H9ghqcsy7g2GnUpo9u9jyFIC987om8fiM1X9SNSVeD6IiK+UEYTnR
         lkWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261879; x=1796866679;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VeXPNGnq6lfVpd+raiwVUxErdw99MQcnXI4mnhhV6+4=;
        b=agveZNn56aYtO/YMrzfmd5vmDoHghypcjYcI53cErFTEdqkyDwhbhPCFHMMf+rrnnA
         9ZlKwjesgIfYvjh25zSvOelhpt/NJN5nt73wo4BjKE3/z+nHkF3gBgoNbLN9WLaoV2Lw
         ehBiDZLMrTkg0ArdkkkWaRIc6qNSF5aQl65i+bM33jQFQJ+P5MhrC3Bpr8f81IoS5etV
         Kqo3WNnlezMV/RCsAEld33Oz0H+TQpNh+xj3L6gLUVjNYL4fzgYYA53E1zg46pa6di46
         O45CA71dqmDaesIMbaLyqsJkDnJyAmk14u1Azn6ZqiomPAiuW2vDG4q0ipM+T5/4YBwj
         cLHg==
X-Forwarded-Encrypted: i=1; AL+hErE2b6p+vflC9TuYctajhSH+HjNRDwZ5qs24yOdKpj7P7VR14A8viKodavrcsknLQsl7UkN++W0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+A3IjLHA0m3XhitLA4iTZiBYrvhzH2OOEEnBClYZ4VmtaoBf1k
	LLDyM7eN4FGt2IOhDl+DquOnNi/smkSOxQ1rClVR45eQ0hs1snDNOHKI
X-Gm-Gg: AZFdTZdj8cLPlYxmbEkGaAT7ZrYZc4hIXIMiwDoj8egUnDIym4GTZtYTbLA16wL3AfK
	7k9k6PqZJNtNM7S6PRw73YdueSxsdxYwqdCw5mdFLEHhGLqsoFm96Tq4I1yadVX24kFJ4mDX1e8
	eQJg4wYoairzkEG7B4DkjVci0WlNQYT57mcQLPNR/V/JX2HHjfDnFfHSDlrZwhEo7FvKBHTMZFj
	TyZhg5BxK0PGYSEd9KUU6OZumSGoO3nsYmKGVJsSTRW+UAYNiijhxIpmqKl0NVFPa5mkgQqTMp8
	FZ4n2fLYjjYMF6QoCVgKzAT3+eyc2WpAFpKs4//VY18bfd33Aw9ZZVbdx44mV+Vt6PxPz0rMFo0
	ykKN6tAxPlWRflnjHPOJF3pDcjZzyUbfMpjU5kHb6Ko78qkYYWIMuPlnbzSR0StK+zN8Q5V3Wpc
	4eHdNTO3YYD9NhTLnI0sZm8lt0zF6aNjeAYDy8kR/iK52GMhCPxRZV/dop05doBz3K3qvJXKQpA
	PekAlqw4P1UXm/MWjDhNHrZH9c0DhI3C+i/9t7UAiuGBqG7+ujrrT2fMW2Is+bRh17XEWARUetp
	/2eBJTgm5ZVxUq1+VZ7Ur767phgadRg2aB31Cj36grewGFfW6Y/ptaw136mclNsrM+c+Na7PsRb
	uuE2x4sZnTVihxPRzB9kudOwfrwF3/DDS8F6o28jptt3Z8IMxnn5IvTA=
X-Received: by 2002:a05:6a00:1707:b0:8a0:4807:456b with SMTP id d2e1a72fcca58-8c87ca52038mr36786940b3a.37.1796261878796;
        Wed, 02 Dec 2026 17:37:58 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e457d1sm22320299b3a.30.2026.12.02.17.37.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:37:58 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:37:57 +0000
Message-Id: <DNAPOYTT6B0G.2RZJJ80T3HFKU@gmail.com>
Cc: "Mykyta Yatsenko" <yatsenko@meta.com>, <edumazet@kernel.org>,
 <ncardwell@google.com>, <kuniyu@google.com>, <martin.lau@linux.dev>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 00/13] bpf: Embed local storage values in
 the storage object
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, <bpf@vger.kernel.org>,
 <andrii@kernel.org>, <daniel@iogearbox.net>, <kernel-team@meta.com>,
 <eddyz87@gmail.com>
In-Reply-To: <04caf16b-1f9f-4952-a0d8-889d848fe930@gmail.com>
References: <20261123-sls_f1-v2-0-76474de9b052@meta.com> <DN84Y298SZZL.3GHOLS9WYETHQ@gmail.com> <DN8A36W906WG.1BTUYRC2FIIR@gmail.com> <04caf16b-1f9f-4952-a0d8-889d848fe930@gmail.com>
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

On Wed, Dec 02, 2026 at 12:16 PM Mykyta Yatsenko <mykyta.yatsenko5@gmail.com> wrote:
> One more thing: currently prefetches are removed by clang on
> x86-64. There is a kernel patch to fix it: [0] and I opened LLVM PR [1]
>
> 0: https://lore.kernel.org/all/20261103060658.696994-1-martin.ankerl@gmail.com/
> 1: https://github.com/llvm/llvm-project/pull/248194

ouch. thanks for llvm fix. Let's keep prefetchw() in inline asm for now.
