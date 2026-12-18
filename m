Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564418;
	b=C0Wq1xi9dczj/ku5zlBzFG2zOjtKBc/uNxTwAWg7WdyZd/7PPqOHnYGXrqT9bEGsYWyh
	 ot/Sg+3048FfxvGsXW5gIV5r5T7Qs7zEkrsvajl6QkfmbsjRpoIPo7N3bnWKKdbo346Mz
	 g75xmhj3Xmbd46Gq2zrU9aR/cVaY3Xl+awxR5KggKAvYRWK1mX8OukQhnOsyIeNhIXST0
	 Jg2tmE+kroWltNSiCBfvWxB3Vk79u1rcrl7QOajKxBAXu0M1ww/GCEjaT8JH0EiATek4r
	 qs3ItH+uKs1nPYjzKeL1E4FKqN936pZsfc0tmEET693aZEPRiw0XfjuGqqzAwq59PeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wQ/QWwYsQNcyCpSbLDr6Z7pdGNHS386k6ZFlqy87kkY=;
	b=3dMsGQNvZ81O0oG7VWy8s8VNlCDOauGYVAZ0N4ckAS4HaMDBpSVcOMtLzsmIg5HPM+it
	 WYhm/CmSYTEMGjN75QI/9wwChF+XZ/E/jaKuQ7/PpfLTjjMi+n2rASWm+hSN2txFGpOSl
	 7EtU2TdPKUMVWADBwQ5COOc0iFh5yCSJXGstEEirXMER02ZU3jQz7usxoucNS3nRjSKGd
	 TLPbl7weFRVmRZTU/3EjTGqlspUKyDVB0W/a+mMzsLnhSc8OWqc88GAZ51cAN7wnN2qSM
	 2SaEszwUYetnUEeJRU075IUMyIUBk7GmSsaW0jMZbLoQnFT4c8UDdU8zUpkVYH0qoyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rUrYQ8/S";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4906B606A32C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4906B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUrYQ8/S
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so2965273eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564417; x=1798169217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQ/QWwYsQNcyCpSbLDr6Z7pdGNHS386k6ZFlqy87kkY=;
        b=rUrYQ8/SoTJj7E0nA8Uuc2iGdalYEfZTviPmV3gR8F6VLQgYwfx228kjvo9Nnh03jf
         xIZ4QSE9fw4dYlrhU0tDNZaLDvx/jY0NBw/IlNK7RuZXgXSI0HMIyIUwNSixAGU7gy0B
         MEIMF7hN4tOFF+ou0xThSSX2Kq34wPY9oNGnWzSbDtTX+vRoBoJidteCs/efAuf3AwgQ
         DZ+7kZFEvpGs5YbJeUvcvz6xXwBaWMYNnVGT4Sq7pTuFn+T87xEf4QneiFC3YblNj6Ky
         OOttGYqxjjhcCgUcq7gaRYRs2HhEckuWTiiWxSIJ7GpWshG+QYYbuar9UEVk3yPXcsEt
         192w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564417; x=1798169217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wQ/QWwYsQNcyCpSbLDr6Z7pdGNHS386k6ZFlqy87kkY=;
        b=v2ZUEFT9mjrbHFIWVlFfRmkxskbt4rOUn3UuEXqKfDYWAyXQ9oKoutnGSZAr71gf5D
         FvAIqTj+4vRq1Bccm9SWvlkMQVgkja7l+HLQemtHRDx9xcfHbH4HRwe7M2YdAaUbbJ+s
         1VX1Do1xa0ahuqXC/BX9qZl+UZW1bVEQoiSvZI+NPqBbWKxz4Boxg2B1qImzDOG+ieCd
         CKQkEhxoppGm/mjWh1KfWwM1qAauFWWA27VpwWn8yiEMPrdjy1qTmzNvz9Ztaqol4oqr
         i5MOI7e3nCE6VIFF4rZ/9NaJCTANc4syU6oeCzWOC6AIo+9N5z9xRxNATt0vBHmrJBHZ
         noqA==
X-Gm-Message-State: AB4q+uEAtvAjxCiEvBI2OhNpLBq8bRgQ20QRo4guLLqXFU2tOjBQIh77
	Ck4IAS4IKWIztNmCMF1Oi16NGbKhzCEISS3pi12ZzuXrU30Z1jhPXG4xiQYNRNyr5zQV1Cz1
X-Gm-Gg: AZFdTZftAUsWkyu6TVDrhF2GTszrinS5iV5AHvADblyyXrwpYBYa7ycY5h94jOTdEyo
	nnQsxk8cl1QKVyjGfwjRV9FgVfoYY3o+1Is+jtgDaRcK0vzrPUcxhH333ygzlSs7Go+uQgLKg1B
	PEDVUzxlRipR9faZ06ijkFmNdOg8HdTi6hxH8tBWuZCybtvwHOHQwZ5QyOIX9C08YRkAcZ4Xl6T
	pUTyccxaMw7cMHefoY1aQsrAREYCzFO6ioCYfgijmwwkW8XfJXfK9LACeCohHImmLMC3JMhHXQP
	cnBzOvLisGqVJj3n54oDMT+GAFq/mgCWcCSy3l2yLtzhWd3eWecqt8kwEnx5+m/Ruz0zU406pHv
	daBiNCde1h5d0vK3v29dmY4hDG3vDAwz0g1H2ULpa3pHfWunOZuIo/QfpTTMRera4MeGLyclix6
	1P/+7B26lQR4MHVXgbSoyU67A5RIlxn7Pg0pN5EBrAvW6XgVJw9Rv3T1oqlyGAmLHWbxxFaYtof
	YQgeeua8OKe2/2/Z8pEMYgezSHMXnGHrEp/ySuYQy00l1PY2iZHFyFiJwNcg94aPSPW7vORzla4
	6MXqoCFLqiEki13EGs/cYAUchXZfLWGjqc0nDk+dwmsQfDUG0uCa5HZ8jyzRAlIN32ctsuG7egA
	nN0L/iI593V3xGhLSKIUg0DudeMJV8+gdbhzj8vGAeQ==
X-Received: by 2002:a05:7300:8c15:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38a725b3181mr5708676eec.15.1797564417106;
        Thu, 17 Dec 2026 19:26:57 -0800 (PST)
Received: from cmgs-mbp14.turtle-clownfish.ts.net ([116.88.205.165])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm26457496eec.1.2026.12.17.19.26.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 19:26:56 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v7 RESEND 1/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Fri, 18 Dec 2026 11:26:48 +0800
Message-ID: <20261218032648.20898-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179746740112.3147.16220717317684077024@kernel.org>
References: <20261213152746.1354-2-ilskdw@gmail.com> <179746740112.3147.16220717317684077024@kernel.org>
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

> [Severity: Medium]
> This moves the netdev_info() call under vxlan->hash_lock.

Right, the message does not need the lock. v8 copies the old remote
address under the lock and prints after spin_unlock(), as before this
series.

> [Severity: Medium]
> Can a transmit that races with this move still cache a route for the
> previous remote?

Yes, the same window as answered for v2 through v7:

https://lore.kernel.org/netdev/20261127184010.74433-1-ilskdw@gmail.com/

vxlan_fdb_replace() has it too. Closing it needs a different
invalidation scheme, which I would rather propose separately for
net-next.

pw-bot: cr
