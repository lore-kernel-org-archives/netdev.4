Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487181;
	b=TGYk+Y3OleFifRVvqyw3+AfNM9rbJXHj1YU9pMxxdFv1WacSqPVqLn76jILop2PXPHaj
	 Jz5yWHvoIsJRwfCtoBrQysSFnlf9rM94O3y5yosYoDCjpDSAeKPLQ1WuCnJAy96m80hXG
	 rYaLwrPgwtGg4gjxQr9uGj/GOvCNwl0JJVIQpYPh61GnmNjHK7zESYhKjJZFCjAo2Ai5T
	 Xom5cnyG6Kqbkpye7l3JrKUDhuXh4GsLdUeHxn9M562h3tFeD01d1bZBFrUhBwScNVbJP
	 /H9GyDhQVjlZIzVMCJ927Cvqj6L3nC3SIEl+9SnI75ZygiIMoDj358xu3uoWYA+VAgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PwT4AV816w3u5rg0uPwCas6nEAB+1sL+mJCsZgIc/6I=;
	b=FBptCA0H3Iv6ay4LbHo63vW52jDZpRjVr0cnUoJR2jOZwyJ6n1NIkJmMegaeG2gAQAFY
	 gINP2n7+v5Fv8Q37d+bLF96nujZSNsJUkAx93ftEP1/QPVwW8v8ua3WYOvwn1g7yNXhfj
	 nM7YcIkPVe9NUoyUkoYduXi4dlSFimovmdiouQDxlYy3IssKkxaVT9oVhbNvh5FVXyUHm
	 SqGH2ADa0V1c3kntmii3gHFDtfZBO2IHo+xSkbjagS15hcNJUurwcEANfXGUQxFXll+I/
	 HuVDvqdsUf0CHCPqij3+K33xFuCMrXxCmZy5KBFbmXSGbfDZA+xYdkLS921g9SKDJpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZMnQnFx;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB76606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB76606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZMnQnFx
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso40136775e9.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798487179; x=1799091979; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PwT4AV816w3u5rg0uPwCas6nEAB+1sL+mJCsZgIc/6I=;
        b=ZZMnQnFxz9dqOUjcpdCPTBV1/2Q5v/IvoaGnJSqGh4jgp9trfONsLUbO1KQzEMYClL
         cclQF+ubZzXG5yJLPK675vQQqZaYuink6wffeiERIzRVHpFvPygGRp0gmJ29L1V/0VPE
         FiXG5e4BRnHMKcf1QDa+LfC2nPslGMmzZqOm+kfVj39LgmIZdPkfKtNRpvqverkJBB7V
         g4gjacLlx4in5kIpaTTwTIL3lHXPbcObSdvYR+uoc+0bhEUwtxPT/+I61685oj8vTyKP
         N49voVqfet4DdORNJDwpNyfl9zIP/DnvYOTI6mKcKFVB9QWfMWroJeiY5jTcQQH0GenE
         9HuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487179; x=1799091979;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PwT4AV816w3u5rg0uPwCas6nEAB+1sL+mJCsZgIc/6I=;
        b=Vl/gCt+x4coKyy3MWMP8ec+6b+BW1UgCdKgvMVbBy0DeOCBTPg8RzUnKTozsZCmCKb
         LYl/2pY9H9uudZUL2Tg8ewVn/ROYKqzZMF2r676F6hN/FSXOre+XTw4yqw+Q4DK0Dkhj
         BdZ0AZhAeOlcZG+RChvTgnjaqS1zjqWroShSRMfjhDIEeN6bryiRpHgi+A3F9O25wb1v
         GtViy3GdTjWozISepvgV/JCt0RAIR+hIAq1bVG/PAzM3R9u6ALqtuhN5/g5x9hKcR1A9
         F/NVraq77PzC3gOS84Vtk+7iWdHs6CdHHnX0NgEF1izgw3tagScPbx5x0Pkp1rI7EpIi
         uQJQ==
X-Forwarded-Encrypted: i=1; AL+hErHW60j9YhMTMW8rRyT4ollut0fbOUmlsAVneVzaABaXTk2G7/H2kyvUyxyZk5JxA3oSsCpqyl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUK62CWgRoY4tyzPcIEGcA31ZQ+6xndPa8wFWctgw7Vy0tszEB
	n1fySkIz3iMiBUm2mclaJyzjGrqRn9tFm6qIU43dib7HeZuIyB4j9D4V
X-Gm-Gg: AZFdTZcwIUj3UcVyjOYuz+YlFzOApGSYMC3OjcSO8cK9HuRvgueoi8YCii2fizuhV27
	wl+GQ+Q2FO0LIVjGVt6t1Ao7wjWKor+qK19PYCuzlsKu2+K0sT+1/UbjHSIa69AEGWNONSi44Fv
	sWdzWFkKfeT/Ocy8z3x5aCZlZz3KSgLpYosPLzyTkKQYNn6YJWtxjM+PqixTdvvUpsE1Jk2YRrO
	TrBJO64l+C3e4XScTcZMC/j3VXmOwEuHD/Mg2FYNqQQ00rds9k26Rb0l/R7d+qo0FZZF0Y2sqU5
	Ap3ynu9hJoJ3pjF8aM3DvP7pGpvFlpd5Ue7xoJs7L6C9yCWQUAM1DgNICUNGHgz2eV3zhHjvDTP
	UZGUJAQitVk+EsKsKRvGwm+dQ43Qxxu+fCfSRTHVtNYoHlI99B/ggrhPFRQUdNpo+sk562zGxvF
	e1AU/PV169gZ/6YpQgZ3GufzF9aCqMglUQ4JNImS4THp6oJMB7kEXYktJz1Z7PajRTEb0IK3x5C
	ubmtE5X9ERxxMMYRvwgr4RNR9ynB61zLSwsl5dgsnsO7qfnhkPVoHR/UPe0hyPdNtl4vs6PShzL
	nqhlY/Cu0F8CWxQmsQhMhTQ2sg01sY8qEdJWo4ohoC2PTh4fYcp5/O8aWoUh
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr323156255e9.14.1798487179011;
        Mon, 28 Dec 2026 11:46:19 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm62311102f8f.59.2026.12.28.11.46.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 11:46:18 -0800 (PST)
Message-ID: <4896a002-a830-40c4-99e1-fcdf7ccd66d2@gmail.com>
Date: Mon, 28 Dec 2026 22:46:16 +0300
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] rxrpc: Wake the I/O thread when the client conn reap
 timer expires
To: netdev-bot+sinfo@kernel.org
Cc: David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 linux-afs@lists.infradead.org, netdev@vger.kernel.org
References: <20261228193844.382074-1-omermetekaya0@gmail.com>
 <179848685676.3287.5324296941546805592@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <179848685676.3287.5324296941546805592@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/28/26 22:40, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

Theoretical.

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

