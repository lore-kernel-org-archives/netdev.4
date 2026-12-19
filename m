Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699253;
	b=Vj0JOkrZ+W95bpkjf5mCNiBMm2SfpvhLeasq/B6d6mhfP1WTXV9G77/hnrLIE4AXEABa
	 dGVr+kYN2+QVR9XF5YHN9KV4qKp2Udw5MnI9u9jOrcwtW/bc9PuYSQp0FUjpTiyJo9a/3
	 qVu7jbn4O5wAfqIDXZJSLpTCr6DIXE0AIw+XdCJ5t68zHen6Ctf9WaBOJytTKhYM2lUzy
	 wmR2fROfY7I/0gaADq4GlrGYEyUhUzPlB03FdJS0S+GV3ddjvryN46qAlu8TCZqnYwRV7
	 n/hvo7FwAAvTyoeUnu5z3XQpRz5Cdlp2IiJwlhXlNgJDL0e1tu7Jjcx+CQjQIijbhtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fE6nOSy8PZq/gARMEAQDg/TYU/5fPph+e2N8QoPbI4k=;
	b=Y13PWlIf+fkI6007rekqyHZMCgYMoBcm/VZYtNjCxx+ItQ7qSFM8Gc0Hs5nz2N2jSJkD
	 UoPhnVErKdgvuPjGJJ2OJGrSzSUlgWwJq57yQ1y5yg0GABQxWgA8u0cir58a2pVp5iGZe
	 H11YH4FF7gMbQbXCCWauzxQmauGjzRDQz6Mrzac9mAHKFyDu3qjOm+IuXi5MI4fqSgKLv
	 ljC1f50lgZ5G9r1dihH92zNCj4pcOD5A0Qe42V1tJC2Ufco0jLwIqMlqpRV2HlFadeXyz
	 b+IpjM4G1FvxnRbV0TctlW3okqhoOaKyTMLDEBrZJfgzWLJlyjg2J4aFwhMqDWYYdcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=OIil5EoG;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D69606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 16:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D69606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=OIil5EoG
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso1662467f8f.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797699251; x=1798304051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fE6nOSy8PZq/gARMEAQDg/TYU/5fPph+e2N8QoPbI4k=;
        b=OIil5EoGe5zdBx4q0ogNWJ4QpD413461E2uBupqx8tO2rqThI/11izr7Fh1yB3OR/H
         4iilKiMfpOjsadA9KLfGN6RNDFYrICiCUvS0th2In0njJUlVMmb8pbaDgSMujWINnr5G
         HvlDbhlmbu6Jsf9E1eUfmsXsp8AVBPE5j/9GPlvl0aVGEW1XVPo/zHYDhheycEOduRIv
         m4qVLtGdrUrgFv6lWL+V2C7CyYXnmaU58tvQRFohkXQnrcNichgxL82yfhzpst9IUaVV
         HcayCT3V6a47InbRO9BF1AT2S1Yx9++sv7TNdamqLoio9nsmg93R45ptc96Rujc3tUMa
         ek0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797699251; x=1798304051;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fE6nOSy8PZq/gARMEAQDg/TYU/5fPph+e2N8QoPbI4k=;
        b=yhnMissTZJFagASg5Lrte8WnHYbep10JssVTJLBYhn2eJSJPr6OiqSUYnaG5VMVscL
         GCdGGCV8s3V+iyfpokQCfg9dbe2oMVdIxsodILjbTCH5yT59X3zkWqN7Eb2qccoI0NOV
         kJwU1OIr9AUHS9m8K+2IDWRBmEi4hHRcfL7DEhjOkQd+Ac0nsX59C5gnPLPa6AAwkQlX
         Srs8u4JMsJR2x4Men9a6a1zsYBxbAoFoi9uG3l5Csy55bU7dgfGJGIIh5yW5YLMIeqAT
         +/4Eof8xG1ElWc1SJsaUpx4NfryimP76bosEV+0sIHIDmC51CnzKwAUCt8jJWABMg7oK
         W+nQ==
X-Forwarded-Encrypted: i=1; AL+hErGcgFicb2D1XIDV4+t8Oh0OXHhDXE6ufVjJUg9JsiczfJctAPaykLmkiHVITaJWbkzeXo9BFy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlHRA3F6w/sJ5lWDJcA1xwb342SgtNAyFMlf499PTyPjNnkYR8
	zbaiYuAfUcyLXKqxWf+N/z/yX0tMrNEFt50uZqdi5ZHqwbIxBBeYU7QLZvgujQbaUUg=
X-Gm-Gg: AZFdTZd7ol0wDdMjHnNy36oOrVy7WEeWuKaHVSEonQBQw85uzDkaTk3x4ddJbRfgF2c
	wNlafLGi326ZnEanDy6M8KFvuHWDO395i93ChuWFaLyGRbRWzlbkqgP8t0xwNPs3anoaSe99Auo
	BdqH/uXEdjjHpUtRkt0lK2uDahnZirOiEK3oerbSqNOWhTOkCr+G43W2O6AhTnTf+jY1gKVVjS3
	PaXsnunUkEFafsR4gypX8fw+nDb3P5gpkochVYBxWWFJYzccLIsxhO3mFcue/Qz62U5tEJHRKb+
	cWIshPL+f65HKP+dHuHcgNh+o7znpY8vx9jf8C+E9nHhAix2zOzxD3TcJCk/yrOutxphTtFLmcn
	MkxILQP4nUqDWQviGcsSNU6sk8l3TBXsqdFWzHrkCZsTZBewtKBSC8EsRb2rkyyl2rTkBSXx9kb
	yTIw61T8RjbSFSSRCaTxRAOrZB9+0TCV2rVqFt8226Xph+Ayns0mV/zwYOg0VHBrb4/GH0MT85L
	qupRymnM8UzY4sPmRAomo2QPFgGupAWZwaVVbfjyJ/BxtHIOHaDVRXN/UxhyNH8opgFhbqH+kzT
	e+okUEGsp/HPRUouOFyzwf5cHRFQJPz1UxvwzFf7YjEC5T/2wgCsOMxqwZcBaSJnPPp66bSTRxt
	L5zku
X-Received: by 2002:a05:6000:22c4:b0:4eb:b895:f01c with SMTP id ffacd0b85a97d-4eee4bf615amr3310182f8f.53.1797699250805;
        Sat, 19 Dec 2026 08:54:10 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm5284952f8f.26.2026.12.19.08.54.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 08:54:10 -0800 (PST)
Message-ID: <2b9a1629-025b-4813-9e08-a5406fbdf4be@blackwall.org>
Date: Sat, 19 Dec 2026 18:54:09 +0200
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
To: =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
 Alexei Starovoitov <alexei.starovoitov@gmail.com>,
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
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com>
 <cc251f49-1955-4448-ba5f-a89f4e06e225@blackwall.org> <874ic9cjw0.fsf@toke.dk>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <874ic9cjw0.fsf@toke.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 19/12/2026 18:31, Toke Høiland-Jørgensen wrote:
> Nikolay Aleksandrov <razor@blackwall.org> writes:
> 
>> On 19/12/2026 09:15, Alexei Starovoitov wrote:
>>> I cannot say that it's black and white,
>>> but keeping XDP mprog consistent with tcx and netkit
>>> does make sense.
>>>
>>> It forces each bpf prog to think of multi-prog setup.
>>> At the same time XDP_PASS being 'pass to whoever is next
>>> whether it's next prog or net stack, it's fine'.
>>> Also makes sense.
>>>
>>> I'd like to hear more pros and cons here.
>>
>> Well, there are a few more, but from my pov most important would be
>> security - if XDP_PASS can mean either "deliver to the stack" or "run
>> the next program", the program loses control over what happens to the
>> packets it passes. Today XDP_PASS is final and guarantees that the
>> packet reaches the stack. If it continued then any program attached
>> after an ACL or DDoS filter can drop/redirect/modify the same packet.
>> With explicit next we don't have that ambiguity and the program
>> decides which packets later programs may act on.
> 
> The "security" here seems a bit hand-wavy. Secure against what?
> Attaching an XDP program already requires CAP_NET_ADMIN, and anyone who
> has that can interfere with the packet flow in tons of ways. I don't
> think any guarantee is implied one way or another, and "reaches the
> stack" is not a well-defined operation anyway. The exclusivity of
> bpf_link attachment for XDP was never a guarantee either, it was meant
> as a way to avoid applications *unintentionally* stepping on each
> other's toes.
> 

security in the sense that we want to be sure programs we load do not get
overridden by accident, maybe I used the wrong word here - if XDP_PASS continues
attaching anything after it changes what happens to its packets without either side
intending it. With XDP_NEXT only programs that explicitly opt in hand their packets on.

> The integrity of the packet processing of a given system is a property
> of the whole system, which includes the full list of BPF programs
> attached (including program types other than XDP).
> 
>> By the way the same ambiguity also breaks position independence - the
>> same program would mean different things depending on what is attached
>> after it and that changes every time programs are
>> attached/detached/reordered. With XDP_NEXT, XDP_PASS keeps its meaning
>> in any position (i.e. every ret code means the same regardless of
>> program's position in the chain).
> 
> That's the case either way; returning XDP_NEXT has two different
> meanings depending on where in the sequence the program is attached. And
> another program can also be attached *before* any given program,
> changing its operation. This composability is a feature as far as I'm
> concerned, since it allows flexibly building a system's behaviour out of
> independent parts.
> 
> Those independent parts need to be composable so they don't step on each
> other's toes, of course, but again that is a property of the full chain,
> not of individual parts in it.
> 

Agreed that position matters either way, but the difference is for whom. Here
only a program returning XDP_NEXT depends on what follows and it chose that while
with XDP_PASS continuing, every existing program that returns XDP_PASS does without
having chosen it. Programs attached before can filter what a later program sees in both
models, so that doesn't change the comparison. That is also why the BPF_F_CHAIN_ON_PASS flag
from your other reply works for me as opt in - the owner explicitly chooses that XDP_PASS
continues and a category (2) application can move to a multi link by changing only its attach
call. Unported applications keep working in the legacy slot so there is no flag day. I wouldn't
apply it implicitly to programs attached through netlink or BPF_XDP as that is exactly the case
where nobody chose it.

Actually do you mind if I add the flag as a follow-up? It needs per-program state in bpf_mprog
which is shared with tcx and I have a generated dispatcher prepared (not part of this series
anymore since v1) that I'd extend to emit the right code per flag, so there is no extra test
in the fast path. I'd rather do that separately than grow this series.

Cheers,
  Nik

> -Toke

