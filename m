Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959735;
	b=R4niBUqEEjVUJqvh3eXTWA48Cy5IPHE65F48bdXayO7frIH0aNC1PhhIux3w/tICuztE
	 Hb3jDYOSwGJj/JBN9c5HpNI5REGAXLh9kF2Xt3FSNU2DDwselpDuzq9Cursdm6JetcXdO
	 VjtGbGfYdqsAzAaEMRcL1INvobxZMWomTh9NJZEcfYpMMJx6Y6slloM4kYkZpwMjnrXkK
	 7pK+Xucp411RzgPvdbU4Il1qofYYzNSmC/m/iCUojQsU3FBSjp3H1+gmVZrcrPsePJGYC
	 7ixY0bxAhQpkvULgiJCTGhTu5kmJeKwEvdrYTysKj/Yk1t/6ncAvCy9gDLH8JbceP9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=V31T2fpsq4Pwlot5ZGDchTR3Na8UNheb5L2MdvmKgog=;
	b=EiB9TlFfy5efjjt3bUQEixsiuOYb9hBiINkdZUtgVm0qXGwG1pWKIsjFFy/K2ZGm8KOO
	 aBgGv4o2NGG0IMuhsuKtAyOoVq95wqodOuUqgpYp7S8gW+VyvVtG34dl7Nbh4iU7VJlPn
	 lqXPoSpuLLahUVtd0Sk0XZ5Gm6WfptML23SOWMp5GTIB3KJYmQeo6tYSwB5ANx6iH66fi
	 AGxZsX3aEAKzIgWdGo+TG2zKSuIGjyxPgbQTnNLQ6NAmpcEXcUVihMPeNjKzNpDAXr1a6
	 hFtVWyzGakoEBWBEWg4fveNhi2zW6LU/MbgpyEaK5/Df/1iNGpHTNZI6sXKFPkmV/jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=CdbooJZ6;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179B8606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 179B8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=CdbooJZ6
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59f8a10782so23552766b.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797959732; x=1798564532; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V31T2fpsq4Pwlot5ZGDchTR3Na8UNheb5L2MdvmKgog=;
        b=CdbooJZ6hZv6A7AN8IKHrnWbaKA68ykW5V4BR1S4lTEN9pg05s/BO66yRuMS4LKvFu
         o3cB7JR/W4uqYn4bAgyuTb10KV/UzqdQdI4sZWyU1fwhJderoCv3kFHV3gDuHxKEczZ3
         4XI5Cx3jo69PfhkcdhXHbXIoyvdYLkc8pVLkA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959732; x=1798564532;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V31T2fpsq4Pwlot5ZGDchTR3Na8UNheb5L2MdvmKgog=;
        b=b5Edh8BxU10PzkfDAaaZHPsLM+bT154j6IfeL1ibDX/eb8deQMMN3e7GR7Cf6wrfoH
         kVlWcufdkPTca79DAgv33QWlmF0wBVPGwdHx4sXy+R3x384bUrd34esjZw2npdcpWASj
         X2q/vYnwRnJVhUBxpZO/lDaYBY3zpQEmhvczWNRuRRwTCKjnNg1z2fHry0Ga7XUl5B3/
         4VKMhajkYfTz6D6vOW/ee/YLJwgRP0rWSNPsMogq+L6PLrZLEbYaSeVOSOB2vlZ8PPd/
         pISzXy7kVwy7L0TgcdltJoHvYoCv0otVgYHZZYJoXhqSw9zms09qtbMflB+6m2dgYB4O
         YFnw==
X-Forwarded-Encrypted: i=1; AL+hErFxqnJmnh+cZpGsHlVcjiadl+L9fY6/fTLSMAbUjO1pEA1YkU2ay1MUEQk8qqhRADlKIIwdg2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsK/g0U6wFTsv5lB4bPtSH94uM39A+DXvtF7TSX5LvkQMnpbOk
	kUzaGQSPugVo8HXJMgn1OAAQZWdSgTHw+Zvxfgk+MXNPASWvDznZADI2vGpn+Qy3ADtK5P/lkgK
	AtN5MZrw=
X-Gm-Gg: AZFdTZfCXZyLrE4u9Pa/lsdxXhyFdpcr+SnywVWLq2VMMpSNVzrJr5lNzZmo1kW52qs
	GdbszS5EUs54CU++P4rWjVkY0tUGiUMREAuvZPgbqk5q1A56srqivDG7gf/seXZ8Zfxs9Zurybp
	22tvdRkDYMLfSGH4a+MtIfaC6OBBpHZgl6/ATQzMn0igjtnTejAu2GX9lXF+mluTYfkBXT582Eo
	EoPFcsmJTfj9Uu7nhf8Lxh+G3xIUcJZATXLVS4PJA5dEHivK4ihhU0aP7z+GEcYvT1fVwHaIwRt
	d0OHiIecO5zQ6acd1jgxJdgwpLL4NeQZo1xALnK0QvEDLuFkYWxYeQdXW2ZvtIpzekwv0AC7Rj9
	2QQcUK9SEl69kkvG+5JvQtLU/ccAtTJgFookyhDxXYI2LEvrdCIU7mWAgJ4CTbyGIAxAo1RT8KC
	2z4tNFZBtlK8UzDquy2G3p6W4J8xewN8wnaOPyrWJ5v5seJ7XcxtNe6h0GSFZv3Tap483IwBCDU
	/KMKRurXeEiWcQMbhrkyOYoc/VhNuL+CSMHJNIhhx4aarjK6CwxIK3sDulCJnMS8+K+OCu5Z8vX
	RtojkvyMCl592AD8xpuEi0CnJGhCEDMZrtp4liCIQiQXPDY7FpAHXxt0G1glHvCmNJewlkj/7Fd
	JIPUhGdxTJutUNXTy5mGRFsD5
X-Received: by 2002:a17:907:9406:b0:c56:7f49:c100 with SMTP id a640c23a62f3a-c59ea7c040bmr210170866b.17.1797959732308;
        Tue, 22 Dec 2026 09:15:32 -0800 (PST)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com. [209.85.208.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm263164866b.35.2026.12.22.09.15.31
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:15:31 -0800 (PST)
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so1272645a12.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:15:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFfeBxIOHTP/VGqS7cQ7Pm8De624p8k7h1qtn8fzdHx285dPN6U8nToJ6fn+cxWvXrSkwXZlp8=@vger.kernel.org
X-Received: by 2002:a05:6402:2750:b0:6bb:2a86:1a37 with SMTP id
 4fb4d7f45d1cf-6d2ff8cc233mr1901319a12.31.1797959731604; Tue, 22 Dec 2026
 09:15:31 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220222308.3384451-1-kuba@kernel.org> <20261221185453.GA3464525@ax162>
 <20261221114912.0eb5b8db@kernel.org> <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
In-Reply-To: <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 09:15:14 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjSq7kaj_sCywbG-kSJYEnrgG+++aHsWOtNaMOOT_zvvA@mail.gmail.com>
X-Gm-Features: Aa3M54ogJDBz0R-kHbsPlHpE9L4E_uEFbEJCLcBU1lPZzjdnVGvzuUnUuLZOVn4
Message-ID: <CAHk-=wjSq7kaj_sCywbG-kSJYEnrgG+++aHsWOtNaMOOT_zvvA@mail.gmail.com>
Subject: Re: [GIT PULL] Networking for v7.5
To: Jakub Kicinski <kuba@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, pabeni@redhat.com, willemb@google.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, rosenp@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 11:54, Linus Torvalds
<torvalds@linux-foundation.org> wrote:
>
> On Mon, 21 Dec 2026 at 11:49, Jakub Kicinski <kuba@kernel.org> wrote:
> >
> > Linus, if you care would you be willing to take the "fix" directly?
> > Or feel free to slop code your own fix (pretty sure the posted
> > patch is pure slop given the author).
>
> I'll take the fix once I get to the networking pull.

Ok, I did something different and - I think - simpler.

But it might be garbage. So please check out my merge and call me
names if it's broken.

                    Linus
