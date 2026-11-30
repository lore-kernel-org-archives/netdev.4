Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056976;
	b=EyY7jYZxXdR4/3UtxafDqQx6ynB9729yrSZHa7Ldnie4ObxHpGq67Racl0zPFKXOlU9R
	 2jTJocUpxOTz5kMObGFWnJjelWrWUGTTIE1BdsFMUZqrbma0T4xOEESnrYew6H4DiMh6S
	 K6cYaiQi3FZH4tJ2ks3T0IH5AfH8lTt+qZ8tTfR69C3RvEKiz+xIzsfHzgsD1NAWPP1xt
	 Iip5FQuvJldhYGdFdL3MVUZk90gTW5DoBliexEJrQ12nZFHzuLMt1MWLVf7qfgP5w1hyY
	 X3h8kTVDdCWXGni6upCiT17PHI6RT8nqZWCAAC8hONi896Pcz4aks4EVSqiAB4Pq8Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056976;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RLfSDJMtyBzFGWyx4kR9HNzYN/RvKIxucUmzPHzyGFE=;
	b=mIVAhggF2gEfbXp2Z7BdG9N5X3ksl+H1EXRIYBUOCrvrQwS5nnRDhwfOPfXQzmhaSxm+
	 tFaM3okZqFJ+LIiZBKs7b00rTgBfcqR8t028TG4/RBKhd93V/Mqu2byeThmc+cW6IKmtO
	 Us2wWcKZm4edtftdNh+U3zDvMLokvGBo9LI5lSRTyoxcxdMIwepAoC5GeMlbpsjqw+lfv
	 R5Yk5to5nLo4NGcWKLNrHmSaL/zI3aEsAv4XEWGE3ET0VoPDNvm15fyEGVyhmcxHlZCVU
	 d2A9z3sTFp6S699lffK8FRcddQBWqwfQlfINn+MB7uWVwrrRyKnd84BDBtbQ1K3GRXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="H20N/R8h";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FKfv03bw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B014606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B014606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H20N/R8h;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FKfv03bw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796056976;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RLfSDJMtyBzFGWyx4kR9HNzYN/RvKIxucUmzPHzyGFE=;
	b=H20N/R8hVEeUKw/ZhfRCkS62BYPJrY4Ca5khnlDLk1YnCSKG/yoOOy1J5B/MZuejq/qmpC
	XxNrftPua0ITjE6Ytm5Qmk5oQvYJE9zFCUVBunEx2WyFRsq3zEV46peeKqYyYXe1nhR4jK
	Sz4GA9LPwd9cYt+bgKZm2/7k5ES2ZmU=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-294-HuY_4SHWM2aD1QwPPg_G_w-1; Mon, 30 Nov 2026 16:42:53 +0000
X-MC-Unique: HuY_4SHWM2aD1QwPPg_G_w-1
X-Mimecast-MFC-AGG-ID: HuY_4SHWM2aD1QwPPg_G_w_1796056972
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb8da397aaso71254325e9.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796056972; x=1796661772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RLfSDJMtyBzFGWyx4kR9HNzYN/RvKIxucUmzPHzyGFE=;
        b=FKfv03bwjjJW5U2Uphgbtt/bFFRXac7RinHMXvbze/B9PqIb2ab8GNiuoGb/M7C1fI
         ib087kk0Zm5Vy7353zXtYPBn39Ie5b0A9yDCsTQM/UoKcnEQFM9CFBWraIueeKIlzWOi
         TwTC1IYaoV5FzzK4sgCy3HcmcPsRIOIACXGmngA+65jfhuPmEFF8YEmD2ZuZqhqnYmDw
         6+cNuude6m8T9X55V4sd9vfME9mYoZGb2M3HRI9kcx7XbSPFcb6JkKn4bemv4gT75tSv
         b8VKk8QEQ6KjTkwmv63iZXSaGT9L+4cpfGmWVjfASCnnUmKnAfTi2DdlproRQhTUFFlg
         3IDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056972; x=1796661772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLfSDJMtyBzFGWyx4kR9HNzYN/RvKIxucUmzPHzyGFE=;
        b=SVlSxGxOwXaRr0z+UfB6NakgJCNiJnWF8qd/uDVKWqWwQJdfcIwoemGzqjVgatOj5a
         1ikvc10F7tc2s1mUjAZPtWSLHa7SRIhw5TJxtRZUu2KNKymeHcY4CPGa3j3uhnABNDYI
         YEHZrgKf2mI9h+DGYeS9nc3fFQqCUkECN4LQQpyrgj1VGwcpFd/LNHzQwk5H0FZH3LhR
         Tvt6RaBDYdoF25QlUttbJ3D2caYluElgIlABpvEjzjHL0wQ3wOp222mQN7XA5+zJEU4k
         gZuy7EziMuhGoBD8ZOmwMoa6GTZV4YvJJI61lBRLmgCw/WJPhK4y0SAVzuaLteevWJ9N
         VJWw==
X-Forwarded-Encrypted: i=1; AL+hErHJLSeCaiB74OlTWGaignnAOoRU93Yq12wZfOf+xvdowpZHjRrODlyo+n6pccvN8vtwfYe/Xbg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CEV0pqo2iVt6eLEmATieEHp6qSsMXbE6e/R1MBBTQDK57ZNKZ
	Pr7yOOSAW8AeQYoBseUYbgSccNEvW1tXoDQGTi++lx9nQfdQxcr1gOVJsy1HNupyoaxIxPgEatI
	oU2xV73LpFpEwXwzVj1iqPCUqmpGlz4E45dJJMAmmw9arAJlmCI+SgWTtQg==
X-Gm-Gg: AZFdTZcahxrhzmQYiXvbvf/80x6hRxbTsduz+iASbDrSstwi8o2DJHLcvPYffnK6I/m
	hhysi12IPIpZSy93bms5SOyLHQh4P8u+qjza91Qtfdwy5+7aHLG1XRPLcDKb7yXUg9psDMjzoZL
	4ZytVKkJiAXnltgXtachFfBSrQm+p318E8HZ/F1gsvHewujuPgcuvrhNk47rY6Xwc+ScpM6ubKV
	POhCHV8Rv+NX9IWx/2OA1JwP4xjNC+bQf08et4P4QS7ucaQ7oD/xFT4mZVke4AIUPoq/MglT3cG
	t39IH4v4mEtycma3ZGpVK0l19uRyym4yPLpfcQLqMCS5O4KK8NhAFamg2kw2wl6kPiexr8UpxrA
	5rujR5i2Wu+RkXo2ghda4BNtvdBCvc85zUAexVkUYy0oQFp/3SG8QggjzEqBUltISE/0aLLhiki
	um+HUTvZLacfAPAJpTqPpGZW0/2eL9qM9lOd2DW5FDM1kT
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr682913445e9.11.1796056971631;
        Mon, 30 Nov 2026 08:42:51 -0800 (PST)
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr682913005e9.11.1796056971179;
        Mon, 30 Nov 2026 08:42:51 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm778824855e9.0.2026.11.30.08.42.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 08:42:50 -0800 (PST)
Message-ID: <31b55f18-483f-4bc1-a4cf-a4294bc646d0@redhat.com>
Date: Mon, 30 Nov 2026 17:42:49 +0100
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
Subject: Re: [PATCH net-next v3] net: mdio: handle broken-turn-around for
 non-PHY MDIO devices
To: netdev-bot+sashiko@kernel.org, bage@debian.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, linux@armlinux.org.uk,
 olteanv@gmail.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261121193655.225520-1-bage@debian.org>
 <179561837388.3135.1742234801401474384@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179561837388.3135.1742234801401474384@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/25/26 15:52, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] Regression on the auto-scan path for PHY nodes that have no
>    `reg` property.

AFACIS this does not impact any in tree devices.

> - [Medium] Regression for PHYs registered through the exported helper
>    of_mdiobus_phy_device_register() /…

This looks like a real regression that we should avoid, or at least
explicitly mention in the commit message.

/P

