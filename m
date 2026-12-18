Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587593;
	b=J7h1miQTSNakVOgxAx3VNdicpluZFGR9ILIohIf3D/RIR+iPJD2cgBAD1DusQwXx88T9
	 ZEIdBDgZiHvtM6vlhcIpVeNZfwW4EjRvTi1U9wF+q0hwjTKVCb65onPr5D5LT5uume05M
	 OeaNXG4UuOzGa06xo5kIe4IS7rBHiypD5Lg5dKQ1RFzNrzTFqr9MDe+njFPU7DiLWS2Nq
	 BsVV0VwoPG1FSiWqSmdOehYDFZXn1hOIQntWrZ4tmjZhRlkYDTtV2JRLQymlMflLwqcym
	 ITaAD5j5BdJKi+GAieQaMSVTVKD0m3WP3IgTAqOA+qVfiFiz6mlP9Jl2JOw1UDkpwCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=osgz2urU2kWGzaG1hUSJgLzBRo1IYshWcEhvmJK2y1M=;
	b=eZMJQvfoigyvyZ3XjrPquSKBhrREAbvsu8cCjeEAg4ZVMlYNng8CVfTqDwDw/YhqnNo0
	 HvyGw/odX+4haLac1tXR+48DDOF45knbseVUpDWIGM9oRU6n6MCsDQvPf4nNHVf6wMVFJ
	 z+rhhisGXjXBXf8on6NqUn+/nUj38/X9dB0RG75NKW5mMVoaJ+bacac2YAoQ6WZJCNr56
	 tgdO3GvaTZ+f4PtU4iRe3fVe7LVl/zxv6qec+KSCyJARdgKunmhfNB5dcQbi4Sxuf1dig
	 D8JDVN+oB268QNZDnIBsC3k9G8yXWXoxJ6Lhrd1wbqhOTousJE/5j9TilsjcTqho7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=O1LOvYAc;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16897606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16897606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=O1LOvYAc
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so648078a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797587591; x=1798192391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=osgz2urU2kWGzaG1hUSJgLzBRo1IYshWcEhvmJK2y1M=;
        b=O1LOvYAccXF1WBMkf7ehxgxGLeuW57vMD9AKa3OtvPwjrby9QSBlzLMv4DWjW4FCbO
         G3FyBYQ7JuDwgq8S08FeePCH0xQzwBYUlY8imrCJzTCNjh8ohRGoULuGdcItRgJYMjPV
         BTvSFTR4qd5ne6xi+FCBXewLDm+zE1iyu9D0ufSumgl95g+bzOmMWX6d/xd+gGyHtS1o
         Ei8RGRO5su6IRdCpX4s0Jk6VpfdoMhfvXWbMbr9cUDmfZXvWUT9y9/xynklpzqKlezNC
         uKqu0le+Ag0ir0B8RHfWXBvMpkdIzlQGHe8+xmtMRSvM2+y75XU0Wfieon5rtE4c+qfm
         GhJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587591; x=1798192391;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=osgz2urU2kWGzaG1hUSJgLzBRo1IYshWcEhvmJK2y1M=;
        b=kB9YCzsJwPnuHHsHP8s41odCtcIqiDLSR3QJWr60kAieADCaiDFY6s00NnXXRVYhHQ
         wUbPTH/Ke4lboWmRf1gH05jzN1M4uO5XuCG2AuQEXyZGKsC4GBVhmcP8dqMpWoameXuS
         yRVA0ynwAtlsdNuXrnIeU8BBWSnc1rFpnbzHiF0VcP2t679BYEiwFvkrb30Fp+Jjc6zO
         sDJgoxivGi/QfOVziU7ksdcjFXZhqIj/SBkZFg8y9na0Tl55zQlffDEWTovURuclB0s0
         /GvIYElQ0PQyiG8By8OBGTPcVZHMSI5XmRcPUyoXW08RUZfbfxY7FkuItrt6bm1C4DXQ
         JY9w==
X-Gm-Message-State: AB4q+uEoM9SZRLzcQWptsXywlLRom4XVjzl2c9jaQ7izwXTrN7MRZqcS
	NXHaS9Bonb7prJw6bginqo9MAGo/bYHzsWySuhzczf3V9I5/zZx9AH7cRyM6XuEn1A==
X-Gm-Gg: AZFdTZdQTgTsum7MS2txnqBAoLrGis80xXPJuX1QYWIW2n1makULnVFQyys7W3rjlWr
	3GP/T93nHeSqdUc4O0X6H51s1uPPSNDy4j94hWcjrf3ElQNYtFRuO17j3rdzYOEt+4Gzt/ccULP
	MT8lPNVoc7qv4+Ary30F9blFOUcXk5SB1Kzl7iKRypZIS7FV+Cplzhv5Td7LCya6/BYCCWKEekc
	HQ5n4vSa0Z20MHmFQiwvCkSg6cirl6HodIBtSNJSqBPu4xtCXXnni+PncQXrLnLf3OQBxK8dm9Y
	qOZBUyvdiVy5r8M/ie9YRASNhFzDMPN7+4FSe9DqE8KJddLqMPAD+k/Lt0rVMJkg1yCtC6V6fzj
	Xn8RCNgQIbPd2l2l2NP8+5b3/+DNvfUf7UBtZd8MBgGT2d/SY83w3lLNXAFgQYfBFlkka0+T1wV
	5WeCFE5xnAdOT5b1t3Xf0vX1Qya5byGg4NM6+G9APD9TyU9ii2mjS/x7rMyzlOwpE9tPmbA82B0
	q19BJumxZZeuhDgbg5HoeMZrrzOchn402HeUKDT5QBxghdarYLKkyIrLRdX6BClWWcsOm2dw4ie
	qI8jdoLSgHBbbDxoXv+TICqAbDwPvYP9QZfUJUFL+H0AFYXWca4ijOgVpv/69IhcsnwyohF+k2V
	uGEIicmXe6Y+Wem3Xw4BoUnoDUUFlP+Mf3MrhLqq552y9VQGY5fjBIqaWl6aFQ8xhoX86tO3gJD
	mG2wvy5kq9hYmPdepXwKsN2s2FXpGHN0UJ+ehNqZDyNer81Ynl61wIvj6TeF9S6OOm7UtlQiINg
	0AakR3L9aakQqVanI3W1gw3JEFLUxeApTE8hwjwrNDFgq08NKN0hVgnJMbbhrKzZhMaXhvgV/V5
	dXru/Lr1SjJHGcROejf2KMfyejY9qo4IIskRSVouJWKVDg6NSBQ5goPSVbChzDD4
X-Received: by 2002:a05:6402:4616:b0:6b8:968e:a07b with SMTP id 4fb4d7f45d1cf-6ca93ed75dcmr3234692a12.10.1797587590876;
        Fri, 18 Dec 2026 01:53:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff2fe.dip0.t-ipconnect.de. [84.175.242.254])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650edbsm3736476a12.9.2026.12.18.01.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:53:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: idosch@nvidia.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com
Subject: Re: [PATCH net v7 0/2] ipmr: forward GSO multicast packets
Date: Fri, 18 Dec 2026 10:53:10 +0100
Message-ID: <20261218095310.2181741-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201200302.GA2365323@shredder>
References: <cover.1795882892.git.julius@bairaktaris.de> <20261201200302.GA2365323@shredder>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 10:03:02PM +0200, Ido Schimmel wrote:
> 1. This doesn't look like net material. The patches don't fix a
> regression: ipmr never handled DF GSO packets larger than the MTU, or
> GSO packets sent to tunnel vifs. [...] Please
> target net-next and remove the Fixes: tag.

v8 is for net-next, without the Fixes: tag:
https://lore.kernel.org/netdev/705ffcbcce062ca2ec3bdcdd5f12d2ddcaeaf137.1797582746.git.julius@bairaktaris.de/

> 2. AFAIU, VIFF_TUNNEL vifs are only used by DVMRP (mrouted), which is
> obsolete, and I'm not aware of anyone using them. Therefore, patch 1 is
> most likely going to be dead code and not worth the complexity. Better
> to just adjust patch 2 to keep the current behavior for tunnel vifs by
> not applying the GSO exception to them, and explain why in the commit
> message to suppress comments from the review bot:

v8 drops patch 1 and is your diff, with a paragraph in the message on
why tunnel vifs keep the drop. It waited for "net: gso: segment length
of encapsulated GSO packets" to reach net-next; without that series the
check passes VXLAN aggregates whose segments exceed the MTU.

Julius
