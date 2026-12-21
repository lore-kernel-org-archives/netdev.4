Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891617;
	b=EMR7hpwYI89Y7JUbrzKgmq4BUYiVe4xliGFvyUYSTAr/XsgjlwCjw9uUf30ia4SBo0i4
	 8h2qRsUAVzWkV853jsvzJoXi41y9813vhRYt9ClHOhO0O0+FnBvCWY0zrDo0rZcKpccUz
	 nWQ8kFVPnmWR8r1cfnYef5FbGVCeAlihsY+gUSyxDvoBtFGz+zWS+RKtSWA3kaIZg1pQ4
	 J6tZzTVjDlw0GmByVWj3JNx1eMWgUgHU/aqsN3OcjW//FxVYneZbA8d4PHdI0FUFeu1MY
	 5sE/9J45u03pUifVMc5M0ewP8EKZt7u2glNdRw6fVrNfGS9XyYHcIzN6LiGr8xDZwnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jvohf+lL54V8YzomH/rvVf0aTAQ9bZyj/od1OqQ7k9c=;
	b=FOUFuuLkOVYKL9TkmSL7dud/hA/8aF7EcwDJjOutrfN4AmL9njDmPaX/wHhwHmmHTwWU
	 9Mj1pjfylxfwY0iiRU8GH054j4u8D+yePMvQPe7snS4yKg9SYQH08MYyl6jfn0EjKw0Oh
	 2K90tVxlFHQRgY7O5kFkVLhBaGoL/qXdxCkKwyMbQizaRJwoLccBovurOT6OCUq0C7A6V
	 7DZ8wHST+DxVwNPP45KKLPdsiZ2to2n5e786vpZNoJ0F88/a9YnxJSMOE487myi1BpvQ6
	 e26WxrLqCgz8vHFRZIntut+gvt23Cr77KenQTqSxskLHdcAcsafeeWrD441U0902Bog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOMfGhXA;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CCF606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41CCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOMfGhXA
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso59329f8f.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891616; x=1798496416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvohf+lL54V8YzomH/rvVf0aTAQ9bZyj/od1OqQ7k9c=;
        b=qOMfGhXAyaJFYz72Xf0z9efVd7EPOgxj0F/zCMZgI8iWGeQe6ydWboOW8VoebTYnfC
         onGMk1LOFKxKVRypTyF7Z7os6iTgQIPr0+jY67hIA76NJWvPbyh/O2sDG2gFhquXx3iu
         3CWWXKDjA6lV8LGz8hFbQH64wEO6uSPboTMdMmDxWRMsEHLnUlfZKdDu/A1E3boovVNd
         suI6VA9RnWVni1wuQVIJ5lyaisHrUgMa1HO3KQzUaStaE/CojdM2Qmw0vs2n+BOmULuY
         bdiT6zdAve5+lmDqaQHoq1wU9+QAzqv9pA9469sRu7UHXBZLw0YOx1BtlnaPbHNUry9k
         DQXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891616; x=1798496416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvohf+lL54V8YzomH/rvVf0aTAQ9bZyj/od1OqQ7k9c=;
        b=MZQ2sPxJRZWAHrs6sORQR5RaqRULqhYlbUtYQUWNebuLFpUrv3dQRH0GwZK3XAHPDY
         oJthlKgb1CaRVgnel1gwMoi1oLau+7Sffn4gnZ8RL9zr0iJGmnb+rvxxgEb7vl+1nPuq
         P1/eabk2ClYUsvfLyBQXipRoHzWI6lqIcQucO8/mp1ntc2lfgz4OLXtWJg+2cUgU5Xi9
         SX4lFbgVinr/D8dt/d/lB8jwbN/FpAY80kAZREoqAH5b0nj9YUIj4h6PATQiDa7CB8OM
         /C8y41Vgl1D1WEhOTaI9GPuRJzrgzj4Hqcg8hIvsajY8lFpi0lrcvYpOUEC1W+lI6o14
         nNkQ==
X-Gm-Message-State: AB4q+uGpFYnuJkK93o2JiYZEoEQHsP81Ww9XRRVKHe1QUrThEkCFosUH
	jx4W0/iZutEfH1uPuQVQnZ1wfks/sGBMjd46YTFENn3EF14sZpoY9QHX
X-Gm-Gg: AZFdTZeNBF4z/XPtF5nDgOImfhfKpT8ZtNK7IGQo9RMtYm0648RItLEasBzQFgS2kbY
	e5lGpqqCXoB7Zqv5zg7G1vH5VUsNUIumQjwNz0xRmrZ+TkznpdB1iy8S+OhLALZwG6I9Iu3NDHn
	XAiLv46eh+S82N7YNOYBC/cyc4c+6+HmlH2eKGgUcs7w62yYA/va9qou1+OF7dUTML0+7B1rknB
	wUo6f0Lf5MSKxH4EdYlRwsC9S31dBzjBcoctYqzTAbVHigbqq3SvnKByQ51i8JpL7U6uA2Ucp0I
	gUF4MVbCdVafm0N7c6INevjCqfU0DnivOD13FqU+UxDU0qEGFpYDFt3083qJfNKw16iZ4D8Eauv
	vS+5JU8dqbSDBWreXVc1EdhmKYfD8Mj96IuvNX3JwHHkaADjZlLz0olDeQKcy4Zd24X/Qe82ImB
	upnvJHMZdtR2k/ILaWxk30gx/2GUwizkY5aWWtHRkZnYziKawvHkmrbOn+rVoJD7fTx+ZonjeB7
	LQ8Ve5sdXvdtRT2yzdcT0ND/T91mW1WO7mnw6uiU/Te7dKOELR4Xw+7sHEuS5R+qCVGE1eAyCRS
	Uw9WKNCr5eJ7KXB//lCjBT0lSSbG6T15McfDpwhHVcjzhYPRBEnYkFs5tizXuRLWjJiEfVokqO5
	ExxpyJvTkkIUXrdE1HX3ppYSU1Y+YHVm/RaeZic1hrp8xFgJHsuMnIyz3O9FBw77YXnJbVTUAGk
	h8pjNV01osVc3Y9x6uyUDJhOyU
X-Received: by 2002:adf:e942:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4effbcc9472mr102415f8f.35.1797891615689;
        Mon, 21 Dec 2026 14:20:15 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd0255sm19968343f8f.51.2026.12.21.14.20.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:20:15 -0800 (PST)
Message-ID: <1cdee8a3-d124-4cef-8461-9100120af838@gmail.com>
Date: Mon, 21 Dec 2026 22:20:12 +0000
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
Subject: Re: [PATCH net-next v5 5/6] net: propagate busy status on memory
 provider uninstall
To: Mina Almasry <almasrymina@google.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org, sdf.kernel@gmail.com,
 bobbyeshleman@meta.com, razor@blackwall.org, daniel@iogearbox.net,
 dw@davidwei.uk, axboe@kernel.dk, bestswngs@gmail.com,
 io-uring@vger.kernel.org, hawk@kernel.org, ilias.apalodimas@linaro.org
References: <20261204231030.3815575-6-almasrymina@google.com>
 <179651566429.3148.3695287259978976134@kernel.org>
 <CAHS8izNbRCtE4-maJPamEM7oKYxHy6QzOddaBtaU6+AMEJCNhg@mail.gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <CAHS8izNbRCtE4-maJPamEM7oKYxHy6QzOddaBtaU6+AMEJCNhg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Mina,

On 12/8/26 18:24, Mina Almasry wrote:
> On Sat, Dec 5, 2026 at 4:07 PM <netdev-bot+sashiko@kernel.org> wrote:
...
>>
>> [Severity: High]
>> The new comment above says that when busy is true, hardware may still be
>> using the page pool. io_pp_uninstall() never reads busy, though, and
>> still unmaps every time:
>>
> 
> This is pre-existing in io_uring/zcrx, not introduced or changed by this
> series.
> 
> Before this series, netif_rxq_cleanup_unlease() already ignored the
> return value of __netif_mp_close_rxq() and unconditionally called
> __netif_mp_uninstall_rxq() -> io_pp_uninstall(), which always calls
> io_zcrx_unmap_areas() and io_zcrx_drop_netdev().
> 
> Fixing this properly for both io_pp_uninstall() and io_close_queue()
> needs deferred-unmap / unregister tracking on the io_uring/zcrx side, so

I haven't taken a good look at leasing, but do you have some particular
mechanism for deferral or do you mean any worker pool? I'm trying to
understand until which point you want it to be deferred. In my mind model,
we have to unmap everything in the uninstall callback because the queue /
device are going away and we can't delay it. Same as why
struct page_pool::dma_mapped was added.

> it should be handled in a separate net patch rather than bundled into
> this net-next devmem lease series.

-- 
Pavel Begunkov

