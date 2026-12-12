Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056364;
	b=cLE0z3orGNetR1Q8Mplq9Qq5xfYHQ9LDoovZtwaI7dxnAWLIjOxTaJ7HLdnwbV+yRHOo
	 4lhk+O0y6ikXdTyHmCO60m2p+VUn3LnZ47DKw2Pw5KQ5UWVkehJbiwxqAdorFIYrZNdvf
	 jcjUh5aRFmDWjXpGq0G9HexG9KUF6mcSAO7GU8dTjXxnv5dCv6XPU0STwgI0Z55uJO670
	 y8XvKN7hZd6hxHy9+usVQAGdqPOl2Y/bpK+aTEQ3yyPQxVbBKgoO+ctP2AQOhDXm3j/WN
	 mYByiF4IObYPC0dFMUle6vzwWUl0n2AFHurMiskKUFlg42MOmMlZA3AkwWPBTWMM1Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KcfOpTA43M1BvpW76BZvWUgSEhrmAY/n+KN4C+F4eDQ=;
	b=3JN+ftIRlYl2PpvUuBjgb5iZZRX0BP80PlKp84fGgUarrd8pR5MQ3NJBTVlHIFZJpFlu
	 uGYABrmN43kr+QLVKSVVk4WFvffcS4neDPbpGfhpIu71UH1KaYQkEqas/GUD2kGojhcH5
	 cqyeZPOL4EXRZXTUyVFeCvniA7I9Q5/4LMxakYSBZltlLVJBY7QgQPdokni541DVXpSor
	 6ciFJXokSkEdtGEfj2fdD1bHe3ZD2BjNZ75qRCIYHjGYCHG4gZrcafHAWMSUYPqyK+lXy
	 A33YVBg9qxp5Pv43bAUzBT/saPGIiksMnJQs3os5XRkpUeIVyxPacLTDEdvIQuIOYcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elnyoZ2A;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A064B606A32D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 06:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A064B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elnyoZ2A
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0464dd6b6so9243565ad.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797056363; x=1797661163; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KcfOpTA43M1BvpW76BZvWUgSEhrmAY/n+KN4C+F4eDQ=;
        b=elnyoZ2AM0t6GzquHRFj/qMZogJvn1+sexcb6+q5IhwrPSCNPbShnf6Q+8YN0xGdMC
         2GS2/JkmkdziiAsCUpjex1EbVpY4EosEHQFj3plSwAX4PQqsyNobzrMA8iBz4WXPRxjs
         43tvGLCQA5/LENJkEUVkEmlEgu188K3SfnXdRWjXmlG1il4IFyrg11exMwu5fCyniJ65
         RoDes4IZAkgBX9zU/Z5FLTOsA3VuMNzTrE2GPg6C/uMqgHZiD/ZKAL6O9j48YAiwZh86
         rEk7bnYLxot+EGtbyCyIDq3DeFPTtGfaU6XF/QUaXqgQsRGeHYzCqTFQUhPmRQteFlPx
         O9hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797056363; x=1797661163;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcfOpTA43M1BvpW76BZvWUgSEhrmAY/n+KN4C+F4eDQ=;
        b=Kq8bbs719F4SiffDe5Kn4XpOPeoJpdH0X9aRX3/Ly18qf+C6iDWBOhBB1D6tKDZz4S
         KJGeb8Tgtp/IQAL/o3jPxxA5BnjlxMHJL70SC1yrXw2W2RgdvqrSffsgn2tnEcfg23v6
         QBsxR8LVytcA/AsGLXj3BFPh//rHYR4yj3H1UID/utAxH+DoqELyRDYPnE43G7A0d6ZS
         AvCmn3Ip152YcIoWx8ljSvB1Ns3pvRgnYySgh6nt0cVN9P3h8o1atEP6QXg6ki50Cj2m
         GE6D1uprQjcxXDbVYJnczqzzofx8TvgphoeW/frJLNmA0r9yZfsh8ZokJCdjJQk0qGJb
         v5xQ==
X-Forwarded-Encrypted: i=1; AL+hErFKMh9V1hI5OCq189G8QDMQQmV0WTydTNY66HLtEFF+hEIQto/Hk3zWj4gM7gkdCp7hoRKrGhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uELzbZQLDpIXq5QlHKnET//G6PEWYF44/EmOLDPerXBCAbbiJJG
	R+qsmjrLOz86K//tYb4R5NeZHDkdiGhjNlfAFvumd9w9KLtbENBoNgQh
X-Gm-Gg: AZFdTZdLLpNyDpAy0wVtWPXAtot/pR9EI+MoMfT0ek8q3wHhZkWq7yb/GGPlcDePjLH
	UOxl/lz5/i3HBLB+qR22puQlO0cMNpakf+gbnwzTX8PBjKoHgsjefWXPekdiw+4Xnk8VYp62+55
	G/HFFqqy8PdFNCYc8rEwASG1IdNpqiB/tZlDvTJIbo8Uq3Ei1mzpwKWhQA+o73rjz7UpSl2j4sq
	nBZHJ53goFAQ9w0Oeqg38lN71nF2dpwdPKCfneNqs6kbilP46W8J/jPl2QPc6mKAEq/sOAm34pj
	i0B38OciKZH0rho5R7K88W9pfOidgMjbis5IC20qNRIb3aFnZQejNDXU7W+oYNn0NcYELeVqL9T
	/G3LKSldeDPOrOknqd4++HnKv9c/mLcRswuOMBsqAt8VSdR+mKlYVboAHc2ZEMZ3tSZQa8yisVQ
	FFayWGBYMS3Vl29uHUuiLq10dUtxwHM5DOAj7ACs8wXzFHL1ghU6V6H9ptcfonQ8CpZsZYaGtft
	Ut0Z2fsc+9cHzl9GA5GSWr99B9eXiYDKTUYvw9YgdczIu89BJsGDMFRE4r2UOIl38y6NNQ8LfRF
	X5VLqjy7RgOyCq5IWA5wku/NB825Va5RZn398AXrMJoSm2Qi08569ySyWdUGJJqXnKg+1WvQJhP
	uRz5u0PfKfjGH/iixLsxYrezv
X-Received: by 2002:a17:90b:398b:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b8ba6b834dmr4291084a91.24.1797056362963;
        Fri, 11 Dec 2026 22:19:22 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa10sm6727860a91.10.2026.12.11.22.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:19:22 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Wei Fang <wei.fang@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Sat, 12 Dec 2026 14:19:10 +0800
Message-ID: <179705635065.412186.6167219179164990146@gmail.com>
In-Reply-To: <179690356036.3148.13891591782729937713@kernel.org>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com> <20261207114906.2893788-3-shunsheng1218@gmail.com> <179690356036.3148.13891591782729937713@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thanks for the review.

The stable dependency concern is valid: in v3, the prerequisite patch 1/3
still lacks Cc: stable and the dependency note in patch 2/3 is below the
"---" separator.  I will add Cc: stable to patch 1/3 and move the
dependency note into the commit message above "---" in patch 2/3 in v4.

The other v2 code points were addressed in v3
(https://lore.kernel.org/all/20261210060936.3482778-1-shunsheng1218@gmail.com/),
and a subsequent Sashiko review on v3 (<sashiko-outbox-262634@kernel.org>)
identified additional remove, WoL suspend, and FEC_TCSR polling issues.
I will address the stable tags together with those v3 fixes in v4 rather
than reposting solely for metadata.

The broader PTP-core enable/disable serialization remains outside the
scope of this series.

Thanks,
Yaohan
