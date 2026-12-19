Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700676;
	b=Mu4TlJ1Uhv7tjCOijbSAuO9j9inFziaXN+iwlMaQr/4L+H/bfK8JVKEbBWcSh38f+x2R
	 JWXI+HQ44VQ9onCxCQqlWE1FojaIpzf03z5/ciH5mVlUsW/v48ZW0aaK/mW2vhyTg9yu2
	 jWd1QUhkuDDgrsfhDFf3D1wVmPxBzXnuLeIYG3zmX4EUhp8fDOpRcjU/gcpdQWvp8sZlP
	 YpjEJtxCdnLAg+E2NZ0WUSyg6dPi0WdslSKdgb6XVsdEDD4bwLTRAACM9noEKsqUt98J0
	 1UrbOEyefaRS0htv5ANxcYqa55besvZbThvfNYcuTvQo4+2o7+3Vp6yhxjthPbzGGWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uuOHUvGFnNzeTd1zTN8iZNLrmtfsYSZlWbG+0SISoUs=;
	b=gYDes4TvHLDjahFoHjbZ7PrYRkeKx75JrMTx9McQjph1nKFe7Nm5f1G3VMpFX4hNC1JQ
	 T3a2SgNYgaCi8AF4Ucgc4yfH+xKKYrLYy1uAx1mGRX0VAv4hgBPzvfI8anNMgJ8xWtAiL
	 vCosYclrXB7Eeyx2ug2kjmDbF5OjDktXROK2yBW3wNSSr0xb7dAbX0g2HbyToefVSX1VL
	 BfQ6fzXUcKyGuUaaQRmcyhkO8rhdaz8fXM/CerfPq1nTVVc9rYjEglmcEgkPs754VVYvw
	 s7g9rbR26Az/j+AjfHPfVEROhg6dgE1t+ZGzA6dfBs5TwD21BgGibbBZY7hA9eRl1sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Jwu+BYGC;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F5C606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F5C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Jwu+BYGC
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so15916915e9.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797700674; x=1798305474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uuOHUvGFnNzeTd1zTN8iZNLrmtfsYSZlWbG+0SISoUs=;
        b=Jwu+BYGC56zYIZShvVgW8Q4VfaUDJDyVLCUtrCT/OOMXCgx2AoZnFRv6v2GWn2pyDQ
         al6NrJyBedmRSz/mw3f1mxKgei+FbRuFA7t1Btpvzn/y1OvswmDxtR+GeVc63cw/nsUf
         Gs+lUEl2sE0iWhnKHM0H+wm1j8wZfzO6Xuc8FJ0PxR0gYoh3kccfFuHKh3IuxBEEERXC
         ioFJUptLu3Tk9qVCyPHn5WXAwKI9gdKSoNqbu4JY9Y6sVgr0qgGV6i/ueEEMaHoqI1zV
         QC4FPlIGaQsPDJpbZcBXrU7qyxFPohpsRXd9rFQZ2HsZ3X/a3puNFGU3fJ2Rxnwk8m6O
         Jbvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700674; x=1798305474;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uuOHUvGFnNzeTd1zTN8iZNLrmtfsYSZlWbG+0SISoUs=;
        b=nnKTy7sj6+k4K4LNnQA/BYzY15b5M/Fr8DPLxr8EnOESiVADfdLmIayHzbu16OvGly
         DrBQUAvtguNdYwkIL4icIgo9+Yab4HttrMGnKKLkxheYJR0c56Jsi494oYE99dKFukQG
         VgKwvpPOwCN8Erl8Az8UPUxWwZNCtL85Z77YgBZ4ahx57QzStPKc1+45l+0U3ir9+fWQ
         f05Jz21CNu58dq2yAG20ZxUJNd4fashXTrEn7Z+BPxtXn0AJpM1c2f6RNSAhySmaDsAE
         Lz1OiAV4duXR+ML82N9TYMwOA1BH8js+zViW8itDm9jTG43T75nQXFfe05lzu5UEGi+X
         O6MA==
X-Forwarded-Encrypted: i=1; AL+hErELLEwOrKJ8H7zGdpiOmfNdRtfzV/r9Ni5ReC7ZnPxelpIJHgpfBHiAW4izBIhSW0jtfXJJWbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcAlWzJUSMQf0jZC9t3WcJyTXOQa+bicKjpiJRmX+PDKF5Zxe8
	oc1nFR5jyhPwH9Rrf+FsoQDjF6/8x3NocjgpEdHQtrZf/hDFAZ0UdhSn/ul9qcFPWSE=
X-Gm-Gg: AZFdTZeQuenyvzjlDM5n3gw+KwXeelnGHVLeD4nrOYv3/ZTM9enbkRPSZO1Y7EXYiXZ
	MS4+UgEuG6CX+u2lQyjlMqi9ZY4gOX+ZENn29ctWFprjgTenxvzKATGjU+LVf6i7cb/cRZa4BNI
	I9L0ol+OOgtBXgepWO6i3qKShhri2Fi+nirLfoEGrLXh1whpqoTw+MULKYqb2TolVCdvT2SQW/o
	CF+Zsdcn9UlJ778CnokqI9SitUhFirHQprgqU566gveW7d3qXmrtJjjFQV7kP71IcCY4yo9Jji4
	0B2QVWG7jSswV4av42D1oD1kNnw4zMmc89uG6JGPqnGigFnSJsfR5AUzSRJlX7Z9gYjW4BHgz08
	sqsz7a+AqVlRP4YEQ3ESyCm1KhaDAtGmCnNj+nMFB9UIG2cTiO9p/9jodbu/LsMUGAkGtFNAtqc
	0V6JZMrPwx1nAIeeS9Y9aqSdm1owF3h6wUdeQmzymA6wpfUXmugwCmDS/+uD1NRnT+/wLmFfNyf
	JG+T9E7cLw8dHUKMOCCSaksCs7HNa0V7xEtHuxBXHsESXvD46dwi3Yb5WISey3oVZLv4ern4V1A
	/c+aLUjV7hTjnAzb6IqClK3QQSvEGYAbCqTQWuHAx6Nxmf+m7a30/5hTVf24+3Z1hRS/K4XKQLB
	NA0tx
X-Received: by 2002:a05:600c:8b64:b0:4bd:991f:a67d with SMTP id 5b1f17b1804b1-4bdb25760b0mr37759465e9.7.1797700674638;
        Sat, 19 Dec 2026 09:17:54 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm30533865e9.3.2026.12.19.09.17.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 09:17:54 -0800 (PST)
Message-ID: <4520d03d-1fe9-4b58-a222-8a49d7107e99@blackwall.org>
Date: Sat, 19 Dec 2026 19:17:53 +0200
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
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
To: Jakub Kicinski <kuba@kernel.org>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <20261219085722.5769a73d@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261219085722.5769a73d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 19/12/2026 18:57, Jakub Kicinski wrote:
> On Thu, 17 Dec 2026 15:40:50 +0200 Nikolay Aleksandrov wrote:
>> As Alexei pointed out, the series also needs acks from netdev.
>> I'd greatly appreciate it if someone could find the time to review it.
> 
> Yes, we'll get to it during the merge window, sorry for the delays.
> 
> Before I read the whole slop, could you explain why you care?
> I'm not super plugged in, but the noise I hear seems to indicate
> that the mprog stuff doesn't actually solve any problems.
> 
> And we already have a pile of LLM-found technical debt around
> XDP attachment and propagation, so this doesn't excite me at all.
> 
> "We have this in TCX and netkit" carries 0 weight for me.

tl;dr With shirudo[1][2] we plan to ship multiple independent XDP programs, and we need
       proper kernel-enforced ordering and consistent behaviour without relying on a
       custom user-space arbiter.

Today two independent XDP users can't safely share a device - with netlink the
last writer silently replaces the other, with a BPF_XDP link the first one locks
everybody out. The libxdp dispatcher works around it by convention only, one netlink
attach from a tool that doesn't use libxdp replaces it and everything behind it.

The kernel can give and enforce what userspace can't - no silent replacement, automatic
detach when the owner goes away, ordered insertion that fails if the chain changed meanwhile
and one place to query what runs. Who goes first is still up to the operator but nobody
gets replaced by accident.

Note that the series doesn't touch drivers or propagation. They see one ordinary program.
The only interaction I know of is with xdp_from_upper, which I'll handle in a follow-up.

tcx and netkit came up only for consistency between the three hooks, not as the reason
for the series.

Cheers,
  Nik

[1] https://lpc.events/event/20/contributions/2437/
[2] https://github.com/shirudo-dev/shirudo

