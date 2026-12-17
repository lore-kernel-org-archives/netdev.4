Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497422;
	b=IWVtFzcU6FIW4eNMBXZkna4tSy1zQobxXxhWcwsnSCsJMqDcESXCWlv9mVsq6Ak2BawT
	 NiFjokiRr2XqCc7F+VRuCdyucCYXhKxZSI+mTFCI/g3yniPC0Yl5Dk+/JzeVffrtbZhef
	 MnZv6cemH3jobf2FoJtIfJY+oAQvGVWWdaFdiY7zSeVZ399CNy7Ww5sr0wFD5cBYg5KiZ
	 ZHZ2G6SvpHMgYYqwYoG7pQ8eTd4ss7EwVUrTtLTTH14WpNGgBFsMmcgIYUWJsbxaKohXg
	 uS0aGUv/g4yvN/dk9hM3A1P4WzlKwGn9g6ABgQHZx0HS4KvTWfOIRnvzgXjjy6qmOMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497422;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6R2KF1NYAcrj0w1QOsfzBB3gGEbAFvdgromS0LZWlUw=;
	b=TO6FfMe7W4jBhOTi0Td0kG5sR+D34qkaDb+r07NcHgSpwyKub6K4S3uPK88qal5o+Yju
	 ksfSPwGzd4sBPdtZzeZ7rr3yDq8IiGuarFhY/ylrIWJaz2bxb+ZaG7K048h9D95WbwSTJ
	 ily2zD2hVrWvh4Y18Z+4j6/4HI0G7Uwxk9UdOy2ok4RSgbF5b4Z3jxKfvBLkMtBaJcMBS
	 hsl9W6u1THLH+ccwJYqRsgz79+o7fQRnfVzD9GLOkYSAaww+6m0tuTcllcP71te8VcIaQ
	 tWx0ymf+9i4g/tdnBz/YW6rE0EnhlbCWiiy1hEmRiWs9m1G34nSrLEkXd1D4hbAvIkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hVrfvcma;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Wtyj1aee;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F230606A696
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F230606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hVrfvcma;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Wtyj1aee
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797497420;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6R2KF1NYAcrj0w1QOsfzBB3gGEbAFvdgromS0LZWlUw=;
	b=hVrfvcmarbbEFBh/qTQ69aBuij0baAeqTOUAlYk9KinrzUiqn1FCHtctQxhcs+BGBAINaV
	2KxscSv6iKciw1WAfQZyaPNuJKI1nfwShsUI/DT3fpKp+PSY8Pze9SgXVj+CtpXZr6Jbxb
	syvSx6KQM7zqt9Xbx0/7wypkB3HebZc=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-662-fgfhhIBPNkGIbukxt_sq9Q-1; Thu, 17 Dec 2026 08:50:17 +0000
X-MC-Unique: fgfhhIBPNkGIbukxt_sq9Q-1
X-Mimecast-MFC-AGG-ID: fgfhhIBPNkGIbukxt_sq9Q_1797497417
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4eb3f785deaso350842f8f.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797497416; x=1798102216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6R2KF1NYAcrj0w1QOsfzBB3gGEbAFvdgromS0LZWlUw=;
        b=Wtyj1aeelBCjRIdK9cuCLB1XQPGK+0JA2fsP1J6JMY6sh/zzkZ7b4p7v8iDyaUdYtq
         S2p92qBCwqyNQkPbHIsqNCmMwA4v1F5tSX6XyWHYCwwtfjzAxoYJUf4Xks0QG+O3siR5
         jZM8x7lFo+JOXQ9dXsIfpclqi9MO+siuu4Tz9qssi6FkzJnpQiJdkJ6TgOGYrv33WgnX
         SsfUdEMJehzJFD6waLpNFipUzK62S7xxMVxQJnuP6VcIppVjPa2xgopX3MfisekDPiGP
         ucwyKcZuqH1hZEZA/++mYtCbHNRU3tD66yJGCnC0qhbs0wCjxqjuddNNn2fhnfow8fXr
         Qu9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497416; x=1798102216;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6R2KF1NYAcrj0w1QOsfzBB3gGEbAFvdgromS0LZWlUw=;
        b=lQ/fKsNi8SfJZtFkzQtalnhu5r1BS/MRfUEd1njXyPK67GrUu/RLCtY8ZWvRoEUI21
         aBbwJfs6BtyRVGKFqutWF+uihLNqjT9P+Chg82zgJx+o4MBCTWBmfQPJTIQYF6gWhgOa
         Ou03jxbljPQGtG6eWZn9Q7coDVwdSK8PRdnSfpOT20JXeG7O1Di1N7LfvuCr5lQbm6Pr
         EeHR3RNguLH/R/KGZ5lLIRtHTvWQdjZFIWfDItV6hbGgxQ5xFGjRZBmHpu2xcF5viCBQ
         2yoAxa+pNtQaGfFUQn306/sAjXWxPxWHiUW+bYc9nunQm1LJnS4jKkLfHkPij8Rse1+c
         uxbA==
X-Forwarded-Encrypted: i=1; AL+hErG0xA4WiHy2qZgIaK0coHd3TOO2VD4+LwDa/FA6isbjYAjY9a9ZrO1q7vyOEUe0mHJ84+uT4mQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHajK6RQyaeBRLnvEuy2jpFNHesWcPaMVVAINJLAh1LLGghG2D/
	yM6Zn9O/Y5YX6UBUFZIT14QdVGwAEyjNlJ/GUse9IMERka4JJor9EHZYyGefcywHphXbmIKqalq
	KtL+PX111MuH0M1BUPeDbuwKP1RexlJqrtBdyit2U8PQ6gzL9Yvos/Qdbpj/7IDNEHQ==
X-Gm-Gg: AZFdTZeLuwJi8otdlqYzanRyMaKbY+d243J/Ikiv0UkKiUHbtHhAkq6Kd40Z6s2bKRP
	Zu2DusdYOUxfbAc0bIofySbwlb64vDLU0be4lG/rt5ulrirDjWDzZcRs4PJjwJwAm3TEf+1o9Ch
	Ay3JQto6HWcqyKpvPUbom5yCEhT3OIRqt7YhTkIjwb5vpLfNVFUDsxMKHkOPt0gdxsjFpLle2P1
	oA3oLx/FHNOWFrsLzKKrZnSTic/f0biehUToRKmSielGNWxz9tALg925NmAeI4HbhRK76BEAYDJ
	6KYK+qeFog8TSULJb+dGiZmVst4AYEzFGSEbx613o0V0e3qjE8lY3oAtj2IkJGm3A0T9FaRKu7c
	YrwX0jnBLLN5HDgrH2n1PhXTIdk93cqHMoxUop2pOd6EC0IvVy/p5BCTpV++rHIV9fif8Iwi0mM
	STJrHk5nURHn1L1MKX9YqgW43QkprqxFy46DR5ARMC
X-Received: by 2002:a05:6000:2489:b0:4e3:7b17:2463 with SMTP id ffacd0b85a97d-4eb83caac3emr5513208f8f.6.1797497416501;
        Thu, 17 Dec 2026 00:50:16 -0800 (PST)
X-Received: by 2002:a05:6000:2489:b0:4e3:7b17:2463 with SMTP id ffacd0b85a97d-4eb83caac3emr5513157f8f.6.1797497416009;
        Thu, 17 Dec 2026 00:50:16 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1e36sm2286294f8f.59.2026.12.17.00.50.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:50:15 -0800 (PST)
Message-ID: <4109a1a1-df55-4d9c-9d59-264c9243d9eb@redhat.com>
Date: Thu, 17 Dec 2026 09:50:13 +0100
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
Subject: Re: [PATCH net-next v2 7/7] eth: bnxt_en: restart Rx queues when
 their IRQ moves to another NUMA node
To: Jakub Kicinski <kuba@kernel.org>
Cc: davem@davemloft.net, michael.chan@broadcom.com, netdev@vger.kernel.org,
 edumazet@google.com, andrew+netdev@lunn.ch, horms@kernel.org,
 pavan.chebbi@broadcom.com, bjorn@kernel.org, joe@dama.to
References: <20261120035214.369158-1-kuba@kernel.org>
 <20261120035214.369158-8-kuba@kernel.org>
 <3071ab77-670d-46d1-aa5b-f01274b5f7cf@redhat.com>
 <20261216160952.67f30cde@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261216160952.67f30cde@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 01:09, Jakub Kicinski wrote:
> On Tue, 24 Nov 2026 11:02:31 +0100 Paolo Abeni wrote:
>> Sashiko feedback looks relevant.
> 
> AFAICT all the Sashiko reports are pre-existing bugs.
> Sashiko doesn't flag the as pre-existing because they used to only
> trigger with TPH, and now trigger with on cross-NUMA moves as well.
> 
> AFAIU TPH on any moderately recent AMD system == an L3 cache
> (which is <= than a NUMA node). So if restarting queues when IRQs
> move is a problem the TPH logic will trigger a lot more of those
> than NUMA tracking.

Thanks, I was not aware of the full context.

>> On top of that, some systems (many?) have irqbalanced enabled by default,
>> and that will move around NIC irqs routinely (!!!). I'm wondering if it
>> make sense some flag private flag to make this behavior optional?
> 
> irqbalanced still touches networking interrupts? I thought (tho no
> idea where I got that from) that after decades of step 1 of networking
> optimization guides being "disable irqbalance" they got their act
> together?

AFAIK yes. Also I think it's not the only case touched here. My
understanding is that restarting the queue should increase chances of
dropping packets when moving IRQs around. Some users may want to keep
such drops to the minimum at the expense of performances after the
move (RT/zero drop use-cases).

Possibly a tiny reason, I'm not sure if you already considered it.

/P
