Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286525;
	b=WprGBzATtdR8OGuqIx9ifC7uM5SNkriTfR2ef8UQDie+665n45Z+1FNf/4oUtmt2004P
	 e1bRfly8vItAkW/Tye1xEKanaNgMuTRBfdQSOVTUTRNUZ+amNB0dwU3TOGnNnbHVz4du6
	 NSq50iG2R5cte+xIrbSjwuO3bmIrwoZ2pVoQrOt9h+hxEkfzyf0WUPLAkVzchTgLjUDbv
	 HzI+V9gnYyTdWLLAtpbuS5Ynm2B7kP42VwbbwJr4yAjGJ6ZUMlWWG/lL7j7BHi0UwqlVS
	 pug4+MyF+CEGnaOpFGcPPV7fBgH5McEwTLCvowb4QnUA/uhKEfp8EcIZmE5kVsoM0bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cIa0+hfXVjZYABQ5JYTRRQiGZ1Km9pIIfikUC30tDZ8=;
	b=RvyrieUw1zW7uWiOi8W5/GdS2cEPQogyVT7+EPPo9s5hsxo9m5NiZH7HQAJX/RU/63hI
	 z2xKezoYP+Ty4MS3L9KYX6dH+oEcfdjKsVLOk2ANbTP4+C28ZPADzxixqD6wC5ZYrEaAF
	 eCSt06MRitmqp16FpAAsueVoTB7T1wRt6K33Q3hz5umMq/LTJGbUL/nB4vUdtXUn/8OHE
	 u6mLLc4M8GY+xtoJTxrMmMSQhgszb/uWkrjpPGeiuZXSvCMRa7AYm28E9Sxj74drhMmAx
	 61le/SximLcXtYR6wLP5N0//vJQphp3T1zwKh4v3oy2VKDh3cNAvammI3fM8eHCgakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3LGqMHw;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2EB5606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 12:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2EB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3LGqMHw
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c567aacc198so587815166b.3
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 04:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286523; x=1798891323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cIa0+hfXVjZYABQ5JYTRRQiGZ1Km9pIIfikUC30tDZ8=;
        b=f3LGqMHwsQ0syTU6XdY0MH4bzWnu7ChkzKOW0s7X14SJxX9+43OjA02XZPSxQ65Rbx
         3jdaqWNHkl31IlNFIvb1B1FP5jX8sVIKf1zM+xmC1h+WX1WVLelyVd9qPJ+vt67MzVoE
         NKvPzQgLELl883MUQ58SwJk8VFyzXgtxDiRmY/tnXSv2AQN3dNnw721/fFmlstDMr25i
         pkDf8/+M4pcm8xz9NIZk/myaxrkfVoa6pXg16LA5ROt6zRehi5zT9jZym8Bz9fB9lQii
         TdrfX0ULgRO6V1qdeXlRZv8xedSptoYhLfb38JCT2M/KSTikRr9/uyakLgIoqUS8a+/k
         qB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286523; x=1798891323;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIa0+hfXVjZYABQ5JYTRRQiGZ1Km9pIIfikUC30tDZ8=;
        b=bV/Bb9ZKfBx5uY5A6RUvqizK3c6E7W9zSGyWkrY7+p2m+flIXWiQJ/x+xDcfTQJlpQ
         xy+84X+W0W3jb46ptNLTbFO2bEuM1d85CdGO+urKOv7rgF+qOYYVlSTECXmoW6jDm459
         scrFE2UtXLqs9Xtf+93BKuWatx07V7Qr3HWOmqBOfxoSzKlsQQ6xp7Ek7ljwT7KExb/J
         fXcvVKHvddK5Jm+VjQQpD9qRMSh3hJXbPY8akVqrIMjmPQLaKx+GQ4tsRpy62QXjIU/m
         JZY6XJsye9sARBZaLomv2wWJ1WrNvTLF/vaHmBzyfA/Xfwkmk8FdadmclmYcMm7Ef68h
         eC0A==
X-Forwarded-Encrypted: i=1; AL+hErFWW15UZUTGwPt/DxBY8tidZCvsAS1/oqGNBPX6JPKi8PJzsHIlTjrStiBMwf/Su7xySoLoOTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMt5s/4CoBjjGPDR3TGqJ6f1uvdkyUuVSmc2sR0wa+xaGpodDF
	RKLz2cAnmYHC515fffG1h2bwWTOXXNIagMSu6ngVcqeCUx422MhKjvLzdZ7bysyL
X-Gm-Gg: AZFdTZcpTuwe/n0ujhsx9XE42rVC2xc1y+TZF8QdXTkI29wUH/BuWiRUwczgF4WkmKl
	aG3xVpG0U4dntR7gj8NtU36RPDB7fMX3ylYQ0FyfXDXuU8Bid9hDDF+hFdTe/wimz+Gnpp5SX8O
	1VTiLWf247n6nTv+Bu3eq0qZikPv+9RC5GhJihjU1TntQULPmtVI5XOj5z5HkQc7qx1xHe0dkZJ
	/Iv4TKjwyF6L11JOEfO+kOMmpqCs30kTfdC8eeWT/5xGADKSAyTwjinWojTyGYth8ePHc597pWW
	E6uAZiaY7nU250kooOURnN+0N6YTfb8m2vrPKH0Zqao1oMFsJ8tbSoSS2eUPGDQo/R4PC6Bd0zN
	hBMb0KoQnZu81aKFu5oSnEyTUKy3knN5joBXiDLqmuICy+Z3aMjIJGSW9Zq4Xi+S5d0eNB4dZRz
	yF5UvETLEan03o/SRJ+UzO2Xr9t0HKTQHkpIf0wGI/OAFjSUNqsUMEfGKqR7sDnR6xezfFShY/M
	pCWFBXrJwzhuXS/TngHKnjVLAnJ0ZlibL2C1PHYPGwb5n4q+kWxpZd67gx3SAnGdJJP+x4nJ/vj
	mp85pkLhWC/rq2XJZRKgLBIILXJE7miD6xm58xjW8F30CTVFZuwdrZWKOLG5Rik=
X-Received: by 2002:a17:907:d1b:b0:c56:81ef:ac40 with SMTP id a640c23a62f3a-c59ea7f881fmr788507566b.26.1798286522730;
        Sat, 26 Dec 2026 04:02:02 -0800 (PST)
Received: from aragorn.endor ([195.136.82.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm595902866b.54.2026.12.26.04.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:02:02 -0800 (PST)
From: =?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	hayeswang@realtek.com,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] r8152: use 32 KiB rx buffers for RTL8156 below SuperSpeed
Date: Sat, 26 Dec 2026 13:01:39 +0100
Message-ID: <20261226120158.260870-1-krzysiek.sokolowski@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <179808678947.179043.17110703851828288771@kernel.org>
References: <20261221-main-v1-1-bf62a9f34be7@gmail.com> <179808678947.179043.17110703851828288771@kernel.org>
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

> Should the RTL_VER_17 (RTL8159) case in rtl_ops_init() get the same
> treatment? It still sets 48 KiB at every USB speed:

I left it out on purpose. The allocation is the same, but I do not have
an RTL8159 and could not test a smaller buffer on it. Support for it was
also added much later, in commit ad2a55b63b41 ("r8152: Add support for
the RTL8159 chip"), so a change there needs its own Fixes: tag.

From reading the code, 32 KiB should work there too: RTL_VER_16 already
uses that size, with the same descriptors and the same maximum MTU. I
would keep it as a separate patch, tested on that chip.

If you prefer the reason in the commit message, I can send a v2.

Krzysztof
