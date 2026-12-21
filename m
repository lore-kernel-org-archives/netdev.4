Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889846;
	b=S6j4IazSuEBnjcp7YCqoBrh70NAjBwIg9480pJbg9dDAbMKVxTADDjPC5rr+p6lMShao
	 1h27dDibpt6aXKf+c0B9/5Stjj/MqUD7KxCVeNklBQi7cX9eWFe+i519M6AKZUPBue/nv
	 sv3dKxINSPQwYmL7LCVbNsHCSm4p7Hy3UUtzNda3PglVwqoeuPg6VpyOIxGBnrzMoup2F
	 q3cNrigXzVITkuDXKWOhDPJBAw97+q5bUPpHokLqcGQs5Ic8C8MqRxTmwt9f7fqXLHMiT
	 l86VI13WECqNDAq3mJ1Y9KdFNuVxjE/Q9si4XPYF6VStsCKqTYgjlTKtUBaX4x60mQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=joojIfSqVziGl36bD5nCeEElVT/MSDrlNQX1x5rC5nk=;
	b=p1Xc5fQ2k7zRxouAynekLozIJqqwmmAN21tmsEOjuQbY/sCGUoJBT4T9xhE+DOC1VNWH
	 ouNLiJLN+/r+0B3h+BcGEnVab5CQR0dm/P/9gkvHYVruQ98b6qJ7zR7nWB9Hx4Kd6oKkx
	 YHNSQoe/MRdQhD9QolhQ4/FXF9YXl4hcsI7BLbojI6Tt2M6j74MUI+ZurAxrWtD+Iow90
	 venndIBzhxlx43sNIfAiwGAnanPvE3Zj+IcuNS/d52jXJQnpi89jmC52tOZLqkeQCINrD
	 akhL0kZFnJDKjY1UERM2RkVmDUpXKXqSdziAdJC9ZPZBBvMOgJe/FGO6Q6saoGId4cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x/9Ozw+s";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DED6606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 21:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DED6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/9Ozw+s
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so60080f8f.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 13:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889844; x=1798494644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=joojIfSqVziGl36bD5nCeEElVT/MSDrlNQX1x5rC5nk=;
        b=x/9Ozw+s536pqp7czZ8VF+C2e9EJJd0adTNr3cJgA6MobjY+v7LodQuv4Wwlg8HW6o
         qDMmO0/lvYa3XHq6rzdHS+qfyzKpB3xy/Csq60zYlYN0I4YgKgGIbV8nDDiqee2JGOjl
         c0UrC698iKRqyb/x90j6QCeksUFVdwdB5R7vCOez7ASapMIW2ORT3rLGPaAsC7uUvAKe
         do7ojXSbI84w8RQoz7ScVOYJ7w2DZmnsf+s5uaFWDkaYC2+OEtG1K9T/93eN3c3BlNIa
         XGhnDB8huGZi+bDf3u0Ko/EI7j4MU3CFU+QtZHT2POZr15YeH2oAhdXZeMXHsqx6MSqt
         bqQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889844; x=1798494644;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=joojIfSqVziGl36bD5nCeEElVT/MSDrlNQX1x5rC5nk=;
        b=IprP8Fh1RbXSs+4GH2CGcM/AzE8QWhcI8hdas8EjY2AjAbuSOle4Cf8z/f3qT3O2/w
         s135Nuz9tTWRXemAEStEMb5KpoxVWx3xMTbW1BeoYDbA+65cidEcMJapMj2z/TniesCY
         HeSvzxNsQqzT7mkbPBlG4RSypukNmdGJ0w2If7tD5kqzgwlLbiGHp4iujvgbcnVJHnBZ
         BhTymhYPkH6IcZWtkpl5eKK0sNJO/0sQAG0dLXI3ITd5LnhlmkUX5rbxl1dcG4fUpBVT
         tN4TLx2SOvul3VBxQvyhw+mk286sgCN+X6jPQvMQpsg5zHAAXIWL5EJYKa/Qst58IpzL
         XrTA==
X-Forwarded-Encrypted: i=1; AL+hErGh3hotGts98ze1sEDx/LgaZWMYDgILqbb+4AvVWgM0EPP1f4GRQ8VwJ5yTf8KBryZv5lvYZIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqSVuPMoLZVYF49xXfUaC/+zDOjPI8Rx2fXvjwaPtBgP5MB03m
	WpEYilqT8duhCupiLAiAHtU2Kc2tryLigVGXjD4nwJ+1trVcrNHa8O8G
X-Gm-Gg: AZFdTZdCZ0/ru9WETjI4KUntKyIDFM6ewAt99M+ydbgf0ebcExPVbmvfJQTKBD4e1Rs
	m15rccvBEIFkr4xVVNkIYs5iyD5Outq/hM0kOXAnaYKsx8DmzV3tdH8ueB379lzQHoToqqzr2P0
	sX4tfP6SQwNtCovHpcVrOpy9sJN85i0kJ6Al5+h7X3axHxf0L1TnRERaR3vzcCi4ipGNErvQgjK
	T8H7jpHNsfgBolLaCM06OT1Gj3LI+qO1alqQwGmNjMhoaNX8U0b67xHZOUAyV7lJNS/4xP1n6UO
	1jLh26oquJwMhKoaR7d0Lxm1NFt/C0S78Zd6MyzDcghOnhVBkOHU0R1l0JOzl6xRSedcNBkkfnv
	azPpP+hfauRTXL5sHGNPURGEutqWK5mjslITPzDE3Dwdcq+JcMPLolkzdLpRf24DoLL7m3R7WwO
	Mj/8tWA3NXVyUPL+Bl3LAIk9kyswZ04TU235jTDjfSCRWdZmI+N1yBdiAVvPxYSUMG1640XcbDf
	fiv47xQ2EDeq3ZYiwgnt5pI8wgeFrnGcDpPeY+yUsDttju6m2uogzn07iRbl5mc4iWtX3fufz+1
	Q1PFyYWB5abWC2YUc0/mfqFZcpXMnWcF6K5Dsy5Fd/N1HCt7mpwr587IMkrIcY3C6PSzrDOEDup
	+zL6inF+U72W18vLmhdzZvrMNd2yTDSaLxEvevGyYUyNZtJz5z7OUh3ZZry5cAzg0iKh4zvbhQT
	mRFcmuePZU/HFiyjNopVLYsbHU
X-Received: by 2002:a5d:5f92:0:b0:4ee:f7d9:359d with SMTP id ffacd0b85a97d-4f005e12132mr21616f8f.18.1797889844348;
        Mon, 21 Dec 2026 13:50:44 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm21191102f8f.53.2026.12.21.13.50.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:50:43 -0800 (PST)
Message-ID: <1f8c6890-9a36-4458-833e-2cacea58c30f@gmail.com>
Date: Mon, 21 Dec 2026 21:50:41 +0000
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
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers before
 ENOMEM
To: Juanlu Herrero <juanlu@fastmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yedidya Feldblum <yfeldblum@meta.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
 <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
 <27362b48-fb8a-4be9-99e5-0f28cc6f5265@gmail.com>
 <ayCa75uLqrkNhEyH@devvm8761.dkl0.facebook.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <ayCa75uLqrkNhEyH@devvm8761.dkl0.facebook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Juanlu,

On 12/15/26 02:02, Juanlu Herrero wrote:
> On Fri, Dec 11, 2026 at 01:16:20PM +0000, Pavel Begunkov wrote:
>> On 12/7/26 17:29, Jens Axboe wrote:
>>> On 12/7/26 10:25 AM, Juanlu Herrero wrote:
>>>> Hi Jens, Pavel,
>>>>
>>>> A gentle ping on this patch. Is there any additional testing or info I
>>>> can give to help with the review?
>>>
>>> Queued up now! Fixes looked wrong to me, I changed it to:
>>>
>>> Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")
>>
>> Let's not change user behaviour without properly assessing it first,
>> please. It doesn't fix 825f2764919f, the very same commit explicitly
>> says that it's a user's responsibility to kick the queue.
>>
>> Juanlu, is it an issue you've seen in the wild or is it purely a NODEV
>> enhancement? I had plans to improve NODEV, but for now it's a testing
>> feature, and it's better to avoid changing it in a way that might
>> complicate optimisations for the zero-copy path. I'm not strictly
>> against the change, but I wonder what's your use case or issue.
>>
>> -- 
>> Pavel Begunkov
>>
> 
> Hi Pavel,
> 
> Yeah we have seen this in the wild. We have an application that has a
> fast and slow paths. The fast path uses zero-copy for large payloads and
> the slow ones for smaller ones leverages the copy-fallback case. On the

Hmm, so the traffic / sockets with small payloads are not steered to the zcrx
queue? I wonder, why not use non-zcrx requests for them? And have you
tried pushing buffers with ZCRX_CTRL_FLUSH_RQ? E.g. opportunistically or
after ENOMEM?

> way back from the delivery, every buff handed back, ends in the refill
> queue and nothing is promoting said queues to the freelist so the
> enomems keep coming. I used NODEV as a testing vehicle primarily.

Gotcha

> Happy
> to re-work the solution to leave things in a better state!

My main concern is that the request path is stricter compared to the "register"
syscall in terms of sleeping, and it might be helpful to be able to synchronise
the refill queue access in a smarter way than blocking napi on a spin lock.
I'd say copy-fallback is a bad match for this scenario, whether refilling is
worked around or not. We can probably find a nicer solution with designated
areas / queues, which would be helpful for other cases as well, but it
might depend on the questions above.

-- 
Pavel Begunkov

