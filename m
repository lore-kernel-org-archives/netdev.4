Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101064;
	b=dU9WLzUUdQh1Vi/wEvGuCtHzfeZqx8axW6v+rEXcpcONSDuJ1E0E/9pKrxn+yOIDabWF
	 Nz/ZblRTGsWvx63h2fXhV4anudfM3Uk1PPGhRj40/fsBbQswen/WiqNeT8qYW2aJE1Gzg
	 BJN1gCFjbZajFu8JbSaRIOuhiVDLqt28FBl2z628wIP40z3C271nVXtXSCLbH2NBc8pqk
	 LWclRqIaaANnRxQceDN6vXqAHRNrDBWxnSXROkB+e1oN1WhwEnv6C/2e4yM7sjO3lehxY
	 YnLweGcwKk/H+APYMi4+IrfKSnnJQfpCbuMiypiGHXkpNJ8kAy9dfAQmCrhcsHXLhvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101064;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ri4Duzdp/sFdDJLNb3n2su39v6mu3Vr5vSnXF2hr/WQ=;
	b=pNZBPwhP+RsMG5zWKHh/ZPsfChec6vitH6PLDbdKN2Z65ZbHZHpJg4aIxY1lOUNy94l7
	 QL3dMRftxm7gjqYRJj3VvvUxfOctZtP7Gx8nBgBt6MZn8wmfIP3RxNnrLrKeKazyaewqX
	 pxUf6jKlVy5xIIqtunBBbl47fNHG3yNJBFC6SfcJefrrfcTKwRUlk7/BSRxJu/M359PI7
	 8z73+1xcwOKP5a0vGHF2pybq2K18WkA+35uUwiisgFPUnOlbNfw54ZkV+wcJ72kxAbR6H
	 8SaRQqf2e0+p/Mcks3FgyUND9mUtQD1GA6CrkXLrOyz0p01GsmZWFmkABFMDVeceChw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aejJJUtS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0D7606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aejJJUtS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB1F1F00936;
	Sat, 12 Dec 2026 18:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101064;
	bh=Ri4Duzdp/sFdDJLNb3n2su39v6mu3Vr5vSnXF2hr/WQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aejJJUtSbaIL2zmwG4S3zuza5GUv8NGGPCWjyKhRaOrutk6apcyLggGSMBhYRjQrd
	 BP8I09j6Hq7z6xb3dVEq02w21UcPPYyKm4vMwqtVcZZGy1+cGFAGpIxRBvnYkO5IT1
	 FpuUOKTxCIeSnsy+VQJ+boZ1Pk+So/ahRzZc6IDaTxc5aKOK2CReNoYwlnEl7U4tZP
	 j+HzPwGMXeqf3wE1HKJr1ChttFhZN+EtxqrSm0EQASAybMDK2k/ZwkvOQZ4yE8RzUH
	 CW0OdCq20Sb/m7isHHIfwS7yb3pI7xoxWYhCDMSeG2X3iPsLuQ60phat3oNEn+x9ri
	 FRvifWUxn0txg==
Message-ID: <656e1a7a-8a44-443b-a851-a4acf96a5bad@kernel.org>
Date: Sat, 12 Dec 2026 11:44:23 -0700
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
Subject: Re: [PATCH iproute2-next v2 1/1] ipmaddr: read link-layer multicast
 addresses via netlink
Content-Language: en-US
To: Yuyang Huang <yuyanghuang@google.com>
Cc: netdev@vger.kernel.org
References: <20261201030417.49274-1-yuyanghuang@google.com>
 <20261201030417.49274-2-yuyanghuang@google.com>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261201030417.49274-2-yuyanghuang@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 9:04 PM, Yuyang Huang wrote:
> "ip maddr show" gets the IPv4 and IPv6 entries from RTM_GETMULTICAST
> dumps but still parses /proc/net/dev_mcast for the link-layer ones.
> The kernel now also dumps the device multicast list (dev->mc) for
> RTM_GETMULTICAST requests with ifa_family AF_PACKET, so use it for
> those too.
> 
> The dump carries every column of /proc/net/dev_mcast: IFA_MULTICAST is
> the address, IFA_MC_USERS the reference count and IFA_F_GLOBAL in
> IFA_FLAGS the "static" column, set for entries added explicitly, e.g.
> by "ip maddr add". The output does not change.
> 
> Older kernels reject the AF_PACKET dump with EOPNOTSUPP, in which case
> /proc/net/dev_mcast is parsed as before.
> 
> Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
> ---
>  ip/ipmaddr.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 


applied to iproute2-next
