Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573673;
	b=inm34it1R0EtHJOzwpmTLow8//THTIOMfC/t+nKHzuwrf/265wUMWKlfhzgIVXEVBQmr
	 5EACxX4voTq7mtBtUy1Dzd6kxExM1iP+4EtMp2u8gzhhHXiRBM9EMsOIIJGrUoTKsMW0m
	 tcSOB+ywddgXkl3AGy5UtPRVdDUal6wNLbmpMN48R3LIjEEF1xipuVdhaa1ln+OMvKmik
	 QMg4P3OmIs9c2mh3TLXON/PEXq+q2l7DuUc38hFiaF/iq9aNrvevwTdL7Y0f8f+Q2jSi6
	 2kDynFbuHsFmW7wO1X6NpcZtzBZ9B5lkSqbnyYOPiSAVuQwHVO1wPnL/B5OR53TzYKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pjPYzls5fkZ5xoUihkzOfg29miyhppxIetw6Td4Z46o=;
	b=lpYPnJRXpNM6zBZjEnzH7jK+9PZhVvTRy3kx/MDWRJ3p0pAe4F5baSyxZoxs15LmvqA0
	 DaTb4MQ9HVXY0nnbeufPTnoF2Yz9Sljb8Zn46kO8dCTan9/jO6CDoHFzIOfPcUML9NwsW
	 yienj4drNJjyaMgm6K1ts2DciePOtJ2BQBSyeITQxLXCHKDx0VHkG7kbylIpYGIGjJ6IA
	 R92Ly814THxFuTOk2TykuYusF8x723+9TR7qpQ7mG21cQ10/JMGWjUKTZukgxZwX5f6FB
	 updb/CBhmSED35jkc/PDqBuMeIRkYjHU12AbctOAYfrrxSt6J64e2og7DPK7jv00fpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=SHRmVzAU;
	arc=none smtp.remote-ip=209.85.128.228
Received: from mail-yw1-f228.google.com (mail-yw1-f228.google.com [209.85.128.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086A6606A32C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 086A6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=SHRmVzAU
Received: by mail-yw1-f228.google.com with SMTP id 00721157ae682-8b4ea3c5afaso11048977b3.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1797573672; x=1798178472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pjPYzls5fkZ5xoUihkzOfg29miyhppxIetw6Td4Z46o=;
        b=SHRmVzAU6g1nr8S0iHV3fiC5LlBIZoorBYNcyCEEaRxcclHsQhQoo03S9C47fLk+H6
         V6g1/SmfjrhDAqJbtDzotnltj8NINzrFpera4mf2p9q3ya9yaKJBAI2xpA9a0D6P1eJR
         zZ1hX5wHZZRXyXVwfkmrcrGwxVOBEaB1+KSrJgaGt1Okb0aT4/LuJiQ3bCuQHpXHjLUm
         vdoQECpf8yD11tsezO55eL1WCs2q9dZ9qJhYCZDVSKF+xH50ZwLTNY3RcFFxvSA+BPS6
         53n+6QS2UWidxur7+MENYrxQ+9laB8R7n1+3WWkZdj1nSMssSyrVT8Qbhq/f6kkTnffG
         YtDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573672; x=1798178472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pjPYzls5fkZ5xoUihkzOfg29miyhppxIetw6Td4Z46o=;
        b=p5Mm19AqmP9SVdIu6QZ64JaXFmNGSr7vttJiV1oBVFmtnoKX1E/ZFm6NXKbZnxKtHX
         s0heudojYH1ooPm2M5B4iGNjmSSHLt3oztf+1pQhMQ2WVE4zLEjcKxrv2pgpHjwP6ngY
         mwTuZ7uABBZqWq5zFSQkBbu9/dJ39+CvaIfUEuQZx9ydFG9w+5SX6QeFcEyx+d5NgbN3
         lLrCKob1oNOK3OHe7RUrOPMOsz247N0xHx6E1c/egMoj43MsYEVGA9XbI1bHJwF+k132
         NvbWt0U6KGuRv/kMgNUZPm878acytmoImpjcowSE1unk/j6Zdrtq8mkGZ0RPY+d52NCr
         x7SA==
X-Forwarded-Encrypted: i=1; AL+hErGxVWQ/xfL+9HfAJt8jnKVS39goBDAuAYwzZn9fMHGFf05J10qR7Q5FF7N8CNNXfAv8my46Njc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1HLtY/mp3ZJqlrdYxX7HQOQJWcdihTFIwQKFYRnrSMsgt1con
	OtGXrdX1v4zQK9ysWEF9bfW7ubGwCSSVjPAlFc4GgzYYGffgqAbjMGZcuIbfXhbkblHyvsk1wwm
	W1/LAknZ9NtIS4l+oM9cQJ8y4MVs+PHH64ubFS91TStcoax5jErya
X-Gm-Gg: AZFdTZeF6PILsoB0/hxZUklnylEotk+LWvZOlXuaenDV/Nzfk3HidqAw2gfj4IvZH77
	F16js1SuFVO7x+pDLWYNDhQp2HgvVpRblQSFUPa/q7FiZ6yzK78+O1vjhvfVCf/Y8f/b2b5JACV
	5XbWJ2jYESbVYfEOwF+NAO31wUIxGBQ1pJLfg2QQZMg93J3hs9a0qOOFRmRIU2/OYW6r1XcaDys
	Ug6x96vp0xNxVoN5L8dkOcJ3fg/mLv2YsqabWCJoEmRuW66VxAMOqSnPgN50vrInFDyD8sO/2dS
	6N5zOrtXG94GA4jyobArxFDjpsjevCTicuEZJzDmbJMzmvB8ORRiXfDg7yWkGH+rpxTY+HYpC8B
	UZoWPOS7VYCX6Gxv0sVc3viV5T2wK0iEspQLgQA==
X-Received: by 2002:a05:690c:e185:20b0:8b4:cd96:e2c7 with SMTP id 00721157ae682-8b7d88d663dmr11510897b3.2.1797573671908;
        Thu, 17 Dec 2026 22:01:11 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b7a8483b4bsm2629557b3.49.2026.12.17.22.01.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:01:11 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm: iptfs: report too-big packets after releasing x->lock
Date: Thu, 17 Dec 2026 22:01:10 -0800
Message-ID: <fb0cb758-69da-4e68-a564-ca6226867dc3@mid.andrii.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayOaXW4_OfsdesUh@gauss4>
References: <4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net> <ayOaXW4_OfsdesUh@gauss4>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Steffen Klassert wrote:
> This one does not apply to the ipsec tree, see:
>
> https://patchwork.kernel.org/project/ipsec/patch/4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net/

Sorry about that. It was made on the tree before "xfrm: iptfs: report
the too big error to the frame's own socket" went in. That commit
drops the sk argument of iptfs_is_too_big(), which my hunks still had.

v2 is rebased onto ipsec master, with no other change:
https://lore.kernel.org/netdev/730af152-1c74-4eea-a3bb-110b3260f681@mid.andrii.net/

Andrii Tereshchenko
