Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797442235;
	b=aBfEYJFAFgLynhiVundkRoAMoNFG4UQqkgWCrFKjzWMEClMVY9Ntk47AfgOLiDHdM6pt
	 YPFAgfuJYFi43PW/9fZlV/gJeQyMwXS5jqDM2vaPWBJ+RKzt85EOwtEnmLT79xB9PyJ50
	 9aaKPWqP9cXHOaPt93UWe1fn9l9M4y6V8D6yHhx5gYjr/g4UhPqWuOk/TQXY7XdMQOOlu
	 LQL8BbzGLGbeYb/WV+W/dgbVFNKbjSn8tGgEFe5MjgOSs1Gbbge4OQ9Z8CX40qfl5hJuD
	 G5wIrqlNrMhvgXD0Xz7nueC23ICqov1EZUCH8UT1e+GKxgkQR2cXE5t26ofybwPwGbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
	b=NnSdTJPnTAUO8KFfGaxZ6SWKU0xzsPPNPhMphVBThMo+hpGP0tuDN87zVNFROps1iB3Z
	 SxIDpxr6tk9nuf7epmK/uflzkL+OB9T0qjXrvLRBUHHgPd2DKBj3eWcpr2a3V4TvUggGY
	 dBAFKNGaKXxeAhM6QRyujlX6pPV4QBoi0DbYhT+MjRYLXAMOhLMvVIXpzYW3k0CbfHo6R
	 buuu+kTeranfBn4hhnbAaLUNC8A9ixwDw5awiGVEVks2OCg7E6Z8Zsuh4lr2APT96UjTk
	 7aobyFqh+1b3HrGTODbRwbQwF2Aw1Z1ZRgvFPlC7eX3wU4F1GVyAAm9UX0xOtFiLRJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HO3XaeOR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876F3606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HO3XaeOR
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7c4178744so9036287b3.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:30:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442234; cv=none;
        d=google.com; s=arc-20260327;
        b=hAsd+kQjKVM8eYX2mMoBYGKz/RdVALncgxd/ufVHXfK3c26DtaAQemm7Ta8T4y5W66
         JGgniDe2+kw9CGEWtKl1JPKh2hvFvnHIeBDSUCQaM2z/1mN2iRyZSYT19EhWsG/sh/Mi
         akezAB4j3xYkgzvPhEhM93NhpGHo/5AAANmBaBTJYhQsY8XdxBKD8+og2IwNaNus0baE
         Sw5YR5OVYSfKZ83PSctd5rF5EdfI5Fprg9Clr2QAD/xoaWYvRMcUQmT9LNCRqW+tk7aU
         ZyxeIrWaeQhF9LkBmgL2PXWgAhlkWmKZSh7Ja5IyN0LnEFjS5Zl3F4GxaqARgd+SVEr9
         hFOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
        fh=KgP4bR+7c6LIWesTkj2SiDvMpmx7LTaeuA18mjfX4Qs=;
        b=G/kgJxnO9YAheJqgRQ12W1SLsMAK24jHnQoHs1539httI6X4NhkEB2jvfftRYhgEfc
         08JmUSw/jWsU6nHoSxGka5sKdyvgW2XS1ijgul1U3Q1dYVcEVY2VXBVG6U9QZnNgp/kV
         XR7fLc4NM9edIlJP19SYnoMTTch1ds0viRGba4XXkjzUe3Nb6/LMVGNcUYq7pmVONZ5/
         5r3tbpVZ67SPs0m+h2/Hrgr5iQ4T+B4O/aC7A5D7uI/i1XFtWCFqAIOf9tQ9i9unhviO
         dM+KB0wC6lx3YrbvD8SRoTMVQlCQWk2i7O1wGVpdpgdzAs6FXKRr8VHTOgph5gXNuw4d
         u5SQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442234; x=1798047034; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
        b=HO3XaeORy+kdMTW+b8II5k/P1kV0OvBlbs/ufBYNWkHcyCFvf9jRgt6wfrn3Hh6Tl8
         py5NtBgcgyvRby2IqtQIfMJjh2AJGvIQpLhye2TB/Noc2aqDd3DfOdDLhX1LPtwF5JgA
         Zvp32mPC/7107IqwOXJeQEMoX5vez9t0zpFXYyXFi2GlJX8Vy47yRYaamamzmsbfMIPr
         h/7jWg2hblefvUceVAZxE3Qz1+3v7cxISECrwEwI7bFsBZdqFzXrZnMyuPvoKeNNVfZK
         pC5x4P1AV8hXzjf//X7EeTj11GYmKNmANDch1nRtBu3928g1E0kijiF8v27nJRyqt/VX
         84yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442234; x=1798047034;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
        b=waUUeCfZPcG3ud7IVF56U3vFEh83lozySMrv+AyBofMrxQPlmgAXP1zyJLT22MasDj
         DCrZqo0oDTJEUlqJBKr7xqz5XZV7KC5RxagOlCGvXdJY1NsR6baCggB7E1liGw1v83Ml
         78SK6wvLCPsGoJOP/ixxioP8SO0I9ZaPinDOCUJm4+mnvfjFf2BeUUBCaoKaeZ78Y/Wt
         aEnedGfkyHfdgCGOwXro5aqEg5VSYh1SpPNOiHuuzcHvK7FT0WUFURR4COLiSGKprqqG
         y9tFQr0UJ6tziScEmWJC8c2QBOiHPcgjoB/fvoVEew60AMsbQEwdlML2GTsZC0Pkcqiy
         K/ug==
X-Forwarded-Encrypted: i=1; AL+hErHYF15DW6FBewJMEdubiKtT5nRVRYzfDg0zKmjIt05TGn3jiIF9oaTYscxKdOq4C9YYBn7+UsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfz1a5VM0+fzDAqh9PfuWAzFXqpIN2vMJkUPdxLBdXd8ec26Pb
	F4kHv94M0u4UjqyW2Ucft1eQHi9P+IwtwvEB8lmqECoSHxe1pkxvTO7gWuTq+K0MJde84HDZ1/F
	HgLVasDx2CBzR+sWMS1mcmZqq8pdPCc0=
X-Gm-Gg: AZFdTZfhB6I98tIN+r3rflX4WRs9EmHY1iRFbJONN1qDc8kUyLoSgLUre6SBa0oY07b
	aJz/IJl5jyR6Zl70wiCD2+v8s/17Xw+5Tn7Xa3AS9DAk1DvVvM4u4R/IToYrVugLWgB9UZuejyN
	ElLVrnqhq0/emBGHrxNSFeAi4C7OAjXN9lHpzehnQpUT5ITs3ljW4zLodNkg8iuD7MZLzu8nJg4
	Eu/Qo5X1so5pCHxmBMTh4LsUOPj+ShtpfBJS5zXPooWIPMnv+fQEs0poxSbVJ+TjsWm+xwob40i
	16evA9h08iG4+HrOof3VjzH1gdq+QSQIxbc9v8+cY1F4zyw5/B1b0BkJlpH7oZzOw+nNJHalsqZ
	79M8NiCr3IP8wnBoqTT8u8fRrN+El7V0rPvVxrrQcseYrzhqxP78+Q7dzxVQ=
X-Received: by 2002:a05:690e:1348:b0:67d:ba77:6efa with SMTP id
 956f58d0204a3-680a5a7cfd2mr1059555d50.59.1797442234222; Wed, 16 Dec 2026
 09:30:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-mtk-ppe-mib-counting-v1-2-ed2b00f6ffc3@gmail.com> <179740248428.3136.3156921193530140172@kernel.org>
In-Reply-To: <179740248428.3136.3156921193530140172@kernel.org>
From: coderbri coderbri <coderbri@gmail.com>
Date: Wed, 16 Dec 2026 12:30:21 -0500
X-Gm-Features: Aa3M54pi_n_HEArMslXWjuQp8V9KIA_WN5OPNnGmZnSwCZhqeZiZSRBRenTyDkY
Message-ID: <CAMpyy8qYQtWjNthRKW0j+OqxT-r-nQkOBy1ZVou=J=mMfKZbdg@mail.gmail.com>
Subject: Re: [PATCH net-next 2/2] net: ethernet: mtk_eth_soc: set MIB counting
 before a PPE entry binds
To: netdev-bot+sashiko@kernel.org
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

> With this reordering, which ib1 does mtk_foe_entry_ib2() look at when it
> picks the ib2 word?

[...]

> Would it work to set MIB_CNT in entry's ib2 before the memcpy()?

Yes. With ib1 written after the bit, mtk_foe_entry_ib2() reads the
slot's previous ib1, and a type that puts ib2 elsewhere sends the bit
into another word. v2 sets the bit in the entry before the memcpy(), so
its offset comes from the new entry's type. That is also how MediaTek's
SDK driver stages it. Tested on MT7986: every freshly bound test flow
had the bit set in its ib2 and was counted.

v2:
https://lore.kernel.org/r/20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com

pw-bot: cr
