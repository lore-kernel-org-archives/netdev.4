Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467834;
	b=OYs4na/emHf7fzXf698lmXqivYe/F1iiDam5VcnhwdFf/mwdmfCILj5QdDSvFC5TJa+l
	 nxhseyWI51DeM0ePwilbGJjIn2vbfE8ejMYa8OgbzOLV4h7DtGkC9V50B5nL07Jezp9Ms
	 bVUXturJcJ4RYeLU5oChqrr7CiWgPpaeXmptUOA+3LFqPzsrMzfStkRou2ly4vJ8uwMZy
	 7jX9FZH6KdoMEip3GK/fnqLSPSrLDO3Xti/vel0eGz+RDGgUBZBE0sbpBffAyz55yyYbw
	 UZEeNC95YPKol04oFojf2gpo58Ya9ufpHte6M6edwFNQjJSI5lNn95doVEHlgAt41vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Om/GtWjpVUZIPTtqqPEfT0H2Q+QgMhglt4hXla1aUXY=;
	b=4H8UFJAazTP9KrPz9x7t6AAaQ/Ytdp1ZG1ESlkL7VV4sO40MrIrRMBvfj7vMmuqInwMg
	 398c+NcC0uIbqGhAzHAJ9B24pNeH9NaEt1SYThJLtRbmkDxGPJVkp6ukauOMD8wAdWK1L
	 QxjUDIJaaStEPnDsUxAfP8R6FU0f5sld+vBn8vaIKaYO26Bvh97YsBDNoZR2N+1hIMpke
	 mKSRw+2JR0dQ6GX6CqodEip7M+z/vSElKW62ydAL8aUi5+zIUvbU5E9uNe9/9FHevJuo8
	 3B6m++OaeYw5dz7pyvrB3wdUWl8zZZjTwVyp5zHUxNau76O5IR60lgty3xFlxqeOu/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zYTkRqxS;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979B5606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 979B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zYTkRqxS
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so395772eec.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797467833; x=1798072633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Om/GtWjpVUZIPTtqqPEfT0H2Q+QgMhglt4hXla1aUXY=;
        b=zYTkRqxSSN9EmWZgTGQ3hr4r04RN6OYkhsWv0B9047WnV9KZ89S5KAIJ2uXnb3my3M
         PDQSxSqpEdRIBkrxGd0PQJgtO3Y1MnH5xZPg3UBYUMXj07DPQDe1BzmvllscyS6dg0mh
         nZwKJbiQcs2iOC4Md0WxA703AGzP8nc2siSNKBwQN57krKBzMXi/58ReUzPbwrEPy7Pf
         RSD7kRt/9CMZ/+t97CVj9oW0gyik5dCF4kWcvHKIJhrUvxG3ATsEqURkQJyahmhbMGKm
         oeH03TEGRMkXLHRopc9Hd2U78gUTMnT4NI2GCBHQfs2qyItrw23udslEBHPDMZEYBTM0
         BEKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797467833; x=1798072633;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Om/GtWjpVUZIPTtqqPEfT0H2Q+QgMhglt4hXla1aUXY=;
        b=HkbCnXZgQzxxXn5jk7apjCoPsMAbnm9n4avORseoqt7vDdqm2ysHIzsYMmAJ0RHWbf
         qwrdxvPPLeDYbVlnHJMyr6g5sALW3+G38S2h++moTjtMfr0hI3s6nyElR9ATFBwngw2R
         iOWUfhp6rUVgeZN0FQzCSn1mBrC96UgsiSJNo1XRlInFSFsj3miQ2glaIlf2AqqohsEH
         ek5UanntH0OzmS6K7lU6OAc+bY5Am0BCydNLk/P0syMWWy422D+CWtRBIptDG9V79zrV
         paDhWLeiAueLIwnCgIMczIW9tLKVKn3JYNbdi5RYBo98CtNKwMlohifdePSvseq7/ivZ
         iRBA==
X-Forwarded-Encrypted: i=1; AL+hErHBIbG84HyOaqFizmgXifdKpoU+2K42pFMcQ2xAL+X4qQEdYNvvV4aH8rlcVmdIXHu42GXORy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+kXaOyIAV1ioYpygPSCnw/TceYGm5Qg5ygF5jnnskGHEUByW3
	XsdgSYEuEGIOQdSjnQNgfx3zxLidEuOfjM+w0Ux6OklIPF9zOT+Eapa83Oy85RED0Ug=
X-Gm-Gg: AZFdTZdPLBlG5jwprP9sjYY6eqTCCAQyQDzA1njHfkw0lfNN8KD3pBt/piogJHUNi34
	lRdo5FpQvVieP1+elLs2Ex6ntl7EE/YPGBjI7NpUwHB0xd8bIiXF5x0Xr0oV7YYwmAf1m5kBNTM
	Q1YItPkT1npqUj+yVXrjZS3/oL2Z+IBeeP/asPyD5WhFtnlz+/kGisQeL31VzCmu+9NcIoK0zLW
	hJcmWQk2t5Iq69UIOzX0u5q+y+zPXyrXKZM9O1km5sPBLNsJWVGdCJWRNuNth/vNY/oiVREow9E
	vdkQm7b3677HKqwQ8GEzoFb39xqXxajoOTNtOKapwOSDQne5qhpsWII8BjUDg/ck5VlnGwDx4A8
	FRnsB4AmXZYssKEpdaNCY/dbxvjxjlLMdUkWTI9wbYFdTP4yYNULA0oeVxNUPKco50p2GJLknaA
	V77x7yDhgDjGih65dpyAOtX9xJ0OyweNhxRs1lTsFxAwT94jV3ZwW5F+KiE9OKVNXo6AO31Tt+Z
	OPwl8GMevCJrI7ieHkVahisBMX7bn+E6L/vR97KRtc8FKbLAizTQFHCSenjBg0y/+VmoMM0t96g
	pwO3yCSzsPWOItMxhV7Y02ZQmfjuRKthYjHzsgar6q/i6odBVYIXM/DMgMyDGUCA7mTYQVEQdGI
	TvM3QeDkUWs+MCQZ6Vkl2KhaIjYyrxVHQsCRts+JZo8i9RYLHV6sZS/h7QUrE+Zp1vCXKRUU=
X-Received: by 2002:a05:7300:7b92:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a725d9be0mr23025eec.17.1797467832471;
        Wed, 16 Dec 2026 16:37:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ca5a3sm14873971eec.4.2026.12.16.16.37.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:37:11 -0800 (PST)
Message-ID: <8116c860-1309-482e-855b-1ef74dba4c88@kernel.dk>
Date: Wed, 16 Dec 2026 17:37:10 -0700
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
Subject: Re: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
To: Willem de Bruijn <willemb@google.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
 <willemb.1fbaf954e4970@google.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <willemb.1fbaf954e4970@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 4:08 PM, Willem de Bruijn wrote:
> Jens Axboe wrote:
>> Hi,
>>
>> This makes the qrtr tun file usable for nonblocking IO that is asked
>> for per call, which is what io_uring and RWF_NOWAIT do, rather than
>> only with O_NONBLOCK set on the file.
>>
>> Patch 1 is a fix for an existing problem, poll never reports the file
>> as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
>> for a read, and sets FMODE_NOWAIT.
>>
>> Signed-off-by: Jens Axboe <axboe@kernel.dk>
>> ---
>> Changes in v2:
>> - Add patch 1, report the file as writable in poll
>> - Note in the commit message that FMODE_NOWAIT covers writes as well,
>>   and why nothing is needed there (Sashiko)
>> - Link to v1: https://patch.msgid.link/20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk
> 
> Patch 2 from v1 was already applied. Please resend patch 1 on its own.

I'm confused, the reply to this very thread was:

Here is the summary with links:
  - [net-next,v2,1/2] net: qrtr: tun: report the file as writable in poll
    (no matching commit)
  - [net-next,v2,2/2] net: qrtr: tun: honor IOCB_NOWAIT
    https://git.kernel.org/netdev/net-next/c/86fd18c9fcf0

which I took to mean that patch 2/2 was applied from this thread, not
patch 1/2. Then I ask about patch 1/2, and you want it resent?!

-- 
Jens Axboe
