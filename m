Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666496;
	b=GKHVefIIWorIKrEz+aNm+R1yCMr2z0pUjRzJdMaYVeLgNt4XDCvWho9HQBERHXiztPCR
	 biNfLmN52ULcc3ZYnFK+bG5oWvi0uI/mY6Uv9QdxoFxLoaS2aFUNve9dvnqFKXbJ1vx1w
	 Ty9QSFmOHQU0QLRjtObn53F21uiG60pkvyK9aezKsJ4JcOUnR5MvhMwQuMoF1XN9wicai
	 QftN9fD9E4i3GKKgOQRMU1aRIhQuKLYf2e6nw0Zm3AIy94DpWFYj0vp/mhQWyGB6Awwie
	 0Y5vSwneFpi5LQhlQiFJQRT5En4tNftSG9Bo/HThzShR/JExX42x13lXYNxdeXxnR3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zc2sMgEGA5jyHd/SyDrJFgvNTEu6Rv2YcwkKPoMdIX8=;
	b=bHjNzs25hM3IBYdSQxy41X4Uwpn+SY4gQwLY/A7kkmCYtPanpdK4li8M27N94lGD9mHj
	 fvlYi5Jt+p+AiW/BxpwlKRuFxVuaWr3UgrkDSMzsYFMCUJ+Lvv+5K3WqN6N5QzfeFU+LA
	 K75MpfkgmtFxkaYnl/Q+i50yD4JLFdOf42ppmiJUd6h7mNf5OdRbjuEIOvQmw5rNjkcrx
	 IsxQ2AYl0dsPGrieAfIePqgQDjtHHQt3dWzrjEZ8NP0Vw4fDcwKXCLG3pXhmIGM5S6axL
	 KpaIPgcH+8HMqJBYcn28DEFtJW0xeeDakPQu4FqdR7yC7/oQjEgzoW3gakrvwKews9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ic9HWTf0;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BDF606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32BDF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Ic9HWTf0
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so1556682f8f.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797666494; x=1798271294; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zc2sMgEGA5jyHd/SyDrJFgvNTEu6Rv2YcwkKPoMdIX8=;
        b=Ic9HWTf0K7Lql04HRnrOnu61p9hhAIbAvCYPbHX+0ZQd2WBoVSa5QinYhsQFUt+ABn
         tzxtTIfZ8+jmQ6LtrRwa91dGfHHk9CGAT9YoGJ+7Thm1JKxJpqGt8pv1IYMnOOymJWw4
         DEiJc0bhvAfwN+dln0Qfo1/iVelsTA1WoPkUyXqDs2e5HWz0RAVxcTCTEZLNtns0/dIX
         kQWHlCgBYCww5yhq2Sf3lRNQ17xbZSc6vZHuvIGDIi98miwbqTVoT1c5jZgbsLQ/Ljyi
         K4AZh0tVe29dff7esH2xfBXtEd22V7s2l2Cs0g/U41eYuT6G8/+3QQNfsPdoUddsm68c
         QwMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797666494; x=1798271294;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zc2sMgEGA5jyHd/SyDrJFgvNTEu6Rv2YcwkKPoMdIX8=;
        b=hM6nHOpIMmnY0k3OZOc1UJwKevDhTYmae/fUif6s4KdWhneCltR4pu7DDuxq5SihzC
         lRI9hMIeeXiT8Ov6RIaQn5cTsTU8ezzPfufo2oAj+yYVscUYIvCODYBDD9JVJXLF+2OC
         /rIoILh0HgC7C/C0DWWGOl2Q8zirOYkn+b60G1UygzdLAQyFzBpgP16HdNZ9jD3SPcHO
         1nNdOZFAheWmC430MUjREZWVKH30gXH183SS0yDGp8qfcdPBzgS1hsxBY3vhuj/t138M
         7sEb2FaJbfSfFQCcXa0H6iIJ0dvu2hNhTnUOJeNEDESZeM3/KdyHG1HD90KbXrg+3hld
         VvFQ==
X-Forwarded-Encrypted: i=1; AL+hErG3dA34fZwcGFOR4JIy+Vp1W09T5vvUkZk032SdtnPRU3GdGm7Jg01VyvOzKqYe+piU5WP/iII=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE6Y3oHc2IaoD6q65B8lWVdU2BnGHcbzJ6VDc8t5TwfAmiNmKc
	nDMfMSysAdivuo6CGEB+IQNTrRbpDD3OHNdZam33x1UidIKv/dLfWvfCjRLQ9mDHQqA=
X-Gm-Gg: AZFdTZfmaoOf/Y78BaoIaEZYeOxnO6KzvMWcMO6S8WPhFeGgPszFpYOFTiPJ4GABvIa
	OiaTVjlgnQEvm9qfMDfVRiLYYKiV01EQLFM5rahhDIIZPwHQUSScfjzDiLhDm0ReRq76nOkucGy
	wWDRgMpjXeB7Q4NgkO/V1VI3/pqG1jcTjnD81FmmUrl8fxl8ZU1FkV4fWIQuHVRl+OGIBhmfdwc
	W8TKKxmJPg7gWxJvhOPbOSO+B4pktpjYIGfcCEpqYaHkNzNuILwFoU5FbnkAev5rgwGWgBZJ+C9
	MkzgbfXLQaH5MGWtuM6mh4h+QP+lnaW+i3gjAK84mc8a5jnzIy86YSoEKoY//m/NvsWifF0/Xzh
	fuswPMSksAd41DeSgKo+qF1sOxVWLSkcBZA0ciLYh27PoI/RmjB2XhlXHmIHt4yadXoXWPttzHy
	VVY0mJXMMbKCktVlAULB3czBo1YsJOtqx8IvIReVI7ib7jChFHGAlFy26pWpNK4XCgA9JGjzTIp
	LqX5bpoC7QxZqRp+8J1RgBikv6iKY2/h6CuTqgcIuPvDm3FPtMoeB4OU6RArqzfpsDn186mqiIJ
	jVbaqZ59Pmhw2ZvGQBHTEcJpD2Wncb/ltZvazcF5cuaaHVwtQ/53AcOC5idv36+NfSl8CxKaQ2c
	4Jw9q
X-Received: by 2002:a5d:5e83:0:b0:4ea:ee80:7fb1 with SMTP id ffacd0b85a97d-4eef64f8ed8mr1226216f8f.44.1797666494007;
        Fri, 18 Dec 2026 23:48:14 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee4ceb9f6sm2131497f8f.59.2026.12.18.23.48.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 23:48:13 -0800 (PST)
Message-ID: <cc251f49-1955-4448-ba5f-a89f4e06e225@blackwall.org>
Date: Sat, 19 Dec 2026 09:48:12 +0200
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
 Daniel Borkmann <daniel@iogearbox.net>,
 =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
 bpf@vger.kernel.org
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
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 19/12/2026 09:15, Alexei Starovoitov wrote:
> I cannot say that it's black and white,
> but keeping XDP mprog consistent with tcx and netkit
> does make sense.
> 
> It forces each bpf prog to think of multi-prog setup.
> At the same time XDP_PASS being 'pass to whoever is next
> whether it's next prog or net stack, it's fine'.
> Also makes sense.
> 
> I'd like to hear more pros and cons here.

Well, there are a few more, but from my pov most important would be security -
if XDP_PASS can mean either "deliver to the stack" or "run the next program", the program
loses control over what happens to the packets it passes. Today XDP_PASS is final and
guarantees that the packet reaches the stack. If it continued then any program attached
after an ACL or DDoS filter can drop/redirect/modify the same packet. With explicit
next we don't have that ambiguity and the program decides which packets later programs
may act on.

By the way the same ambiguity also breaks position independence - the same program
would mean different things depending on what is attached after it and that changes
every time programs are attached/detached/reordered. With XDP_NEXT, XDP_PASS keeps
its meaning in any position (i.e. every ret code means the same regardless of program's
position in the chain).

Cheers,
  Nik



