Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664600;
	b=YNp1XkT1jXwrc10NTEETNrMyKy1q/rYUZM+5Pa/hW+rBoBviDQ0yqBqBPYFYmIRRAuRe
	 9K1/5YjS1Rwsh+djxIoy+GsNp7ES4cYkb/sHepO/qQYK5BzXqnVgJ22gOJhVn6qUOfipj
	 PteEa4jgPuXO+3mdIrVHomxRbOAYN3NjIdWm9DAfRt8TkByJHeUgKBvnspMc6uoDjpQe/
	 bUFhHgmPula8R5cg/CoFzOwjVqfk9IB6s3DVSOg2gYrwYZ6QDwPNorKrd0ie+s+MkXAgQ
	 Df3NHcbSSLzs57XbD3kMK/f/yt2EfnmRukfzwS9gCSL/WgPLcEwaJ0d2ZX8U1TjbtsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sVDSxy8m6CmIg2rsuwjROa2FjasVCEQHKK1tQkP91xE=;
	b=k8L1oKR40h/H7vXHvPTZIF5kSA2Ma9GX6MCpZQsE5igKvoLETmoCBaNskUB2s8jwOfQu
	 c6+wjThPjmVLQUAUSk6+WnbBJXkzlXAVK9Cbop24wqD0RN9K4pa8+sUAUdeZzELPkBOwN
	 yijSOnoO5ApwQXkAzDszttfu2c0w2HXVYKHqzbnRCntPzBdi6EN/dZBABFTVJKM56oW1L
	 dYUziRvwRm2UnGwI1WGmEUibfYCPxtNKalyeeCj2YL3fFrxaNyTPwSmzEdBXneM1udIYX
	 I0ws29yyubs/3+DFvS79BAJym7vtqHybrwQ4zZy/YEPCuDtOEdwhaq0GCfLUepFl3Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=etO7zzUv;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C32E606A339
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C32E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=etO7zzUv
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3866a784546so5067059eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796664599; x=1797269399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sVDSxy8m6CmIg2rsuwjROa2FjasVCEQHKK1tQkP91xE=;
        b=etO7zzUvrX5IZYGSUft2ZbZOqiVJceGpfd+qAi3JFLj5e5kUEy0RdhoxQQAGHGml9I
         gu2ylqfSDAvMT+ViwcaYN5X+d9wNdHmTqru9jHWogmwbY8F7iHw1/tYn7qnT84l9Q8eG
         xF4QEdzVZxOCQRtfizxjmYmu2f1mSQeopn7L9PgSgvIsNJjqxOVQqN6RV1UhwyLat5qz
         ttkux9I1JPG3xylpxFANk9ElPU4IBBSa1902TYOwSH6eSlXbeWHlN7sPjzBffgW7B+xm
         9Gpi00QV1ABb6R2PUseM4F+0jb2YwicZm/yPQ4wropqa7y37OgHm+xnKkFVYlBYALLWZ
         NXBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664599; x=1797269399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sVDSxy8m6CmIg2rsuwjROa2FjasVCEQHKK1tQkP91xE=;
        b=BXvSlcmlh+42W0dcuuq9NwCSjahkfRwLGl8pDsJ7e0SmMrgFz15qeg7vyFfRcvY65l
         CL0pzq8SbJx0Tfpj3qNAdrl8WcJrXDHhA5wFc5OBK2z7Ceah2NVMQg/QWiIy9nj7OkrY
         1IaKN32zqAoYUqdeT4fswiHJ40663yacCcu8EHg8K88OwKkBGE3pPMXOxJWh7cDVzdok
         8AIQrKEDobHLKXcoebPKF2Xnw+6anysl60sLSx4auWgimaGJhtrJ1pMU2EZnRDVT2h5v
         MnxwNUNcZl1corIkQEy2y+iN2s0Nh68QyiuMIR/ZhNShWdBweA36BCcZuaXVLAZFDqBY
         iX5g==
X-Forwarded-Encrypted: i=1; AL+hErGLKiPMykZfeUM0+EPTIQ5cl4qSd206fOOqEZRtT9lxNhO0bUBZTRkB/oEdH6Lqao/QUJWsfww=@vger.kernel.org
X-Gm-Message-State: APuU4Z/crzzvXI4KUaTqiz9AtfcBll0/P0WlJsIuAlqKSILE19tEAK/b
	DQP4BJV7MkT/F7HkjXAc4/GWhK7wR5sQ3gG+4nAQc9P45yyHHkNm17kHXIeSuhbMw00=
X-Gm-Gg: AZFdTZf9oDndQnatu4GRf7EZQPARJ3ZNbJnpskTAwKhlM42gRvV+EWAa4OUQvZa4lJw
	v/yQDj2TiTn4caf2ccC5HdD1VYNm3gnSIluAs4/yLy/UDIqBJKnXN994WelUryjU7rCwAcucrqR
	tPOSZ5y2/7yI8/6GPvfZPBxIfMMHCPTDN5isXeKy51eL5bRVF8hVfHglmjlMnoeiunAQJq1ebGF
	JZMgoIBifEgqTekTlCxQQgfv29BbiyB3jy6Fk27HxJImivh3HSQf5p0nAYK8jcVo/kcSQMX5AXC
	GzWfGVMsR8B+/3xDRSkTXrYspqgIvo0T98UK4H/ypnZy5S3QJQV5UFNEAfNlRPoAWZfOBRAkDlQ
	cTQoPIGHIBaxfd+TdeRZwtEkF9Q9T5VMYDCOy0VfuOVtMr9JpaTiXcN9DlSxrsLxhWoS5V5bEmy
	lzMEreGXm6BVVg/yFL7LegcqJgO7M6yqATbKiAiVbWjw6xKFm9VOX15ov7b84qb8suBHlEjkhpY
	cj850ZRneFouL1hRlQ5S83p72iW7Pw3lknNUOevDA8dFRPx59dMfIlwE5FUnDdRhzhs2NaYJWOb
	U0jOHsewwnxDpIQSMTJdZvgc7mUJ3IQ5ag5oY9WfnuzAgIknNp6TAsdPIMf6xpzHPwh2pANWiRW
	VeSIjwvPvB+36PmaOSqOLdl5SX+3soJC0S+1zZ7t6255+7sU=
X-Received: by 2002:a05:7301:d819:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-38752173510mr11774813eec.38.1796664598954;
        Mon, 07 Dec 2026 09:29:58 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm46203745eec.23.2026.12.07.09.29.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:29:58 -0800 (PST)
Message-ID: <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
Date: Mon, 7 Dec 2026 10:29:57 -0700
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
To: Juanlu Herrero <juanlu@fastmail.com>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yedidya Feldblum <yfeldblum@meta.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 10:25 AM, Juanlu Herrero wrote:
> Hi Jens, Pavel,
> 
> A gentle ping on this patch. Is there any additional testing or info I
> can give to help with the review?

Queued up now! Fixes looked wrong to me, I changed it to:

Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")

-- 
Jens Axboe
