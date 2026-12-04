Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381862;
	b=fg3NafbuItmjxSp6m4N5b3X3j2DM+yQphSpzK4ICKhxLgW7WX4Us6tH1fUIl6sV4Z3Ht
	 m85zLyd7MbOB88QwB3MLkDL/y24PQeHlOtdmJ8x0u0A43/WKD4WGBPs0dkpZFdBsbR2Gi
	 41m6O1WE/4rA3c0SZgfVA9t0bgB3xmu5kk7yw8LCH8CZGsAj3f3GNoUrJ4TiM8d+WHUY5
	 c8m9o1e8rFUp8KSjnWD63LotQ1qfMo8qpct7gxn0pNAFXAwaxz6Hqo5lKFvnArEN5ZhPY
	 IVqKKnQ2QQBvBKXhCvGya87FSTLz2z4Qe6u6o0XHuiR5cnug9Ys1I1VIXEUGgSRKyzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381862;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OlH1RNnXpNMhPRfZ0EwADr1OZ/yMJdUUQ4pkmJ5fjJc=;
	b=DquEjAsZU55l+lnLwyC8GLps7VYayZYyQTVfKcd+4nKrIVamJELKuBk0qldaVX6LyE0J
	 LnwZvv/6dw9G84/34DM8X4mI0yVjAoTdAseZT5/RyFyxIEGxwC/ETQghBZeUEeQ0zOdfc
	 S8RN3K1ojro8IHL/wnkAr4n3mTyrcnR2M8BWe3MNINajF+rVM0zTAYwkTLF/QGxrD0YGt
	 tus83vcaeec4hjvUE5y1WMc9p47HSgRR+f5i4kbB3M7J7j8HU0bav750ZGho4GDWXov79
	 3drqFMxMI/+RgVVkjkuzdh7qnSWRVY3Kz8k2Tqo29lQPtzbXTO7t1F2WLk1n/PjfObQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="RShDTCY/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q+kuKYYi;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD084606A32F
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 10:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD084606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RShDTCY/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q+kuKYYi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796381860;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OlH1RNnXpNMhPRfZ0EwADr1OZ/yMJdUUQ4pkmJ5fjJc=;
	b=RShDTCY/Q6Qw1YChZzdEly4CS4nLwmzkMa3EiyyDYp/y7lPacQLDiEIRwI4LpneY1HONMn
	KNTkjwl5SCajBB/aG4yEWDTe6JiEpYl+02gOL/FTcPY96F9y3KD7xarFhaEASvgeAQmK3z
	lAn8r1kBKFKU9UlWqMOrF2JggaZICRA=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-558-iA0QR1NlNNqX39VUeIWMvQ-1; Fri, 4 Dec 2026 10:57:39 +0000
X-MC-Unique: iA0QR1NlNNqX39VUeIWMvQ-1
X-Mimecast-MFC-AGG-ID: iA0QR1NlNNqX39VUeIWMvQ_1796381858
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4d0ef152962so629391f8f.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 02:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796381858; x=1796986658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlH1RNnXpNMhPRfZ0EwADr1OZ/yMJdUUQ4pkmJ5fjJc=;
        b=q+kuKYYiX2mHyeJ7PPDmhymgSSxdMFlSbP+VycC1Y/Mx7sjWqJtAnCKTW8VOZ8hrks
         e+jUj7h/74Iwjw54wDqRuMavg1ZHPcW7bz7tljsa6w151Z/+WVEilV/2LlDWkIfsDJif
         KMBCoe8knN2GotNlJJMglRmCFUAoWbz89vBkMG35BL0kKSvHtfrOif6yKPpYmglQBslu
         0xov/S+lj0R6p4ilLSMLRrVCqySd3r2LjRsXpacQ90Gub9PdO+cnTqQBATfkYMXUjUb9
         RjansY5cXABUcXxRyc2zGFspK1ophWHrH/RJnJy1hPH9qYIl81+e4yEoUQ2jhkK0tFob
         XLoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381858; x=1796986658;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlH1RNnXpNMhPRfZ0EwADr1OZ/yMJdUUQ4pkmJ5fjJc=;
        b=AHLlbTMKwHwGJ/ZnXudi9nz3tFXlnW8QXihqHfVyuK6S2L4KmLgLpPjbBeh5W5COS6
         BBaUbV/c8CR5TZ303EZjqtV9JcYaaDa6aLShX1qokq54AY5inl5HPNYSPacrnmqPT8/Q
         PYG1KTO5UC54MfmgvRwgJ4/WG4w4RWhgbk7bOGJIlNlF0cOFm9LlezDhyDjus2UQLOVw
         MNKWUiNnvkEaDjLzvVGb8F1bve6ut/myHTWstHCiDVNtMFeyA1/ZF/HMKB69AfLL3Fi0
         nGUspDUGD1ITjIKY+j9qrRj+wfW2IgoAvXJpzcKoAzngiChm8JKkiulKdlxtqR5gNkzs
         nqEQ==
X-Forwarded-Encrypted: i=1; AL+hErFPnl0p/HCXbbRhdAdziQd5i9Ih3OhQPEDtKuk/LNpa1P7gZbEaxVcNTScV8LVqiRH15dUA0Wc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KrEw+XfYv+gdQDjMMBluRgmstqMcNg0U9gjkB46bgJ2DbhyHP
	ndzUCjAVEknNYPBGD5iSJ05WdB7GRoI7oK9nfQJb88EK1tGGo7TuOLrLQ5JYoG7+GLMJmQh+GPx
	kdmKAkbasAm+mLMxd+5b1+jXgYdS7FCba51FHT4Well7P0Z0rcY1TV+rehA==
X-Gm-Gg: AZFdTZcIiiuNA3bu69VHXYj/+2TowzAb0FAe8G4SEP4BCcsWHM0e2/74v8Vue7FmECd
	gjHLw6iN2t+ov0IGtiGO2MXf1aYyI7o/eln/Qmdwm3QEnq/PNjd2f2WLNzMyev7usCl+TJMkRUi
	V5KtnrkxEiUhNxEJiSBTTmz62d3eSzdISkc0RIl7LefM3/0tNLqKchHtvTVDk76KqobI0uE/m0l
	v7Nf/Ng9DrgRvjXO+ygKS/w7/qNMxMDnaLdVKNcm2izZY61/IUSA2lu8E00dzzhiPPtdE4wRZwo
	cI9BlVPwX3P0kzc4yVrp0yRKIzefYqn5LR+AqeQXNsyXxhtIEwwlKagIO/zIFn0YaNqT32A/cqe
	+9O7NUYvrWz5bwJKnztuXCN2pGH4a4+5PHcY3l2YL3dTVgBS13PXx47pP6fsO7xSZanboVDJpau
	8cpwMfkRTqk1koYcJzWErMdM98w4KXO62Yz8XB8dZUGjM=
X-Received: by 2002:a5d:5f85:0:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4d1e8dbcf2dmr3103157f8f.15.1796381857777;
        Fri, 04 Dec 2026 02:57:37 -0800 (PST)
X-Received: by 2002:a5d:5f85:0:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4d1e8dbcf2dmr3103103f8f.15.1796381857328;
        Fri, 04 Dec 2026 02:57:37 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm4519352f8f.32.2026.12.04.02.57.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:57:36 -0800 (PST)
Message-ID: <59dd8946-e327-4847-9bb6-99e9aa5e391d@redhat.com>
Date: Fri, 4 Dec 2026 11:57:35 +0100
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
Subject: Re: [PATCH net v2 2/2] selftests: net: test IPv4 nexthop fallback in
 the same trie leaf
To: Yifei Sun <yifei.sun@inria.fr>, netdev@vger.kernel.org
Cc: idosch@nvidia.com, dsahern@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, willemb@google.com, horms@kernel.org,
 razor@blackwall.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
References: <20261126162538.2509994-1-yifei.sun@inria.fr>
 <20261126162538.2509994-2-yifei.sun@inria.fr>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261126162538.2509994-2-yifei.sun@inria.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 17:25, Yifei Sun wrote:
> Check that a lookup bound to dummy0 selects the preferred route, while
> one bound to dummy1 falls back to another route in the same trie leaf.
> Cover both a shorter prefix and a higher metric for the same prefix.
> Run the same checks with legacy nexthops and for IPv6.
> 
> Signed-off-by: Yifei Sun <yifei.sun@inria.fr>
> ---
> v2: Moved to fib_tests.sh. Added legacy and IPv6 cases.
> v1: https://lore.kernel.org/netdev/20261121182031.36626-2-yifei.sun@inria.fr/
Please no new test for 'net' at this point of the cycle. Please re-submit
2/2 for net-next after that the fix will land there (around Fri next week)

/P
