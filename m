Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634980;
	b=lrjB2wYm7W1K7EigaiOgzSQLBRWNdwHLViymqRSH5jWOJc0HGAUQriWyPjEuUWGDW/Gz
	 782UG1GhxDxXCrQ+snpwA2WiZYQiXK7MyM4oL05lELxBvKYSqLqHSdYJZFHU5XHn1b1X/
	 NZ37H8h0JoPEfkE+mlebty6kJSbhOrOJn2dBFVMYq6Z7wblPIEG2eOotf+TaTqLAmFtl7
	 n8gl+pD4J3bhAmC9uAGcCSdrcbsWrtKkDieVcZgodIDgBuIugBCZ71qtSrU2pGPFIh288
	 /R4fi18R/3Vs0N6fyFrS8RpgwqLiff0I9n992Z7AF+fd/E1q/dMN4dY6tuQ5RhqYS6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=+Zn/6/oLYh+GARa1XPmtmjQLkwV7hZQ322g6p57roJk=;
	b=LMg1+PMcHkpdxseshb2UQw3QYQqLlrNy43VAgOMwt7CPvzDxWQlh4oNFQQLehWggCouO
	 soHY4CE+l4DCncmNXL54Umiq6z8WSeIzeBLFQET/qSuvpEnOmIP0e18S+QWeM3Z9u8v4T
	 jNrLMAwnilL823hE0qSNvHzSkf//nXl8MVzp3vI3E2RvqR8iUsW4qNBI4f4LDwoFsEQwS
	 10pcX3v0SQUjY8cirqfaUaNCUX32urgoGhJsUMw2ma7fuinm3z9tfXTK9XfrjV3uAeEAj
	 gPH8NJ1ppG1bVwdPCgBUeuMTbSTozezDbNTDeL6vE9E71ZjyiEpVHGfze3X0uRFfNoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="hae/+W3K";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA068606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA068606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=hae/+W3K
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so24680805e9.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797634978; x=1798239778; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+Zn/6/oLYh+GARa1XPmtmjQLkwV7hZQ322g6p57roJk=;
        b=hae/+W3KDAjqdNcRIO5Izar/5SJtNzyECJmAtMrpXw+C78bltcrMsBiMHgV/ak7e7N
         vYBTil/9rD+xmEh0WiFcPSIos47Q/onOHGXYfsxDFSGEhqCIGn12xc5JReJPiSiK2+r6
         kPrv6nzKLPkfGWlUSppBGpTcVHyYZ1X27sIkytUwFKl13MmIhSoJIHbtVQPtEF2Chlnu
         35oMqrqwdYGIFRGvdp4c2MR0fnkaIJfaqjf4GMh32NhtqvGNmYUT7qf9G6VTNJyESopA
         VZthVcQLsttnXYU0rgtcYRCpvhVnUIwPmi12IJLZfqo7eoezQPHh9M1vr+WXgNSI4rRZ
         NvRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634978; x=1798239778;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Zn/6/oLYh+GARa1XPmtmjQLkwV7hZQ322g6p57roJk=;
        b=Ida9sjbGUDoa6uI/IJyAfCSVupooeCTelYjdMcmaBSV/MpC7FN3V2Z8FDJ9r34dVQS
         qcCD6TW6bSphFH+YPkAXsRS4Q4VZlzPcx/4K3Y0rVhHOYyxy6oTD1NahrAlrArN6NShd
         fvvDyU/aRTjfQGdjxm1CBDzrrn74z2P5gDTlTvM/mcAl1VrYMZ+31mX/EFaI8+yTVoVM
         HOp4s0MzCKOI6i+I0xtzFMLkl3D2waOWl3AgUbhXOKIYCkSTjxxNxQKdIGZy+r8KIxxU
         JaO/KAO+Yk6cplVMc9/KX/NZMYHeJtDat+IUyMZL4zHmdfrcEftuOOd0BwhXJg+EKt8U
         t3xg==
X-Gm-Message-State: AB4q+uFAShLBK7uzirYDkVKKnOLYAowapQeROo9/ruOts/07AMzn3FZM
	YcnIBL0BwdAkCDFdJRvIx+hZHQ/5X5mjo87YYj7crz5mryVkp0o4e39PR9+/jT4UEA==
X-Gm-Gg: AZFdTZcLUtccy1gS23sC5i2b8mBRjU68khgb4Jogz5aaH0FOoJddoTNFeiIhtRyEHdw
	33SwVXaKXkQyp26Dcn+lVt+JAE8UrlE7XT/z5+ZGN9dfeQzSIFPs62AsF7+JW7rtJr/rgvge9Cj
	jzOVEg/E11NzYLLVVJxUflWSp1Wts5+fqPtGFUp5NG9KUsAOwbi97ySnDZeJOevI+6o3eHBszMR
	xYAqBLSFLV8V4ZqHeIUcwW9OmTZ97VhHpiovXxw5vaIWsiPBZwIzhUyksKC/hJU3GAVdkWTjrOL
	YDFAUi3DvyO3ppNSIeNjuB7OcQs1hhgpz3F6DpET4JLRZgSndAQOy/qDPWJNNH473+SMizazQ2+
	SNAPWAlbK4x+0+A9UFnr5ZkkxzYCwvEHMbB02zTDTZwo76AzliE31SuX/bvalD6v1wKea8matfx
	eAG1viJWMsxiB12r44aEiVlTgFNPMfVH9J1v+erGj4tnnUd0WfVMHdJEA3U55xGN+LXHOc+qdqM
	9oObI8not+mQuQNaZmsemADeSgwpjHRtu5aer2oqlEnWpOeMtVh6JvFArEHkljAe53CX+Fi2PCO
	9OLmLsqrt3rSw9uZ/vdjhDLxv9GaAI04WpvyQHuPriPNxivqkcqTM1zi9TjNh9GXO/cqGpyWzAW
	4ozcmhw==
X-Received: by 2002:a05:600c:6748:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bd9e0b4b5emr119724895e9.18.1797634977746;
        Fri, 18 Dec 2026 15:02:57 -0800 (PST)
Received: from localhost ([2001:1b81:8ef:a200:ac85:6e10:d7ed:5f11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm11081293f8f.12.2026.12.18.15.02.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 15:02:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 00:02:56 +0100
Message-Id: <DNO8EZH2E1S1.1RVDGOCHZMO0J@9elements.com>
To: "David Yang" <mmyangfl@gmail.com>
Cc: <netdev@vger.kernel.org>, "Jian Shen" <shenjian15@huawei.com>, "Jijie
 Shao" <shaojijie@huawei.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>,
 "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>,
 "Jason Xing" <kerneljasonxing@gmail.com>, "Nikolay Aleksandrov"
 <razor@blackwall.org>
Subject: Re: [PATCH net] net: hix5hd2_gmac: linearize TX SKB if the
 fragments exceed the max
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261218201612.93817-1-mmyangfl@gmail.com>
 <DNO7FWK7BPRS.2HJY8MELSCQNQ@9elements.com>
 <CAAXyoMMy=C6ho=XVuXx627mFQ1zHsWMw0Ybj=u0kNfXUgjO7eA@mail.gmail.com>
In-Reply-To: <CAAXyoMMy=C6ho=XVuXx627mFQ1zHsWMw0Ybj=u0kNfXUgjO7eA@mail.gmail.com>

On Fri Dec 18, 2026 at 11:24 PM CET, David Yang wrote:
> On Sat, Dec 19, 2026 at 6:17=E2=80=AFAM Michal Gorlas
> <michal.gorlas@9elements.com> wrote:
>>
>> > +#if (MAX_SKB_FRAGS > SG_MAX_SKB_FRAGS)
>>
>> This could be also plain if w.o. preprocessor, MAX_SKB_FRAGS is always
>> defined, SG_MAX_SKB_FRAGS is defined in this file. So something like:
>>
>> if (MAX_SKB_FRAGS > SG_MAX_SKB_FRAGS && skb_shinfo(skb)->nr_frags >
>>                                         SG_MAX_SKB_FRAGS)
>>         if (skb_linearize(skb))
>>                 goto drop;
>
> There are 3 precedents (bnx2x_cmn.c bnxt.c qede_fp.c) that use
> preprocessor, compared to only one occurrence of plain type.

Yep, true. These *could* be also done with plain if's. Tho mind that
this is a nit-pick (based on my view of avoiding preprocessor if=20
possible, haven't looekd on the precedences before).

Best,
Michal
