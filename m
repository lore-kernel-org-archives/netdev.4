Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804699;
	b=fQUvFPglZ0cI3ZyaV29Umwq2/l+8Itntiem5Uy2/tdtI5fmPAAP7HZpeuSVXxachPFGl
	 ms6M4uhPdR3541kc+NDXP8egnSklqM4Y+DChifWqhsabdKOkG3MhQ0PFctbVjxh/TMXNv
	 zgvMv+Cb+iJnwlpue/Q1TxX9SbBGHstNqPcWmjyVdkWPoDwyNwkZVtK0rsLPWlupv3YwZ
	 yM7fCDA0c8kArvISh2jqvG45HKFjgXslGQHpbLPiLSClTE95X0dS8YFXYGJa9fw+LFVaR
	 P49rvxIwfuCgHhw6n61NZfmPN2gGaRLqgtVEjP2Rh5QXjxNkPnOnF7c+FZXEAqB0znA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804699;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WxJa1xTZ6gxkLQ0OF1hWddc0B0Z/N0No1qh0pohrZVY=;
	b=i6qU5iY9LsYjL9wVOE54n5/fR85tJ9zVNb/uIq+1JMRzoiC1XBY+cx73BGZOx/FM6pLm
	 BMRuN2fN50NyzfI4gNqzm9IT8Po8UQzwEL8TpNdoc4lQQdUrhje0GhUnwaHKj6t1FzuMs
	 dmkfbtKN/NAykEgvJu0eubfGbwHD4fBdHaLqcNr+Wf/qEna5xkRtaQNCXJp6h93PPMnsi
	 m3n9rVvNY/s9YKR/sY0LaPX9L0D7dUF60WHCBmk70N+5KhVGEln5kXUryGQOVVZAiyuf/
	 dCpIzv24pgWgTm5HLPe1aK8rx3TlFC6mDWUX11cpnmnUpt8f3j9CNQ6X0TU7xlPTI1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DPec6JQa;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H6PGX6T3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68128606A335
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68128606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DPec6JQa;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H6PGX6T3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796804697;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WxJa1xTZ6gxkLQ0OF1hWddc0B0Z/N0No1qh0pohrZVY=;
	b=DPec6JQa5rOIDgnTBYOmA3OwemAYb3RqqRw3V3NoG0RAQxXXM2GrxAmY8ZAOKx38WUJ3Dm
	33wOBQz9U0QGL+4o71jv8Y6Pi1zzAJLmFgmhHIrmGtmaFlqTv+Dt/6kErrPzg1/CxBaa41
	2nHmB2Pa6CJ3vxr6gS9l9wXxOZXKR84=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-647-_eMGpgQkPCSBlWJmalWkxg-1; Wed, 9 Dec 2026 08:24:55 +0000
X-MC-Unique: _eMGpgQkPCSBlWJmalWkxg-1
X-Mimecast-MFC-AGG-ID: _eMGpgQkPCSBlWJmalWkxg_1796804694
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a589b28bddso417954f8f.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796804694; x=1797409494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WxJa1xTZ6gxkLQ0OF1hWddc0B0Z/N0No1qh0pohrZVY=;
        b=H6PGX6T3xrvPHoKRSo1emFhcAb59gxcSkUqE6KAHABFi/+AsTl6SYwesVXQ5F+j8IC
         QrpdxtdHifQqfrRIcKtLJGy/ukZ+r9MhkscmoTaioJbGlYBqISNPiwRWm5v5FWg/8y90
         +4qYuQNOJSpvEMQ7J2p5T+vebKaq9Oz8rBA7s9gJLWblB9bQhkGFjIkycfc7Fw7l4hpM
         ZE8D4THiu16LSx4zjaRYywC+Y2hU3M+uEWjV23KoSnaZFSYHwjalNtbrv0NiPEZRYtrw
         7FVuC6Z04zjwO9uHCo/s+TdgqGUMVzwQs7qwml9cL8MqHRbX63RYBU6ChBOKXHEJtUPr
         3UFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804694; x=1797409494;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxJa1xTZ6gxkLQ0OF1hWddc0B0Z/N0No1qh0pohrZVY=;
        b=qM8Gzdbyl2VqsviqaMi5aGltJaczZcEMUlJKbBTZ5gMcbybGPOn2kTr2mzR2LyyZ+1
         MUOoZ32KCXWlYq5DBEGG8m+5iaFWRUvsSRa4xiqtbzybE2nkMhEqB0mgN/P9Z5Jd0rVK
         Bu1iShcwWNMZJMfks9h6hSBugAWHNy9wCg7ujw1wj9MI2Td+84mCrVIU8L+Fholf/4iD
         IUp/1m414QXuxPnAAnGCx5sYlPCM5c9lT0qPfFftBZ4tQfbpQ74WQWAwa4iMUuowUStF
         ZG7rpP7m13PahHjdXewcTZLGzW6EipGUcmUL+piLY7sHOoJIvxS4naxtcJnu2WJsJZxx
         ea0Q==
X-Forwarded-Encrypted: i=1; AL+hErG9MB8bv1DQqsOnZs45tiZLeeRrxdw23EgbgiJ2FXxm7M06Vw9LyQqkmRA9Fvczb4etVW23m7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqC+PBe4pvUZKgl7GPrqtmcaSFrnFR9nsrQs6U7he/+IuZnnnG
	I92NauTstt8nub+RHeADosDJlEDZuaGRwLMw8ydQvA2vIbnvngYQw4fX/QWGmdTRuvbTHHsAKCY
	xyO06YXOo2ngSTiCvS0YmWwDarLOfrrdlVZEwG9OhNaksazcQXF9eJwbhgg==
X-Gm-Gg: AZFdTZeXoz0sP9+ppLrzTYwJ5I7VFefgtOaqn7N7ehIH/C7CT3Kpvf7f+vL2wjhGK9q
	6qPUZh/k1zVUMl+MlSXgxQqmLjTN9uL/p0UfTesA/RMnhwiTsIaqcLh19oURkhVhZc5JykNvBdK
	F5XxT3zKICXZOuOoJmJrABBMtmoABITs3ruZq6zb5INj1zk2bnJOj998Yiyk22YIibVNvRxIj6x
	8tchkd12vob0B+plAz8uWsNixgTL/JwxbVWd2xW3YEBMGMZrkwRRSLXfnNIseGFGf1bV94PEJCV
	ZARtWRBxtkWnfv6uKwsSyXNiDSaMd6+ebfrhfhswkthfUO/FKNvj366t3w302/2XGcSuuBESLMq
	AxnvddhXjn9MyUwLaR1P3wNHWnRis51VVeEUHViuyUpsimVG/Pac/mz9iYV53EjMf28XfyRyhjc
	q3jB+VPzdJk7ikWUvqKTNi/qN8AiC0EWowe6E0Aplmvaw=
X-Received: by 2002:a05:6000:40c8:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4e0466ffd73mr3819679f8f.22.1796804694287;
        Wed, 09 Dec 2026 00:24:54 -0800 (PST)
X-Received: by 2002:a05:6000:40c8:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4e0466ffd73mr3819650f8f.22.1796804693819;
        Wed, 09 Dec 2026 00:24:53 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm5102171f8f.46.2026.12.09.00.24.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:24:53 -0800 (PST)
Message-ID: <6745baa2-0d47-4301-8225-b4ea2b22ca46@redhat.com>
Date: Wed, 9 Dec 2026 09:24:52 +0100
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
Subject: Re: [PATCH v3 net-next 08/10] tcp: Introduce Generic PLB.
To: Kuniyuki Iwashima <kuniyu@google.com>, Eric Dumazet
 <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>,
 Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
References: <20261209030745.2198852-1-kuniyu@google.com>
 <20261209030745.2198852-9-kuniyu@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261209030745.2198852-9-kuniyu@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 04:07, Kuniyuki Iwashima wrote:
> diff --git a/include/net/netns/ipv4.h b/include/net/netns/ipv4.h
> index 3efbc7f4b4f7..b225f30580f9 100644
> --- a/include/net/netns/ipv4.h
> +++ b/include/net/netns/ipv4.h
> @@ -83,7 +83,8 @@ struct netns_ipv4 {
>   	u8 sysctl_ip_early_demux;
>   	u8 sysctl_tcp_early_demux;
>   	u8 sysctl_tcp_l3mdev_accept;
> -	/* 3 bytes hole, try to pack */
> +	u8 sysctl_tcp_plb_loss_rehash_prob;
> +	/* 1 bytes hole, try to pack */

Minor question here: either the old or the new comment are wrong,
which one? Also overall this adds 16 bytes to struct tcp_sock, am
I correct? could you please share pahole delta?

> diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
> index c1d2acb8b7b4..85abbf6d58b9 100644
> --- a/net/ipv4/tcp_ipv4.c
> +++ b/net/ipv4/tcp_ipv4.c
> @@ -3534,6 +3534,7 @@ static int __net_init tcp_sk_init(struct net *net)
>   	net->ipv4.sysctl_tcp_plb_suspend_rto_sec = 5;
>   	/* Default congestion threshold for PLB to mark a round is 50% */
>   	net->ipv4.sysctl_tcp_plb_cong_thresh = (1 << TCP_PLB_SCALE) / 2;
> +	net->ipv4.sysctl_tcp_plb_loss_rehash_prob = 128;

Meaning GPLB is enabled by default, right? could this be source of
regressions? Worth considering opt-in?

/P
