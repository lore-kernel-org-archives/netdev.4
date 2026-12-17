Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533658;
	b=P6FAzaXEkFsn+XIiHjytdTESyoE39rdLVy9oJKhpp5pyPq0fjdsitjluVWvKQ0VopWkn
	 2kC2lNObrj5fE75Pxue89GRLl2EXw4NLtOvUqLkVAlakt7EbvCaQ65eZbLDyTYeUnpD4L
	 GZILMzmgh/oP2s8Wkf5punmxxQKY1eg6g2SPhTx6/8//xsNHcjHg2HVp9Ag+L0qb07M2b
	 USZeaHIjTW+skW2C8lc29Ksh6Efp+qQ3kGd8NKq/iyyEXuAi22Z9N4YXmBGqLNwp8sQ/D
	 AVHeslFFdiDRCDzpSJYuRgBP5HOflJuAlF7aRueeWY0Vjw92Syx3etOQ0mHk86r/xwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=p9Cc5vlBLyPGbGaAGt0Rfhg3dtfmaYTu73KjFrekvXE=;
	b=Jg3escl+C7Npzb7vpUOzZLU/UFqu0+DdYCH1bxkNK6VElGjLlc1zi4L32lInteA1Z90Y
	 qlq56I1oSMtFKgcEw/PNVn4luohfgP5dWjuZSiX4USVUfhFZathyKWzcAL0PtlFaumlW4
	 gxr767/rS2878kTtrxP/iwj+3GQIHmLzEBwGP/7T9R9pcs2DWeYGuuUO7C/5wVe36bOrw
	 3ZDn5TCwWdai5aI3knDbXTchZpDBEGVR3q9WUl2M2XsaF3g9gpO1Z4RUkWcWdAD4LNsFD
	 FasdkbyHA7ntEYSxiiV4S3aH/YzLYY4B4VOB3Z1+LDZBRJJpmfmboIgEB0NdLGOifaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vlqes8bj;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA35606B978
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA35606B978
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vlqes8bj
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso1551572eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533657; x=1798138457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p9Cc5vlBLyPGbGaAGt0Rfhg3dtfmaYTu73KjFrekvXE=;
        b=Vlqes8bjv+KglgVGMTpcvVZ1mBHe+1aJyRuXN0D6t3LoJvn7Ys0tnCAn9YnKGX78Je
         C4Bd5swRvxujXjcr9XeRAM8IwsE71G9Gee34cz6nb1la++ycKGR9djjpkX8gZEaqW+c9
         IP9EF6jL5qRZyZ4xQJ9APOqs9JCJiPztFAdQ5YenZkJkCf4eIM0Wpr9xmtT7ZJ5wgQwm
         knj1bN2nqa10frvf4IbE5iWvVhEXJaLSVpF4aQY4DxSzm0xoeI3J7fyBtqfKVse8DbSV
         ra1Vhp25JobCTDJ/ScJxZ4cmpEUXL11qUxo9RGL4FE4zJ7TeIJV6wfYWhZhTVYo6zO9p
         Hd7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533657; x=1798138457;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p9Cc5vlBLyPGbGaAGt0Rfhg3dtfmaYTu73KjFrekvXE=;
        b=fLrWLbeuTY0qOWEtMIXfSl+PCrCQN9DO55nzgflOqXezH6udaLDLg7CHuJ2uvN7i5m
         oT+TrOcY81deBBvIux5kho+UyufITO5n1lLIFCW0+gxllyTbeELL9vxQXrRHkABCcF7s
         AvKAuFmtU7xM94e/o4DXunzU/HHr22fi1xqmMHOjJbPxxmIjvflYsWKL/NTyoe5mC2wX
         wQF8hMr6sE4gehzv5cghC0QmWA+vZ/RHKQ6228Xn19mgJNilNgKJbTsoJH9+ybEe3RqK
         9aEqJMAJgnoJ5GUyjxuUYRVVCbimy8YAKJer46XJVvp4jUDtXHkasmq8YZ1nfnUBqUiP
         wd8w==
X-Gm-Message-State: AB4q+uFIQcEDy/kuUf3eJNnit4nYBlegJDPogRmLQUP7q6S1X63ecUuD
	C9DKYodq2rfjuRhA51Ja2OeXUFghkB1DJXgVraKD5ruhtSqWul8SkVqF
X-Gm-Gg: AZFdTZfqgtPJr4MSsPpwQ+rxJre8F8oHgPPI7HfK9agJXoZnumW3tpByqwA8o0k9NuY
	jZbHgGJOaD5fYywr1bLJMbTjDL3EFeVJs2jOv4hW02C4oRH3FLSIolkJPLqFKdspE3IJXoc7T05
	Ge0aOCHQuovNpFuKR6nPG7VWwR3f9xAhAQZG9shkPyoXKqcO3MzQXyFXyLzRTCCpN4a4OPekTK2
	51KQJiMU3kj4IKTUUOhzaDIBR1/I+J796dWqm0GdZkScQv+osxJU5oGXZ1Ux2BcfWxTxpRoB48+
	b4QznxUPKuUaOcejgjwdsL+LuJM64pkCGs5uHzark58Q0+j353r/D6Sbq3lGYChfSZyHkhr6WcQ
	pZl8d1qFPIGiIKjlX/XcIeYMQ2FAse7/bUv6CFfNCT1ZsivrwgzOa/+E/eZXIHUKVUkM0ermDdV
	TFYkLdAPL3RzADf91WQSBshSXGyklXGMfyLoZ11perKPx4UsVN2bc/QP0XxwFw+0egxVA1GxdzX
	9Oe9eU+eRL0+R06ZtDm0yIaRuW857aB4OW6XKs8+fsSe9ECraUmbpfGWVR5nJzpQ5RPkkw9aXkO
	fZucnEEGa9X//e6wg+YLLDmMmCj2KS9TgM1WgIBJqNtYR5CnLKWrqOjBauj2fJ6WxjcTwLvg/VL
	2YcM0vVa4w3Pv9hmtBcmSVlDR+Ch7rPYYTrDyI8nPN3szi+T3xhEL6ZhY5OHH9MQc
X-Received: by 2002:a05:7300:80d2:b0:36f:202c:48 with SMTP id 5a478bee46e88-38a725d1881mr3424802eec.14.1797533657291;
        Thu, 17 Dec 2026 10:54:17 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm21246165eec.7.2026.12.17.10.54.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:54:16 -0800 (PST)
Message-ID: <bb5650e4-015f-47e5-b314-3ec783b3e1cb@gmail.com>
Date: Thu, 17 Dec 2026 10:54:16 -0800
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
Subject: Re: [PATCH net-next v3 04/11] selftests: drv-net: tc_flower_police:
 Test the policed rate and its scope
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-5-mohsin.bashr@gmail.com>
 <179751860853.3147.3273120040919427816@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751860853.3147.3273120040919427816@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

>> +def _dst_ip_rule(cfg):
>> +    dst = _add_secondary_addr(cfg)
>> +    return f"protocol ipv6 flower dst_ip {dst}", dst
>> +
>> +
>>   def offload_flags(cfg):
>>       """
>>       Check that a skip_sw police rule is offloaded and reported in_hw, and
> 
> [Severity: Low]
> If the iperf3 server has not exited within 5 seconds,
> server.process() raises subprocess.TimeoutExpired out of this finally
> block. Looking at cmd._process_terminate() in lib/py/utils.py, when
> communicate() times out the child is neither killed nor reaped, and
> proc.stdout and proc.stderr are never closed.
> 
> Nothing registers a defer() for the server either. The iperf3 -s -1
> process can therefore outlive the test case. Since ksft_run() catches
> the exception and moves on, police_rate and police_isolation would run
> with a stray server and its pipes still around. The server could also
> still be bound to an address that the deferred cleanup has already
> removed.
> 
> On the error path, where done is False, the TimeoutExpired from the
> finally block also replaces the KsftFailEx raised for the client
> failure. The iperf3 client error then only shows up as implicit
> exception context instead of being the reported failure.
> 
> Could you catch TimeoutExpired here and kill and reap the server,
> similar to what kperf.py does? Or do you think this is better handled
> generically in cmd.process(), so that other background users get the
> same cleanup?
> 

The server runs with -1, so technically, it should only timeout if 
iperf3 itself hangs. I believe this should be a separate fix in 
cmd.process() instead of a test specific handling.

