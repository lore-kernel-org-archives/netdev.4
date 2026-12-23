Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010321;
	b=Fd6gPr83ogZaXEsHJr2XhOz1JIlTpw2b7uBvHNPBOlZ33ebRhrxwe+O0Sw/0lxQAT5N7
	 HyjTALD9z4zPu1ud5tcDLmqEmqenhTNIdzT1m4NLlUInYprCZWcbSfm9zMksWfqIo6ghD
	 MU565J/YcVi3zJZxPZWeG7ZsH6SZRVIRbwaF+Uzk59qM9SBUCLSUAbhSQ3+iiOyoJBPqs
	 L8E9SLcxg+FdbtXNAHF0Ljt5tm63b2aG9mBj+EeSkPMwzK+rFn5LJsG545l0Rjx+R5dWN
	 OYKzFpeTjb2Rg8+rRynrmjr6DuMQQri+bef53kXV8oeEHK+OomBsgHt3m4xyiOp5ABg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010321;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cdPUll0QxdCKP2snlAqKRe91VdB1huYC4nGjEA9rI+M=;
	b=T2SVt9nDM6IEpysDSSU6XFy+OnM+w/szOum8sspsnXVBP5DkLidy+8CGEn7VTXfBb7fF
	 OfH9EjeKFE6um778N6Y1kr7tLNpy9EXDWZLOrscjsraQFzdGRXV275WVaqFmaIk99Vf2/
	 dtfKCYYQHJjtMDDwmcqYQTZFmc35fO69jIAuvd56gnTAmHMCGo5ZY4+pLoDQxsocZaW6K
	 lNJ/1mK1DCn9CYDS2JEsr2CHycrHzvQsAsNhaOHkV9oX5YA9dSABgCehhrz3U8kNI9wxq
	 9wmjVysxZhB8d/TVbcAQA5s80PToLSuf1n+tiTPdmq3l2RXXlEtzqpaz3yXMGKC+Nlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cO+zscCb;
	arc=none smtp.remote-ip=95.215.58.10
Received: from mta1.migadu.com (out-10.mta1.migadu.com [95.215.58.10])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB37606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cO+zscCb
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=go2MTwSQCNYyKaKRczF1797uSFJEFvfskrtsNr18Yik=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798010319; v=1; x=1798615119;
 b=cO+zscCbT6axtfjqx+dasXl5saE7GZE4w2XzTrhugAoNezMFxO7NkeZMuvuhz1FTAcLiQKIF
 0lLDS911Y8Ex7H037xtz3yDXclvJhqEK7d7qALfRBCSJz9zso18jcRhNdhIFQW/cn1Gpq+v8mt9
 l6MNZOOzci5NEwm/huld1tzU=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0c54d3a56e8c49c4;
	Wed, 23 Dec 2026 07:18:38 +0000
X-Mizu-Trace-ID: 0c54d3a56e8c49c4
X-Migadu-Flow: FLOW_OUT
Message-ID: <4a25e8be-0e3e-408e-b581-841431e33011@linux.dev>
Date: Wed, 23 Dec 2026 16:18:31 +0900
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
Subject: Re: [PATCH net v3 0/2] net: bound IPv6 checksum extension-header
 walks
To: Shawn Shao <shawnq1@163.com>, netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com, luoxuanqiang@kylinos.cn,
 xen-devel@lists.xenproject.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org
References: <20261223070348.728093-1-shawnq1@163.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261223070348.728093-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/23 at 16:03 Shawn Shao wrote:
> A Xen guest TX packet with checksum setup reaches
> skb_checksum_setup_ipv6() before receive-side IPv6 parsing applies its
> extension-header limit. Bound this walk and add KUnit coverage for the exact
> limit, one over the limit, and a long nonlinear packet.
> 
> Patch 1 keeps the existing -EPROTO failure path and removes the redundant
> done || condition requested in review. Patch 2 retains the KUnit tests for
> the 12/13-header boundary and the nonlinear case.
> 
> A code review identified the unbounded checksum walk. UML net_core KUnit
> runs the production helper directly and passed all 22 cases.
> 
> Tested: UML net_core KUnit passed all 22 tests, including the new limit and nonlinear-skb cases.
> 

Looks like our emails crossed on v2, so please check my replies on v2
as well and wait 24h+ before posting v4:

https://docs.kernel.org/process/maintainer-netdev.html#resending-after-review

Thanks!
