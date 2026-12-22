Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946853;
	b=I3sfy/UYTDYaG/3VBOBvkYa7KgD9PrReggG9X7q/9hLuVouxRnoSFlBQN/WNImOoEwC7
	 QavR/nrujjv0MeRahkuLZq2WeoTPYD345Pz5BRzHgWjoIiOfjBvd3vme8Rlky3RVU8+v4
	 H1Jfu2jlVyZTv+N1GaLyCBSV7TxCVqfiPiKtQv2mAkpu82IfJLKoo30ZlEpvTXufpYxIc
	 3aVO16dF4fGEpuekhJl7eDd/3kGBw9SK/jOVZvHiC8oN6fx8Cxb/ZQuD37Pt8KAzqVOV7
	 vrcFeVI2dcpaVLlpReX/ukGKXp7LL+xpnGoVShZn2R0F0AXzoSxGD9w/7TFJcs9lf+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bQ+qRn0cQrCV7IAzm//uR7TqbWGMfHixJ8/mw/luRow=;
	b=Ol8XQHQyA0wNlJVorp7+/QwsWwhtCl8nWSXswqpCE4vbbWyg3n5yGV9CDCVUp5ufMWdq
	 87bnRtifKKwfLJIyFXLKpqboXXGwSE9cT87ARW/B9UYHTR2oYUvxwI99MjpfBkblVWRGL
	 BOSrcdp+Cun3ICurBHFpyXPbYB5Afrm4sIUgfuOjLwNLQ7m0xEd9AElARnZZ+jKGN4xR8
	 dGkCUMuuq5kLJwUMXWS+KM4iFJTUUtRkOq3gbWBugVvygm3jQGs9EmZ7y89uXDynkTqeY
	 Mdo5iZq8CKqYwPm4sUNVCO6h411DQtQYQhV7UCqeQKP+SALAqZ3yiK73hoRgJxS5l9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b="Zj/kDPcH";
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8E4606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8E4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=Zj/kDPcH
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-57ed36fe509so390747b6e.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 05:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1797946850; x=1798551650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQ+qRn0cQrCV7IAzm//uR7TqbWGMfHixJ8/mw/luRow=;
        b=Zj/kDPcHfkPD8OmWKzklVwO0arv5KZTXtxWAcqJZ67SWfyNwKhAJ5Oj8e+nXwOHK1d
         ngHkzbWBj8liZBRMia5zGhYk3ci2vIpOl7uGAEujtXfjZyjZVpczpXFuJs0YPxjFgfBe
         xX18xQmhg83DX0FgXo8EcgaYL2AAFP6KEFS6k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946850; x=1798551650;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQ+qRn0cQrCV7IAzm//uR7TqbWGMfHixJ8/mw/luRow=;
        b=IgGlgH7q5wkIL/WUX5L38LfRwytKoldrC1r6QgMKZwhFqnqB0K5R7mB7Hb9dM+8uiI
         oj5kx7c1ArABW9QsAxUe9YjJ6sWOTN0xu+nBF+1GZeJ9po71uOpAD0yTmLsd/4ZEmkjH
         QosjLc5IvP7ZNaT3RUxh1mccnh7H7Vgi0xjAojy1kZJ4DqRKlmYNpQkjN1UImsyx2Kq8
         9/IAbvTFDtp0aMR5jNmNseR9YdrsIFYMZLwLs8cxqO+DFuH/GTzDk9PCy4iBH/zLJzX8
         URM3tsQG3K/mIhu94XEw9yoVHHOEebOMWnxF8Byl40zJ+eS6cAT/pFjR0ba2ewGzfB4y
         Qx7A==
X-Forwarded-Encrypted: i=1; AL+hErEYW5FBJOctDsJ7t66VhFSQnSGwMxOHupTSig5uXHKZIr12SkhBngCq0MeR7v2qnTl0zHaETuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKv3G72Msystwr8RYF4lpf76dTnNNIf5DJ17XNm8wDoWd7FGw+
	oOSMJNXctzy42WePdsVo86oNRSos8y6Uzu+niGWT4Tco0dJ91nV8o3Mi2df9NIwKpw==
X-Gm-Gg: AZFdTZfeaJMjdZMq2yVJSLPG4nXcqr3/ZjbOJh2gEo2BbJfhYBdnWfHCcxN2vfMtarG
	wtt3dSkZEm1pQkv/Qbm6b0Kp6xla+iSOPMzCW5YlI2jD3w7e5OcQKeVu0pxwo8+MjW5tY84Vvx9
	NtYctG7BggbXw33ujExioObfER6h+ERo9vzhUMJ7XyH2yd522aiLpSJFLewrc7VI6aKgbflgUIb
	kKnKgXQFMLZbW7SlGeYdNFpfkgVU8OEnZuibaHp4vj3AMYHorCyuBNtX0UBm2HtNzQkL5nzZ2HV
	HT6PZ27DsAJc9LTO+mHzYzQVxFLuGQfUFBlEBpPbU3jBnu0NVKSA58n6WDb6zNQePEvC0vV9OQF
	G8LyyRQ1tjVDn8hXa0NyjykpvJQOFCmulY2SFoa1tbWY8ZlT5a2bxuMx/kky7QwApHS9aoWux/L
	u1OUHoEEI6acq9mRzhhxK/UW+WXlSx8Xc+FNhHRc4koLQq2Rhpza7M866hB/i+AGRw62rFNnli5
	uSNIIiBPBUufFMeH61s25K1QbKo9Mj3YAhcQ8cZTCOWtpTB+YXd5g770/soVzkz0/7Ailb1eWw0
	Xi9hC9NEGFfmeWd9C/taU8hzfSWc7BKsznLQXoa4KxXCeMwx
X-Received: by 2002:a05:6808:c2d1:b0:4d6:92d4:c804 with SMTP id 5614622812f47-5899ebcd5bfmr1676467b6e.60.1797946850611;
        Tue, 22 Dec 2026 05:40:50 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 5614622812f47-585669e8674sm6879734b6e.13.2026.12.22.05.40.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 05:40:50 -0800 (PST)
Message-ID: <4ca524d9-bfd7-4116-bbf4-d71d47f42e20@ieee.org>
Date: Tue, 22 Dec 2026 07:40:49 -0600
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
Subject: Re: [PATCH] net: ipa: use atomic_set_release() for modem_state
 transitions
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Alex Elder <elder@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <179784542789.438758.8435227566049237943@otcaix.iscas.ac.cn>
 <fdd75c02-0ace-436c-9630-3b54957c7084@ieee.org>
 <179790806014.1290947.1168991823500545336@otcaix.iscas.ac.cn>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <179790806014.1290947.1168991823500545336@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 8:54 PM, Yang Wang wrote:
> Hi Alex,
> 
> Thanks for the review. I found this via static analysis scanning for
> smp_mb__before/after_atomic() paired with non-RMW atomic operations,
> followed by manual review of the ipa_modem_start()/stop() paths. As
> noted, it was not reproduced on hardware.
> 
> Regards,
> Yang Wang

You should include this kind of information in your commit message.

Please create version 2 that does so; you can include my Reviewed-by
tag on that, and then the netdev maintainers can decide when they
want to merge it.

This is a bug fix, so should be OK despite net-next being closed.
   https://netdev.bots.linux.dev/net-next.html

					-Alex
