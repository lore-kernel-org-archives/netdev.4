Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026903;
	b=ij16muerlR1KgLWhrdnAmT6tdHNphO9fZnXZsVEojrKdZC0XbFgZlcl4sexcj9aTHWtj
	 cf5ylHnWxwUVqpN5bhECK1L3KMvq8rv0ZUT6qrLRPpGhWwoW/kGDYwepBjlD9PPsquD+Y
	 jh92sYFdyMXl2365HdV6c5eFyG8JyLJnuZ3BTh0mrgy0G9Bu7FnLojsR7dw1EiWNbtsM4
	 +yUIf8nQB1K3omVyPiBPTbDbsF0ytwpDOAjv1D0q7d5bs9i8Ai2rW2JrePtBa+uJtixp2
	 hNX7mAEcIg5j8uUIwvrxrCtc2p9xWpxlZCKcp3xByHqnyAE2wrK5stRGEcqvpSMda3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026903;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fe880ewzqS/WA23qFaRt2ZMRR6FL4q3JPwFwKlLf66U=;
	b=GNmTTmoKllpPBwG/tD75L8VvJ7yxRdHJdVaKxprpetv1sMOTTRFxKyWQscp9tIbozO13
	 X8Q3C4n5b2LkGWBgeVNyM1xWxAWZiFXakrZfhQSAHDRFvmK2sYWDbrDytVkx0T1HD2Uv1
	 V2fkzczIzk6KertOhx7ZbiRoIDzn1uZASdYLDBa4Qh794nGOI+gMrN7E2qdmgn7DXKjC7
	 hAItZuO3vF7tfO2Vcl1J/aAUuGq3fxqk4uccfLeep0iGxOCHtyJbr6yyiIrHnw00zQQzo
	 tClD7lRUmbvGB5xSCIPOg4XplAYh8Mrd4zqXmI8sZT5eaWcnxphFDylsrLipt4CZbsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XeAmd4jM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=o9gj9yPs;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F01606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F01606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XeAmd4jM;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=o9gj9yPs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796026901;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fe880ewzqS/WA23qFaRt2ZMRR6FL4q3JPwFwKlLf66U=;
	b=XeAmd4jMdFtgLEJHD4YjDd7H2qWaqtMH37GiE5UmQn2uwSHqvhBGhfYE9oKljaezs+HQSw
	0AxWBjJn9DCNAYAO/aqQsthn1eUX9p63DMQkHjz4+rmFjlxb8C2Ah0fTGBLvzYD8eIkeMw
	eZms+l1AODnh8jh9JnTzJVOl6d/J6+s=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-682-nHCsC2u3PKCEeevZYjHpxA-1; Mon, 30 Nov 2026 08:21:39 +0000
X-MC-Unique: nHCsC2u3PKCEeevZYjHpxA-1
X-Mimecast-MFC-AGG-ID: nHCsC2u3PKCEeevZYjHpxA_1796026898
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e00f3929bso5697460f8f.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796026898; x=1796631698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fe880ewzqS/WA23qFaRt2ZMRR6FL4q3JPwFwKlLf66U=;
        b=o9gj9yPslIIiDVcCQfx73x8dxvYY5MJZyQA4US1Go3E1JNoiidCzgZoBN/zxFhfRl5
         1zznhudAg66xZ90ORHCNhhOXvfNfzA/C5phijwAzE2fCyqEeR/X8aRIpH6QyxPrbLIJ+
         DqKhIy98a0ULMBUyFtZI484ZKyXf7eznU2YAFcEWkJI7I7HjqPFftwWTJNEeeg3M0qJg
         tpdJo5wdAN6XYRJ5c7QKlJlkoaBBzzgx+f6NDdJjCqgB820bebEP3oc/Vl1OPDfP/7NF
         1SzgTQqPQvl3ob+gDW2oorKLW42PFo1sI1WXILXvZDFWUDliTVGxjc/Zdg/QQ5CTrbA7
         ny9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026898; x=1796631698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fe880ewzqS/WA23qFaRt2ZMRR6FL4q3JPwFwKlLf66U=;
        b=RsIWM2J/6GNVRNJjowNTWtKdkGpUAHhGyhx0L0l2cB+xwWd47zgdWny/NteYC1MD3w
         bqskqjwxJZZf/59A8T8Mknw7wQ9u33/UoqsB19kLQBSdhYaRa95BzQ1SGZW+tJt09jvv
         uEKjUWggQVRtUKkxFlJY6p5ZtGKfvToj/S25Pi7TYQzHqslX6CYnIJuJVOUQVtzQF2iF
         17sMHlU5Jq5k+XGmkRD0FmXZLC9cUIHMz/cRV8RXexdhGhNyuGy1ThfpVoKSLbdQTv0d
         NWEjyH1s7yZRf3yC0fUAO4nBF1+QnqnA95lrr7W4Bb0yR72fhdi6wW0PdQ0GbXUgHSkP
         SbIg==
X-Forwarded-Encrypted: i=1; AL+hErE8b0HqiNPwVKCOzyOpM8OIViFJIAMy4rsTY7vni16sTS2S4bPtU08D0a3LoYu96gmwR4AGLDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CtBBPsOYEKG58w8rwheIZfQ20Tga9GGbCWPpJwzXq7eBZgArg
	452XlitvFSm0qj3ZlTc7cZNQrFOSeuWXKKdhhprzj7zTmYPTtGRbND5w0lmrv8w+PXHMqIcCGwS
	Ys1EXhsp31NPHooT/572xuouLOMfbOdeLxgHF5DOENrSe6mqPA7EG5dE+WA==
X-Gm-Gg: AZFdTZcZTs2qIfPKu6mSiz+Q87PHBjz/ukDZjO1WPG2EYHEiqwHu1zCmI+IdKqvUcjv
	9HGmeUSblkQWWCPmbd5jsOhN137Hc+1S3cb+X5zJqayimVDSl2XXj/AXHFPbiq2bKQlbjz848wC
	AXAFFsqz7YMKu6cQPdXzAtML7d6xCkTHEuhteRlKeyc7PDKfOH6rEv/vvauVLPYJLKVNkcU+XJb
	UYwKnqBqgwkVYWQA3JDh4r0NcClFP0k6548BBEXf0V9fXzHDsQv88nggoGflwRVMwAxJokqXWH7
	fDXZmOJxWXtaykdOnMcAL01TyvGAeBiHgNU1upGqMdYeX7+EqLeRGO21FZtVjr6j+F19QbkPkO1
	20lpf+eqek5DOIzg4rqylqGvKFzoSz97PkKBeOih+0+fgQHEXKi+Fzt+lKHCqMRnfETwfY6sZnO
	G7WpwcT2X3ppqDy8tJO40LCyjtgEtWc0p56HFRAxH/hgi1
X-Received: by 2002:a05:600c:6dc9:b0:4b9:f90b:1c4d with SMTP id 5b1f17b1804b1-4bb8613950amr552401955e9.5.1796026898211;
        Mon, 30 Nov 2026 00:21:38 -0800 (PST)
X-Received: by 2002:a05:600c:6dc9:b0:4b9:f90b:1c4d with SMTP id 5b1f17b1804b1-4bb8613950amr552401595e9.5.1796026897784;
        Mon, 30 Nov 2026 00:21:37 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1430943395e9.14.2026.11.30.00.21.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:21:37 -0800 (PST)
Message-ID: <13a68272-6b2e-441b-b679-53896229a78b@redhat.com>
Date: Mon, 30 Nov 2026 09:21:35 +0100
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
Subject: Re: [PATCH net-next v12 8/8] selftests: hsr: Add test for the inline
 PTP header on HSR
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
 j-rameshbabu@ti.com, andrew+netdev@lunn.ch, danishanwar@ti.com,
 d-qiu@ti.com, davem@davemloft.net, fmaurer@redhat.com, kuba@kernel.org,
 neelima@ti.com, praneeth@ti.com, pratheesh@ti.com, richardcochran@gmail.com,
 horms@kernel.org, vigneshr@ti.com, willemdebruijn.kernel@gmail.com,
 daniel.machon@microchip.com, edumazet@kernel.org
References: <20261125-hsr_ptp-v12-8-9ddd2a73cb90@linutronix.de>
 <179570404248.3135.7481792168822818977@kernel.org>
 <20261127081254.HlnpJH-F@linutronix.de>
 <142fd89e-a7c4-46e7-820f-51398743a719@redhat.com>
 <20261129205339.yaDN_Oas@linutronix.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261129205339.yaDN_Oas@linutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 21:53, Sebastian Andrzej Siewior wrote:
> On 2026-11-29 19:42:23 [+0100], Paolo Abeni wrote:
>> Is the mentioned warning a shellcheck one? If so it can be explicitly
>> silenced with some explicit comment (which is the right thing to do in
>> case of false positive)
> 
> It is. What is the best way to move forward here? Repost the whole
> thing, send a fix for 8/8? Resending just 8/8 is not working.
Please resend the whole series with updated 8/8: incremental book-keeping
is hard to track with the PW tool(s).

Thanks,

Paolo
