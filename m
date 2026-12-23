Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019382;
	b=dA+j8TXT4PMsuo5wgeRmdEjIlsEelqhff/M5vo/daTMjoB9jPGZ3yUx4fbs0VGmE57Ix
	 23UHCjMkmE1Q2wcXAuNaoqEpKPJFnGLiz2fKZoQsIWdThwkax/qTtzgMh4HItwNZh84Uq
	 vChmIXNxi8+paWMMKNK2fANPCtyIUamIEpxHmrvUSsf3hzOL6A075BVc7e71KRwYRAlhf
	 xNJTykSXPmb6emmBPUqMlrDBi1OVyaRifsNTsmw2EVyTZV/tsXWHZTmIHFryYiph/y137
	 iJISG3IpljkOFSlQevOjVS+sx1Gr5ZQRO46vFipLWeKA40rZozFo9VK+fgmPdAwCBYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019382;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6NpHWyOEHMGSDYjPiIVifMXfbc0crxX7430Ra3MtUTg=;
	b=PmJ2yJ6mhgMOWIV68gFuZnWIsrpHd/ks8zWxUWO8x//CfCSO6uDMeSM0eue86Ds5uxaF
	 +N1Dcc2xC5B6y0IMqcSyWsPgYUDhYucM9iZcfX5fr8H5IZGW57EOZujmngJz3FebPYbH+
	 FONrkja2iqENvGUoUs7Rke1UlohxpDwW0xyUEm/LCx+o18hNiI8zi6GBawiin3GJ+4k8e
	 yGzF3KVP1UPCFbobw20f6JqA08vS4QvK/tD2IvOj5Ro0h3qwhhPIB6blInr547DKYtVaO
	 Vfe1cHCbBPekxXUmZ4U9eCwO5vR5mYIQsqeN57131UP+t2Up0v7vu7Lb54QDPhzrffg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RX1CRtct;
	arc=none smtp.remote-ip=95.215.58.68
Received: from mta1.migadu.com (out-68.mta1.migadu.com [95.215.58.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD187606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD187606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RX1CRtct
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=z6KqHEZZVd+K43I+a0FyxXBrdyBJriQcX/oVFwTbcJ0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798019379; v=1; x=1798624179;
 b=RX1CRtct16GdwrIFqMKjOhYzxXg4lQN86lhhkz77tSbdQ/yIeIxEZnHU/AQBt8Wlj9L9nEJ0
 dVDFobO2V1tXVfRL5NwgTFW2sEugO2+twxCYJtXd7P18z795NtG2WVSySdd/fRjI45qxgXM7Ji7
 LxQyHd4TKfov7Rz7yRYm2Byw=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b414af011112a798;
	Wed, 23 Dec 2026 09:49:39 +0000
X-Mizu-Trace-ID: b414af011112a798
X-Migadu-Flow: FLOW_OUT
Message-ID: <b56df307-3705-4788-8b34-6c6e86326875@linux.dev>
Date: Wed, 23 Dec 2026 18:49:32 +0900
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
Subject: Re: [PATCH net-next] tcp: fix Sparse warning in congestion control
 default
To: Gang Yan <gang.yan@linux.dev>
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, Gang Yan <yangang@kylinos.cn>, netdev@vger.kernel.org
References: <20261223080456.110997-1-gang.yan@linux.dev>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261223080456.110997-1-gang.yan@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/23 at 17:04 Gang Yan wrote:
> From: Gang Yan <yangang@kylinos.cn>
> 
> Use the RCU pointer conversion helpers when atomically replacing the
> per-network default congestion control algorithm. This preserves the
> existing xchg() semantics while making the address-space transition
> explicit to Sparse.
> 
> Signed-off-by: Gang Yan <yangang@kylinos.cn>

Just a heads-up: net-next is currently closed (until Jan 4), so this will
need to be reposted once it reopens.

When reposting, could you move the sparse warning into the commit message
itself (rather than below '---')?

> diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
> index 526f6ef12..42f5874f7 100644
> --- a/net/ipv4/tcp_cong.c
> +++ b/net/ipv4/tcp_cong.c
> @@ -301,7 +301,8 @@ int tcp_set_default_congestion_control(struct net *net, const char *name)
>  	} else if (!bpf_try_module_get(ca, ca->owner)) {
>  		ret = -EBUSY;
>  	} else {
> -		prev = xchg(&net->ipv4.tcp_congestion_control, ca);
> +		prev = unrcu_pointer(xchg(&net->ipv4.tcp_congestion_control,
> +					  RCU_INITIALIZER(ca)));
>  		if (prev)
>  			bpf_module_put(prev, prev->owner);

The change itself looks good to me.

Thanks,
Xuanqiang
