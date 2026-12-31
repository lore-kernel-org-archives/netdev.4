Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798751641;
	b=l9MSmx4boogQThxjqtyh8PyEXZoKAPmZyDnu4t8lCGQvvK/c8xvbhN3ctt4/zdLCkfg1
	 srRGaHjGcG33R31ScFDQNFnk7PBwWxZLushSFh/lhWzh5dQ0WyBiOkutRFfCBM0CB0q+J
	 pYiRuDuO4Flng1Nnx7qI8bt5PZs4Nl1ry+iXS7U93XTrUTUGc1hvt8hA6oHXfde1gMYsr
	 s0eNQLuLAryWarAYx20EXxAZh8b2aFhJwkoKDh+d7QixJ/woKWVzXYArlGd8/SW/BedOs
	 zWC8AEGlwDWpNeZ/GzSA+K/ATylgvDAv72aZXL+QXD5qGN0KLEHxEwP6zppU6Ua7ReA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Lk+kE8+mf5c6cQ1igkdPSDDEX6Bk7u699K5YfS//qMg=;
	b=FUSrmr9Y2OOM2JB/RWNE+3MPIFt7Zgqvm1UP2h1jnKgp6WxKaPxbcMaDoHY3al/OCyZr
	 LYSl2il2NiekuxtzfeHOhMXAz6/UON13BF1167MGxEbys8i3BiXV8/DlyeoY+cTPu8ATP
	 1tijMlxEd8yFtGEljE/IgQHgjX1KSpBs4/D/vzLo/cyC6ME4fbMlx6Y9Te8eaWm8oGSO6
	 NwCUlSWGMu/9wAbT+CYmEVLHB3EAufBpM2QnW+5kaVHXXmUy2apDTtmCI6BAA5FL62fbw
	 uj9LV9msVrY9fcLEC/HPWy6nFu/JhVpwTwnMz5vSuLqfb+xrkRLjfLcM0I5Wmptc8/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yt4HGvBM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DFA606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DFA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yt4HGvBM
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so60387665e9.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 13:14:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798751640; cv=none;
        d=google.com; s=arc-20260327;
        b=BWGQOev+Y5Ts+Ml6mzPhgRyi9SvmXKVytOAqDzsaHsj921obwvNeO1guUaw72OeyXJ
         BMmnOx4ubXWLODZk+BzK3n5lZmW6L+PJ5Ea83yMILZcmki5kqPkvvs0Ro8nE5BBOSvjL
         EpZ5HSXA4KBJgfmwwanc72OGTxL8aN2sI/LjI4Mn1sayUxGte4TVmLWLwcxmf0/ayAR1
         NCzAiev8ljlee7jfC7Rq56woXvzY63caaWFjWUj0sdwI7HIyAi6tP1LJOCYkuAFshFEl
         LGOOtrKUvOIgX7/M56vjvX9nniD1CsxmZBto7G99UAsTmF8o9u7nlW0w0KP7XnXrULFu
         ztlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Lk+kE8+mf5c6cQ1igkdPSDDEX6Bk7u699K5YfS//qMg=;
        fh=9IbGvLa7aWxmTmFXpFFPJHDlNBc2EKUeQcbukByhgjM=;
        b=glDWa8N5wNAOuCCj90XAKtm5XyuxHDvgZhjno4nNyylODnOkwF+YbKlPFPD/UFRqsp
         NmrDbDe3MB7tDZP4ndEpZfTcx/Hvs08U5SWIck0ULsrBP0Hn60uQ50bxQcsQm9JSbuCU
         z/EN6YwQI0YfdaoboCw0HTH2jTwrr1wpRCOSZZ9p5cWdfkr87PpN2WA5Pz6posAYkcHe
         AIMRVFnqhpKb7l6abVB9BmCeZd19tMk8Nw9CdBRzV0gUpTqoPL3jk7kJrroAeZeQPOG8
         /Uq5qm2n8uf//00+qnpQcVzTCte6pyi6ONvX8ki+HOVU10X97Gdda/Ds0BPKZP6mmZzV
         VMxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798751640; x=1799356440; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lk+kE8+mf5c6cQ1igkdPSDDEX6Bk7u699K5YfS//qMg=;
        b=Yt4HGvBMe4G696VOIGcVeD3QwTxAQ2u9be64ZKMC1YZdv/6Qv0cT2iYwIFyPCRIWMT
         TCtitVgVjvBphK4mYn7BAwuNnbChzSRszrZUtRHRd1F+efcjn5nEsWkXxB1klC/cECuq
         rxaHay1J7BzNi6ls4IKNZ8SXhSABz3Ar9rpWVyrVQ+cUjfoAnYp6RUQ1pvcq8ZDppOTx
         gUCdHGRz0puYhSCH7MO4Qf/F+txqjfnteOfXO4HBbPLXoC9trquI7oPDyWZLhNFf6PUD
         dvRDLsNCJci1zqHJRpX/Kycya3jdCit8lOBmxmcNHeDdaqV3u5r8txOMWGYaKiBQhHuv
         kCoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751640; x=1799356440;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lk+kE8+mf5c6cQ1igkdPSDDEX6Bk7u699K5YfS//qMg=;
        b=C3O/LkeBt9kitPm8OFFZgI1ArEkN3A8JDizugo225fhzyIl/6K+yRyxZMz2k/25GJJ
         bs44gsTjxwvUcsrnHwOkbGUYFMIFFc0w1A8HQud18i07Q4XRTHB67UosPFf8k/9o9YAu
         0jrC9ooZ2dME0SkNdqxhKe/vQsm7XnFvRCa+o6MKWjTVwFpgq5pstkXGpk9zwCTwNONw
         OuU4wIxP2dAYRw1r0vZEhknhIjESzQqRAeG5vZoOVppTKBFXjFulkfiWkxJ8ms8U34Lb
         UKhhRlA977fxPHtf/iYeq9eSD4LA5w1IXeJnuyNIcxkM+Mx+W1sw65aC1lgtK0kQJ88m
         R2CA==
X-Forwarded-Encrypted: i=1; AL+hErFirOpMVtsmZHN4YrDDXKpQfFczMpBdgAmwu8OAjIFFB0sA5epWpH4dKpQij/CCayHBk6AATMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAF2Dmll9C//GNNY6blT5XfNFVltJ0/YoRWgDg4Ypfp1e4BTvs
	PlFteNLP3XF76Z3ZoTZz6kYifBSbARRmsT780GCIeiI6vkLEHNff2DK4S9zTsE57nr0JxvQa+YU
	JhXVeRmB5/WQvLM3QeKdNUPFPx2EftV0=
X-Gm-Gg: AZFdTZc+UUaQ26+OFJ0Zp97Ec7BMuAmKPbbcVA+vOc6hnUB3tjBHC7+l2vy1obnAzbY
	b8luvEd3G/Vx7wMLCdBHmn5M4DQt+h7VTh9Z/ZqIoansFB7Cxw6/GBXXU5+7LTWH/k/A6eN7IIT
	7iOGY1/4qBU7fltvQtCPeGXhUEMARJdJX2lJ8X/LiioLeUxbElkZg9d9uQNI41UjiTfuEIQy6Wi
	VCoYEBnpcwfaAceF/oDdDxshaT7OsXzjb6g4vXThOk04iUDFhlCfKXyZGX1VWIKmnvORFwfp93P
	5YDDPKmf0jhwhyYNMEujHBrCyWqNdBCNSnDpM9vzq3AHTsLyh91eOTddhTENGwm/h6itoNiT5Xp
	rpRozpJOrecfx+OMr+1Hi+yCaz/PJ6gz8j27QuIguQVPTKXQs4ptIWtGanf4EGjQ7daKiHIymMR
	hJfblRLTZk8CI=
X-Received: by 2002:a05:600c:a0b:b0:4bd:cdfe:375f with SMTP id
 5b1f17b1804b1-4bdcf8b1b59mr471307105e9.21.1798751639474; Thu, 31 Dec 2026
 13:13:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
 <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org> <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
 <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org>
In-Reply-To: <30ab1e17-0597-4276-9c9d-935571c2e83d@blackwall.org>
From: Nima Shirzady <shirzady.1934@gmail.com>
Date: Fri, 1 Jan 2027 00:43:48 +0330
X-Gm-Features: Aa3M54rHJqKIN_QRccIT_DkitODCKmJzTGnASSTQhrQ3s-nz30-981y1ag01CA8
Message-ID: <CAPHwvGPzKRy1Rhwb=VTj0gdO72jBB=D11BAF_BmhnvjUrFczLA@mail.gmail.com>
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before forwarding
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, bridge@lists.linux.dev, 
	netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Jan 1, 2027 at 12:10 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> Feel free to take it over and finish it.
> Note that you might have to go with a simpler approach and always take a
> ref in the beginning. Also there are many special cases (e.g. GRO clearing
> skb->sk) that need to be carefully taken care of.

Thanks, I'll take it over. Get well soon.

I read your series and 7ae215d23c12. The listener ref was dropped on
purpose to keep bpf_sk_assign() off the refcount path, so always
taking a ref reverses that.
The borrow-then-own way has a lot of escapes to cover: the redirect
and netkit ones in your series, plus act_mirred ingress and egress,
the forward path, and the GRO/clone/time-wait/syncookie cases. I think
it's cleaner to just always take the ref so none of them can be
missed. The cost is one ref on assigned packets, mostly SYNs to a
shared listener. If you'd rather keep the no-ref fast path, I'll
extend your borrow-then-own series to the rest instead.

Which do you prefer? I have a KASAN reproducer for the bridge case to
test either way.
