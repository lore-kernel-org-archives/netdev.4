Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451192;
	b=TdMiUkXozGI2KfNjihLt2bhwfFloK+4FK18zZv+EN5aHQ8XADmXq2W81gco+YkFLZ99K
	 yw8ov6T05T6oiBRoR9xokkANftKBfDmzCOhj7QIJDZPCKVOQ3Ew3bO9nnVZhec6Uu5PCB
	 QhgXfMSxzdiSHyt3LUtiTwi7V1t2UqceVsYzWpco/uFYm15yXPN8OxT9A+l/VljgTy6K+
	 5Num/4tU6kxT8YYzx8Mi3nnzoLcdmAdM8NNnay78AvUW4SV+yEsaUlG+mqWckXeakI+BL
	 YEcfXfCQpt/0IJMRvGpBM1TQPMCUQ5Ri6s1jRh67SA5CYOuUEUJlJz2bpF/86aak0XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vfPRMV5u7LmxZds/W+KZaFpOE8Ah5je0h8fBD8LeWoI=;
	b=2ISH+se4Ap6lhoyHoR285PfqrAcPXjSot+eKLIHLJreKa81NuyLGiUTZfeR6Yp71ppKU
	 ZvtGY6v369vNq0N5u9ssH+VgfDUT0rL/4t4+Rg6pFS+ZeZQk8jIGPNU4NnC5vKJnC28DI
	 Cy7LVRnJOpO0Sb3vzcXX3ZhJZ8sa61BBeT0YmOZlGU6btf5m2Ijlz8GD9nb7I0QjCVpso
	 obq3MoKOAO0ejMU5hnkZYOp7MGyblmXA2Prp0yMTadANnoYQzIEf3vctJgDWalrZ+wn5e
	 tC4woIq0R9xffB9H13ioazinoZPGPkGnWa3Nd6O46JZZlfMYc1/Tvvxjb9gORoGYlMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtxbR1bA;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE89B606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE89B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtxbR1bA
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4a85c656c58so1464058fac.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451191; x=1798055991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfPRMV5u7LmxZds/W+KZaFpOE8Ah5je0h8fBD8LeWoI=;
        b=YtxbR1bAea3VkfiW35r9QVZ9N8XLczCK65KHx9WGvk7Ptds4Tbboo69hUjp2DJW7Ci
         VS5brJOvxoYrt8BkrC6ecW1xHx/6BKT6EIE33jI2lrdO1hjBSm43Nzr1qnOL4E0ONcYr
         QKTNfAFjxggFFgPYcT2sVlOwhZQ+ErpYR0mDI+/a1jgWVgixZ0WDXndiL8k4UfCvLS0G
         Q2Gb1+9K7epfiBAdcxXAjtMjtuJEmZCVjF+yiO0CLksQ5FOL4mDjjCFhwRfpH9FLNW1J
         RNo4bQ+ZDyGfxspTQJNdnGIxPD6snRg53mi+izWaFJsYQlT125ULmBmSM1wAjjK9XMdh
         dLRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451191; x=1798055991;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vfPRMV5u7LmxZds/W+KZaFpOE8Ah5je0h8fBD8LeWoI=;
        b=wY2FzJNpSV/RpF0i8d+m/jbfQVK1InFhyTyqkYJlqQVh9rOlv235D6ACxAdDsd+doR
         C/v7G6rlR6nsrXFSIHI+c44A9JGvWe6VVh7i4IeBrfy/tLv5F9CbACaSX87SbCHdnhwn
         XAYnUEva9W2oH3ULMaTZSrJuuLClmXsNvvG7i6Lu/rh+RBF/twbIYKi2S1rgyZEZa6R5
         /I7zsEgByodm505IDIOf4anO8AbaLF169rqV3CqIhMlQx1AVaT5raamkYm+G0/0YAho3
         RwCtNNV0aBlFGzQSZNuBoE/18bB3FXNNDo9wEI83CRKpsroCjGjrAaMgW+yaqJFeFv8D
         2WzA==
X-Forwarded-Encrypted: i=1; AL+hErG/zXbFdVWMcXqyRb4mWLp1EIUk1zybeSoYLexQjRFc3I/vAwRS01pln09ryt3bDc4NNPZdKkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPZjV86R+8AQhuzO1E+bvbP/QlEtdGgKwviIXSe0VTTnWCqT4n
	hRIZe5ChQPlW9HeFQTSDRrU7QG3rI3no5in9xxSrKjKcjzsIXpxuCEtV
X-Gm-Gg: AZFdTZfHA7qJGofagujS0Cxe2VEtlYisyoqoLI/z84AhIyUTlJ15QVohwWL3jRNcpXo
	lMcTOj+xkDATl5XreignksYNSjjXgvPvlNfgCDHP7ZJINDlS6mOOylUFTlmUwunZn2kLmhPlCXC
	dP2NW849djqvjVjuZO1Nq/9tQSbIxAmYm0Tly6UDVlELeZhf27pncKtDI5FIbNnNSf/8oHhWs5g
	NnwNV2gliz3mogyht+2/b2DY2Tlvz1Zm25UnfaEFDaU1XHJw27hVV6BEXu1L6DQpX+QaJjR3wrO
	WsXLjp0wfzo99Sda7CngRfSy2t+Qz46lKmQxzvghATuPJ9mvIMn0sXukBxdBkE910UOwRTwq+r6
	TQ2PoGDRTa1fKKgrf05ROPDmuCbn0xhNn3mLE7NOcMvZZqbfl49Tx7JqfWSuLC24y35tpLA9twQ
	YOT5DYYNjB8Y8rM8NM0a9r6POIRktPFZm2t4TRpJSVwauUmQXCx37jlHxAHVw5jjuLEoR3evHuS
	aryPTKUKbs3EUkWhWKEStiAlc+Y00b4OmK1gieAfTHCr6tuuueyWJVxEd/q5AE8Rz1flRsB08oZ
	JYrYlUxeoTX8z3wV/yguLPCQjZxVCvAi4UCZSMiy7REXoEO6aWzSSLds/yXq8KMdKgwS9nfWsMk
	hYDWIEr2ZyTeSY3VdwL5WplthD+2fsoW0h3Q8bWQ=
X-Received: by 2002:a05:6871:4b0c:b0:485:d1ab:7936 with SMTP id 586e51a60fabf-508c2e2f4ccmr4140959fac.23.1797451190318;
        Wed, 16 Dec 2026 11:59:50 -0800 (PST)
Received: from [10.192.50.184] (mobile-130-126-255-142.near.illinois.edu. [130.126.255.142])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b00782f0sm5798657fac.0.2026.12.16.11.59.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 11:59:48 -0800 (PST)
Message-ID: <4d564ae5-0428-411b-844f-b42e932f98d2@gmail.com>
Date: Wed, 16 Dec 2026 13:59:47 -0600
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
Subject: Re: [PATCH net] net: mvpp2: cancel stats_work before freeing the port
 on remove
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Cc: Marcin Wojtas <marcin.s.wojtas@gmail.com>,
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
References: <20261215-kbug-l2870-v1-1-f77cd00a4b0d@gmail.com>
 <87h5gd9tzq.fsf@bootlin.com>
Content-Language: en-US
From: Zijie Zhao <zzjas98@gmail.com>
In-Reply-To: <87h5gd9tzq.fsf@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/16/26 8:32 AM, Miquel Raynal wrote:

> Aren't you treating the symptom rather than the root cause here? The
> problem comes from the fact that get_stats() arms the worker on an
> interface that is already down. I believe the stats should be retrieved
> but not re-arm the thread in this case unless mvpp2_open() has been
> called.
>
Thanks for taking a look. I agree. I will send a v2 that drops the cancel

on remove and instead makes mvpp2_ethtool_get_stats() only read the

counters when the interface is down, so stats_work is only armed

between mvpp2_open() and mvpp2_stop().


pw-bot: cr

Zijie
