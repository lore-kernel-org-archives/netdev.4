Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701283;
	b=4RvKXtKSkkf5VhqrnH9LudHuGoH/+rtskE9kTOvTf0Hqxm37PP2nzHZWahrsJU3lc+Jl
	 jLyFE4JgMb56N9sjXk42buYCHxZD5VKqfff/XMwAjtSSnxn56+dg0ZB7/EOWsyKRgPG6n
	 jSHZAYYqAl1CreIRxbJFuHI/IKv6xA2kOuJbZdlS2AE8xyj3lcKsuE6v8FJrV0Xql0Cpc
	 1I0fiJil/em46ynb0mNVRbiREnBmYAV9M0/funLPNpPFYhsC2XLZDZh4L5XB9Q3AMLNF6
	 2tZDwR4WYlTi/nLBwzEaXqpr0w7pA6s45QrPpRmTxGOp8/JSp02UfbRv61K0htefuXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:From:
	 To:Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zUqEQ4XZ79F5cYMnveq//1f5tu+yEOcvdaOvnAII4fI=;
	b=aJ+AO6Lyxe8wsyMshHPVjT8GAXY4jvhPmcE70yKy6JuH7y/xR2Z9kHB5xxKbDdvdLedk
	 4n3Ku8GAyJEkQ51QEtamRg56HerudYXOgjuveNny7jkjGtsaeiXqEidzSxIWUh2OqZu1f
	 Zxx9p/L9zZB64k/Yhk1uikbGBc2YqtX8oWBFx1c+gjPoLqN87ncwcNxx5aVtkIhT+cZnt
	 dW/E1XyoonHZ4oCB+42/D1LUmadxy1Qmv2Qb6VFL06RY7xv0pu2lF1HbAQ36j+LP2zZXM
	 fCmOmKIpA63hOCofEZFTUVUgaJ3LQ/kdIPrXKY3dzOhMGxIivE+54w1+zVfCFer4Ezg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=VTcicjr1;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39266606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39266606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=VTcicjr1
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef5a425c76so182433f8f.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797701281; x=1798306081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUqEQ4XZ79F5cYMnveq//1f5tu+yEOcvdaOvnAII4fI=;
        b=VTcicjr1Rv3w+QcC5D0a4OB1aY+0x3/nPGXqcg/bcqyJXUcaMewj0VJSPMgqsljqVV
         lftzDjcL29NIHxcosI8v+3WMrkgqoDf1AstzGt7rIS+XBJYMCxwVaL1CBsge7fJnl4/i
         L7n7qx5vlPCnbBvcZCQpxl5F2Sx8w0fotQ+qqvpmDgQJQENjGkQ03P8qk6B0+4Vvbob+
         FBZfOTct+f45V3WbVURnp1ipLoZHNbB3tckfKiLklvuqk25qLdZDgMNa+yAKYy/pH782
         a6LebU553pKW7TnnA+e87kF1JMtUjhvKImbwU+/UENNpS1W33Enc3jj1yO9kh36WJdfx
         aKjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797701281; x=1798306081;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zUqEQ4XZ79F5cYMnveq//1f5tu+yEOcvdaOvnAII4fI=;
        b=EgwQ+zwSVgzYoa1fjK4isNdFnls0n1fX6JFb+Qgo9fMXHmEaqsdfTAvl0HG3stNvN4
         egah5AfBg/wgEjS4r+QP6LJn4iYMjXplGBPjlokOmtA81ZaL5T4/anUJyF3qfhe+lHAW
         KwHrGodbqDLjzKwOyha3bVeOzXSkZqff/NYx7mGVBwdkvxjZlyWsxE5UxF6WrNF9pD+q
         FcxjKnMDz+92RbUHx4A8T/JrT4QzhrF/Z56TO0+8HrFvJZOLk9bneH+YUFICSAQo6J/l
         8pfoU4M9IxDiMIHS8Y+OyVMoQdraldr5kxwNrmEuz3dnp6XX0urEaiCDZpbLW5G1Rq/h
         rgsA==
X-Forwarded-Encrypted: i=1; AL+hErF/hLHBn3Ltnb/l2Meu+zJJkoliCcjjaNrxNX9JiGeGfOmXjXqtQ6wVlEgga5zEwvbUM6V0bOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDFZcX2iqdydJJw5Pi7BJsx2D/bzA9iIOCQwN5qSpk/86dRPAX
	LrlS5r4VM2pPxLDkxNagikGfFmIcLf69vqnJsS9upQnyAqxmERwQDpDNWI/k+mCRr7w=
X-Gm-Gg: AZFdTZdJNUMQbQbHk5nmcQ2A6t+Hq5XXLBuK4dOlSfjS+NHrLoCtFBqyrKcO+aygRgA
	choBM46aRwy7a7CrYnYbICdRAVpgEzTdIi3vfJX862JTjkzZMaZW605n059mwMN599zvzG4MVrD
	CXhuBMG+E2QLh3Ghvd2AL5dWyDpygII9ARkx3qnR535ULyb5r4mZYX1D/67dD/cv7lHhco9LxTv
	64sYpzF+5paI+wM8JmDZGoYk34roiU2ewVXKHxq4Yzj1WgmSZeY7Cs0+nl65HgDNRzdSZLz6XNO
	okNviTcX2G9KBTZUlsJC2WEinvpkhk83XyuY9O/ijdYdmOym7I2E15PSVFolUTI55SNGpDYUcLK
	+RJXjgzwWKzHkE7t9+m/d4O5cibXEbtwUPIKBwSMymizDrzN+iQw/NOrFx7Kh9/t5PdROt/Psci
	VKw8uBgN+NjkAaqWLQCM8gMMgn5DO/Ek9n/KYH6vLyfmOkaUOmUy8HP93T7ylkn7ibVprZAgW7e
	zIkqlwoFGOXCqXmBe5iRlBaEsVNBanr+J6HcsdlDx5FHbbga7sVbDoRN/hb3kU8qQKw0BFBPKPr
	NS1NSBjD1VetA4PnYhmrBjhK98NwDK75wa1XombqpfxEzLbt2ANkvtroTcMjNBxTYUU2ECOjo/F
	OwIl/o4yxoYrxqpL3aHTj5P0NPg==
X-Received: by 2002:a05:6000:40da:b0:4e4:bdca:65a9 with SMTP id ffacd0b85a97d-4eef7b50baemr3425879f8f.54.1797701281092;
        Sat, 19 Dec 2026 09:28:01 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm1080533f8f.38.2026.12.19.09.27.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 09:28:00 -0800 (PST)
Message-ID: <a09300f5-3249-4abb-9467-546e44356c9c@blackwall.org>
Date: Sat, 19 Dec 2026 19:27:59 +0200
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
From: Nikolay Aleksandrov <razor@blackwall.org>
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
 <da074b84-c70d-4552-a716-a296746ef172@blackwall.org>
In-Reply-To: <da074b84-c70d-4552-a716-a296746ef172@blackwall.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 19/12/2026 19:17, Nikolay Aleksandrov wrote:
> On 19/12/2026 19:13, Alexei Starovoitov wrote:
>> On Sat, Dec 19, 2026 at 08:17 AM Toke Høiland-Jørgensen <toke@kernel.org> wrote:
>>> Since both modes clearly have value in different deployments, how about
>>> we just support both? An attach mode flag (BPF_F_CHAIN_ON_PASS?) can
>>> select between them, and dispatcher code can chain or abort based on the
>>> return code and the flag;
>>
>> I like it. You meant something like:
>>
>>    if (act == XDP_NEXT || (act == XDP_PASS && chain_on_pass))
>>            continue;
>>    return act;
>>
>>> We can introduce the same flag for TCX attachments[0] to
>>> make the API consistent and be able to reuse the same multiprog
>>> dispatcher later on.
>>
>> Let's not. tc progs had TC_ACT_UNSPEC long before tcx.
>> No need to add uapi just for symmetry.
>>
>>> This also has the added benefit that XDP programs attached via the
>>> existing APIs (whether netlink or bpf_link) become just another program
>>> in the chain, attached as if it set BPF_F_AFTER|BPF_F_CHAIN_ON_PASS, and
>>> mprog-aware applications can attach before or after them however they
>>> like.
>>
>> I'd rather keep the legacy prog last and its verdict final.
>> Those apps didn't opt in and have no way to ask for a position,
>> so the order would depend on who attached first.
>>
>>
>> Nik, Daniel,
>>
>> does that work for you? If so, for v4 pls:
>>
>> - add the flag in this series, so that no kernel has XDP mprog
>>    without it.
>>
>> - keep it in bpf_mprog_entry (u64 bitmap?), so it's swapped together
>>    with the prog array. It cannot be in the prog, since the same prog
>>    can be attached elsewhere with different flags. The fast path cannot
>>    get it from the link either, since cp_items is memmove-d in place.
>>
>> - report it in link_attach_flags and in bpftool. bpf_mprog_query()
>>    always returns 0 there today. Admins need to see whose XDP_PASS
>>    ends the chain.
>>
>> Does it make sense?
>> Also how would it fit future xdp_dispatcher-like optimization?
>>
> 
> Agreed and it does. I asked if I could do it in a follow-up, but I'll re-spin a v4
> with the flag in that case, so Toke please don't mind my question in my previous
> reply to you mail.
> 
> Thanks,
>   Nik

Missed your xdp dispatcher question the first timer around, sorry about that.
It actually fits well. The image is regenerated whenever the entry is swapped and since the bitmap
is swapped together with the prog array, the generator reads a consistent snapshot of both
and emits the check per slot - XDP_NEXT continues everywhere, XDP_PASS continues only in slots
with the flag. The bitmap is then never read at run time and slots without the flag pay nothing.
Until then the C loop only tests the bit when a program returns XDP_PASS.

Cheers,
  Nik


