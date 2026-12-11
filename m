Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976877;
	b=WsfqcTnQGTyTjaXcOaLydXNFWb9b0H4xSzfZZlnFdM2XJOL1lBlHNT1VgRYgK4LnEYBo
	 m0X5j9EIoiMenrmD7zfNlMG/gMbBHnhoI6Ph8+ptPHVOcMLrQMDJAXoctfW/WsYfs6uCz
	 cDCwe+0ZSDkfnGjSak+ptnzUW19fPwgSRUHZ5ps+KLBReuAwrxV9ttXILQcqnYeZUwh81
	 yQ36nVGx4VSbC/HQKxQgVYt38ZqnzyenbYefl1ik3T7AXvN9WsDki6v6x82N4CPj29HVc
	 GuJOeRERT8QU445npWrLhTerr+KxbIBlY+fLbpyPvr1Yxz+h24o2s2/fFntQim0LOHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976877;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vApiVJhAx2qDzkgy3tqNeWNi+abWjHE8U9uov9u45Ic=;
	b=XHyY1J3ok3GnSW/Lg3uBtc5AqRqf/0hs9M4YDuadZjKNuyvxVu/nWG2Pdlb2O4EKOE79
	 DhZ8zQ/N0oASPi4n+rlXFFLFm2D/OgxNI+JYfZUQafYgHSoHGYOdBWmyi0ThSTNdY6aPi
	 DRCMKAFubTSZRgvH30p1MDW3UnTI7lbkV5DgXNg/T8Vu6a+z9507ZVO3VX0HAD7eQIvKh
	 7jslekR3GnGh63cABM+XYgRqeuW26WHnhx+MSWLbCJ/QL2kSfvRILdUlR5Nw5JMaCxD6n
	 digQoEG2ADJnE826+tGJjRfveO0GdEBJmqkpVeo+IS3aL6EAztGXR7oA6GbK5lcYDtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PzW956DR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OBWwiaMM;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6974C606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6974C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PzW956DR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OBWwiaMM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796976876;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vApiVJhAx2qDzkgy3tqNeWNi+abWjHE8U9uov9u45Ic=;
	b=PzW956DR689tOiA8mRtAnLI6y2/cT14Dip23WaIVd02oVxDa0e6tc4L3CHDmK1D6ImYi6r
	AzoFkm79pR6mLniPNlwXqGc0KYCGeYlysnePkergVhiRC4/CRV/iOCKn2f3gnBzTs84KbZ
	k5r4ItWq2jIeoQuzUfDNgia5C2/7eUk=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-151-8SXDyO78PlmDBdZlueoK1Q-1; Fri, 11 Dec 2026 08:14:34 +0000
X-MC-Unique: 8SXDyO78PlmDBdZlueoK1Q-1
X-Mimecast-MFC-AGG-ID: 8SXDyO78PlmDBdZlueoK1Q_1796976873
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4cb2e59c263so336190f8f.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796976873; x=1797581673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vApiVJhAx2qDzkgy3tqNeWNi+abWjHE8U9uov9u45Ic=;
        b=OBWwiaMMNvTJO32sMuEugLCslSBVi/1ts39AZAItBbAVzTE4wEr9reeHdwkuD2OUFi
         HxiWaiZzww++Ufm6dGpw6JCXLY2c8zzcKVlUeUh9wSS+v3jitlDG0ARTIDAr27bOixgK
         hPGwMuCG1LDytjUcvW+TDxIcvpv1j7wtq05HChCYdB/ZAg9AZ946yn8K+eKeqBvI9vSQ
         wg24WdYT3KwIsvthaNiMaRgt5fTT5OsubS4LgrzXmKk9v7LtwXh1rnsGbR2WzJi8Z/+0
         IqPk6c6tWKLYqAdbe2dRaLq8CN427gggE9jTWHmjqyDqRmjd8f8UYh4gZR3+G2lnaDjf
         DNMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976873; x=1797581673;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vApiVJhAx2qDzkgy3tqNeWNi+abWjHE8U9uov9u45Ic=;
        b=H5napDhzXaiGh/TEydC0dZwYMMQYbUzkHazo17t5CezBOMJWchQmOs8akVqWjv2IKE
         MPYBl5lQ+PiG0+uYAMdVm1IOAUJQBf9GJ7u1qLWC79qRSdQIcCJtITx5IKW+fV8SYIoY
         qNHj9gY6lJfXcmktNDiM8RBCA5XZFiMf5M2yR6whJJnZUK3Ho1WsHS3hp2OcchxS7FRp
         kz2GCixWsf+h7PqJvtcHvS2/p8jHk7+QyccBIlKdgDLH9nDOISYQe86pRI5qG/sZx4GM
         Wd7sWUfzbhUbEv9osZSUJ8Bm371H0fVfpyTPCnYOMqIBaVd+JpzGyp+7xCt2o0Q4CbFC
         R2eQ==
X-Forwarded-Encrypted: i=1; AL+hErFz64aMhp40IM+wRPGihw6u9xpopow/qXGH26mZdN4kPNVfrG10UHywPt9VH5SJyAzjrhskJqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrPecsCL3Pa/16Sr8NJ1gYH6g7w/54Fz3OK7kJP+3yUm7mEEuw
	NSoawdoeZWYel4z3Z/ScgRxP2M3h6WA0FB6/TZoOMcovE9bE6T4pvWV/HOCFU4kgH2yvZUDfchU
	yU/4Gu47ACFGJ5SNsL6CMm2WqWlUIf200CDLUyOXJuniy31ujfp0AJyRkfA==
X-Gm-Gg: AZFdTZe1JbkBMQQl2Dlskd4O28eR5QeiH3P220CSj3bks4XoJdQdNfRswYuwQt7GpoQ
	8NuHaL2tN/hWcx+HjpuexOSbzZideI6r+uPHNKcj/NYWDaXhsTXdnLtxBAeBLoGRSUzTQ9mZkuP
	VWjMagadg1oom+4bejyObuWamCbOeH07AamL2ZQU+62ckdgEFqAmbj7DK6h4r2gEZ9N54yMZh6R
	AcaN1fVs/HbWutSK3zvPxB8NxLegP9JEe7kty0KPIeVoZDeuBk4skHbM1k4g81l9W6OytitXnNQ
	hcwraj6JaCHwtXPSlyeIb4mCYVwG+/vzsyk/mNDbexUhODQ8LXQU08WZWJ8+Xu71C1KGVRh6ETG
	Kso87iHd0QEqLBIARW/C+S6biXCMV2rOeiz1nRZwS76t8D+8JO9+YRoy/7YoVTNSCUT86/hcndm
	88Pwjl+QgKUrZ5VDGWPlxwQaRkn0XoOTMVVB/zn9wL46Mo
X-Received: by 2002:adf:ef09:0:b0:4a6:4f35:1bdb with SMTP id ffacd0b85a97d-4e33db0dfd4mr2469211f8f.39.1796976873494;
        Fri, 11 Dec 2026 00:14:33 -0800 (PST)
X-Received: by 2002:adf:ef09:0:b0:4a6:4f35:1bdb with SMTP id ffacd0b85a97d-4e33db0dfd4mr2469139f8f.39.1796976873035;
        Fri, 11 Dec 2026 00:14:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b75afsm3591890f8f.53.2026.12.11.00.14.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:14:32 -0800 (PST)
Message-ID: <336ade9d-f559-427b-84fa-c41dc019239e@redhat.com>
Date: Fri, 11 Dec 2026 09:14:30 +0100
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
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
To: Joe Damato <joe@dama.to>, Antonio Quartulli <antonio@mandelbit.com>,
 netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, linux-rdma@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, bjorn@kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>
 <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 22:08, Joe Damato wrote:
> On Wed, Dec 09, 2026 at 01:42:53PM -0800, Joe Damato wrote:
>> On Wed, Nov 04, 2026 at 08:52:41PM +0100, Antonio Quartulli wrote:
>>> Without cache injection (DDIO/SDCI), the first accesses to a received
>>> packet's headers and skb_shared_info are DRAM misses, and the
>>> net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
>>> them. This caps the packet rate of a queue.
> 
> BTW: I just noticed this patch was originally submit over a month ago. I have
> no idea, but my guess is that it aged out of patchwork (?) and you may need to
> resend, but I really dunno.
> 
> Before resending, you may wanna collect all the tags from this thread (esp
> Dragos') update the commit msg to add all the tags and cite the various
> performance numbers reported by people as evidence for getting this
> applied.
> 
> IDK though maybe the netdev maintainers are just waiting on ack from some one
> or something? Not sure, but if it were me I'd probably resend.

We are simply more far behind the PW backlog than ever due to various reasons.

After a couple of weeks patches are archived by PW and fall-off our radar. If
this is still relevant, it need to be re-submitted.

/P
