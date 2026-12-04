Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796362577;
	b=i6dde1ft5ZiuTOKV6EWxF0ilM9emdKGj0jVBHT/86wLm9ZtM/P9c3eCTINb0X91RJdgu
	 ydQlRUZQgacQHEaw3yJzbwpzMBpCwDcqC8hfSxUUcNI1+HytaiP3eYwqUBKRcVpO/1tCj
	 EXC2N+1fQ49UMC80EROAjQeNPueLQNa9Vj9r4uzYMNMXerbEhRMd+33SN0wtQh+Fow/Mh
	 AT7I/Uc/FmVR+VWX2N4IwSYIwBA4qp4fbV8xU5w3GoIZvObcw3KZMRH4eRVny1FIrvsiX
	 WTV3no1BpT1P9IAZBXmKNELP41+MbyzQOinjLMZF+W10YcPexNSxjR2k+W80JuCPp8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dz1TfnSB01ftms6YeqsIb4apHrz3kXzKLyVllDH5Jy4=;
	b=YypCZy/ml8pPgKDfirwl3xX09fo8Cz9G2svXulyShCB7JdEK7608bEm/6ZIkZi0WAfRS
	 3Y2Xv8y6HqPrXluGTY0w4K8SaJOGWB2frj/3hEDgUv4C0ICCkvfiQl6rLv4Z2XIm0SGGk
	 qNYkdDV1xG94mFiOlCTYZudbj1rlsoBUfBE+/bRymZm+Bsne1xaLc2MvPCMsExqFEXa64
	 TzayHBv9cnK6FL6LsV1q3Onj0rRexXQV/L4MplackHmOgbh2QDKYO25fQS+bIRKnYaTOP
	 04328ofLzKA7KsxaF6aSsLFkWJgNffuHO7JkC9McJ/XBcgDnAsNAwWPd8O8iC+c533A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5cwdfow;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F33606A33F
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 05:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F33606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5cwdfow
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4b28d7c729fso469836b6e.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 21:36:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796362576; cv=none;
        d=google.com; s=arc-20260327;
        b=jc34bAK4CuM1k8LenuF2XvMhSFHu334EtnsuupQUpjydMxSUHOYmd9NFuS9PmaHiY/
         Irxur1f/MYk37mpuGcUBLAoybkR4oxwJeXliyM0tD5gduPQNqkQ7pRL0dRY24KZgomBe
         BLlmJdqBszmZ+zL4CjxLXhVHN93Y/yUOUjuTxMkr0wVFslwvbfvU+0MTi76rXY4gW/5R
         w4J2GIyETSP2C/isJjviUWxLGhS+8z7aAy3ao7IkUU60k1af3zePg+IVZJnp/cB3j/1T
         HvV2reFn5mf7+6mpsHzYOvxQVcbEmgtfSy9zpX/zoI473E398Fpp6L6ziMI/m/1v89Zl
         8ieA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dz1TfnSB01ftms6YeqsIb4apHrz3kXzKLyVllDH5Jy4=;
        fh=AHgtOkO3NbiAtmhnxpuaPYuqViK3rjtwvQNrgJQsSAY=;
        b=lSXvtnJdqki+BoVWqhacxMnZd46lQZ+iCxDkt6DtTDuzPWx4/whxSUy04OJEyz0U3r
         ah2lL6ZTi38CcGr9Zqp7eBn6tkKb2ocFg2LsxZg7qEI1aa55P3vtp3m2Hxoed4V6n3Rf
         Ruu3eDnEUIN4wyKEe/aqe5pbqi6qqsUsdi1p52P0oKrim9TkAhy+bODFq2WgduvsIodf
         SGPQLDu6SLfgHRN4J1FprhLMkO5qEXwYIwmpQjEkE0t7YfP1Xnc27LIKcsrZAVK4Pts+
         KsrovpuBgCBaPPv3TB9qlf5oCXErt5SyZznemeIzyOVSdxK7tQopbwf1EczD+oG0DYMn
         X6yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362576; x=1796967376; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dz1TfnSB01ftms6YeqsIb4apHrz3kXzKLyVllDH5Jy4=;
        b=R5cwdfowd2vIUfZH7ABb4cx3TqZjw2aYp2KyMRR8Qi91d59ZnKKB1ZRoxYGfarLtqg
         1eqeheQlYkv7LtWtm775W8cSdU1s6eq61rlhPdDB8jHwQ/FKQQ2HfOqftHq6/6XR/v7L
         4D5hra1XbKY5MqN6q+/7k4G7g6lg0w0GCOhu7GsBSu47Np99t2/T5B6NJIsPRdLoiBuS
         HWvVBTSGWcQP3YHvSruXRyVHUgcX7WbOEA04FePVTyDmmJGzkwFGBmvfzzsUDOR5U9oQ
         dtElifLwswMsrMaFp71ACv4N3/H2tY8X6bGBV11KQT46gSo/EcqXFh9GaxdfCzaFBBh1
         Dzdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362576; x=1796967376;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dz1TfnSB01ftms6YeqsIb4apHrz3kXzKLyVllDH5Jy4=;
        b=l08EOCstyLoDG0BT+60Nnfbmpt23SjakZw2fYs5kNV3d6iX7WOVYyvYPx1dgEokbpX
         OjDMHclr91h2Z7op2hwBI6ZsnVuIr3ihkX8NQE2lAYPsI0eCnfxMNbzqfhxCiPmMk8jD
         NzjQ3ocRQ/s6NA09RMhwv7NVP3ZKMu+4+szsPY8oszXjO2lB0iPLMuufBqgIFkcmEgoT
         +4VHdmFUZ3bkwW9chc88h6wTidcMe1XdBHzLaZSggLpqBTp9Ocf7D5dscwLuY+nCfvY5
         osMYpgrSYfVhRNQFR0jLz5XcIlAgQEenWp8q+6eBtx5jppl0Ueev0fhaeyKPCDWsxT5j
         93Uw==
X-Forwarded-Encrypted: i=1; AL+hErGrCE5urPKY9JvgzWFQsJcqYhZhWEOYFbVIsbseaIT/Pqu/BaPudV821NaO7ECt+R+SQ+MPda4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrD8FaQE5JuVsHwGLHEkyQSunwBlWa1mjkdBqUVUiCk2LzSrqZ
	3lAf6GQjSji1aronKpLFYg6yY2nKwkWiP/zVvjotpn1fX7s91ISF8VfO5Yp5Ny2QXTmKFeV94tx
	aALFkxXK3Wl86MXoYJDJO8HfSADV6h64=
X-Gm-Gg: AZFdTZcuLnKFsnEO6D/6hlB0HQ+kBrsDInRq3zXU8LKJZSSQGR9vJg7aEX8PKd8EzsN
	Wkyp8C8vwKCvE+5MtlKWZYDU13ZkLd8pdKftXVSXJbhurR8qVV0d7y027eFML7i2XOQzLJfilW5
	J0S4E0/xeoqWxCqsv0c0+2pV+3ij5wyuoj+9y02SFFoXCoi3JsNATIaRFZomG+iine8lwLogW1S
	GfU5edBmzWLvqhkshESMgYlstE2U/vDSIEZzjGSGhTIdWcZEg0B9CnvtaRZKYsm1oEsvFfp42nQ
	Jjb1PYL+n0mD6dLHp/hcB497nf5NAyiG99ph8jYQMY0dwMQ40EPSub7PbLJmCdGTmAO6jO9fcel
	EuURmxhSuFt1nQY7ZU3PhyQEjXx1u7zXU6BqsFyuHfnlNVil3ybUD7LYveVfkackRJ5HPXj7HJ9
	KDvkVETPKq7MLX9HlQ565mCtUj8pISfXH1+dE+3BvIAjqkQekCZE6UVk+L
X-Received: by 2002:a05:6808:30a9:b0:576:4595:9822 with SMTP id
 5614622812f47-57f207efccamr1051391b6e.24.1796362576122; Thu, 03 Dec 2026
 21:36:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-tc1-txqlen-renotify-v1-1-6c8e9c4d0503@gmail.com> <a5c8b7da-c87f-4f66-80c4-3998d2e4d814@redhat.com>
In-Reply-To: <a5c8b7da-c87f-4f66-80c4-3998d2e4d814@redhat.com>
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Fri, 4 Dec 2026 14:36:05 +0900
X-Gm-Features: Aa3M54r0LrkJorE_UXVENhTdDk36VWA1RaXMC1BqdetCIg-jhwlX6jVArwWYecM
Message-ID: <CAGAB666kgzt9SF+QgAQ3ZnwhP3624P64Z89e5+uUrW0Pkkkdzg@mail.gmail.com>
Subject: Re: [PATCH net] net: re-notify tx_queue_len after rolling back a
 failed change
To: Paolo Abeni <pabeni@redhat.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jason Wang <jasowangio@gmail.com>, John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:48=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wrot=
e:
> Does the above fix anything in practice? If the previous notifier call
> failed, we are low on memory, and even this call will fail. If the
> the qdisc change failed, it will leave the queue with unreverted
> partial changes applied.
>
> This change does not looks worthy to me.

Agreed, re-notifying does not fix it under memory pressure.

But the inconsistency remains: after a pfifo_fast failure, the
tun/tap rings and some tx queues keep the new length. I'd like to
fix that.

As Dave suggested for MTU [1], should the change be split into two
steps?
- Prepare: allocate everything first. If any allocation fails, free
  it all.
- Commit: swap in the new rings, then notify.

If so, I can send an RFC for net-next.

Best regards,
SeungJong

[1] https://lore.kernel.org/netdev/20140113.151855.1046745397621207165.dave=
m@davemloft.net/
