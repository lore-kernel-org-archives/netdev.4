Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711283;
	b=sVi7JVYlK46meM8ET7zKSWwq12Izhdj8u8Msd15tPMUcGR62yyb2mIC3CP35s/PUNMqH
	 ZQ0+Dj+RJW+b8Iml+5VMM8QYv+QVtV6Uxlb+v2iyCpW91jgVbhvgeS7jMLlNP08d52Ygz
	 BaLI1n7wtA5HvTK7BelaSf9ZDzbtC6B5jlt/dkeCOTz71iHAooePrN9rNXU10u+GQalC7
	 ckuSPN6wu0h0LnxgNxu65n3Er3VooAg1lPyYu2Fsn76shJTjsUIq36DQEYpmjEkNlVABh
	 9oc5cH9pX9LC1vdqjvnrPDJ8oy7Q0C32cZRkBFknNsU/Jq1d1pgTM3BzHQf/hG6/Ikw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=dx26gMl6AfxXYLHq6hmik7WiI6azUw+sJQnTHojYiuw=;
	b=ArZt9EFK3OPc5KvIbVKW9I4WcEfl+OtUpwOFDi5M1ndlvHTEqVq2zwmnqE9AxcTyGbdb
	 wBRT+VwOl4JsqlzHayQzF9SBZd4clrU+xMIUBBk0dCUT0dy0r3Xfd6WQ6Z9iik5aZQbMK
	 g0x+B6o7mY6IUIO7ujvzw8naexRjYjXDbUKFqmkqKrUg2HHyXImeue4ac0NWLK45bi3fY
	 QdX3lq8udNZWvVDY4juh1RmXsHkksRAqGZZDlHXN4Iu+tkYPkOZhA3sdrDMLoES2sYFwe
	 Xhkn29CH1vNj+SMq4TRt+mdhq+NYbM17KnnBqABqwmIE9IcxfCayInE1XVzS/UpewIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xIra/zlJ";
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4CD606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4CD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIra/zlJ
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0339ec561so1025171e0c.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 12:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797711282; x=1798316082; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dx26gMl6AfxXYLHq6hmik7WiI6azUw+sJQnTHojYiuw=;
        b=xIra/zlJ0ZCiugYiMtjN/6tGQDUUZNbQHm3L0NQC7foqlfrmQMblbcPUXlJxWDBOil
         MJE1MJPIjVP9Rx3V2xAy0Y1QcrkJGkbBpusdUQNDf8DobM370m5oWbNzQX8G9beOFj4y
         9uuFX1cvS83Y70rlb4mN5UuZNRz771S0wXaxpUnJ0qhz9rGUuwk5CfYYrPndnlkf8JjR
         wllVPB9aLfcTgRcHfPQ8U3rlt2SjXISDNZXAWiPBtPbg7Hr6PzbhU9MTvfjPYVV5t1NK
         U/POF/8B6df6Yt9TQYw8RXvvfN17o6IjmwwjBSWZcf14GFcnYi7Q/D0s/v7jk4nLHDEu
         CD/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711282; x=1798316082;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dx26gMl6AfxXYLHq6hmik7WiI6azUw+sJQnTHojYiuw=;
        b=Fi5VTQyg5MgK4huuX1cEDNKTC7K2MPJub2bgGM3yX9dZpxwuHqpWayxybYA3EHFAbG
         enMW/W/VhxsCorTNWGhHiTH0Nl57+ejkV8ke/QUseZzh90fDnQeVxsHBo+Tl5AmZ2EyH
         nYbq1/RjCpvtfJ003Ftm6nGrr0+HKWqOVCN4BuSLdEf8tFKlufrUdfStlJQTy84PULjT
         O7Ep6W9eYsW20Y2/PrT4ohKyFDICbjc8wNdsZAs2Hq92suT1WY87U0WWkQLIOva5sPEK
         u2r9JcIHhjkCxTfIRaeBXMHlyZsMCxftF/mY0cFUhHfVEUJpUyYUY/wu7SzHd5XAVS4z
         /8Aw==
X-Forwarded-Encrypted: i=1; AL+hErGO+pJwaNFQYYMMKBcyb8oPIymyq4CFS+vc0Xn50FAVM0HyFfXlQk7BPQZOosNlyI9I/1sVPL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4FdzjxtovXnuhzL6PTZO+3gDprXLZ2tm7mls5m7cYz+rzO10u
	yBy682YSQyVyn/Fn+TPG84XWL/VtMCQWNUXi96cRFe944MsK/BWy8A9U
X-Gm-Gg: AZFdTZeHIW3/7kPOh34PYViMYlxf8fiPaiR4bJlqBOl1SA7+RkORkovysHMal8ByeCW
	OmeyhnnRem6p4YPsY90218TMWYaRQejL37QJxlSbmlMZokeht8ujeoY4tTjwCwS686KvBAAA/Em
	XvXgJQ24UkuPi+7ing+DxJTuavM8znY1klsnlY595j6vRZys+HvGOO+qabWLAdj6KuGV+xAtLjS
	FFymOjR4rYchzE64otKPq0aBijPPMOQ7chZPDEO/a4/8jcS0N/tzFbG1nMom8eQPHgeTMTZgxx4
	nJSaYQwF/Wm9aC7Q+Zo3XmNksEUBDMjRkqMuOznwUSPHTf9x1wzWGa5feM/XwOarNCFURgaRSwR
	zZSwZpd5StgyUNEzPS2hSZ8cy0GiTIn1Lvr4jezyXtHlRyk6TMpW7nciu7nCkpiX4IDU3LaTJGr
	hwipYy7+13Rvc5WC8h0TmkuqjuFfY2koKSpIn7oFOX/fu3DwPEbAqXiRC04S8Ijs5ISOpcJ4nPQ
	Bi95/LZKbLceDlDxsePTMLahzN1WejIgXy7F3Y1m9UQ7xV/Ls+WbyEkb1tv+nz9iP1sv3WGjreS
	GrcdHcnT3VshLU9Daurh+gxiJrRt7v9uO6K8tqZIPhJJY+2WDJ804y5FIyvnmD7LuuCU5AIjwdO
	XKFB/aXyrVbpwQ2hbrvAORfIcngpf9158J+Aw59awEmr2BaKLO/M3yPQ=
X-Received: by 2002:a05:6102:54a1:b0:7dd:7673:d304 with SMTP id ada2fe7eead31-7dd903a63d2mr620753137.2.1797711281390;
        Sat, 19 Dec 2026 12:14:41 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a2c1sm719131137.2.2026.12.19.12.14.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:14:40 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 12:14:37 -0800
Message-Id: <DNOZGNZMEM04.37SQ2NYD7ZLDN@gmail.com>
Cc: "Jakub Kicinski" <kuba@kernel.org>, "Jesper Dangaard Brouer"
 <hawk@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "Mykola Lysenko" <mykolal@meta.com>, "Willem
 de Bruijn" <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP
 attachment
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>,
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk>
 <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
 <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com> <877bh5ckiu.fsf@toke.dk>
 <DNOVMBKY3OGU.3G5FE7701Y9L0@gmail.com>
 <da074b84-c70d-4552-a716-a296746ef172@blackwall.org>
 <a09300f5-3249-4abb-9467-546e44356c9c@blackwall.org>
In-Reply-To: <a09300f5-3249-4abb-9467-546e44356c9c@blackwall.org>

On Sat Dec 19, 2026 at 9:27 AM PST, Nikolay Aleksandrov wrote:
> On 19/12/2026 19:17, Nikolay Aleksandrov wrote:
>> On 19/12/2026 19:13, Alexei Starovoitov wrote:
>>> On Sat, Dec 19, 2026 at 08:17 AM Toke H=C3=B8iland-J=C3=B8rgensen <toke=
@kernel.org> wrote:
>>>> Since both modes clearly have value in different deployments, how abou=
t
>>>> we just support both? An attach mode flag (BPF_F_CHAIN_ON_PASS?) can
>>>> select between them, and dispatcher code can chain or abort based on t=
he
>>>> return code and the flag;
>>>
>>> I like it. You meant something like:
>>>
>>> =C2=A0=C2=A0 if (act =3D=3D XDP_NEXT || (act =3D=3D XDP_PASS && chain_o=
n_pass))
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 continue;
>>> =C2=A0=C2=A0 return act;
>>>
>>>> We can introduce the same flag for TCX attachments[0] to
>>>> make the API consistent and be able to reuse the same multiprog
>>>> dispatcher later on.
>>>
>>> Let's not. tc progs had TC_ACT_UNSPEC long before tcx.
>>> No need to add uapi just for symmetry.
>>>
>>>> This also has the added benefit that XDP programs attached via the
>>>> existing APIs (whether netlink or bpf_link) become just another progra=
m
>>>> in the chain, attached as if it set BPF_F_AFTER|BPF_F_CHAIN_ON_PASS, a=
nd
>>>> mprog-aware applications can attach before or after them however they
>>>> like.
>>>
>>> I'd rather keep the legacy prog last and its verdict final.
>>> Those apps didn't opt in and have no way to ask for a position,
>>> so the order would depend on who attached first.
>>>
>>>
>>> Nik, Daniel,
>>>
>>> does that work for you? If so, for v4 pls:
>>>
>>> - add the flag in this series, so that no kernel has XDP mprog
>>> =C2=A0=C2=A0 without it.
>>>
>>> - keep it in bpf_mprog_entry (u64 bitmap?), so it's swapped together
>>> =C2=A0=C2=A0 with the prog array. It cannot be in the prog, since the s=
ame prog
>>> =C2=A0=C2=A0 can be attached elsewhere with different flags. The fast p=
ath cannot
>>> =C2=A0=C2=A0 get it from the link either, since cp_items is memmove-d i=
n place.
>>>
>>> - report it in link_attach_flags and in bpftool. bpf_mprog_query()
>>> =C2=A0=C2=A0 always returns 0 there today. Admins need to see whose XDP=
_PASS
>>> =C2=A0=C2=A0 ends the chain.
>>>
>>> Does it make sense?
>>> Also how would it fit future xdp_dispatcher-like optimization?
>>>
>>=20
>> Agreed and it does. I asked if I could do it in a follow-up, but I'll re=
-spin a v4
>> with the flag in that case, so Toke please don't mind my question in my =
previous
>> reply to you mail.
>>=20
>> Thanks,
>>  =C2=A0Nik
>
> Missed your xdp dispatcher question the first timer around, sorry about t=
hat.
> It actually fits well. The image is regenerated whenever the entry is swa=
pped and since the bitmap
> is swapped together with the prog array, the generator reads a consistent=
 snapshot of both
> and emits the check per slot - XDP_NEXT continues everywhere, XDP_PASS co=
ntinues only in slots
> with the flag. The bitmap is then never read at run time and slots withou=
t the flag pay nothing.
> Until then the C loop only tests the bit when a program returns XDP_PASS.

It's too late for this merge window anyway. So take your time.

