Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142635;
	b=aaghNiMz39Ct6irP7TOcJkYOwLF4E1nIoi1YeNO/hgJHle9+3Vj6+PeuRcPyusW9qGzt
	 qH6h+APVkDxdeTljKjn216Q8BjGUx+uNS/HnOyYDJgHlXQ9/D8sHZb1yMlUGAZxNJnctE
	 w9fiP70JfEkkp5k4QiCYaUmwu4ryv733+uxjODVh6QDjGXsn6BXsMImagLyImMBryHSjJ
	 3ep/FSBkGSBE93lMEq44WahRl93IMXTRMunxuRDMgskE8W9DcM4xtjpiL+JUBKWcVGN4A
	 OcqFDOnqiW5WLr/qkDPcNh458d5D1lCOU0H6Z1COB91VpMm1oCTR9dB5kTwizTVYlfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=03il6t/qzyYfajJRZsVvBEET6cK6ougxBEbWUqyx5SE=;
	b=0tREdnUceL/M/XwEdpjOnDCeKy8NcDBWanLIaLSEt7+k13g/2WtUB7KxqW6GlB79CGL0
	 TlYb/1cfS9QrBD3sO3VCKGV2yGDpLU4LykPurrwar8Yo9bqJovlIMGdYF4ETTd+LdIpNi
	 L4GlEhUCje63cZmAS2xBql4qaY/lQcRgJmX0d41IdX6b4mnHjODZoVXM4lRonqDpTFmIr
	 xejZjFvDZawbEB2xHr2d5AuJpu7mPuoYVxyYTFuuwlfHGA6rgyAJ5Sr3BQNtsYVIVZmvU
	 JOXttpcyDWVoFsSYIsdqzDRquhpFT92z5Gh9B5x/7fm23WwRMTlVhxMB6KkkOEz//0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISA3ajzo;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC5F606A680
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 20:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC5F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISA3ajzo
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso2218482f8f.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798142633; x=1798747433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03il6t/qzyYfajJRZsVvBEET6cK6ougxBEbWUqyx5SE=;
        b=ISA3ajzoIQXmNymcQmfcb3d/93vQy2Nqcxtlx2eL5flKOZt2aARU4vz1g5YmzT1+c3
         /Ps8UWa7tMllvseoDvKyGifJ3afXFQfLModteg+xPneL6KH9PSQQFB/R5bvTtV+4bcfO
         MPRQfJjQLr0zW2W9nSQQEOiIkAgd0DQPl/MQpnn8YruoWO/mU6v2B3seSMfq5NtcDoAw
         81iV4IeKyXu1tONwctWWbBxt+VWv2HrzCdD0WioeG9w3F0CGylHgL1hWlDdajTlxQkOr
         XFjvuMqqpdu+MMnDG7dk3SAbslbQISdzum+et6W+q1ot1E0JzcED1mBXZZCODkgr6zXm
         IXtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142633; x=1798747433;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03il6t/qzyYfajJRZsVvBEET6cK6ougxBEbWUqyx5SE=;
        b=oD5c+kfLPAjt1OucsrqfLQn31YBiPG/2Ghh5E1Lzu6kHAAxVBBNxSRGl3lX9p83k0E
         oA+ogU6RVu6BJHdr+lTztuuyUQpyhk55VbsQyrSfkE3k7BU6mDBKwe6oKPafsJFZu4YE
         wkoTrL/G3siqVvbGokg5K/sf4eFBexn+TbdifM/WKEBdmpv+0pY7sNbZfj5A/+lo+EdD
         c3A2GHZ374qIqh0zH8Mvpi6AJRqpirtFvt6YDf0TUFCnEavp+6h/aR3XL0P5EikrtYzY
         fQg8+LSyN+NIn1pXjSgxOW5Fq7VlGChWtcsXzMM+4cIW3XLT8wK760yfLuQXX36x1LbT
         M+qA==
X-Forwarded-Encrypted: i=1; AL+hErFMFHU8l+ZDTwNUXeAuL+Md6+E0HbDNLeCqaiEBf8Qf1j3BLiLOEd1AU+OrmCmsQ3/7Khmfym0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp7V464hc1icYDnKXxVBG/xtyMcTU6iB3Yk5EubkcbwjygjSUE
	m+Afs4An0cjVXPHwq03adkKMo/B1X7k8hRGrA5pkNd5TuYRgx5lCi1eO
X-Gm-Gg: AZFdTZf5yjtODDhQNpTaDaZFfhJyNR55EKMYuZ7NA146fElEDpFnPoKHD/TuV7pyOMN
	U/vtvo4FIgTVIS+9tw+w7y5sMwyraY9BT2TjZc5u0cj+0t51VuT2mdf5IKaT8Ia6P6tB7Feo/34
	Aa50ine+oIr+yDtyT/VOwv4Du+rdLFjB0Fpu0dRrqHjhgsB2WcQ/kLb3/gzVUf9rA9Vdl5WvSgT
	F3UbWF81C826W/MjKhoqSZa0LgBwKx7yZYOVJIGgb17S41WJU8G/WcJJf3EnBV1m5pJMflzdgRn
	9wMjoYfbjE9vQNDVs/z2la53e50cylK/G83zGrf25PMCjf/WUla8+LMtGPgiRCPo0j2iZhlsYCo
	BjHxKICG6AdU/aDxPMoV1Jvu6wnCsVdssu7KP1Hy404Bxuey7ZX4rhIj+l3FNA3juG38NxZXQyd
	oF0vEghobIgmoOruhawGYHeh7N/RDuWx2GeJAFu6RIjlJwP6b1x1GggkX+axAsJwtjvqYyyN+iN
	lsCRdI3mk9++SPOAsmuRAe+zVQz0PhYU8q3dmnf9yJ199qhsx/P0c4CXr+dhbLkKhKBfLPH6bXf
	H/dD54S3W1326A3iSNl7sh6l14O5bx6xkpC5uR1TgK8B+jBj/XXuE51Khngvag==
X-Received: by 2002:a05:6000:4509:b0:4f1:3f6c:d80 with SMTP id ffacd0b85a97d-4f13f6c0f5amr6983182f8f.8.1798142633211;
        Thu, 24 Dec 2026 12:03:53 -0800 (PST)
Received: from [192.168.18.21] ([46.197.185.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm16956412f8f.55.2026.12.24.12.03.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 12:03:52 -0800 (PST)
Message-ID: <dea1f674-31e9-4123-b2a4-d7672ddef769@gmail.com>
Date: Thu, 24 Dec 2026 23:03:49 +0300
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
Subject: Re: [PATCH net] rxrpc: Don't treat service connections as client ones
 on cleanup
To: netdev-bot+sinfo@kernel.org
Cc: David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 linux-afs@lists.infradead.org, netdev@vger.kernel.org
References: <20261224195720.1860576-1-omermetekaya0@gmail.com>
 <179814247193.3287.13825689816751343725@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <179814247193.3287.13825689816751343725@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/24/26 23:01, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

Manual.

> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
> 

Theoretical.

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

