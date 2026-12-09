Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806872;
	b=1MjLPORgO6oWqn63DoKc+jV7v6gvB37UwIN9G56m9j2EP4p3yzy1wpAGSpIH8wmtvoYn
	 UO9mwkMbExmJdiZOj2zTq72m32D0tIjnV59BhYjiDhW09+imyMXobn2v85ykcNvQZ3IHe
	 5+YdvGOjmGbEam8lr3rXP6+DCeod777rkuiqJjB5BMkI8HXb4D+aNfDxCxOF0uCJ3+RQL
	 zxca5fPgxkv/3Cbwzh8MgwgrrjoF8uxQDy+M2/SurMsLyAaxKaxJWA5IuDKGiXCQSIMf9
	 xyK1MpFckAGQ4XzfwtsxUL+QDePs8qQsuyrgc26/23YSW2u3Yl9vBj63YFJ16LsiC/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2IfQIqlMwTIbpxVCuzD0LApZFvY9aYndI3aEPDMWLHw=;
	b=4BhiYKHlWY53SvO7lsjlUzvDK6NbvgFXgtma3Z85rRNVfM6ldoF8LHLBmS4QpN2pkf5B
	 c66JzgKqTJoRW7B1jM1KJCbfBnbs2dFRpvfxF2ZQlTElOnE1sJXhQ+8W+ZjSOPZIYmjkr
	 L1HWpt7oZKK0ekwzyl0u+DTqQ4Wfs96nRw9EtxwWJD1YcmOyERXrW33BPIRJIhWiizYU5
	 YCLEXeQDm/1UvfLnJdB258zUR6f74rGNyxWcLZ/DfYB3os3yK/vfbaWqCQQFOjus8G+s2
	 9Phb/PoIEdra8UUKxOMZg2rSjDoL4la6exub9JKQ0s3tP3Cjm7gQHrngBizrBUOkWIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O93X7QKO;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B46606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B46606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O93X7QKO
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso2848415ad.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806872; x=1797411672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2IfQIqlMwTIbpxVCuzD0LApZFvY9aYndI3aEPDMWLHw=;
        b=O93X7QKOu3LPv2ZBY8W3FHBtqLfszKpdnV3oPXVcpQMF1pMphL5G2ldDdFupKBWRxt
         oEpaHi1W2u+qa7FCqRdP3CanBVpv0rGMjbKQeFH1sVd+K/F8bGh/slK/tkE7t4fH+kWF
         fiKXN70WoAa8OvzcZsEabJQzelLINxpocYtFnXAk2DNkSOwzPRnAibXHSD4C0m+PtVo9
         HRwc+RoHCPztXxlvkyM/M+9ZTwWfFIufw2IRfQDCtvYkq0XXz6aenbc4JhMPW8mmh9hd
         0Qby/ystvK/aA5xU93r+So6ca7CfQsIN+MxijhUL1kEpqesr1qeTu/MEClvIV6nkX5fX
         yaAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806872; x=1797411672;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IfQIqlMwTIbpxVCuzD0LApZFvY9aYndI3aEPDMWLHw=;
        b=TRIWgm8lo8z/iQnM5+MXSbFniz5wFxNI14oLxH77erwcU+4UwdeewF/D2Oz2Goo/HA
         OsRoHxTJgPF1C04+jjZe32qZ2hkamXt96rKsjLqf9OxlbiOvq/pVtYMSzLX3U492qysw
         Tg0fheIfFV4Wt4OpI8Z+UuuU4vuMs9cr/Ij1Gns8vLgAeDDozjPKgJSeKMJqdEVw5N32
         1PIt4JErqj209OBRY0CegBYnMLY6iCnPm6a9gHARqfvXHtRdOIV9JtY5mvW+2NM+iq+k
         OHd2u4H+vMgym1119GERSI6jCCSJKVBO0OILdaqfw3Hw/E+UNbbfdxkulvw3PBaBPpnM
         LYgg==
X-Forwarded-Encrypted: i=1; AL+hErHDH6TxAGdhC+/BzdCn8pa0Ozby30RNW2vyShJGORHYPtc0UoR13KK9R5rhzsE9Wul3ilkbBAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6b2C7KIyrE29sDcfZrSD6lNOrdWZc1E2YVn8JLer2QSkol8S6
	pJOT60X1gJvW7dHL6/waERT/Y09Xt2Md1bPS+Kt6jnYqytBsVP1x1Dwus45p753hZds=
X-Gm-Gg: AZFdTZdvTxgMshf5+mbt+W3Osf5DZEaotS8PLPUGwrjzR6CGtYnmfxAvTfNJtt6RN7x
	NHp1GyMMGec8FJ3RqGqZ8NFtKEKtAdunrOO06TqFOhSvHEwGvZlal7334Cbd+bq9BrBOpq0IkcG
	RNEOYkr2JTEr8vgJ6bc/+1ngg+4MvyRGt2PuILleIzJCuEcI7zFaZYBp2XN+XXcfhsZNQxbbdmH
	9L0BohofdA1fPvwRQThLhJ9SaUUfTWrXXCZL14+YNIglX2YXo5dCqpvev0WL0VMZF+KeokL1S4Q
	hqFNQUhKjI6I140XMzwVJ8sp3CsGoQOkzRW0jLkd/Z6hqN3OOhMeQAoTr1ctDOG8oFHPA+XLMxM
	G2Op3M0WvnyUNkU6MTkmxyANH0y1KX1lzUtE1vMbmfO43wAkj6I4q45Tm7sTnQDPB8dD+va9Dw3
	xmAIU9aBZqzWvaf30QBssT+k2/Rot9X/3r1isKbv43+fWZcDNQRqDPtKZ3MM5w9AdGGh1Ozn2vH
	NQfhFn1TCDFTqdw0UIn/pqZnkTXESIgKUFcOnLAp+DwQ49N2Gq5RNfrLE+TPDrdEJThZ2V1hc8Y
	RI+PfxnEiso34rh/p5tkxQvEdUfw0bkujvwka9mSxfLV7K/O5q46mTUZImKdYRoD2sW2lVLtf1u
	4vnUYOCl9uj/cfQRMGi1LEGJIv5ZTRc38yNIKcWztkToZEcWVT5dJJU0k9rXs1Kee/Q8ZSmrmJg
	i4dLhA2B5YNw==
X-Received: by 2002:a17:902:f641:b0:2f1:5c05:f967 with SMTP id d9443c01a7336-2f42c56a354mr20371995ad.54.1796806871705;
        Wed, 09 Dec 2026 01:01:11 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dcc3fsm12081005ad.43.2026.12.09.01.01.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:01:09 -0800 (PST)
Message-ID: <37d94ca5-a0f4-446d-aeaa-1b7e10cf3e61@gmail.com>
Date: Wed, 9 Dec 2026 01:01:07 -0800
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
Subject: Re: [PATCH] net: ethernet: mcf8390: remove driver that cannot compile
 for supported HW since 6.13
To: Finn Thain <fthain@linux-m68k.org>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
 Dominik Brodowski <linux@dominikbrodowski.net>, Arnd Bergmann
 <arnd@arndb.de>, Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-m68k@lists.linux-m68k.org, netdev@vger.kernel.org,
 Greg Ungerer <gerg@linux-m68k.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>
References: <20261207212759.14162-1-enelsonmoore@gmail.com>
 <ddde1e2e-7954-6bab-9a83-747105eca321@linux-m68k.org>
 <a77799c6-49bb-485e-b66f-0382848f5261@gmail.com>
 <d86bf426-f0cb-026e-c028-da32a1170e77@linux-m68k.org>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <d86bf426-f0cb-026e-c028-da32a1170e77@linux-m68k.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Finn,

On 12/9/26 00:29, Finn Thain wrote:
> If it was up to me, I'd put every orphaned driver on the same removal
> schedule tree-wide. By "orphaned" I mean, no responsive maintainer with
> ready access to relevant hardware.
> 
> Moreover, if the products using the code in question are not minimally
> functional (e.g. a cell phone with no driver for its camera), then all of
> the code and drivers tree-wide which exist to serve only those degraded
> products would also be eligible for removal.
> 
> Per-sub-system or per-arch policy-making isn't going to work because a
> working product requires co-operation across the tree. Whereas, unilateral
> deletion of one driver under subsystem policy can render the whole product
> useless.

That's a great idea.

I think "not minimally functional" would apply to at least some of these 
boards. The NetTEL is a network gateway/VPN appliance [1], which would 
be useless without Ethernet. I'll check the others later.

Removing support for these boards seems like it would only require 
coordination between the network and m68k maintainers, which would be 
easy to achieve.

Ethan

[1] https://www.linuxjournal.com/article/3742
