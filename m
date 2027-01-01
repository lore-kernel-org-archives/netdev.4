Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817301;
	b=1rgCYZ3+skk8hoAiGh1fmfkfk2DBUILk1A3j00rL2d1L5pnjtoHg+n2nfGQloyJZlA39
	 nqaMkcSe/90X/RApldg/UGyR6c73hV8Nw06/ghgOM2JQf/Ay1dSGCabcrGdli19+nLghR
	 khUHKuSdadrkcID9PT9RkIgIV+HCMqnYLvoE3rGIHUTwBR0r/E0UTU+w3OXHTPLhSe+wn
	 HxxV/sdJyEhuMqRjGrQu3PkUZvYytqIiDvWje7xPJBri4wXrNMTV8BqHJ5NwdKUNNkrJ9
	 xVM1NE7tRr8yW4l59TwhYm9Rhn0FgYpWBtgKUC9LIcYTvZ/pYr+Jkfv58xYEcHiV/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WWe22AEiQPHEpIrcON8gsxO3V26uGYcDFPY7gz0x9X8=;
	b=FSe7cLVTpeJoNUTQBLYcPKqQm72NMASESCuX/sDNCh0TcMb/AgQNQoA5ILleIhCRgb1N
	 Me7qMGAGpizqq65kAhLDUACOTQ2RU89jF5pTYIGUs7ZIr3v88svcYHGsRxzKlqFAe+Fb3
	 R3pk9UOLSBhIlc65pQfi/yzHfUbcjIdnXBtJf9v8As1jKczOc74f1LXe0QL2snhRt0nDY
	 1mU2AL2ykDmpegWriQDow1A68e2VMeiexGH/nDbgcLZ1VfSI+CMHJzuLCgD5cpAfRDoHP
	 4SlDZhAvxkcSpoIr2yGBt7QYI6Q3EK1GZ9O+jQRXBnS5lix/m9kKozYt9dH43XqEdrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNDmU7F0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B47606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 15:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNDmU7F0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso36395555e9.3
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 07:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817299; x=1799422099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WWe22AEiQPHEpIrcON8gsxO3V26uGYcDFPY7gz0x9X8=;
        b=ZNDmU7F0GFyTrEu7uf3Bl9FJ/l1ERRG6aP5b3eokZkTxZGshTQNlxtcSm6jh3ofsEe
         vsj3cIvZ3pbUMCwFCsbBVlYK9V5aqEHzBI9f8id7AsIod4nzOBcNsBVGjAzICcyJmudM
         jY5FzLbMcE1dzcSf/3WyTgcDiLYZALF+3N704rqij9MhQwrmVKZ1MOwQ49SRgsY7bFas
         +zB935kr3BF4dZBlyPQcb/yqh8VHm8WJAo9L6L8iAs5pct6W1MHrz6akhfYI2Dsv29Wz
         TvmISBG0hw3PTnX1Xd7JtZxY8yKroUq2p+EA3wsoEeai/niyipna7TQrzFGg3/vckEcP
         EQzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817299; x=1799422099;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WWe22AEiQPHEpIrcON8gsxO3V26uGYcDFPY7gz0x9X8=;
        b=P5M7ny/+FGEdWEsFtvItLJpeLfHAnxSgArPbbn9BYtr379NlqZea8GZv+BjEAWiNFO
         5s8Ml+VhNAaQVRo+feHq5PQbil8+uwfnQbmThZqaRaC9B2KivsS7fqHSnjKmRn+Kbv2L
         Sh5xj1WYmH3CAp9BA6C7YusVcqoQk3+XxzgWQyYsHtLXj018qJGcNZl3u13HF9SIo0u1
         cU79wXqterTPkzy1AwNW/vskjwssbxSexo6ztqCA6A5iEoXPhYrOjb1I927ief8hvnra
         rKu0/sJx8eSUQGj08MNioboYSzcB9YcAjJUAq2rpWADsglzYV//+m1pi6cwvdG/h5OXR
         /8rA==
X-Forwarded-Encrypted: i=1; AL+hErHR6ckpa6F79cyNgWTglamzn9tlW7uv8lZQf5n8/cwSyB5NtUbdLVoHhsq7pUaTKzIi76B2eJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMymU1yLk/7Dt27kKuYrw5L0ekMwaXOXJeB2Ys9qhPrM0lmJY7
	+qiywRwAp50u0JdY4C2Q3H2U04uN1AVJbz3z5h1KJu2+nZhH4gK4dDiM
X-Gm-Gg: AZFdTZcCZF/UT2LaFgFya0t5DYToarQyIjIIbD+681/lfeDtqxce5yveNO1MbPYv3et
	XtSzcp3rokBbTFxlpvSUuQKVurQ/xBgMRj5dldpyBFs6LBalepB58u10FMNR/kqmXX60j2Td7GB
	BeqMPMRLhnblo7+toKi5XDf/KN9pil/tKu342Oryfs+ittLQy/+jCNhBQ0QRRJ0W7wPjuDcnrmB
	Iw6W3uQ1OenySkDZcvC0B0S/Kj0aTPRLeaeLgOO7rjjLkSh1dGn/W6xMJysnrbU2XR/fWIPh6/c
	LQtj+1ybAAIeyCPYO9kbWD6BNonIL1RsQ+prvN1997yKp+QgcBBYKqH9bHjziZEyd13CzX+DeK8
	Q9lVLk4Gy09z+c3mkCCpVwtMXyupFNVJCdR/qUy+llPIO49M2zGplKEdnXtKy1PuVga/g+cICma
	AEwxSEeprgqUSHrU41neXOtCJMikksDRU2XNnRE+UEMG3N8dN+LVaTDG709QDReiQXc1VsXBZvs
	jy6kJItRQf/l//VRNAV7439f5wnXiPgSAyfAok5LIF8/e9JRuyC64GA0J8OLm5MrCm9maH//1da
	2RRaDV3gq9USqcD8FlockpXu36KLaD32dZGN/KhNmAsKxLtCmrN5yGVZQO8N
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bdcf85c8e6mr546811945e9.1.1798817298683;
        Fri, 01 Jan 2027 07:28:18 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm1033321335e9.4.2027.01.01.07.28.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 07:28:18 -0800 (PST)
Message-ID: <f01c9994-b9e1-4a3e-90f8-b6a021f5f37d@gmail.com>
Date: Fri, 1 Jan 2027 18:28:16 +0300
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
Subject: Re: [PATCH iwl-net] ixgbe: do not handle VF IPsec requests without
 IPsec support
To: Shannon Nelson <sln@onemain.com>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
References: <20261231230849.516139-1-omermetekaya0@gmail.com>
 <656a091b-97e3-4ee6-9da0-f536e099adfd@onemain.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <656a091b-97e3-4ee6-9da0-f536e099adfd@onemain.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 1/1/27 02:32, Shannon Nelson wrote:
> On 12/31/26 15:07, Ömer Mete Kaya wrote:
>> adapter->ipsec is NULL if the security engine is disabled in the device
>> or if its tables could not be allocated. The VF SA requests do not check
>> that, so a trusted VF can crash the PF by sending IXGBE_VF_IPSEC_DEL.
>>
>> Reject the requests in this case.
>>
>> Found by Sashiko. Compile tested only.
>>
>> Fixes: eda0333ac293 ("ixgbe: add VF IPsec management")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>> How to test: send IXGBE_VF_IPSEC_DEL from a trusted VF with adapter-
>> >ipsec == NULL
>>
>>   drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c | 4 ++--
>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c b/drivers/
>> net/ethernet/intel/ixgbe/ixgbe_ipsec.c
>> index bd397b3d7dea..a1ffb4530f17 100644
>> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
>> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
>> @@ -883,7 +883,7 @@ int ixgbe_ipsec_vf_add_sa(struct ixgbe_adapter
>> *adapter, u32 *msgbuf, u32 vf)
>>       int err;
>>         sam = (struct sa_mbx_msg *)(&msgbuf[1]);
>> -    if (!adapter->vfinfo[vf].trusted ||
>> +    if (!ipsec || !adapter->vfinfo[vf].trusted ||
>>           !(adapter->flags2 & IXGBE_FLAG2_VF_IPSEC_ENABLED)) {
>>           e_warn(drv, "VF %d attempted to add an IPsec SA\n", vf);
>>           err = -EACCES;
>> @@ -988,7 +988,7 @@ int ixgbe_ipsec_vf_del_sa(struct ixgbe_adapter
>> *adapter, u32 *msgbuf, u32 vf)
>>       u32 pfsa = msgbuf[1];
>>       u16 sa_idx;
>>   -    if (!adapter->vfinfo[vf].trusted) {
>> +    if (!ipsec || !adapter->vfinfo[vf].trusted) {
>>           e_err(drv, "vf %d attempted to delete an SA\n", vf);
>>           return -EPERM;
>>       }
> 
> Much of this was written assuming that the only way particular functions
> were called was through a path that had already checked for the validity
> of adaptor->ipsec so as to not have a lot of pointless "check for NULL"
> instructions.  If this is a miss, are there any other misses that should
> be addressed?
> 
> You might look at how this is checked in other functions, such as the
> top of ixgbe_ipsec_vf_clear() which gets called by something that
> doesn't know if the ipsec field has been set up, and keep with the
> existing code style.
> 
> sln

Checked the other users of adapter->ipsec. They are
only reached after an SA was added or with the engine running, so the
two VF requests are the only ones I found. v2 will check at the top of
both functions, like ixgbe_ipsec_vf_clear(). BTW noticed that
IXGBE_VF_IPSEC_ADD always fails with -EINVAL, because xso.type is not
set. I will add a fix for that to v2.

regards,
Mete

