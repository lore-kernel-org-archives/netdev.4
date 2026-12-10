Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796889503;
	b=RXljsQ5IbVC89KleqiV4hNyRxJt7pgBpwd6U+buRuFHUFITfi1K8k1JqPb01u1eSSCo4
	 XBNiuzwEFeW5qOXQtgmsansU1dOZw3NUc7CKFc9kr5W57PJOiWygi3CahODIAbG/SZcI5
	 yle0L0jMsVbT2s8LKQn388EjwjJTSy33Q6JcBmxJ6CldfNO/FbBi8n9AnmYVrw/8739m4
	 dtapHgWKvE/eyUfETXSbhs1llNfSiII48p5dfgblSOCClQLQ/oM9o2z6KQdKGmTj3bmE9
	 nK5G6EQ5RawiJTZInluUEN5Iskpq948JowtsG/AfISV4CIQDSoEQ845hQ34ojX85xEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Iy0jdNwF4bfPzMAHoQxqv/AS92VPgGosTZJrZxRTUzo=;
	b=bDVSGCu3z4LooC1EgYZui97vCsrGxjIuJrKakWPgOBLTnOrmTZ3QycJs2zyS0uvCZz+G
	 1sIkrk7ZKY7WZWWmZrCfgFkIiB6+iXxhAQcvsS1rFU4/9cBRyF1gUevscq86vpJrEqcu+
	 4mf0DaYBImQyZ7J7hv3sLqhhgnMZjzKv7Kgemdn90rjyO8uT5Ss3p18XDe9hegJfNgcmm
	 kfRpH4Q81Jou2pb+vyom5wVNH5Tck+bkNaCm2mudmM/aW1/VbPQWqtNCaqteuH9t3FKB1
	 AOIBMeMf5hX/cUHgJ1Ul2jwXeNmWtjf6zNVn97sdMzBT/UNmr8NHPvTmH+Y547slaXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=XwFVUj2V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FD8606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26FD8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=XwFVUj2V
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d543b6b6so2113067b3.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 23:58:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796889502; cv=none;
        d=google.com; s=arc-20260327;
        b=mC/1UObqlYOvXOt3sFWRlxIfpa2gOQfqsGtjf/qSEV/p3qGXJnZ7v38qEepNNf3Cn0
         RjUbQmoCMyLg9Bdx46zfNayGCSuADzL+r5Mcs+/9kcHszTlEQGbfPdY2I8Bs9C/Lul5p
         AtbvGm5LwT48nQC+FkLFjJYJSw6voWP5JK/SrV1YhnpMUdY620iQJ85Ka9CxR5WO8net
         2sTXxeUd83bN8IvAeJXxt9wof+QJRSjdtYHODPqxjEqRRK4qEDCxeFhX0kOQKmamfFZG
         Bh0ynFzZK5K7w4769S6NgpGw2ptWawXqE8o5yc5x0tidcLCHXvLOLB9Nn64ex3/Ul43H
         KXIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Iy0jdNwF4bfPzMAHoQxqv/AS92VPgGosTZJrZxRTUzo=;
        fh=snh4ldp0hbyQYzf2NSdo94bT2MQI2rcrtfwjdXjJhmQ=;
        b=eYcyL73o7ChGNq9UcQOsl4ePetrvOTzokBEEf5o6AEEWfUZLHDpLLBY85wgxLbL7ZJ
         PrpJAWTODWxiM2QA0eyV5OTYnBzBVtWUMy1WYitkqslcdjtD+qBMC3Hp/kcErVnIjchN
         eZdoWroyyirEVqkhOyfzJidQR9pSJJUe6E98v4wIM7z9gAsdEVcU5YoH7aZeYr0a8IV2
         fisd+M+jumsKMj/BqhBYt4fVQSBYwE9VQQAT5jie7FDnpaHUz/kT/U6U/HE2/UYjHugC
         wnqSHp9DMWVnHzBtVStfy6ZdcBG/uaZIpmK6xdeMgPrBvC+NIKMF6HT34N5QQp83XX9U
         yd2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796889502; x=1797494302; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Iy0jdNwF4bfPzMAHoQxqv/AS92VPgGosTZJrZxRTUzo=;
        b=XwFVUj2VBWKKC5zyAbvdy220/tfRI3NRU2dFqD0EsP7Dk3LjQEFcJ72FrTTWYWwJrm
         5fYeUvFgqo3Rb5a5tXCVMDlHDqZZXZy22PuQdCEFeyQGbz0EMXda+vSB1H9bN5zqmRme
         L/LqArwubwWCHE7lT6EiiMLI/yoMDg5fRvZaE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889502; x=1797494302;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iy0jdNwF4bfPzMAHoQxqv/AS92VPgGosTZJrZxRTUzo=;
        b=0XyeXFfvIs5sMfadJLJ1oFVLavZdLGb7Ya5/Afj+Z6emxPG367yeH6tlHO77HCiRo8
         nU0G1Ce3S9gyyZZ67PxtMuAyPERyUN9uXBsnayws85LBzQpXQYmgsRqfYSS0K2TFBHIz
         16wvtfzug5lE3nG7unHOSJEr5ToicyiGAXEBEdL9YMl/iw5/pELNFAyAJhdvHuo3JXWu
         iV8Zt6VHLjlI6lw58q3aVu+VAoumTxAo+IlUlhtwtwJD4fKO0yZgbV6FWufmfG5xu2jq
         sYsw5zl6vFnNgTmBCRwf7JR60NF6cZxtbbOK2ObBGv8zxMDHxXSiIuHxu+GriHOooXj5
         wV+g==
X-Gm-Message-State: APuU4Z/066BpLASUN4zQ5sQXrtxZ1urSNQOnVYsl/4rGEcSKS46OH8tf
	B/zpbgy8/OWA+J+LBcs3f+6SSuhVJDAg5Nwc+DjAONwJ6TKiqETK84IqPdG3Kdhec6j2ujSA7pF
	IxaaDXBg3GIcP18nQ6p9Rh2wys6G18thtfKeu2s/mRA==
X-Gm-Gg: AZFdTZexYehHxYUyixcA4IK05/hHnn1qUAgt6WU4B6guPBu+NhVa20IhdyY7VhCgDjO
	t/4fEsiGkequxs39W4NoawkRZjO9nWtk5OHCx++0ArcCBOzN4Wsewy4B5M85cT4CONUYX6ywerS
	nkuNHgdkhb7OhUQ6rWD15N9c6sUUBj+adM0biTv9uzLkjMPM1k2vcJXTL2eo2kQR38LlwfGzz6d
	PG/4UP1QW5XwMTdsZdvLNPG3yz7GXA/Kilgp+lIRmlAl1Q09glwh4m7KAtTtoyL2cnlvnz6Zkqo
	IE9fI7uFdUDEAEnOBJMkSzNI8NVPNzCwffV41IpniUJRqxdXxp1OEFBQ+ub8ssaHNqeWmnsmUeo
	vnttssKFeEL89s6fCU//pjtFgP9r0I7Uxpjx7ArZU3aIMBsbbmqTM8CKQcTvyu/im63mp3qUEGj
	G16tuj8SVagm2gy5QCgZZuwJ9XnWSG0+MYIL2c7aowRpYwJ3pD9vQ0OyWlsWcXriDwYbcGFAnbg
	HJm6GNgbMIxh9FEj6Q6zWimmETYqk9ESPcj
X-Received: by 2002:a05:690c:e18e:20b0:8b3:2ea3:2fe0 with SMTP id
 00721157ae682-8b735b2e13dmr13385857b3.71.1796889502223; Wed, 09 Dec 2026
 23:58:22 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 23:58:21 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 23:58:10 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 9 Dec 2026 23:57:54 -0800
In-Reply-To: <20261207120845.50000-1-pabeni@redhat.com>
References: <20261128-ktls-peek-v2c-v2-1-93d0d386a693@certik.com> <20261207120845.50000-1-pabeni@redhat.com>
From: Dickson Wu <dickson.wu@certik.com>
Date: Wed, 9 Dec 2026 23:58:21 -0800
X-Gm-Features: Aa3M54oA53c_zGQfjrPNaMNPP9tNnwMjuc8guJRoamnl7rTU7OQ0hE_2oeMC_RI
Message-ID: <CAFaZ9eqBG-maB3kGXOduTJLYp3_wkeF1qnDLhdCr97zeimYwnQ@mail.gmail.com>
Subject: Re: [PATCH net v2] tls: charge decrypted records held on rx_list to
 the socket
To: pabeni@redhat.com
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org, 
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org, 
	willemb@google.com, horms@kernel.org, ncardwell@google.com, kuniyu@google.com, 
	vakul.garg@nxp.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	security@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 13:08:45 +0100, Paolo Abeni wrote:
> This is an AI-generated review of your patch. The human sending this
> email has considered the AI review valid, or at least plausible.

Thanks Paolo, all three were real. v3 bounds the forced charge across
peeks, reopens the window when charged records are freed, and keeps
async non-peek reads going once the transient records drain:

https://lore.kernel.org/r/20261207-ktls-peek-v3b-v3-1-f66fecf64a8d@certik.com

Thanks,
Dickson
