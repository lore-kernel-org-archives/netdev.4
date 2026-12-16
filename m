Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797442184;
	b=TqFrWIiIpVDCtw4urUnri7khj9VANmp4KstItprPwO5sECKfxl2CM7Vj0QrK8tmdZRLi
	 zs4ig3uH47YbXq//JqyGJPf89HiVNN+6AFd3bxgBtc/QnfDe3/ZTlB9lFTUt7ZvYmC2Uz
	 W/u+UpBa403Uk6huN1bFhe6lmDbgN7TfuyvvJijhUHg7U5QmAlway4yKWGcrw3bwUUfi4
	 xYMTKjRpASB4mx3CbcDo+SSMOoyaLWNLSntEuvS/cBm82tQdLAYJhLBlGol5K7oJCBaS7
	 9kIthNMbRkFBZbW5PL4nX5RjQThdh2CxumTN1TFj+fXLdaMYEf/OCv6lUJn9W9ncisA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
	b=1kSfhw5HDS5HEFgZ+CoqL1k6trIlizXMUxzjcVdv6kPFCZ/VzELnhhZ380Mn67tcKAHQ
	 xlsrQT5zFOxB6Mhwtj1pUhdKSbqaZfD9heDEpxlbQ/aBEUS1lnD2t0BV6Li0sZ4yBUCSE
	 yrWJrG9jnwwxj/4Kk/GRhuHGFu11r1jvkrPVZ071FAl/2GXSgqrxtwjSkaYI9utocrbu6
	 QRF2g++EtRm6xUJkG2yvx7LrTite50dmCZUwBveOGRGVW7Cir9UySSMhS+iBz1yWTzYy1
	 SZJBzDvJ+NtzfB+2VrKzgzBcmpFYOzcMFE7EZkHvWEqB4Klj7fAzCpfjgAZoNJC7E5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIiuW2FJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12EC606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIiuW2FJ
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db8985419so2421011d50.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442183; cv=none;
        d=google.com; s=arc-20260327;
        b=gFkGqprr0deI2hDKlcMOo91RAKpE4LfR3+zfhJOphzSUrkGt1Q75hUU27RMGIkQO/o
         yxVIqsoNZqNa0t4AM7yd0Va8taWbeog4JNM62JwuFgIIoYT9c944D6nTZDntFGMzIeiW
         J3avXmfyfaX9eMiqLrxOyfQ0wblhg7y5lfiLRzlwutI+EeIl1kp6vg2JZNnMXaz65j11
         qxGjYqCgoabhBxsMFRTql4erXDpoaSKu3y6dLUVRhexSpcY4TZvFqvBp9NO4YihCQwG0
         XrF7w0SckwOU8MAkOl5peME4ia7g/unRk6BEf2WeT3XlXwKxlUqiPgtYHjKQCYojXACn
         H4zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
        fh=zec1ImBrPQvVimGRf7VewD8EWwYTlluXSX5RZdTdI1M=;
        b=m91+MBeU9b36l6OaKxDJLiaeNJLd/cBsMvR7sYBFZgUfLuCHGp4rR/UT7Ndp+98dQe
         fMZKxIYO/1wKjDU9okXDL8Is+ilvjgrmlsInAUupdLfiuIKVEFC7aZO0Uz7gxzkqUYR6
         IFfQ8UUm72astRXsd+M4NHMOAD4LypGjYDicbyUSh87+upakHOw9D1h8HKnSOMiFe2FU
         7z46SfEVv3qD+5Q15uY8A8MwL5TisQ/YAICa0Dj/mS47gk8/0kdgsNXzJ8mAKyMTmb9v
         b4qM8z7n7o8R2PQ/lX2tF8+OIhXsUKZSJs82URhWZI9IZmrVEIGKbxJopB6e0vZTAgBc
         IUbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442183; x=1798046983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
        b=DIiuW2FJk6DCS7PdmhLh9DS70vmrjgOU0gIuEmavj91n7kxdE/cmlnWOv/5tl0vyDI
         lNn1WTpvnf4t2uZDK8hc/HiupTWNDqTvVShnDcFZfZb+fkmn7skKB5JhF3sMxT879Zi1
         QmiNUGZHbKIY3FMXvbTpt/98jX8ltnllpbdeigk7xFPqa1UmOSKheySd0uDGlvbBu0sK
         uxskKqw7bHmgZHUaRWdFIUXZJAtDpcjztP0ziSQfnefnoTMeJMy7k1WIYuauXmWgUfBz
         b4hv4CX4+Wn8df3Am97ntPl0rI+daWNFWLg4PLZYzmqPW099CCH6L2s7KAGWEIaohSSO
         7CMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442183; x=1798046983;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
        b=1Mn4YkKouu+PnJTohnrHp9F+akrDFSLm708UFDA8JYTZL3IzAnUIZ889n2lZ5QF1c9
         K2o26Mt6WkgVzoIouDAfvn+rp/z6L2ONk2+b4SG1m/qqNJoAe+SdKuVkqusmQD8e7Ivo
         ZmtOYZNjq+0IXdoOknQOMA+4naL84DFV2yk4Rv/rMtamPz1k0KCYBts7pUKeboZ38ZqW
         vvOWoC67ZJ3mYjH9ayjR0jTmxnVHkrJfkKBPOmpAMwNLW+5S7In5VviI573s5nabTsIZ
         WABoBbXdRHlW4Gf5PFTCvi9JsEV2D1/Nd0KE5A1wvGk7B5xrsnehIWFVce9xj0qUq2Y5
         Yz/A==
X-Forwarded-Encrypted: i=1; AL+hErHI2EE+KMlB2YRe0FSEy42FD0LQqzop0U9ceaUkuxPXOKlW4ja6STlRb9PzWXhjVx4C/sLRfFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbmVFlzzXLFvU/JFw2NZH47bxfYe6gUqXV6I1ZCh/9Al37ooPa
	ChIeLl27s6AVdHvHdvamg7K0zoQ4RreVOSThgeNkUlWdiBHrk2aJOTd00BlEB95yoqmIVPrzlsA
	LIcfBUqhjUUCrhXTh1wB8iuCvBExLpxI=
X-Gm-Gg: AZFdTZfxs/pxtwHWSUHRjsFR0//nHtB5HA/nh8x+4N8dvuJ0Xxkg89gk5X2VB62HyXi
	svSZ2Vyv88NCxDXwNI0XgnVpwGJUbd+6yQRqyEbJsJ0IJD8Hv4PrVQFFg8XbXZRvGWmiqHecvNV
	/eXA12M0w4wtbusrSFMtBJgikj6yaEAYU0bNh9WeWUzugXe8RvPriFuyZQ7z0z4msE3emhdqgz5
	wKN8uAzOdb2TzcoiJj6a2TIyCje8aBRs6EomVFxniX05VUb30lZM5xxw+iaLqNW4PWS7/LDgiO4
	7LDA3EzZLg0PfObUazyBd1v51xXdpjgRpbFRANQ41aaMVp8QUegXjjFq9up2ZcKY8nn9jnmrXZq
	YP4ygZG/htXfjf8GNwkOFz/7jDlmXO73GX3CLmoiR+qH/QXoTTRMr47cKs7I=
X-Received: by 2002:a05:690e:1448:b0:67d:a798:40b9 with SMTP id
 956f58d0204a3-680a445d9famr1393572d50.16.1797442182740; Wed, 16 Dec 2026
 09:29:42 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-mtk-ppe-mib-counting-v1-1-ed2b00f6ffc3@gmail.com> <179740248271.3136.3932309798674942786@kernel.org>
In-Reply-To: <179740248271.3136.3932309798674942786@kernel.org>
From: coderbri coderbri <coderbri@gmail.com>
Date: Wed, 16 Dec 2026 12:29:29 -0500
X-Gm-Features: Aa3M54qgBXEZSv18-dWgnv9-1Nh2XKY3b761OqHMcxDDfi0L6S62D1mPnACjMe0
Message-ID: <CAMpyy8qSN3Nyy=O8vrA6CPpzRQ9gg-B82SijyPbSiJBc5xoS=Q@mail.gmail.com>
Subject: Re: [PATCH net-next 1/2] net: ethernet: mtk_eth_soc: enable the PPE
 MIB cache
To: netdev-bot+sashiko@kernel.org
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

> Could the MT7629 paragraph be dropped or reworded?

Yes: mt7629_data has no offload_version or ppe_num, so no PPE is set up
there and this patch never reaches it. v2 drops the paragraph and names
the SoCs the patch does reach: MT7622, MT7981, MT7986 and MT7988, all
of which MediaTek's SDK driver runs with this cache on.

> Would it make sense to flush with MTK_PPE_MIB_CACHE_CTL_FLUSH and clear
> MTK_PPE_MIB_CACHE_CTL_EN in mtk_ppe_stop(), the same way the FOE cache is
> handled? At least, the cache could be flushed or cleared before it is
> re-enabled in mtk_ppe_start().

Yes. MediaTek's SDK driver never turns this cache off, but with it
running, counts still held in it would outlive a stop, mtk_ppe_start()
would set the enable bit over a cache that is still on, and on unbind it
would stay on over a counter table that is then freed.

Turning the cache off writes it back: switched off at run time,
MIB_CACHE_CTL reads 0x6, bit 2 (MTK_PPE_MIB_CACHE_CTL_FLUSH) set by the
hardware, and then 0. The write-back finishes only while the PPE is
enabled, so v2 clears the enable bit in mtk_ppe_stop() once the PPE is
idle and before it is disabled, and waits for bit 2 to clear. That
leaves mtk_ppe_start() a cache that is off and empty, and no count in
it when unbind frees the counter table.

Tested on MT7986, with every frame engine interface taken down and
brought back up (stop and start with no reset): MIB_CACHE_CTL read 0 on
both PPEs while down, with no timeout, and 0x3 after. Turned off after
the PPE instead, it stayed at 0x6 and the wait timed out on each PPE.
It read 0x3 again after an FE reset too.

v2:
https://lore.kernel.org/r/20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com
