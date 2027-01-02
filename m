Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851436;
	b=HxXSwAFiM22IOPqGdbIMeJwQv9xTB3IMSoZuqe22+re27Ff72cjRelkjKcKk0YZKqEFl
	 COAOO3lmPcr+aQsR43ggNwWv/Im1DUUw5sxvJe7WOhA/0KNmVBh2o4PNA9RoAD1Gfpl8a
	 5yEu6VGvBM9Tui5E0pqA9/NVJ3MU6tN7uafRFr2RPKoas7L1LNz2YRSkKKUR58qD9Supc
	 dE3Z9xz5uqjAttH+KQb3SBzffsv8gUxHacasxjzXWEtLZRgGk3bdhh5yxaJII/9y89Ji5
	 PAsJN4hzhYAxmEalAVcNbBPwvSSejPwiftjy7UEqBOtSQ5GRHEk6R3k7YsZc5cAX+bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
	b=1Q+3pxTq4/cAASuMUEcEBKyflnzXCHZj596aY7MFfo3/zf4doAFdRCNro/IBbGnhAc61
	 kwGkCpZHrXCNJ87WMw2brG45xvG0BgfzRL2wh05tLoslUDwy3JqJTa/uIlrNLaQGSXSy3
	 dxAeSr1/3lbGaA33bL0qeh7H3mss/SGIwOqcG6OfHtBohJbXBzANeThbDh668NL5U/nzW
	 tF96dNvkmoG+EB6ziHQdgpQcSiRB2zae6BCr5cTc0Yip2GT6RXAFD8ky6ncv6y1WbnenM
	 OrpHy9PADeqeoM84lJjp7H9tS/jcqJOlypqRSqoUfRk+M960gsc/j01/JG2/dgQ3MQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qipyj7HH;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AE4606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 00:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61AE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qipyj7HH
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso3917431f8f.3
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 16:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798851435; x=1799456235; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
        b=Qipyj7HHBUBOzhuKzpxptpGRl3SGiRRgM9pRA3tbGhEcXP5mY9ruMns/qyAS0efUqB
         gT85VmbxiU7dr4FGGLv97Y80zYONgQirAS4ypXIKNvBPjZbisHC/gHDi1ZPb9mnd5/8K
         NUVSPuVieZwHNLJVnFZhYhpA7yaQrT7vdZ1No6Cp4eOv/sEALhZ6BgKdX9I/pztOYhWT
         hBnvKenhzGVijTvf6JXMG3zz3kVKAIYYHSNAEZHfuIEtJO05IIctGpTGdsgC3W1lE7yl
         iUEjJJi2nSvKb/K7AwyRkDvDOL6OuwxRbysmmWgP8rduixqjF1444eBwNc/g/paAInuY
         ykOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798851435; x=1799456235;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
        b=umSdkDPgEBFmb/qT2rp01JIGFsTp7e82qcbKKpeJ3iWcMVIT8wxyyftb8fZZqZysii
         827exNT+RgIaCRZ+0hbXcKv3mpWRGWfFC87ECo/CZMEWrHDvt6kbm73aZIeN7mn4Q7K/
         z5Xqoaunor2IYbtpzXJodkUXKqtT26RiZCXXsD9Np+wvxFONU+RjboY4TpQpERYpHjwD
         N1/F6qbvqXzxvODjdw4bdH19yif1B7FXVg4Lk1zalRwMxAmBffxq8mXOugo/N0NTChUU
         JTpy+zio1sIS1WNSAJCjzu/TV6nVa+vZbze8jvgOCUbqilhWM+icy3Xj5UpqTTOsdCfG
         8iiA==
X-Forwarded-Encrypted: i=1; AL+hErFTZbRbTjjqNiYcgDeahLulck2OVoYVqFwa2CwX6u21dYXU9IbJgGbbq3wnNOwOXi9g/yV8OHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNpDuXaw5chtAfpFCqJqyxZ80wsToTjTqJND7OOHfu2tWOcgUE
	eSAygfTZbFV6fssDrreOhbvN/Tzou1Y+g6jd238n7ske/1k28Xo0vcPy
X-Gm-Gg: AZFdTZcumcigS5aR/jgj/FkMx6AJpsyFIvbcKkz+niHR59QhBy+3a8LGgnlA8897YAb
	lEKY6KEu/T9Ifj1iv3vXLPUJhd8PsIjUJO7OLWYwuiQHnZQG7qs7/qvFDRvnYfx7/4Nejizh4am
	WYQkaYAiaXdfkPtMKsW+/1AiELfHTHpSl/Y129f4nP4qu4PtgpJM2irEqKgqlKzBLHfnIjtY0tj
	eVFfJflFnT435G95Q+LqVfs9Pycqe8Ioyx+OpUNN1t2nxY3aWN9aSXQFA0OCXW+xpCch2TxnZhN
	hUYwr82Ll45y8SIPywL0NvWrJRjdy0p83kalFIjWo7aHUZ/Gya+e13zdYeZRFMGWrPA98oftL5T
	8tFCazq3dR0iSzwyhX/+ytCzR91Z/y9IurtmH6Y9rsOFzQCwOb55EybyuDavkEgh+0BjD5afaqU
	GFa5QnvGg33D+2FdMqpXUnYueFgBwAK7cFWqn0Y70ksTdVwHOtYbOwWGLAgxrMQogyb4C9PJsho
	WV+4Cj4kyj5CXzWmrti9Z+e5NJ+/9QeRV9H4xdmwBEGW+p1oQMhVgPoMRSEPoMUuPiy0cO7MiIU
	znr/tjBs/7tK18QkgoDurblWCX5hVLWLTkv1csVsiY9GyjwtnVz4P6dO7X3HGmxsrZX2GywW9HV
	uJTNsH9oCp634lmynLzZy+Xf+mwlfifEBukBELnHR0rid2tdxM/S6b2S8I2tCfclppzxWT3mESL
	iye0NsTEtdxJbOtzMwE26aA+lfVjVbbeB57ihgUYZuK/el/g2rbJ8y2YdVsd2iww0pk+7/HLT/O
	Lt6hKDcyO4=
X-Received: by 2002:a05:6000:4402:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4f00deef6b2mr41771671f8f.36.1798851434617;
        Fri, 01 Jan 2027 16:57:14 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm85226326f8f.19.2027.01.01.16.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:57:13 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net 0/3] net: ethernet: mtk_eth_soc: fix stale and unbound offloaded flows
In-Reply-To: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
References: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Date: Sat, 02 Jan 2027 00:57:11 -0000
Message-ID: <179885143186.1368188.13283738655713485273@gmail.com>

Please do not apply this version. Patch 1 removes the flows too early
for blocks bound by tc: destroying the filters then fails and their
offload counters stay raised. I will send a v2 after testing it.

pw-bot: changes-requested
