Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811485;
	b=R8+/OJzFYZcWb81xdekXPJmp/0yJHVoBkx4xfc43Ark1F2hXyOaYiT8qvIzO0YlKfApa
	 7boGmxilz7LOuWIBiJdsN2zOCibfeOLdBZbr+0ICNwkJfUJUgJd0PHOCz6PLKrgChl+z1
	 d0bbubUm24gY+aCbFDvQu+1T4LIs0NID+y9Ujnnfic7W/TTvycHVUgUoU6M0NoOACF2Ts
	 v4/iHiIP/zG3xBL3ODXfGHFVnT/gc+y3W5ZR2/tvqNBKu0rpS/vR1wdWhaz2mQvde7Qd0
	 2VcleuqIHzpaiHDqmwBRAyWPvk37OBbqT4iAN1Ko2qjwXvxRwP6y9CDPCFh5QeEfAYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Kg2QebM4PPxmZCQeBBhKLoIrAQT4yL+aOwCe+1tRos=;
	b=TOrGxuMnnoTzpn0d93wH260vQRe0tfZBQMqSTp6GbqI1JKILms3x6hzZHRu2hYIyHz5M
	 sHB80lum3mnhKSdbNhcexrSKJ/D0ViBTFKnSuP1pmrUSocKssRtuLfZZTUQz5NERhANRM
	 QPnH+vS8PpXHGPxxZNW+/Ak9ozLm1b93cA0cACko5tL3FGi5btILm6L6+AD+34ZgoNDpN
	 YpN6UnP0PUVWuM5JB5iXpYsQ5hNSeSuXLxrH8gD2e49Q/k0UwtcWMQoKfOsEldbq4NOTt
	 y8wtiOMmeIxfid7tjfA2qvAemBkw+8HyQfOQ09t/uxGV0Uvu7zuaVZ0lhjFMIRA/DYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1wrEyLm;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFB1606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 13:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1wrEyLm
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so8949075e9.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 05:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811484; x=1799416284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Kg2QebM4PPxmZCQeBBhKLoIrAQT4yL+aOwCe+1tRos=;
        b=g1wrEyLmIbVD3ZCntH/aVyVssGjyOlweSVOUQxcQa3kO6L8HAxCIW1RCKh/BcZ2XEj
         8LFxqr0KSm3g/7H16UlAWrf3rAy743LfDTjN1QCisBabODPTpj6Nwax65yctsgp5dXzt
         9cJ4IzlOFkeyoKF5tbD6gViaWjJWqnGNjRfU7f5C/CHSxQg3sxE0SL4Zz6HO+x28ChsF
         loBBJwkj2PjZsL8u/1yHxrLMvsejXc7DFy4CES0+YWBqWbTTPlU69gDwr3CZ7XNiyXKA
         h0Uxcofoi+fCfJg7RbN5G4P+J2JKPVkDt55/VpArK6NuizD/7CsaSovcjdbKeAZsorEi
         GyAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811484; x=1799416284;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Kg2QebM4PPxmZCQeBBhKLoIrAQT4yL+aOwCe+1tRos=;
        b=J8u5gzz1KKv5nk3ofw2gYdhMlRXoJWokXu5fJfY0fshMHHb6TG5OiQHVEcpulATqWS
         Jd6ttjm6VfK4GY6fSypE7ahoJn9o+mtUeHvEhLoAL9Z/zUda/eVabSXPMwVv5mBro4s2
         2UV2rRidgiIa3NWZZRzhQEblwEAI8BI861VMApCSehNRpYEDDDA8E8xJgXSW+zrU+gm9
         hVpWccdufCZyA4GF4MkAJLgXl+VLB0KatEycPmzLcDuphLENawik5astpfsS/ulzwqNz
         SBhRZGpHV144yQNb4DR5zzWDqzNb9oKeumYMsymle/DvMf9U2cx71l+1xPC9Smw6wZml
         Ox/A==
X-Forwarded-Encrypted: i=1; AL+hErG8dSfHYzfJsYFOXogCiCyup3x0U+BLWukHzeroyQC8EeHCyjNY/TBs5l6E7Qa8pc6+1XKuw0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZpayHHrMlh27AqyAXFnEauo7BHYrlRouV4kPf8PbuXDj/9Ovb
	FQY7bLKCoqlxe70W70DXJC1m8AeWrkqoFjTq5Uy7EtmxwZo2bgp9zkUw
X-Gm-Gg: AZFdTZepqEf1m9LoG0s0aklUrW6syH+/+DcaYgqwRLjXQsDW5yuEJDJ6gF/PX+4OPiz
	R4rJ/oierEeyABC5TG+dMYUNJqC1zRrhqW9frG7aAVDvYSc7E44AFakxfEQ4uGKWWKV/KYUe8A5
	PfhxZ0Cl5gi0cpEyZoN/U/zrPEbHZia69yqkTlI43xjr2dNsm9uzSKbude8IWkB1pFzgzE9UXlz
	6y/q5HgiX2nnQ+/T4O4/IcoosdHfus+GomGw4PHVvDAUufgEmBKT4VqTBlkhtm+RZamKUF8Vlq8
	EyWGMYHhc8f17ebHTffKbcDqZ6FvCIHUeo4HFvovAWzUzW7wrKw13U1pstnDrleP8GOD2yedGWW
	yV2KsxrG0EosON+0RhskKPtUOiX6K4bomgpTM5MZqD5guDPH5D2/bm9Fn69W0ipCgw71P45aBQE
	DO/DnKpwYavzQQHdhdxwnK1ARvOhhvbkgXAeFASBPmkyhsdbvGhRaXbtbGzyK3wq2pZnsqMU7Os
	V1Pd/cmbNd9X1/ungecwlJr7BxvMPDChjm0Xh7VuqFqejXIJ9TITyx13tcn9fOcZzz4chyDVoiq
	XC5uLUBneqOuJD0IuUi++Ty506uBBQnu+zJw4hv9O0yBgbD0
X-Received: by 2002:a05:600c:1390:b0:4bd:d632:42bc with SMTP id 5b1f17b1804b1-4bdd63245cemr475133965e9.17.1798811483648;
        Fri, 01 Jan 2027 05:51:23 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1053155135e9.9.2027.01.01.05.51.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:51:23 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net 0/2] net: clear stale skb metadata after XDP
Date: Fri,  1 Jan 2027 16:44:20 +0300
Message-ID: <20270101135056.525311-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

An skb that already carries XDP metadata keeps the old length when an XDP
program moves the head or drops the metadata, because the length is only
set if there is metadata. tc programs and GRO then read unrelated headroom.
Fix native XDP on veth and generic XDP.

  veth: clear stale skb metadata after native XDP
  net: clear stale skb metadata after generic XDP

