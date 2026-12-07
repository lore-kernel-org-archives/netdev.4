Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644992;
	b=W8xPgxhr/m0MzeRCA6zDJFtIgNP/+pRFJF1qHjfyS9J/QM0kgcWIU6qxuBGlPNQYFH5f
	 GGNhp4lBdUxdviUWf+u2COKp54hkxXWXfOAfLP24m8GKcG1heYhehXrmQU6COado1qYkA
	 hza8uUWZXwjnm4NVsrE0ZXFMcxafxxF6wB0MXZW8fWMs84//dRkpJoHQ0Em9TT4mJvd07
	 u/6ZRu+D//LOsMuIFh8n9ZX0UQSIKtB576h1zzCM0pnU2Sohk4Y8d64zFl4N6DkfYCE+L
	 7bEvoi0O1Q1if742KkwCy16d7ILi6onwzyJB4aeD5LiRNKWbUUt0ZxV1+fwAz88wT8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644992;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3RdBGQT7hetwvjhzmrWVNs2mfFmWV9nuLFP5g0+1XeA=;
	b=F0D+mNKJxeg4M2g72ZGcwEfjwstzbIBsQ/jDVSmUAWx5IqkTjIJsl04y7wdrj5Qfy0UK
	 IkEs80DnvpZPLf5quF2omcbrsnF9HDcgFvTLtWt4HgUusyJFH2esrH6FeCKU7M1jLWM0i
	 Jxfb3/hvWHC67oQpT3pbjIPfdsW9w6ETjRm2RuGTVUmzI3vWOfX2B1DBl0bf5nXM4rR+7
	 joyHAOIxxlb48HcpMZYq+wVHmVx/w1dU6HQujkiJZ3amsfVeqn8FFkbtHtBBpfzuSiTBG
	 WsNDFwc5h1r6kYYJPsX9pDsEjc69mzSvUbniikbsVW5qu64v5E0+JDk9IJAxSdBDMDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SNy0XRcx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hDGlaAtz;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C059606A330
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C059606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SNy0XRcx;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hDGlaAtz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796644991;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3RdBGQT7hetwvjhzmrWVNs2mfFmWV9nuLFP5g0+1XeA=;
	b=SNy0XRcxDtVik6ss+LIzZIGKKy9lNx3ID0Lm8HFsfYt1GLMvyViCaUij9tYPVQGC0WNIbd
	dOzIuvN+3poSpCC4VtQhzcquhefsBqNGqGrncZoeDZJQqUCl1QxuPuYeuQ/68zsQK/ZXFf
	QjP0DW7bzNZL+mUK/EPBEWw5WqracBc=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-711-hGeHc8YVO8GUDn8wB2E6uA-1; Mon, 7 Dec 2026 12:03:08 +0000
X-MC-Unique: hGeHc8YVO8GUDn8wB2E6uA-1
X-Mimecast-MFC-AGG-ID: hGeHc8YVO8GUDn8wB2E6uA_1796644987
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b9fde3044dso25304275e9.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 04:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796644987; x=1797249787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3RdBGQT7hetwvjhzmrWVNs2mfFmWV9nuLFP5g0+1XeA=;
        b=hDGlaAtzWa4fgBcylkk+jNb1qwMYLPWcq3/UuX5FgSPOp1aPcKK9oeVjDWC8MBK4la
         4AN04CzIJ6ChdaFoEf2OUTX7XWqvTmv/zEpwt4SW8bN7IYgEAdv0YtBDC02ejIrljMfG
         0bImis8f/+01QbGqz5uHRMQTGbnAVng468shNlhf7sqfaTGqD3t/bI8pDh4JpB9sy4T8
         fO4FTp7uWw/DJj5+mANS2L3P6rr1vMxXgYlBo6coKPebqnhX2Z06t58zlvQylzDxPKpm
         Wt7+bS22qpLnoaCEopkOpxAuAxhrrKt2C+STEHjiORab2nLGvU68qTDHP1g8RDIRKFvW
         C8+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644987; x=1797249787;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3RdBGQT7hetwvjhzmrWVNs2mfFmWV9nuLFP5g0+1XeA=;
        b=CQ4qRZdei8JN99WcK176E+GDI0ZIeBMHHxYuRtBm5SUVx9Z0EPsgnJu/MEc1AJ7QlG
         cCeT91FR+8va0h+Jo1uszJQJg+s9FcCoAomZmbvTwEKAkvlrug3sIGuZ6nTsZXZdsDy3
         6GBasBN9O7ZNflzoGfgFjSshU/o+WcAxkARoYXC1UOTpy8iD82ovvD157Uoev9V21cYZ
         o5ENU15ZS/bhVmqnw6V6yP92n8s7hNUmFSxFrhEGw55NZyukbYR+WRs1e+36Lw+kdoOm
         irkK6S7XYm14mKTmphv4F92GLX1MdMBGYhTQb+7glYY3UBcqoalIlc0PNnhZk8pl0h/z
         4PrQ==
X-Forwarded-Encrypted: i=1; AL+hErFij2v+gj9T1oQXkXlQ2YCHWvbu7sRrnrPKRyYE+lhEJNf4viMpfhri5YqPjxJdbV1wmlAFeNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z93IK75p+Xes0DC7uOWcaQlVytV1V2WvaNxs3CvKsSMYPJQVmiC
	1SYxe5dRIASZDz0Mbu/pRVot40OppY+jmopr86fpn2CwsYHo+VlW7b9Ak5KQNzcXW5cw1NsRdhk
	Dkk5xnkmPC63RjFrZjwlI1Cvj8FV8D+mFFE3LVRqpvjyMJzisrqVFQWXVFw==
X-Gm-Gg: AZFdTZejDhADWFNlpvfGBw+jMDk0QC94UvuOF4GPfZHWq3kigy46N3t7yiBA4IWtiLZ
	exfi9wOEpRNU4afGG063cUE0epjXqrqWHeHK7eJ+4fM45rJKL8v+ylnUGSdQp0cznrtNdyM+MBG
	23rO6mBUGEiWEnWZent1r1kehpWaYO1p+JDLVVqZcpo9T85olZHwb3BAitSSAnLZM2uHyLJer4b
	pwOWz//hQdYcswcQi0Od1ArQgckqPckEaF5NDLtHnYY/t0ulSsxh06xHENAzL/noA7b5gRI3F9n
	pt+oqm7so+sp0XO2DeZ6t+SsPO9dS0smT2J14S6iQWsUhSTQK+xfafXQ/29jP+UY35CouTQF19+
	drT8m+9dD48T76F2wkOUsaTjrKZy7TuFsF7SutRshehNFoUlGTXvY7zoFncaGCvgc9+0Lwq9rCO
	9icxAExkb58yDRBy4sq3wgExlak0K6bAU5TSN+ec7RqYE=
X-Received: by 2002:a05:600c:354f:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bbeb8dc31cmr212749465e9.15.1796644987405;
        Mon, 07 Dec 2026 04:03:07 -0800 (PST)
X-Received: by 2002:a05:600c:354f:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bbeb8dc31cmr212748555e9.15.1796644986881;
        Mon, 07 Dec 2026 04:03:06 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm544166635e9.1.2026.12.07.04.03.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:03:06 -0800 (PST)
Message-ID: <13e41ce1-7519-415a-b211-d3e755bc336b@redhat.com>
Date: Mon, 7 Dec 2026 13:03:05 +0100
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
Subject: Re: [PATCH net] ethtool: Allow the channel count that a memory
 provider needs
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Andrew Lunn <andrew@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>, Simon Horman <horms@kernel.org>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Mina Almasry <almasrymina@google.com>, Kaiyuan Zhang <kaiyuanz@google.com>,
 Simona Vetter <simona.vetter@ffwll.ch>
References: <20261201115458.1254880-1-bjorn@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261201115458.1254880-1-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/1/26 12:54, Björn Töpel wrote:
> dev_get_min_mp_channel_count() returns the lowest channel count that
> keeps every queue with a memory provider. One more than the highest
> such queue. ethtool_check_max_channel() refuses a count that is lower
> than or equal to it, as it does for the highest queue of the RSS
> indirection table and of the ntuple filters, which are queue indices.
> With a provider on queue 42, going down to 43 channels then fails with
> "requested channel counts are too low for existing memory provider
> setting (43)", though queue 42 stays.
> 
> Refuse only counts below the minimum, and name the variable after what
> it holds, as the queue indices next to it led to the comparison.
> 
> Counts below the minimum fail as before, and the message reports the
> minimum. Callers that only ask whether any queue has a provider, as
> the XDP and tcp-data-split checks do, see no change.
> 
> Found while testing an AF_XDP memory provider on mlx5, where going
> from 47 to 43 channels with the provider on queue 42 failed. devmem
> shows it too. Here, a dmabuf bound to queue 42 of a ConnectX-7,
> "ethtool -L eth0 combined 43" fails the same way. With a provider on
> queue 2 of the fbnic QEMU model, 3 channels were refused before this
> patch and are taken after it, and 2 are still refused.
> 
> Tested on a ConnectX-7 (firmware 28.48.1000) with a devmem dmabuf
> bound to queue 42. With this patch, going from 47 to 43 channels is
> accepted, and going from 43 to 42 is refused.
> 
> Fixes: 170aafe35cb9 ("netdev: support binding dma-buf to netdevice")
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
Broken from day-1, little impact and we are almost at the end of the
cycle: this is IMHO net-next material.

/P
