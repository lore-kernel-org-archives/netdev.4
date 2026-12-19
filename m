Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700627;
	b=tbdH92SlMZHIDjOdt6XCch4CwB2ZsRiPk9RDivRSCMe51ixePp75MuQ8liJSG+pFh3yu
	 KInMsxACyfhlV6nLcLa1+EjBzg41d/bhnLY636EYuMQ7GdYpdUW41eL7chtufc+giwWsz
	 jD1zWMm/wiQyu7B4O4UBuc7SYdUuXP3eYTpajvY7D/eUVicTCjKkvXTQQnZddvAcSIWep
	 t/T1CgGlmQUvyL/fDa4mfaBomZMibLDk/RHP9V1v2iAkbadVHf++R9N6rUTmrVaIbez94
	 UVygoXX+DtcSTwbiURi3Z3i4podVmWvSp6Wsw3ZGBrFKiEE+ZDUgPdQ4MZs4tbb/gtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/OaXKR3SfntlPy9qq150FLsGKUBQK0lJVCAQ0K5eb3A=;
	b=neTsSBx4+sbat+nFBGzFMIiN+CcEuuGjuNb7YUwiZdqLX5Zoumo5dLxW8ssKNJ9erxRK
	 IoF412/wFoJGa6LIyj8+lMgaG+Xd3mU2SaDBG5PjDeL5Wd9Z6yb7EGMH8EsH6Qf+Ilv7f
	 gAm0zBORN4BYe9d/BAKirUvx/j5B+5Jdv/dUVnDM8O7vGSzQ4aZofFH1+E0Vw2B75wVJl
	 cspgZSM0D+sFzg+HlH2bB1MeXz568jB/fHd98nl8LZ8W24fKjGUTmOkdJ5morkbBPEAYw
	 48m4JOQA+XhbQ3hCC+2dGwjINhFqlJ/KRsjfmi4PpjedZMDZq9u5OuSdy/Zb44QB61Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=cktPVLO1;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD22606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD22606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=cktPVLO1
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso604455e9.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797700626; x=1798305426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/OaXKR3SfntlPy9qq150FLsGKUBQK0lJVCAQ0K5eb3A=;
        b=cktPVLO1et4FgbS59HRpcdHSkkeMbDFW9X7JGWgBjFkK+Fl0zUHwK2QVmE1+NupXOT
         EIZT8ThKmvygwdHyRSBmdmwu33ZD7A21j20fS4sbi/gtL0AJZr+K+GvNdnaC+pcdItRp
         QiS5lSyM746U/gBcz6b4E/coI+RHnj63nCXP1X397jvbIxKBl6yu0RYnESJ/MeNEiSF2
         Xq23u90Y2qbfEzQNHDTzhx+h1HJBiD5togrGSR7yGxsL9NHt6TgW7GYCig7Pu+cZnoLR
         UsgfQo7gZ4E5NrAI1+rKxBgXusjTFVO+T7J29Wqri3tJLpAaceAtknjtswaGCdHxcB8d
         77dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700626; x=1798305426;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/OaXKR3SfntlPy9qq150FLsGKUBQK0lJVCAQ0K5eb3A=;
        b=sfh4IfRebUvxYI8fnKdXjyWYl9JyOF5hL6Nu4UXKSke2aJJB0xSKxhF37PUZDn+i6p
         TG4nIBfunzttrslwIJmNXD144wHRHwBD5jaBjDZAhTehyqWREn0fB+GicH4UtLOom70F
         yBH8rWQHdWRmTcWITnXYrbN3P/I+ItcvajiQ/3wN6Xx4eEaRXUwC3+JZHJQJEbxiexwn
         UbGox9JDJyYcRjlz94SjXEJzoaCUAzROsEEG6oePvaztXtfSKXp9y+cHZjmLfrfSE+U+
         nNN6ve0aq5HX3zl28IgGqjFFZY3GfRWtn5Q6HSroWygMGJ14u/MAbmKwbBtydtFu9CbV
         62EQ==
X-Forwarded-Encrypted: i=1; AL+hErHwHHQkbGcAGuDp0bvSSuLeJRio+wpim9C67KofCASjctMm98O02/qHEBKUOOyKiE6Sfz4ord8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7AShqH1egmYH/bR0B7NFe3A26LU3S0DsH0MGCAKfJRGGypdG+
	Z0Dvrq4nktN/8T1WI4JhTQb4/qDOWDOuRmx6S+c67cKpAvt0msuFulJWwZ3INwC6RD/LEyIQ12K
	arWsE
X-Gm-Gg: AZFdTZfwNLfZMghe4WYSTMI4H8p18MnLAQHsTJKY9Zx9M/ylHC6bbVGB8R0kewIpZ64
	7dgkB1jI9SrwmF3y+3ORl3lIHlFwwhIc7F5y/4tczG5voVLBl3IUlJH6qxABPiUYf69EAU/9cA3
	cpl2U5RHHQUh9HJersWpVUXZfbsgERaypJsCjou1VvvKP8/PKkwNRWmHd+ShozKhc211oxDNl/c
	vnn4uSG1JFpviS2+w97JCcX5BnwMW+Y25kfiAflWwxbC2DA1pYIPabQW9MhjR7vZRKzZvT+Qu1L
	MdGP+B+Di0s6FqP6p9rQmUK5Wo+JHIfyNZRxr2JQLJweAVLaZIzB4yTEog7HdbW09o6F+NDUUvI
	HdLIgFXPY1dF6kgIKTnyQGAzsUu5Uvasrcc6Q5enpAs2QiuvfBAUOgTAmm8ajpO8OQ0Uwcqc5aV
	pvhiWSNwu+v56V7bReP7XgPcbqVYmfll4y3Nh29w6/CsZvg5b6Ito/qFPGjirblaWtXNnzvjNw4
	PJjQbt4w75vC97gZXWozhUrCnovHc4u+eqtL40P6qbKg71OqXbMjNR+bUtc+pCeXnZc245Fk8y7
	GZM/um93XMMBA5ZqyOsesZvsobzWMZRqydROCzN1cfG2zPLO54SuwV8qkeR36pjCO0pSEOkLaBY
	TzJLG
X-Received: by 2002:a05:600c:840c:b0:4bc:21d1:6aed with SMTP id 5b1f17b1804b1-4bdb256a88fmr41599795e9.24.1797700625872;
        Sat, 19 Dec 2026 09:17:05 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm89415785e9.3.2026.12.19.09.17.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 09:17:05 -0800 (PST)
Message-ID: <da074b84-c70d-4552-a716-a296746ef172@blackwall.org>
Date: Sat, 19 Dec 2026 19:17:04 +0200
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
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer
 <hawk@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
 <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com> <877bh5ckiu.fsf@toke.dk>
 <DNOVMBKY3OGU.3G5FE7701Y9L0@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNOVMBKY3OGU.3G5FE7701Y9L0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 19/12/2026 19:13, Alexei Starovoitov wrote:
> On Sat, Dec 19, 2026 at 08:17 AM Toke Høiland-Jørgensen <toke@kernel.org> wrote:
>> Since both modes clearly have value in different deployments, how about
>> we just support both? An attach mode flag (BPF_F_CHAIN_ON_PASS?) can
>> select between them, and dispatcher code can chain or abort based on the
>> return code and the flag;
> 
> I like it. You meant something like:
> 
>    if (act == XDP_NEXT || (act == XDP_PASS && chain_on_pass))
>            continue;
>    return act;
> 
>> We can introduce the same flag for TCX attachments[0] to
>> make the API consistent and be able to reuse the same multiprog
>> dispatcher later on.
> 
> Let's not. tc progs had TC_ACT_UNSPEC long before tcx.
> No need to add uapi just for symmetry.
> 
>> This also has the added benefit that XDP programs attached via the
>> existing APIs (whether netlink or bpf_link) become just another program
>> in the chain, attached as if it set BPF_F_AFTER|BPF_F_CHAIN_ON_PASS, and
>> mprog-aware applications can attach before or after them however they
>> like.
> 
> I'd rather keep the legacy prog last and its verdict final.
> Those apps didn't opt in and have no way to ask for a position,
> so the order would depend on who attached first.
> 
> 
> Nik, Daniel,
> 
> does that work for you? If so, for v4 pls:
> 
> - add the flag in this series, so that no kernel has XDP mprog
>    without it.
> 
> - keep it in bpf_mprog_entry (u64 bitmap?), so it's swapped together
>    with the prog array. It cannot be in the prog, since the same prog
>    can be attached elsewhere with different flags. The fast path cannot
>    get it from the link either, since cp_items is memmove-d in place.
> 
> - report it in link_attach_flags and in bpftool. bpf_mprog_query()
>    always returns 0 there today. Admins need to see whose XDP_PASS
>    ends the chain.
> 
> Does it make sense?
> Also how would it fit future xdp_dispatcher-like optimization?
> 

Agreed and it does. I asked if I could do it in a follow-up, but I'll re-spin a v4
with the flag in that case, so Toke please don't mind my question in my previous
reply to you mail.

Thanks,
  Nik
