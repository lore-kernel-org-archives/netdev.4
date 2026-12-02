Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796192851;
	b=Bpco+c9XyI5oiXm5r8oKZ7IHS7Oj8c8XBUGKZGnYLiITISmUN6OI3KvjTECHjcazHX5I
	 RyeGmlIz5yWB+Ia+s9QD8WZhA/tsyaRinkLrVcSg+bjdfK6BvOO5uZm00EfbEYYsTobiv
	 5sHyfoIv7YHrlhLdwzzIbUPB0D+D1I42p2KtXj+3ghvA17mvyOeTf9bvVLgtXck54sKL8
	 rPT2S0NDqcX7iONtcgDhL7RLs52IPV7j+H8WDBydk0xzP8dnBZvVH/X12KEwh+JqU0T0u
	 GmEsXIhrQwCJELIuXf55QUcLuFjKcAyhzBcdhvhP8TAz2gMyimLwWLSlpXwoNNO3m6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eNYfOONEufKL1CkAyN7i+VlF9X1/ForTKeLSXVAT3SE=;
	b=t6cwnRH9SghvNqfI/I348lpVjbcZqMpepc2yDO9MJx+RwJh0j+Dtaoa3SQHjfADy0ptr
	 XrOFLs3/JckviuxxTfzg49AnoqatKGTmtoUTPVyUBp0wLp179CrZB04fpKtvh3lJzVsYI
	 ogtgSRfOKri/8Cm8ppvCbfFsvsDYYyA7yii5DYEQ9mokV9VhH/nQIxzRKDSh16OsRuhpd
	 ImWudgDtQ65SaSIJqGQCCgiR/TZ/Yd87W5B8ANFdBgzr/HxDX4J1TWmLkPplChrvl/BRA
	 vfgvsKto4OeDQexZ+otZaQSZscC+r2xeOEzKfGn4qbxP11PoKnrBML2bqTbv5YcCQLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rxHv2qeo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C445606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 06:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C445606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rxHv2qeo
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso2223718e87.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 22:27:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796192850; cv=none;
        d=google.com; s=arc-20260327;
        b=IpDngr++99+SmUQktDwPJp056PLOFJK4QL2yGKSldLQVo+t5IafEVEvaw5FMuHCPWj
         36KW337trvK+rgVvL/ZaRFwORT5VaxZT6JvvoNxy0IM2ZZ6RzZHTJkTaMp8J5/L984+c
         evauf9+mLdBXLsz7eFt/ZOFwNLWsGe8U/bG551Dsgr2lxC5eQVescaym7cM9UqDfTUUo
         NrMdE6N54L+bhBUJjHh5rySm9k2Tsi/ao/t0jlRHSlRuVe7yCnElUBmi7dsus0ohMZou
         sJcN0hH286mkvxUf3D5NE+Mk5mVhZ8Vp9+DNBm3p5WIs2ShT28dcSLn2swVrIiOGV+AY
         FNDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eNYfOONEufKL1CkAyN7i+VlF9X1/ForTKeLSXVAT3SE=;
        fh=0E05S7jP+GsCB0dBnK/jLzfHS8camnvYWLnrlZEsEsU=;
        b=OpLLZAn/WXh5GhjHs9Hc9B0uIK6+ANuziUNi4ufI3hiMrsKjfa02URVCnHk4qNw2EX
         Pl0MLvSZAHzs63CGhIRG5uJSncPVBkRORoQSPZDbjsJliNiXjKjo8tMj+mYfw9Dd37MO
         SJ9P+GUHU49GACGI5p+k2ET5d3Ne+NE0ynSJJKL417JRKL9zQw31PnYiNvq14tN99VlE
         PHWc9lT2TmeYzDlHoFT/QUhgRaaQ8vFHTlwjLSfakt4HVb5vEQTqc7PCBO4RQIEFZ8K5
         gByBFq/dHdO89N4LCo159FvKm3thtII/DksaZqD9/L2vIyRRKpxVUUeo7w84kWS3BJS0
         apxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192850; x=1796797650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eNYfOONEufKL1CkAyN7i+VlF9X1/ForTKeLSXVAT3SE=;
        b=rxHv2qeoUw+KQhnocQsqixF8jRF0hK4cnJLFaxx5U1FzG5zWJ0AWFVfWmQ1l+1vXzU
         bBA20rIq/TQ4/FKR1d3VcVdErJp5HfkcjhsXOoR3wju7K7wOwPkcFMizCRNml+fbxqKH
         PHxI4sIMCsrKisg6jU4TNkRy/NsLweEqhPH1QPU+qAiA2ItfMN17BOgprf262J6+63fX
         hgRhIMC5hYNsuV1AL2WYZ7i0aqIKMKv/U/IBMuVs2IPwIdRyy9MgNBRDpuTN800gaJ2T
         crrDu1h+KPcg7F7bZaN84o1wtaPgEKzcFm3a6Hf+rHNh7a7bk2jS1PmmYN2x7ZgFKxG6
         /XKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192850; x=1796797650;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eNYfOONEufKL1CkAyN7i+VlF9X1/ForTKeLSXVAT3SE=;
        b=juIoF6yBypFfTsLSG/+AdsMubXV0TLU7kJlAxR6exjtcqo+lcAZw58Ugd6BtWLjnmU
         T1yd27VSP4tH9vgdIQO7XwsamNP66D1UnNBT5+kC1Lf7SAGpGxjZk6tVaN1xp0qpwbzU
         hOGIKAhpbsN6go9IIyPD8PrFNwsAtqFrz5QDNKHdFogIFQOqIIyhUzKZjSnKXq1c8Y8k
         whogpe4Ay8U4i2F/cie+RC7MCPfezqKYxz+xgl2tOyVKbpGq3JcCUKDqWZ8bnP2/GmRJ
         /VXyWoFXeYy1EvGCsrHOvUk1jkdMQ3/kxGWuYbUmqcbUaQ7X++tKPOYrHWE98xd4krPK
         56xg==
X-Forwarded-Encrypted: i=1; AL+hErF/0i9QBG/bAQraN8apGS4tWTg87XWTKzRwMgU628Dyee7DqsUPfqD96eTtKiS9Yt8tAqnGf5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C+ZH55QxwqXmy7wBp+cu+K9tymgGV+V3CrrSS9jeSNW7fjmoq
	PgkfMxsyCC7z5FS/jmLTdgM/wic0El97C7cVy1QA0TMA8sFCzyl1hfyTX3CPfFObtP1FWRqGO0O
	TVLzmlPLb8p0XvC6IZcjF1v4LWX1jyQI=
X-Gm-Gg: AZFdTZddCcNWfKhc+0ricKvLbgNPWgG3vkpFC+BkgRLeYNtfJNw3Dpr3yiltqAQGPdI
	uB4iIluhZy+ONTOFhpjlmlZ0RFsMPRmd4MpvZE2Sr2PWKWr1Yvm3pITXYBal8CsI5Ism6WtlIVu
	Ehrk/P376IYSoyqvYIBPM8BXP3bx/FrRHBW+Mhi5o5OAbdfejU2mlHM2Rh1CVV7zbO8HJDg5XjJ
	u9gqjklYbkmLOIYYJyjePecl77LLea4JE4mMKqWlkThHv8Z+lFY+Fc2/xpIW7lkwTHFj907zN2F
	CoK9J+MbFbu8gAlJbMUP68Iq4yK/glvMjQBqm1/VIbf3hc7jva58ACQtCy3EutD0ivAlJvlEvvG
	RekUVINlviYDsQmE11xx93oOed0G6uEgvay8wcCZkZDMx3BlMg/XCagyUgFv/U578TS81uXR2HX
	30PKJ79swbGjRVHwTwsny2yc2nQfgBLiXzXZuIM6sSekUcG99aCaw=
X-Received: by 2002:a05:6512:3a8c:b0:5be:4754:2297 with SMTP id
 2adb3069b0e04-5c1bc895b0cmr12034314e87.58.1796192849569; Tue, 01 Dec 2026
 22:27:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <a3487fb5-8c74-434c-9605-75ef1a430e99@yunsilicon.com> <6cbcaecb-b0be-4ce9-afa6-9736f74d6766@yunsilicon.com>
In-Reply-To: <6cbcaecb-b0be-4ce9-afa6-9736f74d6766@yunsilicon.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 2 Dec 2026 14:26:52 +0800
X-Gm-Features: Aa3M54rXuMMgjPHMsMHy0WqbKkViAkZ_CZeNnwuDiEmH3fN7HMbyxAOoE21MysY
Message-ID: <CAL+tcoDUVT3FpLtJpwmUaNtV-pzK4A1fU1zwFdTP5DtYYGWkNw@mail.gmail.com>
Subject: Re: [PATCH v2 01/11] net/xsc: add Yunsilicon XSC ethernet PCI driver
To: Xin Tian <tianx@yunsilicon.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	Junxian Huang <huangjunxian6@hisilicon.com>, weihg@yunsilicon.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:13=E2=80=AFPM Xin Tian <tianx@yunsilicon.com> wrot=
e:
>
> (Resending as plain text; the previous copy was rejected by the
> mailing list.)

As required, we should reply to each review from Sashiko (even if you
might not agree with LLM slop) before moving forward. I'll keep
reviewing the second half of the series and your thoughts on those
reviews this week, but I do believe most of the points were already
raised by Sashiko. So do not forget to take care of them :)

Thanks,
Jason
