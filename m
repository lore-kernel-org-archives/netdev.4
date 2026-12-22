Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946578;
	b=qCPcFVk1x6hpYBBDEjhQyzBnUmuEdmrlguPUqHOEbB8zJlyBo/KkIbaOD7Zb+tgLY1NF
	 PFZ/CRY4IsWshBYkYfEv4uWQHya4PAMtDJTvHPtAIs4X0bw92yJheJYdmK4zoSpJ5PnUo
	 LlJscMVG+WW0aBWwYdpG3rB4pl9i+lBS8heRNtEb+CnJJTrtFwQpH3oMT8Z+0UvyrmmT6
	 Qpa8WSbCrBWojRgOG/IdCB/prtRNhRWbcswPHajAlSNdfXtMlupALJGIpuitR73WnhsPJ
	 INkkk0eme+2PNt6Wr/r48qVbqyX3gI0io33ZRYuyTnhzMztpKKgij/3eZLrpKVE+fuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fLjwMLLnqZaNcfDNCG+5cC8CBUXPTQejLelMl4yxUrI=;
	b=Zu9tXcCawPOV1ZP5RjeTGQqyykFsaAeS1WhBSjOvmnwE9sjT85Ly6PuLIuOpltCJxXTr
	 FEfnrg4gYghJuSKErJUwJu/qvpjEUTEthAWajJQ2c3wyhxBoQmmmvpdlJ3aNeg6sPcteq
	 Y9nWlF3mGVuP7V6b7EJB6j4rukiwqgHQ//9DuaNHSyap2WX5M0Y0F2CsyKWu1P79Qo/AO
	 iFH+20NjfWFUlXQnTV7OZ+7Th4edhGMwBSgtejdoK2D/Q8+MnxK1QmPxVmBXYn2xmPy8Z
	 7M5yTV0w/38QN7pIENTrStjXNwRqTC8+TDnw8y8GswSRLX8Z19bng5VOvJuIEam+G7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=PCx6oJGb;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9AF606A33A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9AF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=PCx6oJGb
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86649c36fa0so732582a34.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 05:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1797946577; x=1798551377; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fLjwMLLnqZaNcfDNCG+5cC8CBUXPTQejLelMl4yxUrI=;
        b=PCx6oJGbfGNOzVFpoCF2SHW0tshr439Q4vtMH6MhJskOTUFHABqQRIaM9xybVvogWq
         mjLdBWltGN+I46EqhZDEozf3urCKUkDPpANaypzZXb3DjdZwEbk2x/3ZN6Lkzq8HXSSc
         /VwrJL/sso64Ddt4ZZMRGvMyFbfuQyGMEJ1OM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946577; x=1798551377;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fLjwMLLnqZaNcfDNCG+5cC8CBUXPTQejLelMl4yxUrI=;
        b=0rVBFgG1UZ+t70PYyA4brm00kxL4fM2vvGqgBicqkGdz7J2kMkFu6iDg/VVOTVDwud
         OMcHXKwJ53JqRPZWB7aCkKG9GRj6y/2DxvsNDNpa2YjYnQ5dwnmapl37u2NZOWbTgWsF
         1+0n76mAE/pHpzD/f7VVpIW2KVtrutYHh5GvWD2amDPe8X/sDW0Vh8x1u4+dmOTaz7hr
         AP+6t5XXFgTIDQFc61oaHuLI8W+PPrJrx5/tY0OuAzOIQ1C4vewaCsCa5CGfSXiRTben
         lTp0gqXbaBrciiZ3YSrar2BHum4sTivG/iFso7D/vpvlrPkSNyQeUVKmFE2VeMbdQ1hl
         Estw==
X-Forwarded-Encrypted: i=1; AL+hErGZfcbxVB6UCijJvz0ghHCTO69yiiKiSfN9VaoNuWT0TPBrpwichy2MHvJBWrHAbVXtvx41rWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4R24VxU9x2+zSDfVqG+Yvf+8Owv3Doc3wHwt3+6HzLmYjYALc
	lYokIeo8ZdP9RYCgGZcrTypOr5hUbV/+DvH6dqND+9FUELcS5trwIf1HDs5BrimVqg==
X-Gm-Gg: AZFdTZep43GetR64Hme1VjBMjCvNY/pWCaMw64MSjMRxPwH4F3aHb3AsCoBNjNoF8zn
	4/mE+3L0GK2zyKHFXaXSnJ48z1NepfoNdndMnEnc84WHEmC/WIgKecwBpAib2SVK3/64Y79DTtm
	sEAnk5AfKwr8gpnkvPujMIv1BNfARJlhr6Ap0EGgPlljJTgxEGVFZJHRUmWmRRmj5toqz7rjuzV
	Nl2uhK84qXsskAYoA+F6zigBS+nUr6cprwvw27c8UTcf2lRDPzEOgrlGnXBOo0zN675sTxQ7nh0
	OcxxSTnfGOarrt2UwqrF3mAYC9yAbZc4Fh71tWw+dkKoB9wuYXnyBjuvXd8BI2k/Mzyx7XRHnC4
	4bi7tHqEG/gHN0JxEtZgINtqPI+QIrnsZSbUSKbyDPK4bLyrZFii6oYYKEk+MHZ8MALyorXde8/
	XNKSIKMfncrqP2GYNm7383xeJAnEWmxh+mi2886Gaca/vVzAsbn4eC9Rj6WmYzYsexbRClGZDEx
	mOP/kBJKGUqPgZtEY/D+7dq5YEwXWtSr5JSKOm7tsyt35xLWeMCSPC3r0Br5sSxgDJ+9BHFxzM3
	bPPebrNX7XXAvwj4jfp81rrIuliKe6SfJBZCCKKuR8tiEaD8NnEZVCXTkODloKE0gJ7ppA==
X-Received: by 2002:a05:6830:84a2:b0:864:4cf7:f4f2 with SMTP id 46e09a7af769-8667b50c24cmr2136412a34.25.1797946577267;
        Tue, 22 Dec 2026 05:36:17 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 46e09a7af769-8664d200eb5sm11571529a34.20.2026.12.22.05.36.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 05:36:16 -0800 (PST)
Message-ID: <198ff4d2-48d8-49e6-a25a-19e229668a75@ieee.org>
Date: Tue, 22 Dec 2026 07:36:14 -0600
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
Subject: Re: [PATCH net] net: ipa: Fix programming of QSB_MAX_READS
To: netdev-bot+sinfo@kernel.org, deebumg <d0b34y@gmail.com>
Cc: elder@kernel.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, stable@vger.kernel.org
References: <20261222085857.14297-1-d0b34y@gmail.com>
 <179793035098.3287.14667147183056545177@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <179793035098.3287.14667147183056545177@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 3:05 AM, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.

This is not a fully correct report.  The original message says this:

 > The bug was found while reviewing output of a static analysis tool.
 > An AI assistant was used to verify the bug and format the report.

It was not proven at runtime, but reviewing the "Fixes" tag
commit shows (by inspection) that the error was introduced there.

					-Alex

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

