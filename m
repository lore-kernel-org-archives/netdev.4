Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696080;
	b=Iwow7FzuR/Aas2B1zYN1MuHp3TALvQDUsUZEiSMlp+VES6EWGwQ+fHBCtljDa8vB/LAz
	 uhEwU4dxYImUjwOUJH60uew3bIKdM8EJLYVwcJPzGzpoR3u/kYjOvP5LbVhzSqfLDbcIQ
	 6y3rXxLWxT3/gQLsXPBRfoUogu+dZ4bCNRSWFwu0+qsnVd8GYJ4OHc10F8x2E0Wzoacks
	 uI8XJl8As5FqXhnzv2C2hplvQAIgHfVpKPCx5gi3osySFpNwGSSmju/RVoIfF5qMgbQ5G
	 TLsLjLKpnuNu5z+NrYMzjmzXTgCt4H4g4+csZMGJGKbkvMEHCXy7+PBnchwGzNBtgDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XeDLPHrgXQeta2ubMXlO5JUCCTu/IZ71fKB9pXSNroA=;
	b=EHSt+Ppyl4lWNDc5CcrQzCuH/G6Gokimzc03rboaLDPDhRJHrC/WAAxnQ59KeW8JcFEr
	 gsU+x/H+mQAYAiHgvwyzncShRMaZRRGzYKrPnUvNpNgPvU9BjieETYzEU4jZ7/IS+n1Fp
	 eWE16oGYm7WVrCblCjVxkk1P3CPYQm2lrg0aYZje2hD1PvVtgtaFF/8Xr99fAXr1PbCCa
	 ad/cQnALnAPW1B60QcL+N5Id1sFTFFB7zk4Rc4it0pkdLo71NaHLiOn8GiPlGwtS049hQ
	 tYLIsQK46SkJqsybWUfZvPHvgyl1T/lg24xBYIxbvwdX8BOUcvIbi9qB+fGzDvAo5mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONgcQBdq;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB98606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB98606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONgcQBdq
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2c49c3d9so54118471cf.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 18:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796696079; x=1797300879; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XeDLPHrgXQeta2ubMXlO5JUCCTu/IZ71fKB9pXSNroA=;
        b=ONgcQBdqEj0DHISGxXwSP53cAtBS+Iq+unzHKWrNubUdEDwKD9Rv2UZ82S3MkB1Fxp
         4lGLIxn3QR5iOdUF39vR/kS6cohaLg1OeHaDfKRuDyz/Wz/qNKvGyWidB9+zX1PdYveV
         tE72CN34bH01YfDxxTPYWZ6l+yUzQQlkJtGx20XEV8dA88bcJ0uAqQqfjfZwLfvCCgJK
         g0BQVl/+iAi2o7qxenbbwTeifneUjUfySdTuVINpkULgLRINXb4T1ubLqVZDBQjtZsBp
         FYqNXUklZfpLjfKcnQSPcEUbytPtBdV5qfYXGkeRagTp9SBNsU6gLz0o69sSB7LB1Fqf
         AxsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696079; x=1797300879;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XeDLPHrgXQeta2ubMXlO5JUCCTu/IZ71fKB9pXSNroA=;
        b=RiS91Bqs7p3Tydefn+LHSbPjXLLhBhONkDNMW6MaC/+Tt9vCsmZDD/yScFO6ihWAkN
         YD1VPNs8GqLTXffiD/uVrI5bFmGmthq5hOVuis1X2VWvwqJBGaxyCLSlFPsMGb8ar39z
         S0elLkHJ9vMwbHxsnGawvFWQYQuGDHpd5OtmBtBcwJgSY9Tx6kiizCNXjimzhsVZzqZi
         K+wTkIgOroxt/cqQ4aJ9juPGgtwX1MU9JkmiAqPm7/o2wnASal91pQrY9MqbS9jJtyQJ
         izPEBOWEJBw4oHAkqUnmHQS0w43elrrP3DfmLINYzgfSm+HQei0RGKIUhChcNAily+Hs
         /gow==
X-Forwarded-Encrypted: i=1; AL+hErHMmIFhoDZhoXkcdrDPSeUDGA4AH+g5FpIies74HTTtFHSrE/7V7QcLrwPuSZfgYvJawmumTT0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SqXXJlEk52aXl9mtRSYoZV8+UZjUF/nUpvrdP+AEwKNnumVly
	iWUE6ijTVJZrTzRPO7nRPkM/k39EOGqjPH2eHudn+uCdJkRT1su6bsV3sIfyuNiRQ3Elhbwhkwr
	1kUIb8B3EiA==
X-Received: from qtqv15.prod.google.com ([2002:ac8:748f:0:b0:55d:38be:35af])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1e92:b0:55d:36ca:3d59
 with SMTP id d75a77b69052e-55e3896b0cdmr181746541cf.12.1796696078533; Mon, 07
 Dec 2026 18:14:38 -0800 (PST)
Date: Mon, 07 Dec 2026 21:14:37 -0500
In-Reply-To: <20261129020508.70428-1-zhaogongyi@bytedance.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129020508.70428-1-zhaogongyi@bytedance.com>
Message-ID: <willemb.30d4ad4cfe4a3@google.com>
Subject: Re: [PATCH net] tun: reject oversized skb head allocations
From: Willem de Bruijn <willemb@google.com>
To: Zhao Gongyi <zhaogongyi@bytedance.com>, netdev@vger.kernel.org
Cc: Zhao Gongyi <zhaogongyi@bytedance.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Jason Wang <jasowangio@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Haishuang Yan <yanhaishuang@cmss.chinamobile.com>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Zhao Gongyi wrote:
> tun_alloc_skb() moves payload beyond the page-fragment capacity into
> the linear head without checking the resulting allocation size.
> If the head exceeds KMALLOC_MAX_SIZE, kmalloc_reserve() retries
> without __GFP_NOWARN for tasks eligible for pfmemalloc reserves. This
> can trigger a warning and panic when panic_on_warn is enabled:
> 
>   WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x111/0x140
>   Call Trace:
>    kmalloc_reserve
>    __alloc_skb
>    alloc_skb_with_frags
>    sock_alloc_send_pskb
>    tun_get_user
>    tun_chr_write_iter
> 
> Reject requests whose aligned head, including headroom and
> skb_shared_info, exceeds KMALLOC_MAX_SIZE with -EMSGSIZE before
> allocation.

Please also fix the same pattern in tap_alloc_skb() and
packet_alloc_skb(). Separate patches, but as one series.

> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

This was introduced in commit ce7c7fef1473 ("net: tun: change
tun_alloc_skb() to allow bigger paged allocations") (ae6db08f8b56 for
af_packet and 37dfe5b8ddeb for tap).

pw-bot: cr
