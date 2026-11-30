Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058326;
	b=i1s2CZB6nNjV62b01OM9gYG+r39qCqvFlg+qxG+r3iVDcUEENEkFZ9Ftv3EDC7tMnuKv
	 eG7CWEtjKpl5yMt1dW9zwVn4Fnk0RnzVlYu54H5cmTt19+Lc65fwnWgMrGiGgKeg+uSA6
	 sEEJswvkKUngH//J6t1c7iMVWfXS2uRG2HLSNCacP2k8L1mSE1Os8jkGx9WagKjgdo2VX
	 vfnRGPuhKoCzKL5Ik+VCkAse7ryPuhu3U4U1ojf0G+i+X/1K+YHKC6mPRt8PiPHUpv/yU
	 Xq2sx7fcx15liF0NAOnA8MxeG023YtsYkKSwHu1PP/HxdX2VUnjyP1j5oT0/vE9x1Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058326;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4wDG2y2SeN2tb9imvHb9xCL582cKvvY+SnFA5TyJffA=;
	b=QarxEsOv02o6smc6cwm32kkXnP8GIgUli11WKW+OU7LcofImjzw9Uim00vhC1eD8kcP7
	 rzgBjmzPlCxRtOqHFjrAUvlukOY9zEGNoKn12P7JfyJpboNGpWdPoEcGUZbPeuyMN1sg0
	 B5INe5jibGUZttOi07CvuTMkC3rQpQpWcy08VFjfRytqtUqYpamXOD+N4QEpTjTHgfA4F
	 GZi5Pepl0TLOGVczkOxOlw8tPTqjjr/bBAevJmamr8hwC+IvdKtxDFqeXtjw8GbomaKF4
	 3dRABAsaDmV/MgYL3X1QpQKie02n86kKY94dbH2/FkzZz+9BU1owyzIB0FzF41nS9gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DuNmytqe;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R5s2Ljvj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7751B606A332
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7751B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DuNmytqe;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R5s2Ljvj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796058324;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4wDG2y2SeN2tb9imvHb9xCL582cKvvY+SnFA5TyJffA=;
	b=DuNmytqeI3X+QDVIvYmtQIbEQV1BBCclc4J/Cm3HFtUYCp3RIOFh4AwkcCC5JdA02aU1UY
	Y4izbQuQy1r1KLi2/TWMV+NisJ4PQL6fbbkQUeddnKcgnomK5zmiaaqfS0x32qyFs7V9nU
	stjbG6wsATQz23zujM+H3Pq5mlJe/LM=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-695-ECcveSHKNa-Bhj3hJK4zwQ-1; Mon, 30 Nov 2026 17:05:22 +0000
X-MC-Unique: ECcveSHKNa-Bhj3hJK4zwQ-1
X-Mimecast-MFC-AGG-ID: ECcveSHKNa-Bhj3hJK4zwQ_1796058321
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a7c864000eso6305204f8f.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796058321; x=1796663121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4wDG2y2SeN2tb9imvHb9xCL582cKvvY+SnFA5TyJffA=;
        b=R5s2LjvjRKDvYVuVWjst/tHVxyj7BsYXGvnN4kGqx0bGq8z4jGwPL2tJyI2yEL0Zhg
         EHGIRXoakjHRQQM3YcrKajyqDA4nRWqhSUu0eZWYsQYvZ8mcj9mH4Q2oMo9G1k3PCcuq
         ckwL/+W5Cgaf24VxtgaJ90Rq07+sVgN7nzlMItqt+DY7iHE33QUcKkfilC1gevjR3yZl
         3IyLIlHUlerG1Z2FnOGyBft2kc/oVrdeBTR8lOQADKEMEFw28vs7v7oXa7gdnPmDObiL
         9pabTladpQM39SFbeo/WIEU8lzZTmFCfWJ24JOK96dTjPdu/r7ZTTCk4bqwu4BQDHXdj
         xVNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058321; x=1796663121;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4wDG2y2SeN2tb9imvHb9xCL582cKvvY+SnFA5TyJffA=;
        b=lykAWGGsuG98t2BWUTvyGFcsbKxCYp7kYcDeX9jrGf9ncHtYlnEwWKBr4jFmgY6pWa
         ibLkl32B3MRXHwJlD0aqa2rKyrf3kbmrXmsGTy0G3zjnh9R9JDpCjdDYxWGke3Ex+3No
         BgzaJvaVmkmzX0w52lLVyBOk4k5P9w8aIh0EbptnGHizCZvym+VaGBbRmlKUcKYeBn7P
         +WuTdLFs0X9YjhijvQIV1GQdeRZeNnmvthFIsF8AY+iWwy3wUY+y/X6z7HvKLQD/0g5l
         FLyqiYlb//c60aYA7s2YK6SfBEtcqnSCKH2p53iP+MOzgw/GNUZS1xBpwPYw5qYZq8+f
         8ghQ==
X-Forwarded-Encrypted: i=1; AL+hErHoR19/HiMNnMr75BW2Z2BbpYyGZFf9Kk7GT2afAd30oqOp8vCmM+2PdQ8POZke0H9xiSph16E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+46AQoHMBZy20/O6On3MaAvb/SJ1AtPt9JMt1O3Xy/Ub4KAALV
	UdrkvGPSWdtFj+g0iHUE6YMU8mHo0hFehIBVn9/oIjKzG/aFED9JIoS3ghSUUwHCSn6MCeM1MLy
	GRUs1WpfnZR4TK6eHc5RNGNbYwZr3JiReYbjcu6A3ZC2JUlpWKwe3cCANBw==
X-Gm-Gg: AZFdTZdq+ii7n8Fv2uQmZJwiXVphaV4Ln8wkB9mFmsOfpBJ/L5X/LSqYRNopYjZICBJ
	ZLKGQ4GgcJqHQEFnPpo4hZTGm/N6r2QGDh9YOiieYOdH8+63x+hG4zCiZg8edlbI8WKx0RKq9ZI
	mPTnp5ZsNTgSVCMEKlnXXq2NCMYw3xvulikp0NH/87b2DVxMBhMALePr8FRR7jthR663+43ISOS
	ik4Zy89jT3NAytDCxa7myX29rlc8FB39satOiwMdx8jgwv4S9AZzCYij53SH8XjJ6wvzFigMHQY
	VYM+GZQafWg2qODQx/XO9Nx80teY29o8tUnyIdpVd0qostz9a1VCeWfuyqdTFrgBY4cc3tY4fjy
	+IYE0lwUKho5PQzr+iIkbRJ1k3/z02ES2txXMlMDfS0T88UgiRuMbwFsbtT9vETSxZzdW4aL1Gz
	B1hRhB9wffr5bNF0uAk1IRqgF4ODG6sg==
X-Received: by 2002:a05:600c:4f48:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bb8893ab9cmr731923055e9.29.1796058321032;
        Mon, 30 Nov 2026 09:05:21 -0800 (PST)
X-Received: by 2002:a05:600c:4f48:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bb8893ab9cmr731922035e9.29.1796058320321;
        Mon, 30 Nov 2026 09:05:20 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm66396730f8f.2.2026.11.30.09.05.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:05:19 -0800 (PST)
Message-ID: <c9803a51-d3bb-4ddd-9e97-5cf4e6d0cbf9@redhat.com>
Date: Mon, 30 Nov 2026 18:05:17 +0100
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
Subject: Re: [PATCH net v7] arp: Do not update neighbours from ARP in L2
 multicast/broadcast frames
To: Star Chang <starchang@google.com>, netdev-bot+sashiko@kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Julian Anastasov <ja@ssi.bg>, Johannes Berg <johannes@sipsolutions.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, wangroger@google.com
References: <20261123144535.155300-1-starchang@google.com>
 <179553165359.3135.5730863120205025514@kernel.org>
 <20261125055416.1987174-1-starchang@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261125055416.1987174-1-starchang@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 06:54, Star Chang wrote:
> Thanks for the review.
> 
>> [Medium] Should these packets be consumed instead of dropped?
> 
> I chose to drop them because, with the knob set, ARP in L2 BMC frames
> is rejected for neighbour learning, similar to how the IP paths drop
> unicast packets in L2 BMC frames. But you have a point that ordinary
> broadcast requests for other hosts would then show up as drops. I'm
> fine with switching to consume_skb() or a specific drop reason if the
> maintainers prefer.

If the diffstat does not change much, not the patch complexity, please
use a more specific drop reason. Otherwise consume the skb.

/P
