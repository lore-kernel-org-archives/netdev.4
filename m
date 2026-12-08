Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738456;
	b=E3G6JK8tC7mhLSmVR3xaI4GnXFwYLjWCSdV+Wx54aeuEPwT8NTbB0rJi5nb7DAhzl1fq
	 9J5eGTllQi+SZ4XN5qihwtuaH/4itfP2rbiXQqQaPq9Cc/A1rX3WoBoFHIROWJe60OeNp
	 4xGOEdK0zVCi1KBK4A/HKhy4QikR5F8SoJMEtSST62s8nMtH0sEU1TWKQw9HW4Y91UFFm
	 0opdUM2qmacCr2+bLTEyAG3rLkIn7CkLa3wV944bVUSgmCkMT5aHLZfoGf+j1MVZL+0pZ
	 r7LsoVm/E7JLqPXY0q92i63kC5BnqAUUSfiBw8LwoYKjQsFXbToL22ZqEnX0bQLObqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=YFMCzw3phQcZtgJJb3TrQ2e/YcZGJP35o6DjWhOLfOY=;
	b=JDsS9mUT+XFFPtdCL/1MriuFFHIw1Sv5yBLHfzI8mT8O950Q2JVdAcSyLMlq2H1TWUj0
	 xMnESLLfUEgUJM84vCz4prQaOdoLeWnInppgSb81C66NyJgLu9iqC82rYxkEAfOzfTYEg
	 p9FGLDlvYnvweOzvkJdhSrbVL9xHXhZAzHRl/fO4hKU55RAt1TVBetvhyqutwvQ4Ud/FU
	 BklyRSxmCilCyJX3iBG25YePiIHluK6Y4yFp/lQP4FAC9Pj1vJv79RF6pNGg3buqCfpTd
	 nEialB8o/j86zW+P7pDLfT/I+wrS+i7407cXjv3Z7/NCM7Nz22yUyUG/TVHEOnFJAXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRkZNqEh;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D89606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D89606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRkZNqEh
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-483c607ccb4so2323696fac.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 06:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738455; x=1797343255; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YFMCzw3phQcZtgJJb3TrQ2e/YcZGJP35o6DjWhOLfOY=;
        b=uRkZNqEhVRo/pOau9zGeEBmiMTTVCD72vjQ0P6pKMa2fqs1+IEZ8NbeHwK7XX7VGUS
         GPYxbL5e380VslIOpWdeI/BLudVOtw/3Knl2HoNYDHeM9Os62ltdlj9/pUpF2I53r1Iq
         UP6iVG4phDnrI5JiYM3S+tMWFVPO5gURDwjkA0cMVzLntsG1WpHpzXCCnXbSB+ubxTvQ
         EbtCt5bWLD+VbFS5dZWVM2PdcgxuprSDGkMTFKlrBIDkq0X2ScNMQzqkIqQ7fHaCr5od
         zsBT+Un6oOz6Ih2PWQlW82FMfKkauwm89RVrp3cQnaJs3I0Cx77IoG99lxAZZr4gwHvN
         RMHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738455; x=1797343255;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YFMCzw3phQcZtgJJb3TrQ2e/YcZGJP35o6DjWhOLfOY=;
        b=Qh00knP7oRUIq+xQvDtQ2ah3AYk9U/6Akp64OlkW6LBoaP8eMJD+X0O/4f7obC8Yrc
         O+XAbMTl0RbMap+Egvs3D2WnQ3JqLYXoJP/ggDqPdRAMYT0fNmH/ffW/yQkmy5qczODV
         H5xdLJiR06iyFNLT1k1/fKRrIg6rwd73jjnVykLSjcG5/2f3eiQ0cnsZcgkogzF6xDPz
         mR5UTQnV/2RdAwfnFu+EGWIetsUq2g4cdY6JxFX8M+VubIPlLCh6PfhDeFiXP2StGJOn
         8MO9ogyzMAHPYqQURKYv9TmvS4zHu6zjd/xECRI8umza1apzLMJDOAZjTnoF/Eb1a/Cr
         hBxw==
X-Gm-Message-State: APuU4Z+9KZ3Tg1n0gKn1dN+psXcMXAIFWL8Zb5hWlmh43BNfDjPg7cVI
	qrMCz+xo+OODLktRMFQvZIlDPmJ+MTe9F9ZUEUS0OTACVcnHiDPYa/X6
X-Gm-Gg: AZFdTZeQ+COZC1gLnstnvbI719hmjN6Yiq3peP25RvSlaCiv+8PjXieci1JnH5s9ofC
	xgeAuQ8W3fhk6k21LRXgy5nOX12SSH3xTo43nGKELzfz9qCIrRWpYpSgsWGlb7ERLD2xnjwPRhA
	fA0cGP9YttWHb1A9moDn3sedRH8462FxMKHpb/Wj4WjrWV+6RofDNnYt2acQPmsw63J5h4c/RE+
	aRTTklD+43o1xqURmOi7m80UargcT38wqG1RdPMBvZCR4TBP06AAaETn3Ak3aOzoRribQb9gRxf
	FwpUccOF2A8mO5VFz/w/3rKfo+Tcy/5cpdoz5L7ZelywemisqaMd21eirn25t/kT7v3PmmV8t39
	n5hMutdCMhCpsyLDpgN01CD5V1Z8Vm54AGi//Fhr9Gqu+cAbrrmkaUhpg19WqvYLllBYTGgvljH
	7qTGXJo/rC73s778CpB5PjaA5HqgfCOrRDHK0xDBCHhJ6d5OxKEp+UB6MI107UrFzmRtbftxo/W
	CJrAHyYz+HoTQc8sVh3OPmMgbaVrnQLPmVXezmc3hSqkwDC1EsSWQaxC42pkJetiGXYVz2zXQIv
	PCpyXCNXD4Efo62BlykFMviNUtkRPxe1cg==
X-Received: by 2002:a05:6808:198d:b0:55c:844:98ff with SMTP id 5614622812f47-57f207f54b0mr14375942b6e.34.1796738454321;
        Tue, 08 Dec 2026 06:00:54 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a74e8sm9077427b6e.7.2026.12.08.06.00.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:00:53 -0800 (PST)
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
Date: Tue, 08 Dec 2026 09:00:50 -0500
Message-Id: <DNFEMH96QA20.K1JGIG413420@gmail.com>
Cc: <netdev@vger.kernel.org>, <davem@davemloft.net>,
 <andrew+netdev@lunn.ch>, <bjorn@kernel.org>, <borisp@nvidia.com>,
 <cratiu@nvidia.com>, <daniel.zahka@gmail.com>, <dsahern@kernel.org>,
 <dtatulea@nvidia.com>, <edumazet@kernel.org>, <idosch@nvidia.com>,
 <kuba@kernel.org>, <john.fastabend@gmail.com>, <leon@kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-rdma@vger.kernel.org>, <mbloch@nvidia.com>, <pabeni@redhat.com>,
 <raeds@nvidia.com>, <rrameshbabu@nvidia.com>, <sd@queasysnail.net>,
 <saeedm@nvidia.com>, <shuah@kernel.org>, <horms@kernel.org>,
 <tariqt@nvidia.com>, <weiwan@google.com>, <willemdebruijn.kernel@gmail.com>
Subject: Re: [PATCH net v7 0/9] psp, tls: don't send offloaded contents in
 cleartext
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: <patchwork-bot+netdevbpf@kernel.org>, "Todd Bert Freed"
 <toddfreed@meta.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261124010601.3995693-1-toddfreed@meta.com>
 <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
In-Reply-To: <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>

On Mon Dec 7, 2026 at 6:30 PM EST, patchwork-bot+netdevbpf wrote:
> Hello:
>
> This series was applied to netdev/net.git (main)
> by Willem de Bruijn <willemb@google.com>:
>
> On Mon, 23 Nov 2026 17:05:52 -0800 you wrote:
>> While working on adding support for socket-less PSP associations, I
>> noticed the case of IPv6 extension headers was not being handled
>> properly for PSP packets. It will be relevant with that series, because
>> it adds UDP support, for which the inner packet needs to be inspected
>> to set the PSP nexthdr.
>>=20

I fell behind on keeping up with later revisions of this series. How did
we end up with ip6 extension headers should be dropped at the sender for
all transport mode traffic?

The commit message says that psp_dev_encapsulate() doesn't correctly
walk the header chain, but says nothing about whether or not these
headers would make sense on the wire or with the rest of the protocol
implementation.=20

>> That led me to various other ways the encryption offload path could
>> transmit packets unencrypted.
>>=20
>> [...]
>
> Here is the summary with links:
>   - [net,v7,1/9] net/mlx5e: ring the tx doorbell when an accel offload dr=
ops a packet
>     https://git.kernel.org/netdev/net/c/bfc41dd2f61c
>   - [net,v7,2/9] psp: don't encapsulate ipv6 packets with extension heade=
rs
>     https://git.kernel.org/netdev/net/c/ad1ce01d218a
>   - [net,v7,3/9] net: don't fragment decrypted skbs
>     https://git.kernel.org/netdev/net/c/7a4b2f431908
>   - [net,v7,4/9] ipv4: icmp: don't quote decrypted payload in icmp errors
>     https://git.kernel.org/netdev/net/c/098c4ae912cd
>   - [net,v7,5/9] ipv6: icmpv6: don't quote decrypted payload in icmpv6 er=
rors
>     https://git.kernel.org/netdev/net/c/b9fe7a5d3164
>   - [net,v7,6/9] ipv6: don't send redirects for decrypted skbs
>     https://git.kernel.org/netdev/net/c/2cca0ee2bc1f
>   - [net,v7,7/9] selftests: drv-net: psp: test ipv6 tcp socket with exten=
sion headers
>     https://git.kernel.org/netdev/net/c/4eafd2d7241b
>   - [net,v7,8/9] selftests: drv-net: psp: test that ipv4 psp packets aren=
't fragmented
>     https://git.kernel.org/netdev/net/c/63cf85c4aa0b
>   - [net,v7,9/9] net/mlx5e: psp: tso: replace only the length in checksum=
 seed
>     https://git.kernel.org/netdev/net/c/2e45e2a99a7e
>
> You are awesome, thank you!

