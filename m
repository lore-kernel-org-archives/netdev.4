Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936926;
	b=02XgYXXH8REUYYn0H4McdNDexkVUv4hNssn/f9xVsL6hT8ktTKLOt4xwXY1CT9lB580S
	 fhd9aTZ84fh2Th2gdClJwEMnoKZCy1Lt7gKcEiYI03HgEf1cppwV7+u1yvunLscgnwqtB
	 54bCmp4cj8sdnBJtTA1gyOA5M7/LMU+hpTwr0yW4ioFYMbh4L2nEpwBiJy4vFbFBsAv6f
	 57hC+WArzsqbj66WXvqrErJX6QCCPGcngr7WPhYJQNgvFnxZntaoC267YKvXpJhf2DZlf
	 mNCJ6HAUIdpbDormilx7v1HtQ82zMai/HzNJni/vqqe/cxISaqppQ73mTvFdP+6bzog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kuVIf+fYVbj+UmChhwz7oHvS2kyHGFOK4jjd1IuwzB0=;
	b=JUqoDHdq595EwCcilH9mKUMjkyfT5oo9E73Q3QNxGH/5mngh8QMfUopQf+Qzg9qqzCxl
	 hKzdajduZpKdU31JSZ5wFJ6HixhBTA2kBXESUdBLO9+/Ig9EF0tAkFJ9jFQ3kLgAYfuzh
	 iU8a4pMXMdjHVMXxLxWM+GU2qjvirCmLsNoGZHtYyocajiqWKme6sS1HSy0098edtxQa2
	 +5wCdCXZmta5E5rwDM3Nx4rXzgC/QnQS3hvjEzP/ceLgWwVQksd8sebK0J23ybtUX7Ty7
	 gyqTfWWlEtadJlVCR2xEdvLfhWAIxBoX+FGped2PAORquClotKLHdtkiV42+qN16NVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b2D5SSMC;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140DF606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140DF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b2D5SSMC
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e2e3488d66so39272b3a.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796936925; x=1797541725; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kuVIf+fYVbj+UmChhwz7oHvS2kyHGFOK4jjd1IuwzB0=;
        b=b2D5SSMC3OOFj5q/DSjfnZF/MMQGhpfn+xM7N1Lt9/uhwY0eVfHCvubIfojLd0+hq8
         M3uebYR/WDntmv7/jl3Q3k3B7/2NFgYZAHB/u9EOSP+T99TXHVV5tFUmmZP8R3Q+pU8Y
         y+olitmAH87AZFkWwB/8K/sp/ylu3Tpd154P/fTub4kq908M9NpuLLVKPGEM0YIypZti
         Xqbuq0EmyApOGDq58eB+tMDs6569u5EOXIvthsGZxiPNeJ+Rjo7ouqKbRxgACa0I/osA
         udM2k893Mc7tu7YjskMgKSxE2bVzyySM+yynUMK7DVqPSfT8tbGi6JPXZu8kUoM0Zl39
         PsGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936925; x=1797541725;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kuVIf+fYVbj+UmChhwz7oHvS2kyHGFOK4jjd1IuwzB0=;
        b=lgOpdDREGtFG2c5l78Kx89XaPkUSBtFC2UERx6aU4GwlSqubnp9tcqLJTuuSzZooSk
         WQlogA575elPciLtBEqWlej0Z/OkJ1bdiVLAFWajI4YluAPHwQ9A6bx0yjC2vmDBa1RH
         NGS0COpqyqc6XywHnxH1CMeRUpTmA7iTXQ9uZsT4hOx+4/6wNs9/o2DOrDIXtuHco1Fw
         bYfiqO9CskHozu7i6i8U4uKA2xircl489KHdzht4B3uv0oQ84LBQa0mPwcr7kQwXq5FI
         6mEWS2XAa51Qe9pHLbUzVqUMJrJtcSLMR3s2TvS19jkRSnNzNhPzkvY1EEmPWeuvP9Cq
         XlVw==
X-Gm-Message-State: AB4q+uH4ImT3vHNQWBj4tXWqo+NV/pOminFGp5TcmZ3OsOfnvnbwUol0
	nhcqxB58FmLIRYa53z0SOiEmAiD7fsMmIyd7zEREhiTg45QGUVakYGEHP4lXSiliHCk=
X-Gm-Gg: AZFdTZeHm0FRd5dN6k40jEW+c55CsSG9ZVzr0i1GoVXdsA3EXyv/4RrD8ZyHqlIdVNs
	ilcYILxYOSL7wSCGpwF4nMLNhzGN8Dc5HHtUKXUKw7Kb+in+90rujVpKkTHRAVkgYOVLi90R41P
	65ckEcT9gzFlulpmcLZrSoJXGLCZfJUNoALLSzyKeJ7N1sUE/k/Uaj77QuWUVCzkzL7w8UlLOdj
	f09wL+uQTbIFvYyhpOVx+BFlBDLlAbN8a6xDxGQJzaKlFPn7cboSHQIOsdjniDo09MmJFPY0rhm
	VKKaOYdYOzt34qikbhoSs7k1ft6Zwd8n8e7Sr5IR5n3X/dfDM0HweVJw4lLFNlNr38iJCj7l40D
	ALEenAp8eTezeZiIJdAP2ED6DbfNemggdkR5glRIjhDT04/HyI3/fMSk5aZg+QfiiTuKO+/86jd
	E/ogcxd+dF6r/QykXpu00eW9MCyVcSdXAVe/OAlh7BBV2XiFRcfvE77578UtToO20EgmqI9gYH8
	72DcdMO4o4GFpftftQ3VOc1tH9ixwKeiaJjMdj7BCPlrqKun8UEWS/aYexh8O55r4k+ykDnSqGm
	CQYni9C5IHeUot1zLBVD9DB5f8cxyFOzkLEVmLauwm8=
X-Received: by 2002:a05:6a00:2d87:b0:8e1:9cd4:ce41 with SMTP id d2e1a72fcca58-8e7c40b8f15mr745728b3a.9.1796936925195;
        Thu, 10 Dec 2026 13:08:45 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:71::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f283f41bsm155280b3a.44.2026.12.10.13.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:08:44 -0800 (PST)
Date: Thu, 10 Dec 2026 13:08:43 -0800
From: Joe Damato <joe@dama.to>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
	mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com,
	cratiu@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
	john.fastabend@gmail.com, sdf@fomichev.me,
	linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, bjorn@kernel.org
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
Message-ID: <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Antonio Quartulli <antonio@mandelbit.com>, netdev@vger.kernel.org,
	saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com,
	leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
	sdf@fomichev.me, linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, bjorn@kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>

On Wed, Dec 09, 2026 at 01:42:53PM -0800, Joe Damato wrote:
> On Wed, Nov 04, 2026 at 08:52:41PM +0100, Antonio Quartulli wrote:
> > Without cache injection (DDIO/SDCI), the first accesses to a received
> > packet's headers and skb_shared_info are DRAM misses, and the
> > net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
> > them. This caps the packet rate of a queue.

BTW: I just noticed this patch was originally submit over a month ago. I have
no idea, but my guess is that it aged out of patchwork (?) and you may need to
resend, but I really dunno.

Before resending, you may wanna collect all the tags from this thread (esp
Dragos') update the commit msg to add all the tags and cite the various
performance numbers reported by people as evidence for getting this
applied.

IDK though maybe the netdev maintainers are just waiting on ack from some one
or something? Not sure, but if it were me I'd probably resend.
