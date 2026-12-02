Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214767;
	b=ySBc5t0W6SRYZr7WMl6iPzkTjIDkbYbhInQ1Ve6Kk1nVdtBeLJNNzSC+9yGx84HrR1Q0
	 pUbH2ghWRFG458AdM/Bu0kBKp0bamVCfAXCe75wNdRdzgGxY8tz0fxuD35MIQLhuCUyeE
	 7AKv0dnkpX5NWMisZN17CMflMs/0D/r4nCd6GLDHl8ETd29g8ZqeRJF9VGjWzWXXq6RB4
	 BJ7kGYujXiuxPFna7/01KoPmQDHpVqM8BkstKNBwmvJAsFgrA/uH+CxxP/ipUbP1s+HUQ
	 4+Q98NAZb8Q9iFmS/Y8rRWf2EpEtYl5gRSLSLCZZHogKaJuKOxGO3LkD65vmNgqIFXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214767;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tEXgUe9FvXXU00p4HlocjhuMoMszTdVMlCuvrOYHjRU=;
	b=zJkTRpwXgxhr09OPTDZc8CW7BN67uIl1eI7+UyOmmxme9kyzXIJiooLK9MJlV07giZbi
	 uJe8tOY2c94qex1REA7YwLIDZ8DHKdFtbxyutqO2uXuR0nj+dciaqftvUu3cyrXqJc12w
	 WXnKNiRvWKwWAq/NsAD6UnQHeO7jXcGdbeObGVe5E2dmJmUC9XM1vuvphX6a+zyl7OJKD
	 Mql+7csBDbYOtX4sPpNTW25t+aV/5L2MbBvbf/j07qvgcBKQy1VgxkE+jskO9XwGxxP+j
	 jZNKIxzqghBUGVBYRv0xKs/GZp33mJ7AStqNS6hHDVbRsrBuPxrMTtyXqgb/s+godag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=iWFyI+Vb;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F0A606A323
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 12:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F0A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=iWFyI+Vb
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso7363797a12.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 04:32:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214765; x=1796819565;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tEXgUe9FvXXU00p4HlocjhuMoMszTdVMlCuvrOYHjRU=;
        b=nlZmF7Y6/BA+5xQp6ZNTJK9FDrzRusBoyNFI5HWGwJSACpZrnYMefE1xb87Mwbnsli
         faoP9NTZItNKbbEBV9wfrOA5q74bMB8gUGDwMw/MHusmSAaBzqcw2MYC7eVvir9izraO
         zaWNHoKegj9x/Sd0XyamjunH0OKYhXXBk4WrxyMfwiEd2lYDFOOGQeXwGw34EXla1gkE
         dOBmTvk0jYwarGQNhXSizjvJ5eZtPsZPfIotz7QUF6c9+3FAk99H3ID0BtMcNrnR4P/+
         BiZ8CBdRwn1sbZR4HuhwGf3/LlmiB8kABP/3F72pEk0SI++oku033ecLHDQtCeawS+zO
         TpYA==
X-Forwarded-Encrypted: i=1; AL+hErEbpFfMuenKnST/M6scQGJiAhuwgJHvjamH000uS1eTh47zPkxx9U++4Z74MEbEE6rT1M0C+w8=@vger.kernel.org
X-Gm-Message-State: APuU4Z85i3JS8J8K5xKB0vWV6sb91UyRxvgCStOQlfVOfS1DYvVeZj0t
	iwaNizlAaGMcc7jkF8s5XfZz3lRJQPeBJxV0lplMxGs0hNHxITXDCeKZnYWRyfllVLp+47uRshK
	7s1IJaRme7b/J31xSrbghh+JACuzVjOVTyyYRoGE=
X-Gm-Gg: AZFdTZcEgtPi0oLQnOkRFfozDLWBO6gtuEcsLvOxmL+BxUEyFXxLzOrchAeeqGA49vT
	Mk6KgFZv/SaCEjZuwnc5tB+LtjUIuqT+6e6Err1MoXHxvm3p8OBWbZZ0Fe0gFd7U+NLrLRMsEUp
	kQhbHHi/OnG0XmIL1oVh/+TfTGJPzGMMFfwa1+MOR86HK8FD/yyhbMKeUDS6uCZmiCzd1a47fAz
	Zfsmdx5qOqAbhVMpC/zemsLUuPOFCr1/XaBmewTXHjvo/On9JfY6a08nJJBfhE+VWhxrfWbfMiu
	yCzBLlGPS7Ta4ORH8edrSEEleWDPBFZPEqT+VPWBf/cKIHu+8CX/nORH1n7eCjqrdyHke7XzvXC
	/6w==
X-Received: by 2002:a17:90b:1dcd:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b41c7c7a57mr44169187a91.4.1796214765303;
        Wed, 02 Dec 2026 04:32:45 -0800 (PST)
Received: from zx2c4.com (mail.zx2c4.com. [104.131.123.232])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41d245549sm13092058a91.2.2026.12.02.04.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:32:45 -0800 (PST)
X-Relaying-Domain: zx2c4.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zx2c4.com; s=20210105;
	t=1796214760;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tEXgUe9FvXXU00p4HlocjhuMoMszTdVMlCuvrOYHjRU=;
	b=iWFyI+VbhLb4OePojrfsr2m7THl+RsJiAf+A3KDBZbruWF6AitIxBmtXzEDq+RaU+SVJ7O
	qgj0UT0p4HlH0kj+fMQKoQJlciekQ2n5LtkURILDvFKICL1XknYf6uCP+JIK9+i3lWodGY
	xmeMP+DLf6klWhiuVwF3zHnOVcne0+c=
Received: 
	by mail.zx2c4.com (OpenSMTPD) with ESMTPSA id b06f61d8 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 12:32:39 +0000 (UTC)
Date: Wed, 2 Dec 2026 13:32:37 +0100
From: "Jason A. Donenfeld" <Jason@zx2c4.com>
To: Paolo Abeni <pabeni@redhat.com>
Cc: Zheng Shuhao <viennaoffh@gmail.com>, netdev@vger.kernel.org,
	wireguard@lists.zx2c4.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	syzbot+434045ea68296f3f0219@syzkaller.appspotmail.com
Subject: Re: [PATCH net] wireguard: peerlookup: avoid redundant peer pointer
 store
Message-ID: <axAP5TSs9YD0Z9yt@zx2c4.com>
References: <20261124150517.565-1-viennaoffh@gmail.com>
 <444510d0-308a-4d82-8725-01ff1dea2020@redhat.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <444510d0-308a-4d82-8725-01ff1dea2020@redhat.com>

Yes, this will go via my tree.

Jason
