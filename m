Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035083;
	b=sgC+MoQhVlEbrk4wXXLsP8K3YOT3DycPY2aS6+LpzBVRcr5HWKFuVzsWYnol3GeiwohV
	 3wXBqGnVibP4uReFzgrjNgVkqtbd2mVYmSTmOkYMe1IUlT/Rgqd9wYYiqyWA6JiKI8MPz
	 WJQr30Jyb54hxIG8aHx0Iv4LvjTYVMqRmCp9PPPcot81z0i5bGy5KFqltyAprzZj5b2e2
	 ghWlp9JpNo5I3ZHfibmdLfdWy2qsNHSemxp8F+pGdPpxixTV5zArtY9uqg32Bpcew+4HY
	 nwQtTGxzHt5/s6eSq96W68FaIwalSTvySNn9mWr6wH6JpnYniEhZVE4nHC2p7d1aloA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lwjLOEdK2q0iNb3vU+3HgDYq4MSnt+Sgw3+ZbdaGbCI=;
	b=1uKMF1bj1mumiMtFo98H8Owij1OI7fS9K99wZtnlwVv5yz0tbSVEijhHKlynxVosMePV
	 9qdoBkLEP/5q2r1gf6oOX0UEYHZaXdCy1aIElJR+MOHSlDgXApSSKjfQa83hc21My5w+Y
	 xblowkXCMB7Ps4nEwnSDl+twkdAxWuV47/QbbhIFNIWzwfJ+xSriPrzB2CAlE3qoC8JZ4
	 niZ1ZmfcTmXWZ8fhUMC1zRZMkFlTNdliEhELUd/AiwxlMey9R0L0U1SJ03qS/7TU1qy5H
	 VcjJqyxG6FfJy361F9b1UzTA9SmUJui8Yqn/MJ01G4KA8TXIQQRD9mlV2V304rYzjTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fBLrDCCp;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE300606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE300606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fBLrDCCp
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so1778566c88.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797035082; x=1797639882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lwjLOEdK2q0iNb3vU+3HgDYq4MSnt+Sgw3+ZbdaGbCI=;
        b=fBLrDCCpAs1T55Hfu8S8jarmY88FVjpRQKXmWWyh/MeqvCEAiQsAoQ+nXOn56+zpsN
         AVC8WDFN8vcNBSPo9OB2o0q5x/68GKgST3E2sBziPtA8j8aoclafao5W5HFfh0prAj/D
         74dCBGw2VN0U4IS6plMzozdv8Pb2DTtkGyQvnNdvVEi/hIc9TzrD9lyiz4rLhVdzxpKl
         WiUX1Z0fpcfLJr+m3BfUlEKdj9zANvejz5PrRIX8RasDTmN1EveYRsOrzZiGRmMbrpTu
         0kdWMD+72H3xRD2sLVkZEKdNhosRAJwE023Qn/cccNwfmRbrWynK2PV6b/D3BpAWk/Qh
         GmiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035082; x=1797639882;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lwjLOEdK2q0iNb3vU+3HgDYq4MSnt+Sgw3+ZbdaGbCI=;
        b=nsLroGJwQwClFwmDZdeOIsW2QdXk1MinTarhD5d7Ngo7CWx7JsPslrudUoBgZp2CFl
         ce5fQuSNm0ytiv14CDnaXyhvvNVK39sUosx5lq9Z+AwyzXGYD07fdBqmtrp9FS9IXLky
         9eWOId+k53xyZqXKpvMEtiC7lI2VH26Zp/nfq3txRUcftEetMhOxnUIh3ZOSlSM54SaK
         ZQA1ffPacKNWP897TfAQbE9IHCERD1QjvQyjUHl37s038TnHuzlxPycMYWFEf2b4q416
         vfJKHxRu6sEJkPIGfsY3ahe9c8MPFDq4ENylFZbc/3XqxZDoAla+x9r56TTQ1H2OPp+o
         M1KQ==
X-Forwarded-Encrypted: i=1; AL+hErFM35VJXUxKL3L45mDngpy5sNA23joEiBw0tg+yEa0MmT+oCZdusu7PRrm56itrBkMxo1oS6oY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/i0IBfdkvSqoqrcxgF6OBnHDmzN+JgT9WLogFJseyY2HeCaPbV
	d7/dxgE7eG+gjoTPATjU8/1N9dE5o8k4gicp9Pu9KCZiPhxCqWY4f4CY
X-Gm-Gg: AZFdTZdPMHJsYvyLMoxcQCKBBDt2yAvsaFw7Z7TwQtIFEzxjmNW3ze7e3nk/3mkVesh
	rYruOPgoVfcdItYXeVihGIYuMo2PR4YEWypPmRJsTRgrcqq6AH9/IsKq47c4gi22xqM6yP7Yovu
	gDjeXDbyAmobrl6mcWNUw6tW8rZLMz84zUMwgTOrvlj0eGMa4Ghzlepli6asJV3Dk1wyTImbk6r
	cvobluq9h/uxxnnT6r4Kj0VrwmUxsfWsF39cb0k3NrtzwOcpP5oQIRaANubynV2Dt6H/QRkx/lD
	9F341gxIPYCLz28PuGEurT0gnDwN7xrI6Vu/wqpgg8heusI8TMauEB0UE7AVJuU/iNbOvqKbTLy
	NAzBkOA2BZY/F24lqAOyJi0f2wItC+KvckApMEyVqQTLOf38TZOD0IWRpUbXz6SjyGfa//qBreV
	0rcNy/Bh0MnGeEz4+IzISnBRuggzdTilpe28dq8WRQDz1QPcm4XglT5f/qys3AGK8hpRK4i0DoJ
	ilGLcuVC4gbEwq8dox7LvatwuWdPSGSPvA+/AUF2q2w2c4Vyx0oR+TDgqsfaCF9+I+S7HrWr9bU
	Pn5+Cd80UFXWWPTv8GsPFWTDRk1uGacXZkGWZV8sEpb4y5WXtySt7Klg0GjUUbJfgybP264TwHG
	Ive1cM9my
X-Received: by 2002:a05:701b:418b:10b0:1b4:fa58:9d3 with SMTP id a92af1059eb24-1b621b78c2amr237710c88.24.1797035081695;
        Fri, 11 Dec 2026 16:24:41 -0800 (PST)
Received: from ?IPV6:2a03:83e0:1151:15:18db:c1e7:4974:be38? ([2620:10d:c090:500::6:74f0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6221366c9sm636273c88.6.2026.12.11.16.24.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 16:24:41 -0800 (PST)
Message-ID: <6ee00bd4-3bb6-418a-9a19-b06b53120d2f@gmail.com>
Date: Fri, 11 Dec 2026 16:24:40 -0800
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
Subject: Re: [RFC net-next v2 1/1] net: ethernet: add MEN Z87 driver
To: Andrew Lunn <andrew@lunn.ch>
Cc: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>,
 netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 Filip Jensen <dev-Felipe.Jensen@duagon.com>
References: <20261210135423.51961-1-dev-josejavier.rodriguez@duagon.com>
 <20261210135423.51961-2-dev-josejavier.rodriguez@duagon.com>
 <b278120b-98b0-49dc-8a50-c2f2e0f13621@gmail.com>
 <3d8ea784-c362-4f32-9b2d-1299b673bf80@lunn.ch>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <3d8ea784-c362-4f32-9b2d-1299b673bf80@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


>> Can we please split it up in multiple patches? It is hard to review as a
>> single file and keep track of what is going on.
> 
> Hi Mohsin
> 
> Please always trim the quoted text to just the needed context.
> 
> I pages down maybe ten times and found no comments. Is this the only
> comment or where there others?
> 
>     Andrew

Hi Andrew,

Sure.

No, I did not leave any other feedback.
