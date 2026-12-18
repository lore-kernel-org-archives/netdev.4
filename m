Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600138;
	b=M6rZy9pNV5f9naw2k8/Gl+5O8+DvQUT9Vkbjn50sa5jWjNapAEgR4n1qai/Z1WuexGs7
	 wKyLpDkUi6ZqEsU+1LYzD4icTOj+fhTLe+9DmL4JQsYl1flX7+55zBT4zFyGnl0Aa0+hZ
	 Rq43e8zGdtn1LrRtPWD86PCMZzKShqtwwGc1Jd8BDUBcCuTeFt4QXeyZEm4JTGUaP0B0O
	 wqECWP4eRavXVsFmS8aazo7maMs6n4JPbz8baylaLaVDctiv02pS+yIMlSP2e+FI9DlCU
	 AxDVkkFHK8L4RDpGztrkkcgBQThJYDfC69aSbkClVB8vXGprYVCxnfGIKNWYnmLz7qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=JFK+GhMpJ41ZjKwcjL1X22Wg838AXiRfl73fbTIZnzQ=;
	b=4VY5vJXqYnjXj+gYHtWvi316YgwqZCJVY9WT9zsH7utODChPcDE01QffzCg3FakpdK2K
	 /lk4NHuQrG7l4fr7ZLAfmLmvlcVNixzWH0vmNRVCppyUCad7qQnbP152qsVBeo36TeVe8
	 lEFM8cm1v+LpcSotqRWfcla18IcnlsEBxhDAovLmCq0oHkdsmFstQIA6dchCn9+oxWH9O
	 GhQQ/v4C++m7z5RVh+y6hiA+5amPqsN6YF0dgs7TupWDF1qDNVaR4Gs0Ov+muF32rNEXr
	 G2nJN0DK26Lk8erfELhpCOmoqKR/5Rhmhwax7EzedicnpokRwhE4ex/L5GJAu9WHBNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=R5r+nLxb;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E97606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E97606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=R5r+nLxb
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c567956a12fso349556366b.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:22:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797600136; x=1798204936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JFK+GhMpJ41ZjKwcjL1X22Wg838AXiRfl73fbTIZnzQ=;
        b=R5r+nLxbSewXKB+lz/MEBkF8LJYMk/JnHgT4SDAjhCB3VZhya27DHhyG3VzpjVyw8w
         cY+00H0ChyEKPcfvJmAqguut1M5/c65N+gQBYVzvikg7enJEwqM69s+d5KzV04EDP+BQ
         pCacVqNAGzKkywQ4m86NTBH8fyJjLmsGuusbRUxk/tofrGz+2k1NYioNABV/YXRLOMee
         /PJGfk9WtEzf1xjtDctz0FVklRQ9sMYMfwxVf7loGPu+hchrJWwZIc9G9r6N+UnXaYIQ
         gPLC0RSsqo5SCVvms3Jx6FmUUKpQPSQn2mGLaus6J81Z+oSEICULHZGXyZ7P9RramRqp
         RllQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600136; x=1798204936;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFK+GhMpJ41ZjKwcjL1X22Wg838AXiRfl73fbTIZnzQ=;
        b=XCBhuVnumr/RzqYqiSdG5Gtv/bOBaaKhNIdTesoy2BlKLyH59AkyAZ/Euhqw3YetaL
         ph6L7BPt1V5llHohRmklZtkFlc631NX5y2TgtcqT8sXV8DvN0trihS4CxOPdccWCAkbm
         OjCtnPuSv94Kgg4ZFOF4Fuoeey96WOytCcWRtE1pIfG/rLEKUCYfzGU+BK4/Ymfo1f6V
         51uVNrKQG0V3j/LHXHzSPZAjei2XI5b1GuoClkbNn38SuAM85Q0iAGopTkvhW/3QSANZ
         OG/H2hD6ZUGdWAhtdGd9hHO7TUesxX+4TOEOpvqJ0rTTh5HiKg5q0NA46wFxAWhqmLIf
         J8pw==
X-Gm-Message-State: AB4q+uHNdXtpwlEp/TNPy3eN1Krl5HO7A0lhUW1gUSTv/zsQNjGrLPUe
	TnMKlLFoN7krLSRW+BihhVeCNpON1BliAhk+nq7XKk0OP7HR7DYD/Voil6UTZoEMXA==
X-Gm-Gg: AZFdTZe42vYa7EDvvbVUPdip1ZBN4ZkWAqScNVuQZ1iQa2tqlBwJFY3TE9wlPNcTd58
	xyEGCprDoL3hNrou6yNNXiQzif3Z9Bkb4YJGKrQo2BwCQypJTEx6JgJ14ahl4IDei9Qj0L4iEnp
	6432THiraYOobvVkA6cWDzgOzoYbNC8K6UfccVm6w4HQX7tnXiDCaWD3TAoClZ8UiuD0fW0dszy
	ZFtogTj4HkJVUU9x5zzXZmUl5bFApiwxAyVS10y3Io1yezKhPaYGl0PmBcB9aZbCT85EJfcESzQ
	8IIRoa9S+sFUNSV4Rdw2uf7loTuEXTGxG1DhyFEuqRNaKF2gfvgCe0yVDU2fNeUGaGGG047XIKZ
	ef6O1sb21OLMUdmpSg+Lb+iTmcnwjFvnpq+EGOEttKEkX3lLUpCNwgow0Pstnk0tnzl2z8fjPCm
	zJ9Zk5hwH/ZNOeinKPaEVCu2yFu/tVRfG8uG/69j/DEmdbxhVSdWVca7bIrYxFTWt/C/L8oQy9f
	14uTvirMd/cS5uiHhsz4KnoYjNLtp+Z2HRpK6hBHqBu5/L5v+2dvpVN5as5mqtmDwZC3pXCqZ0F
	JJo9fQgfAqm4SgbDZ6EtmF7D1nmEGwa0Hs8g/gdQDLFJ4Z4K0UJNhz411B1f4YOPbLSTuTJpKie
	jDo8Xo89gvTXYv1JZHUAIF//MAJiH4qxGn6XTBLC87zsepICimQq2yznxgt772mPQbb1e9BkVFI
	zaVAhPIy3O1+b7AcMvslsB+MUSkG2DSeO9dqoxQJJ2vby/QkT/PWOiIxo5bTcUgdTxT3l5ulIG1
	JhL4JuudqlH9TGOd3M8/pAkpLZfZ2Bz8Ee45phgEhWvEGLQnhGUUb5tPim783rXzHxqAVUoYIB3
	uAQ3zCllbP/0jXRvSNecKWqUuOKWX/e7Ea+Il8MJPMMMUDZMHCLULLo9gUc28kw=
X-Received: by 2002:a17:907:c60f:10b0:c56:beaf:13d7 with SMTP id a640c23a62f3a-c56beaf15b1mr122641666b.29.1797600135802;
        Fri, 18 Dec 2026 05:22:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d69.dip0.t-ipconnect.de. [217.81.61.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb121bsm261835666b.35.2026.12.18.05.22.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:15 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: edumazet@kernel.org
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	kuniyu@google.com,
	sdf.kernel@gmail.com
Subject: Re: [PATCH net-next v8] ipmr: do not drop GSO packets that fit the MTU after segmentation
Date: Fri, 18 Dec 2026 14:22:15 +0100
Message-ID: <20261218132215.1733326-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com>
References: <705ffcbcce062ca2ec3bdcdd5f12d2ddcaeaf137.1797582746.git.julius@bairaktaris.de> <CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026, Eric Dumazet wrote:
> Could you check the TTL of non-head segments on the wire in your
> IPQ8074 / fraglist GRO setup? If confirmed, this should be fixed
> in the fraglist segmentation path in a separate patch.

Confirmed. On the IPQ8074 router (OpenWrt, kernel 7.3, rx-gro-list on
the LAN port), a UDP_SEGMENT stream of 4000 datagrams sent with TTL 8
and routed between two LAN hosts arrived with 37 to 78 datagrams still
at TTL 8 per run, IPv4 and IPv6, 3 runs each; none with rx-gro-list off.
In QEMU with veth, 3900 of 4000 UDP datagrams kept TTL 8, unicast and
through ipmr/ip6mr, and most TCP segments too, on net and net-next.

The fix copies TTL, TOS and DF, or hop limit and the flow word, from
the head to the other segments in inet_gso_segment() and
ipv6_gso_segment():
https://lore.kernel.org/netdev/cover.1797599766.git.julius@bairaktaris.de/

> A fraglist GRO case in tools/testing/selftests/net/forwarding/
> would also be nice as a follow-up, and could cover the TTL check.

Patch 2 of that series adds forwarding/router_fraglist_gro.sh: UDP and
TCP, IPv4 and IPv6, unicast and through a multicast route, checking the
TTL or hop limit of every segment. It fails all 6 cases on net and
passes them with the fix.

Julius
