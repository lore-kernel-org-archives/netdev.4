Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410750;
	b=07luFCDlvH76Fir3ZKjGW7SU8pZVoFyfUZfRKwSidHne9/6B1vn+LwsCNoGuOZRaTA5S
	 tmld+76XI3RF1SFVnsDs/BYBCZGlMvKyq5wZCpA4W+VJkYzOFLS4BxluePwyK3sdDmb8X
	 lHRLG+3jYodZWaa1sgR7ZI4lm5+R6M0EV09vCCHlEBDhUhDICS+JOSSB03cBcegt5g+C8
	 Tuz0aCAcfz0kTlhnR0L5zB/gu4koWcPYaiL/Qo7MKd0zLZdRmP26MxDfOsBtsh54Rf0uR
	 SPCkCkAA9RWH6tYP9seXQ8IjY2uDZ/DcQ7h3snIwzbYXsMaqpCOs0b8h7yTFHJ+npRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2NTjxWVGfd0Hz83e1jKJkTb+Nf0BXaD4v563cw8Eq84=;
	b=t4e2spWaOS3+Yusl0/OpNcz6PYMsdFaTbt9zTJtuBm5WCBIVIICz73P4Kg62kfifFdiu
	 yu573jqvhPK/pNNZGDeTubTdWTS5rb/t3TaJ8ARi6khMymMsw8MUiPmky7VPtnFXtUMSs
	 c386u77qQIsFNvBlp20Q6cyUCXy/yya81iE0xXbrlEdtL30zI4xrvFU8i5lDgBa537APr
	 dMKSwzOp3579LOVy2/7I6zmGf+oFSPhh13dyUkwbB44g1VtLJkMHQ7iEj7nUsf+q1qspK
	 9jC0bKRAikS2AH6Esb+9ysh/k3Yv6NhaCcYK3ipUR8W6kW50IFyoguzDTlILLqoy3tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T6lolf9f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96F8606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T6lolf9f
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so971a12.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:59:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410748; cv=none;
        d=google.com; s=arc-20260327;
        b=PIbdamIJSYgfU1wYFZBcqEMwuqJsR5nu2Wlv64BJC8klvzDyWSEdif7zf6mX1BiDas
         0sUWVvZNfzCMDK2YIE5YM8ZsxhiVvjhITQ5KrTI0L5gsGThFsFFLQK5V0I+YpOyPCODe
         3H2UgfXEzerR+mkGOZYp26MG58rwpo4zhRMD6nKHAyBD/9dN2z8wmg5OMx15Zzqz5DM0
         mv+HwXXnNdy00vCqomn9lfIDtq3ahyloR+IHv0IqjNPZVfYSwyf0IryGhZ3j47JaLWeD
         U/YgXw2gFZ/5Siva6F+Yqv49aqxJ0nCU+ccd8F0Rhv8e4Bukiqe8A+bzQQfEeTZ4utcu
         XlOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2NTjxWVGfd0Hz83e1jKJkTb+Nf0BXaD4v563cw8Eq84=;
        fh=11bw4lRRNZ9t72EeX5ACafCpgbysXkIgLqkBoNJtylc=;
        b=oF+ozTWTl7qT0d4TTxh5sCmvwQx12dNLOvrifOqV58qmcnrPvZVnOk4+5E+vGhFGKf
         7dWBBuwYJHCR1n9UkXRrnyBte/YhUulxfXWz4FtHGefXgAI55vx8BddNYghqlRR268RU
         k8OKmZpz5bR+pI8bOQUWC4zr30EPF+NQYMOlZP/RrQtH62PbXLrceodc9KMYJ8SpLYCd
         CufL/UXHgpzWRSX2SJLGqqc7cEfQoou2I/KWthhhdDB5KqXhzMRE0VnWytBPEmM6uq6m
         n5IlBZJb6wBcvotl76B61WaHH69S7BxpgZEEGC6pOPxZG42+6mrhpvZRk7zk6Xfd/Wdz
         MT3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796410748; x=1797015548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2NTjxWVGfd0Hz83e1jKJkTb+Nf0BXaD4v563cw8Eq84=;
        b=T6lolf9feoVZJvuh72DUTihItwIDOQ78Sla13t9XYHHVhvH//aQsc7Z95UFcexweZd
         RY0Ru6Dun26tXokJUl+yclqAkwdL5H2UfEsbCcDBUCkYyaG/Tk/sqeA6crChyrH9nFyv
         LREoDy1H49R7hZPBVLwe0VCnyTpzhF03K2vfpqqQe6cUZMDLZfTovOlyZU3n6dLKVRCr
         TPmtdgBTukmC/7skFVAzbgfsYhAM3TT3UtXV7CZT93CriSdreYfrTU2tqdaFn9y/Wsae
         ZfGmjrwaVk2KpigXHlVUeRGnF9pwgJKWFclEZ6S489aGHLCyOAx9T/5ynODSINIEKIgC
         q9hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410748; x=1797015548;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2NTjxWVGfd0Hz83e1jKJkTb+Nf0BXaD4v563cw8Eq84=;
        b=kGhpMWEFPWVtMR9823LEfX9ZGGV4dmZRRRvkv+y7yvBppWgkzjFzKihNp5O3AAcN3j
         5SpSN2Hd+HQVv0/5Zhf8aS89d+XJzOxuuUFNywAyTwxwIuTE6Pglavhx7meRVPMwRXUu
         +fEG7eIsdM5i/Zd2NdO+wgj5qjA6zf9+40NiAQYPVQK1laKaqfOZ3PBwwdatnRj4x5it
         nS902tRWW0pzFSCdQ991sJO7xIuURJiqBSSYcX/dd3ZLSdgCenNSI0IZr2FozQjWDznC
         XuchG7Q69KwPuXXIz/eA3pssE336gpatLpaWQk1ZVnDw0leD5SHziPy0wZviHr0ugysN
         dzpA==
X-Gm-Message-State: APuU4Z9OvN3ip9PBitMBiUIfb4u2pBaWfI66AZwyw60errR51NPDqk2r
	UZ6T/u9FQvv1htRrevLB8jK1Z1SPx0ippWdoateB4inS/5dsip3+L7v0J06JBrwtH/f/G4iE0g3
	HG7hlW8LvlA0DveJhBbAY0k8g1wWeQpWwKJWDBEWo
X-Gm-Gg: AZFdTZdh2fXe2WJMAI5peXIAVOQOTX5IdVDaxmauuuf6hzAEUNNfh1+34q7/niZHdzi
	F3NEJ1kJEZJeTdXKlX7hQzqo/PYyQ72yrCMlV6mJcLS3H1/k9z9hjo/L66jeAQbTl6iyDVgjCim
	JJsFt9NZ49t335XrLneYrVVJ+CkVl7OOYWhT8+2HWOk67YVUBVazwLheMEBTHpmoFBJ7ItOh+l1
	tz1YpW194scAT09x5Pe3rr0tNhTiajd6bJop86wdqHb5MUyEjiNrGWbON98Bk7TyTpImF1fFQSD
	g6UEt+3eeiaBNuqCx+Z11uWhwg+LO+Qs3IZ+/FT+bDW0iFuoC2m2jvCbPUY41fcqLL6y5OlFhKu
	VhiopMJOM5u2DoVMwJn5a6lMNu3jU0GBWL+CB4r7RqcaBRNS7aS/rAmtnPlvXFM092rqJWVAhPy
	Ip9x2Wqc+NdyRbi7p/Y9VidrPrDjYvBBuW/KUsdqu2HVsTaHg=
X-Received: by 2002:a05:6402:c745:b0:6b4:597f:50ed with SMTP id
 4fb4d7f45d1cf-6bcd92d2f32mr2295a12.5.1796410747673; Fri, 04 Dec 2026 10:59:07
 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <45de3e0b30489d345270cdc5c582218dc119cc31.1796329894.git.tavip@google.com>
In-Reply-To: <45de3e0b30489d345270cdc5c582218dc119cc31.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:58:56 -0800
X-Gm-Features: Aa3M54oP9cjH_LUsQQufMTVSXRaKNkOhXSTwJRPM2-n3yFVLsNEDc7KnalxdkcE
Message-ID: <CAHS8izP78r9EC8B0UQ3Q9gx=bZ3TEpget9Y8oyNdBeUQHvXYEg@mail.gmail.com>
Subject: Re: [PATCH net 04/10] net: skbuff, skmsg, strparser: reject
 unreadable frags
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Scatterlist and sockmap/strparser consumers assume skb fragments are

Is there a realistic path to get unreadable skbs in these code paths?


--=20
Thanks,
Mina
