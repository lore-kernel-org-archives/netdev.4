Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134631;
	b=DbNa22EWsIizdsOdS9Mvkcc3oVmbugbFWKMlwGUo7yaR7/FB5QJBzAWNRp2C+3XrYMV4
	 HUOhnp3o/mXbSBBzH4vMyxU1gfmV2d94Izg7Bl5UyP3Dxi/inPeHFSE07Hpmc0WDL6NMc
	 IslUNYWYuKGZt3HY3lN39/jIFS8FViCZ8pFXEdqFLQ1NfN+A5HPfgv2SzSGzHbnS+K19b
	 yRAcIueVIHWKf8M0CkhTnOtiG5dZcE1zckZmjpdkYk5LNC6/4D01SpUr1zFMcPUj6ePq7
	 yR8Zqb+gQItwFNSE+2i7Pt48AB4auaEnciQTQu5xstp3rn+To0XlhnjfULtVI5sixrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Content-Type;
	bh=tmFI8vwW8bB/S7ptZRm5FoRDPzV83EHy+RUjFw40D2U=;
	b=idXHjBH4VFFg/jIlW3s2+C7jefx9C8abBEl3wiu+hnLIAwLLgWlGkl/fpITm4ChlFZkR
	 Z7gafc3szE7YuReDhb7Ef+UOJCKsqIsMn0l6ZtWgoE+hST3/okENeEELiWzSq8t/4Bmyi
	 92Hy1wsCIWcxzFrq5TvMTbC95mFyfINI27hVUR+U5v1e7RdneuYI+YJzSDC3Vr7Td4+n6
	 rDJL105YM/fnc6qjT0BJp8Y/8QdnH5cVrUxmRD8GN3q1ZIg8B5fpd6ByGnaa2RUtMG/qs
	 aRMkjyF3MsvMCeDJng56kM9aqoMo4tDjJ4vjU/niEvpI2oxqHU22Osl+2wvvibjy6sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QFAoJVmT;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C8E606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C8E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QFAoJVmT
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923e8c7d8ebso23114146d6.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 20:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797134630; x=1797739430; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tmFI8vwW8bB/S7ptZRm5FoRDPzV83EHy+RUjFw40D2U=;
        b=QFAoJVmTSxP8bJdG+OvIS0WyJCivLrrkVhbTvM8xq+fXricIPt4nE0biEJp5ihxOXK
         WD1lCpFWi2xUgfFihSimZU95qUdL6sTW3y+ThxQJJlI1XoOFgetR/lmAt1gBjEad3PI9
         BRsyHLgbdUtxLCRke3Shu/GNd+Sm9O9n3W+xSXgcNvSfuK8XcvARBQM9e3+tzVawiFkG
         zRHy3P8eSlMfYmyFABkzJjY5gSU9Bisu4aKxFr4uOPtSzGG8Y8ZDHL2FF49VBxblq+7C
         Y9Kjtr0veuawOqyDuqXDm3bxlZtYBZ4u6znOXYbfQCzcW1m5LNKBxbtqJ40ffOTAkEsh
         s/LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134630; x=1797739430;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tmFI8vwW8bB/S7ptZRm5FoRDPzV83EHy+RUjFw40D2U=;
        b=wG7lF8d8nEyivEbiQeHcc8wHIGm62cAH7073rhE3LcNoZDB3UKSpVVv62mQCzpBnRH
         qK4zx275bsR5tOBxtP+lx1qU7a6pqJ9yQ2v9ygaDX9if+JAqkMrr3thsX2y6OfI3vG6w
         1Bg+NV7qkNi7DeMKJt/0g2DrxG70KEi4/Lan36EVHbiNfQSx59qC6UStSyXQ6ryfoW/U
         eTGwhrus3+HL2AtxoRgrRL3b+sCY9EYjyMArb/P25bPxTPNcU0dNkTCUUVBPBldjlzm7
         Vrx4DVIRYusVeLoyf0kTy5h3Q9FzTgUqKkCCtgmRWXB0S2cgUQxgcMkaGdXnwdrqi1bg
         bKbw==
X-Forwarded-Encrypted: i=1; AL+hErGiM+8mlUwU0XZOMxhw54+eLKCUgeGmY0PuNZo06mNDbIq/cIV0yeGgx3tr301CCwa819Og1cs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYLgZozDOTh0Iy2TiEEF7L963XFutPjnOw7Ru5/+oK/CpFxdRJ
	g0AjGTxGLg0EI1BPTRj2Z1oLz8XjXf1p3WTVeJwi3aHHN+vu4X0SeVN4u8D+q6oEiXdeJdJ7nm8
	ohEgWk2PO1g==
X-Received: from qvog10.prod.google.com ([2002:a0c:f84a:0:b0:923:f5c2:deba])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:500f:b0:921:ddf8:c2dc
 with SMTP id 6a1803df08f44-923fc14f883mr49174226d6.51.1797134629532; Sat, 12
 Dec 2026 20:03:49 -0800 (PST)
Date: Sat, 12 Dec 2026 23:03:48 -0500
In-Reply-To: <CADCevRYpvwEk92nbVTE3=iLrDhceXGQ3n1Yj7TO6RSc1gfwRNQ@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CADCevRbDr_WvspUkiwNUHOdumffa56w3iBuu8N0gKDDzfedytw@mail.gmail.com>
 <5ef6a06e-cd2c-4190-b2a5-2413539d8b38@redhat.com> <CADCevRYpvwEk92nbVTE3=iLrDhceXGQ3n1Yj7TO6RSc1gfwRNQ@mail.gmail.com>
Message-ID: <willemb.38137c4526afc@google.com>
Subject: Re: [BUG] net: veth: null-ptr-deref / rtnl_lock deadlock in
 napi_disable() after failed veth_set_features()
From: Willem de Bruijn <willemb@google.com>
To: yy d <dangyuyan0427@gmail.com>, Paolo Abeni <pabeni@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, netdev@vger.kernel.org, aisec@cuc.edu.cn, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, linux-kernel@vger.kernel.org, namangulati@google.com
Content-Type: text/plain; charset="utf-8"

yy d wrote:
> Hi Paolo,
> 
> Thanks for the pointer to the syzbot report.
> 
> I have just sent the formal [PATCH net] to netdev with the Reported-by
> and Closes tags referencing that syzbot thread.

That probably addresses the same as

veth: check NETIF_F_GRO in dev->features instead of wanted_features
https://patchwork.kernel.org/project/netdevbpf/patch/20261210010619.2951903-1-namangulati@google.com/
