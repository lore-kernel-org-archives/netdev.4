Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864706;
	b=HX0pU0F2IOFT/Feluteo51MxGGE+d04KELHv7xGnt7RYgYgIBvhbYu4ZwbSh8gdv1Zay
	 BS25SgMVr2NjPGsJ0yNsr/92LUcvwv48Hcd0ioQi+K7jkrA3RmrDLUHac0sywEAQr3pwR
	 zDZ/c3hBK4ICSbWtiW/x/VBT8qnHxxrynracWCvhA8WXOFg+ANekd4vHhTdUKFnnfTiFj
	 ATTx/UHe43v8SjMjYGZ0QV2ihS5zVPPupbKEja5waIdo16k6+R+sjy6HCRK74Nk8CmLaG
	 NKBJiVoSBwM5DHO7NDh9JNF8nK5+baR38ikEMV79xtRzJ0PYemhVrgMLLd6lJ0t8Zwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=S4VZoXdZ4Ta978mhZAmtDUjsyygCAyM2TkLuJp6l2Rg=;
	b=ukDXd4jhEZjAmjt9DXOaimGe4OXq1v1nw8Aq17D9kBJkDMyqjoIvCvbX0SkPjJRj7rRX
	 yx2r7g0ij0SS4wrq/y5R9d6fPnci8OA3yHxDVXOFhcUeU8unLTGQZHoGGEI0JrpYT+E4x
	 Wm5ZefKcsBMv3OjOkabb0U4TPAEScDwgWYW05HojepOica38ev2q5CthO0kH3F3sRKT7X
	 jEJU0xNymemPHK9x7CwDyuZvyzFU7cw5NDpRPTqZMnMSUE2Ot7+hjvjNajOB6KGOiqDPW
	 0Mt5Bmj2oBUiVYS/vqWtE+tl4BgGxNx4SX766qao1kHcCHkQU1h2C2LyjNVpSu0YCDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RftRHvMY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB0AB606A684
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 04:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB0AB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RftRHvMY
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c71ef500aso749512485a.2
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 20:38:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798864704; cv=none;
        d=google.com; s=arc-20260327;
        b=XVGLRnVh3AUr4nIn3V1CyHiBX7e67STSa8u1x67lzKH0rDApevQ6xboyvorucAJ1WS
         waPIIZCnp9jtKWxzzMZiF6s4HfSs8/Ig2CjavmQbnAJnAjErsBNLv8B8pe4WrK6uPdDA
         1u2k+oI7lQDpjzHad/7ieX1jbirkn90PHf7bmwqKI104uXE1MeFq0/WRuGGKYw+WacLg
         kawhbUzwu+GECqDMEl9hntPPeAMPfVtK/Ms6DDz6kf8Xvj7JRjGQ8Hidodvt61NO8xKB
         +wV+HoO8lft4ZGdlt7aKGiBmyg2LrSB3ARAVRw74rLmk82OsqdlWcJChgo/SgGY7bjN1
         j3yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=S4VZoXdZ4Ta978mhZAmtDUjsyygCAyM2TkLuJp6l2Rg=;
        fh=pViwyumFsx/SdC/sudpNytfO7kxeUTiDg0zFBVWueE4=;
        b=N8vanIRKRxFznZgxV8qJYynrLYlOkcNfdCLU8mHOslr97U7H+Bm05lETpjupndYvjB
         ZrSMpVg6yYf1WAMwQySyuOROExXpABsW0TSZMtBRS7egEY6V1gbev/WnBlWEoH70SJqm
         JwV+Y0szaXKN4eAG/2O2lYumojlMvLxGHj7pX29XBfrqQJrrb7EJmti1D2gRiESvcyAT
         K03sYNN0GTX0UebczU96har8EvLDwWa4+n21XjU2IaSw51x2Hphv5/nie5lZ46C1MAHB
         6WD1eyOLz5rxJ2wgOS8OR28ayHzoQJNvUxGq7mMccWq2jVRbLPSCahz2JJfwYySgs13N
         50zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798864704; x=1799469504; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S4VZoXdZ4Ta978mhZAmtDUjsyygCAyM2TkLuJp6l2Rg=;
        b=RftRHvMYQbUP5Yju/fS8u6KtuFvNqig3hEcOFOAih1CDafR5DDHme+znrf9uAeDMi6
         oItMA/AEE17GzToCvj1Ck83lEl0HAkXkdGBIPs0cV3TJzj/CTroYgEyqIdB11khq/ktU
         7FvxSu/oF3QwSZa2QbWH662Dd2ApbEvRDI9QlXdQ9QohHFaerp8KGmyQRGiA9JB+5yqV
         dxO8RI83RPJ8lbo2OL+EhR5X964YW9PbaAVBXjjM9z7K7Iedj1sLgjtAA33mvv8c50lK
         G39JBEpEpWjqvQZQ0uVjT3xOCS929Yp1vB97t0TDIxv1TDOjHPtJZCw7bY6FKYdsl4Jk
         p9ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798864704; x=1799469504;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S4VZoXdZ4Ta978mhZAmtDUjsyygCAyM2TkLuJp6l2Rg=;
        b=aXZFjifbiCQA+OwhbeejFlH2Fvd2OzqP7apRiWWBYU/T07WqCX7o5/9LMnnZ9ot2wa
         yWWuYuP89jVaJ6Fsi1U5w6CyDcH3yHLA71MMODyRAsTRh8gKqIvCygey7aUVCxRCHnSK
         z+gspwB7rTDMIz39UvCNlW9MC43SvgwtiHOiiJMA9oj8kjqMUXsyUpYBBff/o2FmEYv3
         cNyscXegbdFArBLsTQdS3AY6Hd3LEmrGbXLLhPdqdPykftQH3tRbdWlDBq79G7L0Uu9O
         gWymUiZZDc1VMD18ZkPz6F0pKWuULpJ0ramRKZynw96pJskHKwI2go7ib9E4qMqGU4ps
         ghdg==
X-Forwarded-Encrypted: i=1; AL+hErHU9s1rO7NSMewgd83zjhuwCIWYYOEUuzJcQF+wswWIiwmxAJPx4w0UqGkQqbBywvcerieAZuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1api2D7GzY0fzYIhvkDwwmc8XIQfHitLFgRyJvwDiFqUgVa/x
	F6fcedg/l2wNfKVcBW3JKp6PokE9H5t0QhwylC2OO6PWC3NMISbw+qGVetviBalR1PiU371teOc
	LN2S3sua1ypoB+XNLDUWK551rgodrbhs=
X-Gm-Gg: AZFdTZcx/gK/Amxv5JVlX9OMKZEw8ppXUy6CmsdqcFypBDZ5cz+kOXP0L8aTekH16IG
	qqZnKX6Gv+IbypfDpqiZJTgR2SSrSTqHjkBzxwAaMSsRddeorFOW/KwKNUMEEhF2Zd9l/KXfnwU
	8894mr18oZYmFR6t3XAVHYD67FFRk4vUPLNBD1HNM3qzG34o1uv69FjkqlcypeOzgYChqbWt9kr
	mtPLUD3ObjY0b891Fsd7JuGpmkD4oUA0QtDy/pooNiW8xI1YGATcsK6gQHfLm6a/9KY6ttsWu5i
	RtXq9M0Fu0x8Mudd3la2SQ07VyiOaCMK3X/yWAuZxX4e0Jvfu5mbxtoeN4HHQIsDlREZfSwop5V
	X1B9vPjME4XmvNNZRKK70u99ISt7yXuLB/6kkysyzXrw+3X9CTcgDfyx6pw==
X-Received: by 2002:a05:620a:a8cb:20b0:953:3dab:e00e with SMTP id
 af79cd13be357-9562d842adamr4224112985a.31.1798864704148; Fri, 01 Jan 2027
 20:38:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101134009.45637-1-physicalmtea@gmail.com> <010001a2d44ff7c4-1539f6b1-1131-4d53-bd24-2f6d0b4d3956-000000@email.amazonses.com>
In-Reply-To: <010001a2d44ff7c4-1539f6b1-1131-4d53-bd24-2f6d0b4d3956-000000@email.amazonses.com>
From: Jia Jia <physicalmtea@gmail.com>
Date: Sat, 2 Jan 2027 12:37:48 +0800
X-Gm-Features: Aa3M54q_b73ynHg3ByNm9_m43s9nfAYrXmlGnxukX2Dv36hMt-GYRzJSyrM1Y4M
Message-ID: <CAJwVaM+9Hsto5xOScQ7WTx2yLXGaQW3aDC1zdLLchm5Amh43qA@mail.gmail.com>
Subject: Re: [PATCH net] vsock/virtio: trim consumed offset bytes in read_skb()
To: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Cc: Stefano Garzarella <sgarzare@osdev.it>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> On Fri, 01 Jan 2027 13:40:09 +0000, Jia Jia wrote:
> > A partial SOCK_STREAM read advances VIRTIO_VSOCK_SKB_CB(skb)->offset
> > without changing skb->data or skb->len. If the socket is then added to
> > a sockmap with an SK_SKB verdict program, a later data packet triggers
> > virtio_transport_read_skb(). It passes the full skb to
> > sk_psock_verdict_recv(), which ignores the vsock offset.
>
> I can confirm this at runtime. I tested on mainline (4282ca8931bb) over
> loopback, with KASAN and lockdep, and with a verdict program that returns
> SK_PASS. The test reads a part of a packet, adds the socket to a sockmap,
> sends 10 more bytes and compares what arrives.
>
> Without the patch, the bytes that were already read arrive again in all
> eight cases with a partial read. For example, with 400 of 1000 bytes
> read, 1010 bytes arrive instead of 610.
>
> With the patch, the data is right in all cases. This includes linear
> packets and MSG_ZEROCOPY packets with page fragments, cut inside of a
> page and at a page boundary.
>
> Tested-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
>
> Thanks,
> Ahmed

Thanks for taking the time to test this, Ahmed.

Jia
