Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715376;
	b=aDwUCXZ3eoOoU6QWokhsjwJuPUa9z8cSrenPZD3LCbrmLaioNXrHuEi1jgLYNqv85sKF
	 o9pSRHRTOqqFV2WD6hY51Eneq7cyWW5L5r2DGqF5HHli2AMF8ziYTqrAYDG3B6f6hqwza
	 BbGEmOIgdmpDlJx+tQNOOg5+eez3/lFnSAOKfhT5DPSRiy6wtP4fgFJUchWoKBkfCiEPz
	 5n1qzs0FGsE8w/Jdqd89mplPhEC3atzXlWiYWLE79lbwUg9kpTuoj03cQo+pHCKrwW5ax
	 x0DnxifiXnVAMOO66MeuRxtcAGnE02feJc+MrnvTkWKCMuWEQ9P4gL2wANjMFBU3ShA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r5t0jRAuEgwLujw946ofaX5hwpFErhKHOJO0BgGf13g=;
	b=1xp8iX3Ro94qtRvyeTjXjpuGVRPtpePy4ahWL0xhiCtH9IBH1BFqUr0EMiXbC3GS8XRs
	 NyjYpkBMZOVVpJ99oAr3zzqzCEI6XR4jZjA0j4oTkZpY4ytXg/dQAnCSNSo+h7H5UKaE9
	 8ASgtvnf8QT1M2a2fo3Wp3fjhaMGVc3df4Pzlue6RDMH2y93xkJioAuI2RY3ZKqZyI5GD
	 Gh/kaOD6Rksa4dNWFikDsrR+8/7DWh1haDwGZMEH9LKzN5IfUNhKuO9K5GO0kDXb4J2/Z
	 9H7qOlGdcKGfv2L3pormZ/+v5Svp5CLIDlBDaEWOTrKrzZ9aHAsuVSy6LZmmdC10ULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="XndFE/Dv";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E25C606A334
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 21:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E25C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=XndFE/Dv
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb95e76c0so637635e9.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 13:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797715374; x=1798320174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r5t0jRAuEgwLujw946ofaX5hwpFErhKHOJO0BgGf13g=;
        b=XndFE/DviU3AzBAWPoGhAHefMLaNYbSB0b44d622mMcVTjDektcSXpO7XJZbzOyiKg
         n4JSzq0IXoctXGqp++3i/P27QONlcTvGSu8DzDdfc5zjm38luF1pdGmgX8e8fLg3PdxF
         mSZMVPkq4Pied0M5cYsrcehUrR77IBB+znj7kUj1BeRU2oNUMZ+ikn93lv57TlkpJ7v4
         SbMtLRvas8GQZAeZQzrZ+EHJEIITkU9nnMC177Sj5pPoQpirlDgWZvmH864C30SKsQEv
         sPKAUU02vrwu6b4lp/1vBfyIL33aKwFIjRAKZN6cNyrpAhEhRG+uPvB4Jy+G2LFGMK9W
         yO9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715374; x=1798320174;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5t0jRAuEgwLujw946ofaX5hwpFErhKHOJO0BgGf13g=;
        b=ufUsd6S/y6Gf+tg+FcPACvSRza+1yllNzRvcociFMLXSA8/LoGAepdc7AhqJ1NUUP0
         a7yfYmvuoz0Gg9AU7fwKi3OioD8Zqohcc6T748nmQ82csSUDKZ1Uhc6G1ZOqqCtDOKyN
         yAtDFwz9ta+Jh0uE6GkETGBE7ZlG4jl9iBZgmSoquFyYdkuGjwPnvt8wTdV3SW2YLbRh
         qXkHDThtfJi/yGg0fgLxdNR5OSdtUy66D2ODEZcJ4h6R4WhT2ztbJiY6MGvj9DhIqUaJ
         rFSlwETCdGwuw5QD7hl2iM/WkrDDutON+ed3n1NQjsaiKh57z1oNMSM9raYsB5Ox+cq3
         OKyw==
X-Forwarded-Encrypted: i=1; AL+hErFPoAmCGUplB5YqvQ4VLOsKhVmLXiTrUuurN5vdfibAwaDS61w4PhYEqIdn/RssRum2ia+P/F0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1jG43OShASugk/AAEpwyvRxS3KSevHiMltod4bPGrjZIReW9u
	kR7rqNNHYngGWB/fJmVEAkIlzLifS+E4QXIJknlJQxwkZdY7Nisq9uWnBSv14Jt2IUg=
X-Gm-Gg: AZFdTZfYE7sC258hwa1lBHO0WCdh0I7ghueAx/Z5tdezuw9/AuqDw2cW1kSWWyxVh9m
	UFU2eE3ILMCE05vVTo3S9dgBcevTCv2vpRNu2e2efKfUGNH/94kfC9+Xeggi9vNuNknu9EM0tSu
	YAGZhbJq0C4GRMqnezn85odoD8zDd3ZygXUB0QKjkZArDo0748/8rg9vDFgxkTlhT9IECtIIWs3
	BH3vC9JvQiT8BUEWb56JNjGDMXgC2wLtPf+gDCb1q9xqxbfnt7VpB4kAwwEuUV1sz4cquzynFrt
	gwvet4cFHc21/MeoUj9Bv3KmoHqu73OCvar4kKi6iJn2uq/WxhUJKxdzb7VSVB1ldi2l2P/VWP/
	/xHnJ2seyKJpEZQETpNeYWn685QZrPr346ePix3ZGXAIEPN6cAa+kfEthsSFyDNMgs44RFINZ0s
	r+DWA7655rfdiSk38LLMz6U1FlaHSEteeg9zq/+wYlG5haOWykY+h1jyKvYEt7MYdKP2XCknGNx
	8LjWF0Zkp3X2tvfGL4f2nyCmof39IyjDoxnegnelb8O1TTKWKJmgAZK5vz5stpWdSCoA9uuclO8
	+UfCHC7BqAlN5njvKqips8qvP4ilz7G2cVMzeKHOign1KXfjeMjP1CrRB8060rmYyJPdSaJlzE/
	BZxK2
X-Received: by 2002:a05:600c:4ecb:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdb4f148afmr36515645e9.16.1797715373774;
        Sat, 19 Dec 2026 13:22:53 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm28900585e9.5.2026.12.19.13.22.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 13:22:53 -0800 (PST)
Message-ID: <2ad2c355-06a4-4fbf-8868-166d98dcbd30@blackwall.org>
Date: Sat, 19 Dec 2026 23:22:52 +0200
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
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com> <877bh5ckiu.fsf@toke.dk>
 <DNOVMBKY3OGU.3G5FE7701Y9L0@gmail.com> <87pkuxb26a.fsf@toke.dk>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <87pkuxb26a.fsf@toke.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 19/12/2026 19:39, Toke Høiland-Jørgensen wrote:
> "Alexei Starovoitov" <alexei.starovoitov@gmail.com> writes:
> 
>> On Sat, Dec 19, 2026 at 08:17 AM Toke Høiland-Jørgensen <toke@kernel.org> wrote:
>>> Since both modes clearly have value in different deployments, how about
>>> we just support both? An attach mode flag (BPF_F_CHAIN_ON_PASS?) can
>>> select between them, and dispatcher code can chain or abort based on the
>>> return code and the flag;
>>
>> I like it. You meant something like:
>>
>>    if (act == XDP_NEXT || (act == XDP_PASS && chain_on_pass))
>>            continue;
>>    return act;
> 
> Yup, exactly!
> 
>>> We can introduce the same flag for TCX attachments[0] to
>>> make the API consistent and be able to reuse the same multiprog
>>> dispatcher later on.
>>
>> Let's not. tc progs had TC_ACT_UNSPEC long before tcx.
>> No need to add uapi just for symmetry.
> 
> Alright, fine with me.
> 
>>> This also has the added benefit that XDP programs attached via the
>>> existing APIs (whether netlink or bpf_link) become just another program
>>> in the chain, attached as if it set BPF_F_AFTER|BPF_F_CHAIN_ON_PASS, and
>>> mprog-aware applications can attach before or after them however they
>>> like.
>>
>> I'd rather keep the legacy prog last and its verdict final.
>> Those apps didn't opt in and have no way to ask for a position,
>> so the order would depend on who attached first.
> 
> Yeah, it would, but the system administrator can control that through
> service startup order. And any app in the "XDP_PASS means I'm done"
> category would not have any opinion about the order anyway, so in most
> cases they'd end up with global append (or prepend) anyway?
> 
> If an app doesn't care about what happens to packets it's not interested
> in, why should it change to the mprog API in the first place? The only
> incentive then is to be a good citizen to interoperate with other
> applications.
> 
> Whereas if another program can just attach itself after, you don't have
> to wait until (for example) your IDS updates to the mprog API to attach
> your own application after it.
> 
> -Toke

I've given my opinion already - a legacy program that hasn't opted in should stay
last with a final verdict. But also I don't think either way can be proven right,
keeping it final seems like the conservative choice. If deployments need it we can
always later add a way for the admin to make the legacy program a chain member.
With an opt-in nothing changes for anyone who doesn't ask for it. With an opt-out
everyone gets the new behaviour until they notice.

That said I don't want to drag this out.
Alexei, since you also suggested keeping the legacy prog last and its
verdict final, I'll defer to you on this one. I'll do whichever you prefer in v4.
I don't think this should be a blocker.

Cheers,
   Nik
