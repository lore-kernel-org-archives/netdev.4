Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795864598;
	b=HoeB4sXFdQBQNmt/edl1Kc5ygAJE4idRREf9bkJdKt7XSviturDniWojp4xRT56QFYKA
	 FEICgAQefrBQzH9wabB9gUlmyxzFmqqSAI4RDXxYrQer/N1l6qnIBW81EqRe7DksuvbvX
	 xsK2TpsxBEiNEV0CtOcV34zmUuNNAFbgmkQISsscI+L9FDIu3zDfFhz2VRRvxI5pT0kCI
	 dtUiXOq1h4jldge2GF9W3W6UdiS+v61b/RY7nbe54s9tQMOClzV1AaPiT9nHXlI9KkKRE
	 00zCC7HNcs2fcL6auESD9ueE+mWLLHY/+oDHZfnaIO7Z8FzcyZuCZLm63slKrihSSmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795864598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=T8XdOzjKahmMpUz1ofbmiwjYhp8+CGhzvAVMXv3NGSU=;
	b=d5aVfUD9sH++4kCdYgr3FmvhoRYtWRSHrzFe6GpXpwoYsfMiunD0NB3qzb4k+zjM/Z5Z
	 /1+PGhVn0nT8RaY6nCOgptFV88c4MkdNfgKSDs7VDgFF+LU1WHlEAn8GHzYRyxcPWsu/B
	 MBqNw3Hn4PkPrQxXrJy14c+Cu1Bt7NugxVTHReNrtvAWl9MpJp4b/3/lXeIZ57bz5qGhL
	 dAhuHeuuFXHHIY6Lvmc3dD9keD9Flt/QXHOfwUejgpWYUuO4VhkZCDdFDRQmCJG76Cqpe
	 WC0CGop27tOorJCg/R/Dyna2jMPdp2usMXo83682r0d4eD9wDCC3OhuP+elgnYvfDzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=orSXd3k5;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52BD606A321
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 11:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C52BD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=orSXd3k5
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so7216250a91.3
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 03:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795864597; x=1796469397; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T8XdOzjKahmMpUz1ofbmiwjYhp8+CGhzvAVMXv3NGSU=;
        b=orSXd3k5fGHivfquVZ8qd0Pp4pCJ96fkmt3H0WhMevX7m+8btrRgupliyGGKYf+Uyq
         cai/tm1nrQ4C/syOvrz+h9x1AX47/fNYpeUUC9dhlwMlIPbEF7LSffJ24vgRaZRlPAMh
         Py1CVZhpyOg2s7+sl96XPvtdFJu2QFIJQL0RYsn4LuYKW4RCqP5/MhuSca2CX5V2RT+b
         3Pr06+7bs/fTi6FsF8T/o8NEf8q55PB6ZHWsfREJ6FkchTHQxTjFgj4YvEIzi8QMl4cS
         wY88XZ+H9OlZ3/ZKLHy7SWTXfGkdIVe9AWwAcUYd1BY6YLSzhLrb6GStqElBk9bs/M2Q
         nj1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795864597; x=1796469397;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T8XdOzjKahmMpUz1ofbmiwjYhp8+CGhzvAVMXv3NGSU=;
        b=G3uIjSN9EADZWldrXwfQX3ejlKIRbzND7T3EIev/r0xW+wQJoz8mCFROmHf8OWu4Xw
         sv9KBWHyunTYrRT9VYalLoKVLIl0aZuC+TcYnrHZ0RDEAv71E5oMCqVzQn9fx0RIYPph
         tuVxPA0UA1Gz8WA+DFZPoxwHe31j6Qtk3C7FC3/ETQYZ+zlan1D6yJ5X87NpdQEdPdpC
         ihzFjuS8n3/Ue54ZIQ6c6+1p1+ZMtXzHN84m4t6TYIPdqXu/dGYVLOboPoIi7AeRNlxJ
         iKmXoPnLVjzK97tualkjD7yip02bP777/HhLzrzFZ+xhoZ9O9Zx5UUkNSyfldLPNq9o3
         soOg==
X-Forwarded-Encrypted: i=1; AL+hErF3ASkS7S2GKPLdowNv9tePpFhfZzlA+y3Tj/3m16FMcqLKfno+291+09hfOxi1wQHJjdxAt0c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+t+J/WqNAMPAOxQTqWr9kSoCHIGw0zHf4CObYVAcPLuzW7uDuN
	XU2BD9ti9v8maWnqLuWFw5BQBjaqFHooMv9+uSajGJx1StAbKrs/g4ilDncfnHCu+LhNOu40dnb
	sDb+X6w==
X-Received: from pjbgb22.prod.google.com ([2002:a17:90b:616:b0:3b3:c91b:f23f])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:2ecb:b0:3ac:8446:c1a5
 with SMTP id 98e67ed59e1d1-3b41c988620mr24472096a91.48.1795864596862; Sat, 28
 Nov 2026 03:16:36 -0800 (PST)
Date: Sat, 28 Nov 2026 11:16:36 +0000
In-Reply-To: <20261122-reuseport-lock-filter-v1-1-a3e5324c8d55@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261122-reuseport-lock-filter-v1-1-a3e5324c8d55@gmail.com>
Message-ID: <awq4A4oFnegEB9rO@google.com>
Subject: Re: [PATCH net] net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Suyuan Wang <shyckless@gmail.com>
Cc: pabeni@redhat.com, edumazet@kernel.org, davem@davemloft.net, 
	kuba@kernel.org, willemb@google.com, netdev@vger.kernel.org, 
	bpf@vger.kernel.org, martin.lau@linux.dev, linux-kernel@vger.kernel.org, 
	horms@kernel.org
Content-Type: text/plain; charset="us-ascii"

On Sun, 22 Nov 2026 08:17:26 +0000, Suyuan Wang wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> SO_LOCK_FILTER lets a process lock the filters on a socket before
> handing it to a less privileged one. Once it is set, the existing attach
> and detach paths reject changes to the socket's BPF filters with -EPERM,
> but SO_DETACH_REUSEPORT_BPF does not check SOCK_FILTER_LOCKED. So an
> unprivileged process that receives a locked socket can still remove the
> reuseport program, which then changes how packets and connections are
> spread over the whole reuseport group.
> 
> Return -EPERM from reuseport_detach_prog() when the filter is locked,
> like sk_detach_filter() does.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 99f3a064bc2e ("bpf: net: Add SO_DETACH_REUSEPORT_BPF")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
