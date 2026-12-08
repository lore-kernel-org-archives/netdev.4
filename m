Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751663;
	b=5sKO/zC5Ay1+yxY+kIeZoC665qy8bNfFmZJUEHm5JOfw7esLEHVAXClZXyHtPAq/t8t+
	 eixqLE+Qkh/LrgjjQutQ4MyUDOC+PJSzWaPVCgi8llIxeO2NBKT4YsFcNSsLA0ghmJ9Ar
	 fRiFZNP25bx8d6ByucacqiwVrECmlY2lLQlnGNXJWaPLJz+xen+bUJpaq6Mb4oxdCdbm7
	 428AVwKYH48kEyG0aMuGFwv1k/zlvRC+xYoN38UJsw6tyN+vBFwog/MKcy4QMI2tqMI/J
	 0hSXb4sBMsdV/UZ/u2y6awzLT3sGqG2iAVM6NbP09YVdXNdTfWOiHtD1vQIcqTIy6lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mMpFNRBY52EtJH2gMUb1+uxUW+0TTZ04MiX8KvCHks4=;
	b=T5IVF0IiHuu+9SO4YMAFU+EDN+8dNJ4rrYsXsOpZtTKOO5gZm/RGA1rmP9QifobcpHy0
	 xRZh+JXUbMSA0ysEHHuB4H5lBn6KYUwX3kQHkeO/hH78cuCjtz6Yik2ywInAij4SVeanL
	 0BX1FpDry7EFF74TJXm1CqZWgU51r6qxjrWu3DPo/hCbQ4DNxTsPBlMLp09J8E2rcxUlL
	 jVSRFx1FHSAGy0J1aCfHIyun393rPRn4GGV8AxX0NtJWWL/cwiRdDYTc5fZv4QtvZiIPu
	 zSE8QTpcLL9iY4FHPNwjYC4lvoyjGk2BFo7Gbb1lA2v+1Jn8Vjz4ehRInh1VfADeY8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K43mk0RB;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A05606A339
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A05606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K43mk0RB
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so25233b3a.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 09:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796751662; x=1797356462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mMpFNRBY52EtJH2gMUb1+uxUW+0TTZ04MiX8KvCHks4=;
        b=K43mk0RBYzh90TepH2j5n6MiJ+hYjm0VvXGTmPecOhFufAM+BeWjicu7eyUvIF1p72
         k55DCcLos7LB7mHJTLDEpDtdZRtnDes2GpEfS4RgIfdS7CN8F9Ahb+LrZUau38e5MjS0
         URWTpg4+vqj6WXWvTZ/PLb4Dh9pg+StmtRexC0ch0Fr6KtD3PVOzB6q2XPJKtzlreHf6
         GaeX2hui2v5RFql5Y9wQPQIcn7xC9BvAAZ2ay2frzJ8p53HzoexYBf99CP1wqeW9LdDz
         02KeQdPUNMkSKpIIBULiLsEamrhu8YjYtYSVHGgFRF0b8h2ccV4QliK6mNr7VzcbqeH2
         aYXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751662; x=1797356462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMpFNRBY52EtJH2gMUb1+uxUW+0TTZ04MiX8KvCHks4=;
        b=GOqdcdcvt3KnQ4vkKuSVVQsz4T2+JCqLeMCUd0ESQqvBq7s4iSqIL6gxW4H2vBKtXk
         RHFuBvzHF0E1HHUrcCafr64/YtH1pZYdfvTP9kCZQnBlbKdFPuS6IZXnpshkyJ2Jf/6/
         v/wOpZi1OumHwf0BDGlwh/dzeu6q0heIcQPikYAWJAw848+IZrr+218XATu03R2wIxlY
         gDPUdNCkAFmkYXRMwNlViZo0xtNjbC71bl90xWbz8Zluw0N0KhNZx4EIPfN2dnFVW4hL
         ge3q8duRlk9pEcr1fLBcbBIxEz1F8vZ97XtVw8e32yUorMlYUBynD1y6Est6J7O4MuEj
         nNmQ==
X-Gm-Message-State: AB4q+uHaS0h5h4/9XjDGcNMFh0O5epJ2ntM6pxeEaPDTFOgJjqF91jUT
	nnj/Jp5/D0uRqqQ+K1kqA6E5EnGarwxFicHf1gYbVNAIdXSgg9YpaWzFVuekFoDPl2UXMp39bTE
	xCg+M
X-Gm-Gg: AZFdTZd58fWctG7hauJFEULWb+A0W9UtadL/dNkocHIs7DvQfqSRhAPZFV4eNd7CPD6
	db1hKltWoc0rrjatSTX38nldrPaIW866zO8h6zq7sur1Kh0QVq5eA+H4KWVEmpmfXtz2g4vSu8q
	N02dISYwRjgJW+hj9+sIF6pgeoYoMr0tDi+bG/R7DsGbDrBCDi4NG8W46xjk89abq1MMiiYc2bn
	wWb4R3FxBggbLRTXtNxA34j5cPnZxt+XFGCwodLAg8jcN7KUu1rV0gXf4m68Xh6OtXJwEwTSRon
	rNWbrXS+3R9I5hl0UE0sFF3EjuLC57SusT7aTlTMlih3cy20LwbUHwyC1w+Kg5cQh1QJ1/Hc8k7
	L82rkpTHrNyf1BFUyWLp/gqWqMqqsXBu8QsAc5y/cs5pv4zndzcP2wQmkOnjb3ZjEgX9npJ2v25
	RtiuB0YXkDZFoIEfU+xqrD4jFtlepSsK8Z4TYKvTc5w5T3OsjQDXQus0MlW/GCynAMQE7fFRV5q
	plgP2KeipW7RSV4dcMrBbpCwlfCUFAgLk8L4UIO7GLfAND1IFaP2pOJ6t6Y2u/3roG9/xEDL9HJ
	jEUjBsgQgdfXJwdgoiCvUuY+fdXJeZ0fLYPI1VxgmkqClcMlWvHMNK/H9kU6SOoeUTsbhQ==
X-Received: by 2002:a17:90b:1a8d:b0:3b5:d94a:fdeb with SMTP id 98e67ed59e1d1-3b86f177c76mr329120a91.6.1796751662214;
        Tue, 08 Dec 2026 09:41:02 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d038bsm141231b3a.14.2026.12.08.09.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:41:01 -0800 (PST)
Date: Tue, 8 Dec 2026 09:40:23 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>, Jamal Hadi
 Salim <jhs@mojatatu.com>, Eric Dumazet <edumazet@kernel.org>, Odin Ugedal
 <odin@uged.al>
Subject: Re: [PATCH iproute2 3/5] lib: test for overflow before converting a
 rate or size
Message-ID: <20261208094023.071e4616@phoenix.local>
In-Reply-To: <20261203064014.2272012-4-dave.seddon.ca@gmail.com>
References: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
	<20261203064014.2272012-4-dave.seddon.ca@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  2 Dec 2026 22:40:12 -0800
Dave Seddon <dave.seddon.ca@gmail.com> wrote:

> get_rate() and get_size64() convert the value to an integer and then
> test whether it survived. Converting a double that is out of range is
> undefined: on arm64 it saturates, so get_size64() accepts a size of
> 2^64 and returns UINT64_MAX. Test before converting, as get_rate64()
> now does. Built with -fsanitize=float-cast-overflow,
> 
>   # tc qdisc add dev lo root tbf rate 1mbit burst 1e30 limit 10k
> 
> reports the conversion in get_size64().
> 
> Fixes: a303853e844c ("get_rate: detect 32bit overflows")
> Fixes: e07c57e94e27 ("tc_util: detect overflow in get_size")
> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
> ---
 The old check already rejects NaN and overflow on x86; the only miss is exactly 2^64 on arm64. Fixes: tag is a stretch
