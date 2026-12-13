Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134921;
	b=FbV5UM3t8aZb6StnZkOSej462CEmGUD2HfoV80fB2VmjYrS7qOkHo77FfVqLsVTIOO4T
	 21h05DVfOPqbgw5zLwu5Wf6OzcamCHbkjV1BgC7NTLrTWy5lpNU/0fQKIawG1/Iptwvjw
	 CMLAxTYp71g5SSfosvQDfo1cY2jNQ3Vs9wXHCDfsMUc9rBA8eOire71L7tObnAJVdDPC1
	 Yd3mbzcMjpqCRI2MmYmSx9BK+oXRtO/E6WTATFMTQop+Mk3jWTLQSwUrGEr7T+hWBt1d7
	 iswx0N8MtceeMPBP0OLSLgeabC6is/j00uGdT8eE/DMB8o29Q41KpGP/RAn3hr1SE8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=B9x573TBH05PrLLEdKZsYYoq3mb9atz16zgp3pZRFA8=;
	b=ZYbCi3wGUdx2fFi9O8NZjYZRdOz2APtaAEXpdEY3DXixrV5pEKPLwMq2x/MHH5RpKXnG
	 RAWDiS+tVzhPuZ9fN3Qu1pQBFr4LTZuZuXkj1wF9+hL/1w8e7VEG0kBYsqYwGzeShd8ex
	 Q8JpZu7Q7nj1jBnCVOyDbtaV8YE0yvsTh7mas2czQyY+zn7gPtHXHodhixorHWcMaDbt2
	 SqZcgZmCQaveru4XzgIpkd5bnd4WOVLl4Q1Uo7FLnucMhvlPFn177plkln9zxqBeeJtI2
	 xdcF80LdG1wubSifB4paDe6xqZdgjkPCMGvJZTjgEMZbYMsv+ER9JYgK0xGOVX0fKcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Wj/JWKG6";
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04AA606A33F
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D04AA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wj/JWKG6
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b08031759so94528185a.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 20:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797134920; x=1797739720; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B9x573TBH05PrLLEdKZsYYoq3mb9atz16zgp3pZRFA8=;
        b=Wj/JWKG69DsGPcqhU32KH5ngQVAxUl7wguaJkQfm1ffPLSIzWIloTVuZiWuZdCPDRw
         MQcOwgzVFIxbgA0C+rwu2LK+SDDKGvRpPQTu3wN66HCq7dVrxnbjlDq1Xw7tdB5fjKnp
         X9Njd4wrG5zpmUSYOBVmZMtLfcGVnwa989btzcOzeV6zxYUCQq3OZNE9rqB5zlh6nmon
         QY1rwO7AQiXklbcGNSgyYBWgIS8YuMgjadEdbxoqREn/z506Z3excbT0fy5EaL9koKdH
         W2UWVTUNm9miN2FnJBufK+jAOIV6e+P98YHMSboZwLB4HMv7dbhIXOEeyXFHp6iO9+wg
         WjQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134920; x=1797739720;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9x573TBH05PrLLEdKZsYYoq3mb9atz16zgp3pZRFA8=;
        b=caCW67uD9RuhP1a9gZnFWWHX3Sm249UV6vfmHNOqbN9JvU8k0seHvdNA5o8ljr5eAX
         +lEbc5/4bLrnspCKVpSJ8Lw12wak3c6UJ8k/A42BbZXMhDM3/8jONdmBDraRQqJUVrKr
         ohHch8jPI28azmgj5mYxHq8mlfrTvTsJ77qCxtghoH8HZ5/ALsqcf9Bw3CU4j0bxkd1G
         mPcLxSBny809Jmf1klhboQTpLG4ZPzFSWUpizuTgAxHNHDAj3zgUDQCjJdSrNj6fVRlI
         LjjkRqiw3gIeUPS3QbdYlf3ALMWHmJkR7aTBlS2H5X2vDPLh7gw/na8DxUq3kUX2Xy11
         R0nA==
X-Gm-Message-State: APuU4Z9l0DdG0lYpo5iYHlrhlJoaQxpFgbyf4sgKfh8N7Dx51HSzcCHI
	6L6WETMB21125/jjy0uTrIi2rtl3DNETXufTUXcp37ePWM/cDyfmHZS+vn2Rg24b7CfsEnOO2d3
	Tas2oQmAHkQ==
X-Received: from qknpi35.prod.google.com ([2002:a05:620a:37a3:b0:94a:d13e:45c5])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4502:b0:944:a46:5c1f
 with SMTP id af79cd13be357-94b00276643mr470603785a.40.1797134919651; Sat, 12
 Dec 2026 20:08:39 -0800 (PST)
Date: Sat, 12 Dec 2026 23:08:39 -0500
In-Reply-To: <CAMr8Ngr05M4bD_PbgLRYBNAkS2VAK8uYv7J3VBXj+BEdyS99fw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAMr8Ngr05M4bD_PbgLRYBNAkS2VAK8uYv7J3VBXj+BEdyS99fw@mail.gmail.com>
Message-ID: <willemb.76fe6f67aae4@google.com>
Subject: Re: [PATCH] net/sched: em_meta: reject out-of-range INT shift values
From: Willem de Bruijn <willemb@google.com>
To: yealux <azaalijani06@gmail.com>, jhs@mojatatu.com, jiri@resnulli.us
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	stable@vger.kernel.org, syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Content-Type: text/plain; charset="utf-8"

yealux wrote:
> The meta ematch stores the shift values from the userspace-supplied
> header without any validation. When a packet is classified,
> meta_int_apply_extras() shifts an unsigned long by that value, so a
> shift of 64 or more is undefined behaviour and triggers a UBSAN
> shift-out-of-bounds splat.
> 
> Reject such configurations in em_meta_change(): if either value is
> of INT type and its shift is >= BITS_PER_LONG, fail with -EINVAL so
> the invalid filter is never created. Reproduced with the syzbot C
> reproducer: UBSAN splat before this change, clean run after.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: yealux <azaalijani06@gmail.com>

Do you have a more traditional known identity, per

https://docs.kernel.org/process/submitting-patches.html#sign-your-work-the-developer-s-certificate-of-origin

Also, please resend using git send-email (to avoid line wrapping) with an
explicit [PATCH net] or [PATCH net-next] tag so CI runs.

pw-bot: cr

