Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212773;
	b=yqj3lX2zEsMZzSNoysa6dL+rK7eYfyEvpgFIJwKp1b0objoTXpBSpaazQ+JGn7EtETd8
	 2qT41UMFMGSxLQNACECbqZU/PUGcKdYSBL1AKBvJScZW+nupzF7ZUtq+1tKS9u80xUfCe
	 R7Z/gBC1v/r2XifT5A+oJo/+E/Bhpi21NhY9Vae+zScXG3AQTpIV1b++JhIWHZnUeeXQm
	 1y0kyWqT4z4w1qfO9NXJWsBJNpnnj4erL9vpEmvnGCJTBb1D8Kyg2z2JHhDHwBJaUYD3i
	 Yl38KYYQq9Or+CEgrfcnW/iu4mump8cUiKoUkuZm15mPlv4jeFBTSJU8Js7xsF3CVXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sBuSJgZr4v8B1Xa8BoNAVqAYggI52LhjpfVhNq9nwf4=;
	b=KFA2xeETEOCyJqPQ6I3VwcZUbJtNn//fqsXFsgsKWpXDdBV8HWLLk0AOOLXOUXk3NUlZ
	 judt5cmxtEOuAWr2xHi4xNfupSylW8pbyui61maA+qSv+nYTSiGZpD6gS66ALR4g/KJkE
	 iR3/wa2AOtlsVSufIFHT5z43CYvL17lpSnif4XkqpdMW2fLULckfO+CLNfqDWX7nVgMci
	 5SLIQwIiyVNAc+xTi2ot+vHUBC3x2hDKuCwDl2AXly4KTtz2hVo5DdJbQA7YmrFxVEDkK
	 6ERzF0YQKkcqptjA/Bq1G9BNo6LYVYe9wjPXR3LaVydQk7fIoKuwIJk3bWIxZmHe/jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klRKZKYc;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362DE606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 15:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klRKZKYc
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4147298a12.3
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 07:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212771; x=1798817571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBuSJgZr4v8B1Xa8BoNAVqAYggI52LhjpfVhNq9nwf4=;
        b=klRKZKYco+HuozERA0bM4gsskcKdUtd3hapwupkz4NzS6Wj8H8HQOm3vL6XxOvqtnf
         uxvUkHvsjdGRNHXTrvGGlK2pEGxpEJtV/xEFLLN23vPgh2T6mYCYwsVJ05q+6UN/dF3D
         tBun1mgUU/gdhDOj80xuRUsosFUUIMR48dx3iBNGM+iy9HotMFWHfGHBVY3sBaRxpWr7
         BPRi3IgfqSQkra/qJ5cF2IysGe31fRlX3VSs00xqcFduaUo6peHuCaWbnu4MEUDqYteO
         YLSDUYpdsPcNjLGsKxT++KJLc7w24/4yXpBzwTkgJqs6ySsgfgD3O4UYp/2PSQTv/6nW
         3zNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212771; x=1798817571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sBuSJgZr4v8B1Xa8BoNAVqAYggI52LhjpfVhNq9nwf4=;
        b=nSFLNb0qM7JMu/XdWpVbDwAnWO/Cr75hRKSV3BCWwF0pBL0KEb410F7FsK6XlN4KL7
         A4bjYbc02njLoNd1wy+ae1ZhCQ+JfoL2j1MzLWeThkVK33/QH/1WvGEPjp/c1gQqBHFB
         HyeQxLzkh2G4oAqIC9kY5FeHANxYI7NLntd23hDcxCG85HZOdALfJSmBwrYlLInicffL
         jnUEDlnQaXXibU/jhuk0R+x/UfqesZPf4FlkVJH0NDkpljivIwjew8zmtdTXApQLNQE9
         B1RvhDqo6nGoLuw6RmbAo3GEdDkDvrJQtUDC+nwD2pNSaycrIOyexPjQu1MuzZzQRqgu
         m1rQ==
X-Forwarded-Encrypted: i=1; AL+hErEiPAuEPAgSHHPrmiTwawm+cdYBozs+KPxAh1TNPFj4ZNGQV+gIs/pTs2+5M6Z5tq1RZLZxMCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8lVIshX1NqOXoeRnHAJl40231SOYgemgJc55Q3BJCvdIuxVRE
	K4jie8vtW6qyB3FNVsiud2G7AToPt4Fp1b85/8zfTQJn1b2zwtjyDlt7
X-Gm-Gg: AZFdTZfcomHG7eF6FvhG5zebYm43YYAYd8B/kgLYQNDaBBlpNN0U6XZr10hoew1DtVo
	wB3eiW45mHRYHctCA+A1jK024jN5HRneOcCWoGN1M/sMOCQ5n6h2vP/JF7gWzAUIaNcyvaIsFJb
	4GnWPrQQSLFKF2c1NthhaHNP2osNF9isyiBwhusXPKz2NmGB5yjmE4Wg8HtjxXoouhqXFOlfz0h
	JzOlneB3ojtq+xev0rsJq9FGm3nN0KMkvJjstXhzoGdrldr6kqAPQ/vhCxfsyB/lk4oNhJwYGOI
	Bn6TGNk1oaA/qGPsX+02T6SlyaDO/SMccC310yVhVbbw1QPyzJ4FrnLF6ItFWhHtq9RORJ9h5hh
	pQ3YkWXgPrO2hvghvNs06Lzh4G7nMBlnTosLrwCo97bFhdjJKlvM6j/PhaWzLU7BjhQLHhWZufQ
	ToTdKj29TI/Rsbw7mOXXUA/YFGkT2EUSOdk5V+jdpELeCZUQcTktxbH3WUN1+0c/AmgCiEiColv
	PQe9qp3NhYLuIAnuP0AvUhsVrf7+MuatUrxbGy3/sTIVRXaP5Ad1Yg7XaxLYZSGL/qMPgarEERS
	eJuvFBmzfz/T3roT6yNTp4IiMQ0zQ4EXMkxnLMbdowPt+K1dIed4Vf7kScwUJeP99Yyoqkutv3v
	A
X-Received: by 2002:a05:6402:1d48:b0:6d4:5887:36c6 with SMTP id 4fb4d7f45d1cf-6d4588757d8mr4617341a12.19.1798212771329;
        Fri, 25 Dec 2026 07:32:51 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm2938148a12.8.2026.12.25.07.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:32:50 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Jonas Gorski <jonas.gorski@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	netdev@vger.kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: bcm_sf2: enable assisted learning on the CPU port
Date: Fri, 25 Dec 2026 16:32:48 +0100
Message-ID: <20261225153248.982772-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAOiHx=mqK0O3POsw+Ku4LMmz4zLM8QcaQjbMc65Pw-VU7dBiUg@mail.gmail.com>
References: <CAOiHx=mqK0O3POsw+Ku4LMmz4zLM8QcaQjbMc65Pw-VU7dBiUg@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Since learning is controlled by common b53 code, shouldn't this be set
> globally/unconditionally by the common init code instead of requiring
> both b53 and bcm_sf2 to set it? AFAIU only one fix should be needed.

Yes, you are right. bcm_sf2 gets its dsa_switch from b53_switch_alloc()
too, so one line there covers both drivers, and bcm_sf2.c can stay as it
is.

Florian, you wanted to send the b53 part yourself. I can send a v2 that
sets the flag in b53_switch_alloc(), or you can take it from here,
whichever you prefer. I would drop your Reviewed-by from v2, because it
would be a different patch.

Kordian
