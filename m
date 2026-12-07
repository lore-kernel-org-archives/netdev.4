Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637731;
	b=y0SGGkJiTWwKA4UjzisIGOn5i8OGOfeoN2kquMENseYOBCMTl3YltebbuOqAPHwz/8Fc
	 8B+mW2Fnl1ko9YdfNn0agulCcHIhPjQrjIP9DfC7GaGE7Yj4+HWERXJ5WPXq+klrpJ39x
	 +e6H6PhzZq0GqxeUwchLR4zom4scy0X/dbQ2eVizKO6+V5x4TiZEotTrP5ZHit2mLvjyx
	 ZXAueAnILz7DUeoyKD/GK57ZG2H50WOPJmCwYdtqXZGXHH8kosdgWo+TpG2M+0ycbb4sT
	 xvqhTC0js6YGgi8AR5VAayhYpzi3jlrHHVnjyfcQDjYY/Gnp/aNWGukaywtxbSUQYjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637731;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bQk04JLVuhwvrXn8Z69wyMqMm/Q/NIvkoNyOqrfvBGc=;
	b=K0Sz3jV2GuIIoSFWSar8kHzMokPFx4ByosobSRMbOu4hCzibiEjkr0a92f3bnjPZVd3p
	 u2OgPh8q0XC8lCMmB58H//yLHugDJDJdAe3NDKduWxSwzD3qCa7djQ6cmmDbkq3XIEjsh
	 oCnXU2m1ksADGf34CG1h3AqqbiBoKkafQQOeZNANAz0fWHkbQRbWNN2Wv64Qaml3Bj7uX
	 V114pUGmjDOBhX3qj2h1/CQYzCzUL4XoCfvDqQ53oj3IQTyxaO8mxhgtKK0FDm/A/lh5X
	 eFCgVmKbxbcuy5BNkqoTgeEfp2RfliHFy7DlmOZq1OPLnGZD0wECWQWJNjYdhcxDRxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="cq/G8FAw";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LbblOi3j;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1FA606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cq/G8FAw;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LbblOi3j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796637730;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bQk04JLVuhwvrXn8Z69wyMqMm/Q/NIvkoNyOqrfvBGc=;
	b=cq/G8FAwUSJOsplEjqukIyaRL/qBfd20+EOnXw4z6aVXtEn9N1YrnIliB242kz1te/kwLa
	mhhYyA/5CX8+OKAJaPgxEQE7nbBmymckt10prG9/zsvK6dPZA0Ek5tvg/F5aRnttltSXmM
	21fD/sg5pMCTKMpXpN+K/9jI6rWCKIU=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-596-PLyUSU5JPoy1O-36J_eBrg-1; Mon, 7 Dec 2026 10:02:07 +0000
X-MC-Unique: PLyUSU5JPoy1O-36J_eBrg-1
X-Mimecast-MFC-AGG-ID: PLyUSU5JPoy1O-36J_eBrg_1796637727
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb8da397aaso25160035e9.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 02:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796637727; x=1797242527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQk04JLVuhwvrXn8Z69wyMqMm/Q/NIvkoNyOqrfvBGc=;
        b=LbblOi3je9UjjX+7E5TxBKEo8flaf1dqlFLRd2KRjfMZIs4l6aWf7EsL+sz/4rsjeB
         Pp6GZ9HQQDMVet9FJs0ABh6HWA6YaYD7h+McjPvJ8lVrKowmkdjZ2RQ8Tk5W1UykAmqA
         tzuaS7m2vG9itdFzzeRhvc6uG0Myu01ILVMgZ2Jo7PQwoSttfez5Nq0l5y/1fjb1gWiq
         61lS0vgC/rJwxNYXcVaRdlq8vtTa4hKi2y3I2PEecVdp6+6plFTJSBeJl7sK/QzZ2Se1
         p34RjwZ2q9axwtEe92rGNGjbTmaXs2U7iT9LkwZVdqZ/ZZrP9rLH+TRv+a2j7ULVfB2h
         vsJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637727; x=1797242527;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQk04JLVuhwvrXn8Z69wyMqMm/Q/NIvkoNyOqrfvBGc=;
        b=U+X0bLO32MffhseGkTzoL08SQ0GXjYJiQEG1ejciR0Vr7UuRi6e6uI+oo4pHumQx4D
         N7SF4kfaVKVDWjlpCxFbfpWZjOelLiCyPCESZKGBh7CaQrqZ8XVlreRGsiZIEp6+1peT
         VaIYsCGWVZc4dDTLRwf1SygDP8l/4TDvyulOrDD58X5Yu3dm4SzrwhXusNzjqk6c9D/q
         MZuxo35UZXjj2JTKHmFkC1CGdijOqDRhotMzOexBOQb51EMG/5AhrGn9UM6H1U2Jg+HJ
         Bp2MPYVLIbbg2lA3emB2Djk13Mok/d5bV1Gh0nYkno9j7Ry0Tre2KMCJD4kikcB56HXV
         OtvA==
X-Forwarded-Encrypted: i=1; AL+hErHTjlImkQTDqj4k1ofFQ1ISeqsl+5ntwa+RksinLnN+OINiW9NQSgD3R4aczbhv2zABxqllrYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6s3Isi8dbqKdlhnyNlyZ+W/a2E1YTcBx65Ugoy0w3PFRxogi3
	CrstlbMl8rFqvcNxi0EpBqcauB8QWr4W/r5UXvfqcuYRWLBJ/PXIsCZrwnFpBKpgWUaPDxnLfMr
	6lWzXNvggkpykEWsaLiUC6/gzm+me3JhpJtW2ofTwuBY1ZFgmzlwFjFQTXg==
X-Gm-Gg: AZFdTZdQcKP9qz8QUc6iuxO0067J9NDb48PcvB9pIBj7UuVwXy0OnmIxa+2SH9DcSwl
	63LJhCEIoN9H1SHoMN6tLTVm2rXs6JE8KtEdvMiV60Q6qIGbd1lwcIX+43Uyo7SBuTYQ9DI2qJh
	oUMA/UTzO8uIh3qmWECLj16dpc/8mkN0KsYSze0YlN88jSdAYGn0CIqv7PPJzh5gRBwDpXczJDC
	oUMlvHixRJXvAtYSO/XLAd2+we1t1OLMA9W6x+qtSn/EDIfiYNIeltcx1TUhTPS5FgwKc8CpjNv
	+8eYeIiyZ5J3kBjEN44FuzLX/WNCoumvfeKnC72Gub2YYfjtCfugzlWVKfmU6rbhyTDmcaNpZAU
	a8bKWoj2CcCK9fn3zFsDLIq9huAeWAnx+wswLcF0vTAXoMKjGaLDkD7Okds82RTlu4q+fjim386
	yZzeIWKlL8Zw9g0zuF7enYCLi0lklfNv7UxS+wfNTUqhQ=
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr238115295e9.2.1796637726644;
        Mon, 07 Dec 2026 02:02:06 -0800 (PST)
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr238114735e9.2.1796637726136;
        Mon, 07 Dec 2026 02:02:06 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f9fesm273075325e9.10.2026.12.07.02.02.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:02:05 -0800 (PST)
Message-ID: <38ce7c6f-d0ff-4205-9609-ed3843a190c7@redhat.com>
Date: Mon, 7 Dec 2026 11:02:04 +0100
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
Subject: Re: [PATCH 0/22] pull request (net): ipsec 2026-12-01
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Herbert Xu <herbert@gondor.apana.org.au>, netdev@vger.kernel.org
References: <20261201124252.1163254-1-steffen.klassert@secunet.com>
 <cbb38c8c-db96-4aa2-98f1-4cc57c579b25@redhat.com> <axaAnuWPAjcPn60c@gauss4>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <axaAnuWPAjcPn60c@gauss4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 10:47, Steffen Klassert wrote:
> On Wed, Dec 02, 2026 at 05:06:15PM +0100, Paolo Abeni wrote:
> ..
>> Sashiko had some feedback with high and mid priority, could you please
>> double check if valid or if could be deferred to later work?
> 
> Btw. The all the feedback was either already replied on the original
> patch submisstion, or new. I.e. not found by netdev sashiko when
> originally posted. Looks like sashiko can find different issues
> whenever you resend the same patch. So I wonder if it really
> makes sense to mirror the patches back to the list after they
> are applied. IMHO all the review should happen before the patches
> are applied. I'd try the next PR without mirroring the paches,
> like some other subsystems do as well, unless something stands
> against that from your side.

Are all the xfrm patches posted on netdev before being merged? i.e.
are there any patches landing on `ipsec@lists.linux.dev` only?

In the general case, the Nipa sashiko is slightly more accurate than
the public sashiko instance, relaying only on the latter could yield
worse coverage.

/P
