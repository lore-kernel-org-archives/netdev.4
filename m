Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796974042;
	b=rHjMDtxwQhuewztUYnz3LYCvk6sfCpXMudypTEfY5+8hOXmXqe1EzQF/+jPU4tD3BxMr
	 Q5k3uNV172Yzs+KX0B+QWBJ0fDDt8ElgtxKKyYdTgRdyTG5nG6htD51gttOvVXxYxQm3d
	 eR6cixneEvpArRVxKGNRXnhAR53OD8ctKSKUN7npQ6fiXsTn3BSZBfF4SW8DMyBqo5+/v
	 NJdyTihh4AZsHpj8/TI3CEFRVkQwkkTZNzkB8EspYgTU0siLbOQF20wx6SboPfMR78U7v
	 huXdX/pCPGGYGorn0BteC9SsPKb6OmiCkOVMJFf98iLFQWPogSv998k3XhmjQTscU+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=ZzG2VJY9azR1IG7LnQKaflmxWfqW+RFrTSs3p1jFZ1w=;
	b=0BfsSh2iTEhvxJJE+ytZmmtMH3Max2FhHf9hELxhLDL3u8usNbuJ/3CbPxWm5LS+e+UD
	 1179Uxp4KjmoWv8afjY7jub4mR8d2oQFgquqT5qsTVIpHYUfQmrJqQj0OCwSV0gYoVXzi
	 ySqJ9JTmZ2L8nLkS3dI8XnlK1jfVsrKsXEQlX4/74lw0SyAt8+K9ZoaZnW6/Hdov3W9Z7
	 lc0PrP0UWFdfl15Y8H+TlLIMFKK/KWXbkulHFqpSkCXqjFEiXgY92g2xKzO+xi9QVTpA+
	 BMAZKdPj5efpeJEZ5tzJN8nMKOZll5O+KGNC58jYW0tQsoWiQrWB3y77CYUHhqmrmUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AV3hZKYs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A069D606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A069D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AV3hZKYs
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-57e468d51b1so229426b6e.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:27:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796974040; cv=none;
        d=google.com; s=arc-20260327;
        b=mckN33/8HQuA6SK44TX1o4QdiBJ/x/fIyQnUxl3cu8pV8Rop58FIJIBi7rsouiSCqA
         jFDaArDmgnmgYCaa50WVN36GIZtDE433dnPUYeewvnyDUGq8/EVjKFLpP3lo+yd7gGXU
         +ABWwqWT3j8j6MktuBIIEVtKF8lan7K1YfPTpMtE6TdhWOVHZCG0vIUsIz+s+EOhbn0y
         BTlN8LyQjOaTqeNYskF3QKVYnBYGjsWQWsNMhDdaNrBExFBmP2IfKY0MHhcJui+HsVaW
         7wbFE2MbuOCmjUvJdag8B4X8VFmO3JmPIsrOtD7MPyUXl6nAuUjOlJQeXWH6owcwbnIJ
         g71g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=ZzG2VJY9azR1IG7LnQKaflmxWfqW+RFrTSs3p1jFZ1w=;
        fh=cHi2RhgMk2ZDDzpNPHFAytONiBM8MaZEw25U3eRiywc=;
        b=JXOvpJQZ1Z4U7JQTahvd53bRPMWrcTJtCAKOLZFqmKKhAQFKWeq7QkuWChYInAeRzZ
         97bKzp1KXhkuAlEe7QtR+V5J/JR//+8eRVld4puzAoq2MH2cdsp0YL2YGZV9ATRQUuZF
         a6Fs7q8Ry4H7a4NTA/fY73suIw34AvoXbSZNLe1/6m8Zcm9ND7GsjvY1Fb75wpr+bP9z
         X9aJjBMiBM93mDkxgiwwDCSysWS0eus+DnwzStXNy+puqZ4YbVvhCB583FblJGhuHkwe
         8oz8A2DOdNHcPcp4x7u/uxxBACP4PIE8TAX261+qukfd42e25zmTr4ZQF8plJs7yqAt5
         i31Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974040; x=1797578840; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZzG2VJY9azR1IG7LnQKaflmxWfqW+RFrTSs3p1jFZ1w=;
        b=AV3hZKYs1tKs1gRC9CuYb3bp9TF3Suoqft7Ey2h6kNNFYwWYBJOQvtp0lUElU5NWGE
         ppwwKCq7pzLYn/T7xYnKr/fVvDkMAc53yq/ZJGXj2J10+mM4r3x5/XQAYAEMqJHaVQ8G
         WBseWptRG+BmvZTMDaoClpH9AarUYlYse+5Q4j9CCYbocIC6uwX3s0lOQP1PzF3db9xG
         L0DIcs7QmOqS5aisojbv5ioNbnfoDqxrny1md8tPCv4j9cp0qg7o62eVeG2ZSmstqSVM
         xfV2zqh/vMEWssuEagW8z9aIQcA0J6NL9Bkb9vrwEgP8eALB11/M6oCH5HQSNo/93kzK
         rzeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974040; x=1797578840;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZzG2VJY9azR1IG7LnQKaflmxWfqW+RFrTSs3p1jFZ1w=;
        b=2CRrocKaIMA6+nAdCOkY7Qwwc/34qwd28Axr6y0e7xdAF6p87Hke8BrlKgKnt403SV
         lS4bJfdbgqz9w9tEIBICuNwDXRU2niK+ynY8oh/P5fjbVWA8MQW79byA8kRff6fSBbfH
         jGg+q2+eiCW1Tv3V3VwskGCsFlvesQdjso/D4xeev+iTZ1F2bjcHYfsQeReGaQhx0uCr
         W6ykt/NZUygbmlaK+BNtrQhXljG2+vNWmDLqi75l6oH87XkN1mvdBdELEnJ585qnG61B
         61zzReUye52n/1ciTQ/MLK8mJuhde2Q4vRMoqJ3WRJvE0lIJlHzKDGHJZsxLC+GUfeAF
         gWKQ==
X-Forwarded-Encrypted: i=1; AL+hErG+hg+HnFs+sJDH0KnfFybSVKIRttJEAeVPv1iv0MGx09RwpAacUTm8shxXpTbdn+yeFxdMpck=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OGnkW6On6kr6ZUwxhTp14FsrSiJsKytRFsoiIGWkJFZaT5EQj
	4UOchdOi8OXUsRfZUNvlqmFhyoxA1fc9uiBozI+LOKGn+/aBKGmoeQXXMEs0DNozJCGP+L5ACdK
	r8R/sW78TFJXJVRqBzhpeqotq579iKPpI0SV9nqAWTaI=
X-Gm-Gg: AZFdTZcwSh3lE8TXjS4xDQQA+9T9CuUJNQOV4sQEAJ3nRexB1ZKw93eCh0DnGnIIcuu
	1DQar20I7sY8JL0eU1+/dxe8pfoZu0VvuacztNwwVzBfnmyKkGgUXFAGBhT0yrxi+GINA/fj8lF
	m7KlaACnwmxHzaCmvM7xmpIj08CN+GPaTCYDFIckKJBzXT7xI//ikJC62fMmwWfO7T1elArjbJp
	TGcg3iAm/ArL7ymeFWojv20SnCLyqvlnjxjkt/52secZMnmGOPJOnNcRZY+NeQcoepxQanpTSq3
	DGWhbTsKbhtxMoTHpRh++BaHoU+C/GpQfJP1SUPjIPWCppD3apN67EtiDkYM/lKITd7Z/NkjeLw
	Kl/AgPwq3+wyfNDInlbkARKm3sR3vT0c53p1Uu8aOtNsaPd0xuQf3u7VA
X-Received: by 2002:a05:6808:6c93:b0:4b3:98f4:f057 with SMTP id
 5614622812f47-57fc5e85ea2mr2127499b6e.3.1796974040634; Thu, 10 Dec 2026
 23:27:20 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 23:27:20 -0800
In-Reply-To: <5ef6a06e-cd2c-4190-b2a5-2413539d8b38@redhat.com>
References: <CADCevRbDr_WvspUkiwNUHOdumffa56w3iBuu8N0gKDDzfedytw@mail.gmail.com>
 <5ef6a06e-cd2c-4190-b2a5-2413539d8b38@redhat.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yy d <dangyuyan0427@gmail.com>
Date: Thu, 10 Dec 2026 23:27:20 -0800
X-Gm-Features: Aa3M54qdy23P1R60yIFuEdC3yjS9t-cRAomt41gH-rQOIlswigg5eT-8mxuAT2Y
Message-ID: <CADCevRYpvwEk92nbVTE3=iLrDhceXGQ3n1Yj7TO6RSc1gfwRNQ@mail.gmail.com>
Subject: Re: [BUG] net: veth: null-ptr-deref / rtnl_lock deadlock in
 napi_disable() after failed veth_set_features()
To: Paolo Abeni <pabeni@redhat.com>, yy d <dangyuyan0427@gmail.com>, 
	Peter Zijlstra <peterz@infradead.org>, netdev@vger.kernel.org, aisec@cuc.edu.cn, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Paolo,

Thanks for the pointer to the syzbot report.

I have just sent the formal [PATCH net] to netdev with the Reported-by
and Closes tags referencing that syzbot thread.

Best regards,
Yuyan Dang
