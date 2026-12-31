Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709990;
	b=01M1qf5xUFO7id80rBQ+SxLhB7vhIF31XdTmq0AIGTVz+lbqMk51Lg8xhXlkuFj+yD/c
	 EkD5zmlkR2hSfRVAypabGzZyuuMBJDd9PAmIGAZYqmQAv7yOOZPhYqCLefwoF5RhRT7Ks
	 snDhAZ2PsBCBXbl8WzlvDfC6AuNQ6k0OL7x4PVq2h1Mp6PYANDoGpLQo2rYnbmOUIhCis
	 fsQ5ssr0+ZDagfLiG5Kel21H6OUgs5thVZK1JvbIzVXqRmTuaEui578Di+0EshiHDnW2v
	 xbMb9L12yMe6umlDWqj1ewjAVa6gFuA9ZlPvbvpLt4m36enx/jsFJyQidgvvX4cTqiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RjNlundIqMMm3ZC+Wwhf7W/XCtl2tw7ZvTNdd8QwiHM=;
	b=EICFZb+NT0bpi+D1uwUGXg7Iof1bhNs9OqPI6L+377exzDZ8wOmxx2tzvb7aspSHPxKe
	 jm28hsL183gubtNcRRmnpHfmYxgQRH/86uqGfJ5CS4avzu/qklyc179bTR6BkxqdEQkgJ
	 pNr1sp+xbT4Tr+qJD4a8C3EfMrbLkOGVlif1TIfEIOoJ2S1Vr4t87Mj6DRQiDAVlzr9Qs
	 WP+Sk9/0AAeNiu5oE9zAKBi/N1EyPfc8c7ZXYDmnHTcPbwJYxEfGFzPq2IA6pCXPk6EDI
	 yh8ZuhAc2mNMHlSiH7hFe4N1JYYEOCS6COs+Sb5VGgOCqQF7iaa+tvFNh7rrrp2xUCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tH592sgN;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77346606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77346606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tH592sgN
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso4360565f8f.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709989; x=1799314789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RjNlundIqMMm3ZC+Wwhf7W/XCtl2tw7ZvTNdd8QwiHM=;
        b=tH592sgNS0rHzhxXn2YFeigQTf66bLcf2pbZdwpxzLU1m0uXb8TqEv/AZRpicwJb3O
         Hh+0VMGxETWCRZaLUtj2w6tbQ/Sjg3g0Zbgj2j9hLenkZZEHjG5A1p06hcjocQFucxmR
         sMWpa7lNfwyxdAio3guNAZ0ZJQSgnDG4P9hizmxKtEV393Uer6u+XooiViywBnpd2Az5
         Z/9RsLUa9+0One4wyqngN1Xan6BQdUzgN7cdIY2cp6XWDUU9iEMQCA5uPUtnA3Hgjb+s
         8Tr0RiZM6hR1vjVL+T8yV6L5681GPs//Sk/4yZ7bvQpwBbyK3RCNMxe1h2L+B4S4iw2v
         BQvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709989; x=1799314789;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RjNlundIqMMm3ZC+Wwhf7W/XCtl2tw7ZvTNdd8QwiHM=;
        b=CDITr3CQSEN17slRU2+M9PDFNdebyqmZ9EHnK4FWIbjB1zZkEyv9zK34esExXN+xn1
         Mq81CDeJS8QdONFoOiG1PB41sjcHg0G0nAZHGTPDOV7ebEvIhV2ZbC0LIFRZuyAe6gR8
         5gcUzkMu4PI2IRyBYhBCBPJQksMIn15mAk+jc2V9jBvSYyON8tDXfGtoqPox4ZpkRucm
         DDCsiqNYA7Ce7wSQ5/ZMvPaBajknesiPskKLUXxFBn22FjBdW7npiCYEWip+fkpLFZji
         dqUyK5zIw3kFswp4kD+8gEMdJ42flkyd76ZwRqi9nimaxv838G8rn4LL5fSYovTYwQZO
         YVVg==
X-Forwarded-Encrypted: i=1; AL+hErFZY0iLNcBJin3pasHEprxmoBdJlEgt+xUFuSBW3j0pndx0ZAYPdhPiFnoqilAGAvuGykazlC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWaHXvZhcylM9MoO34HgeKWZO0MKkMpytk3PdlAzlIRuxnbBeK
	cEIuSzG6IgbhUDqzWbgBQ6G6ppMm6bn6JlrA9EH1KW01NYpEcsTZJS2/
X-Gm-Gg: AZFdTZd26zat0izU50C75ShCoao9a/36fvO/WCkZes9cMrI8h+AaRicKHwgRNDYLNwr
	fNP7H7702E3k1txEb0Je83VenJEhoOPRymrWdIXt9u9y59is6uNgIk9sMx/DJnkhhbaccqgUYkN
	qN1RiofUDL/BrOfL6Rh9tn+4l06GV3etosMJH+BLwq3P3WZIJ9kxN553Gkw9vvwr8u9CDWrr1rr
	oou65A7tLNQaA1lRBYJN7tinETJeGkcSx4T2V20Ur7GjIGCk9tYKcEvaIDISiVhaSt1rMjufVEm
	5ayt1J3FeKnxhXkAhLv7wDAJTM5rm4gF4x7ng5Rza7HYATNRojbglNsArvB56dC4CyVYebgGvXy
	mTekNfbjPTe/Cl+dij2boaBQl3cgp0zeKF0D9uJLgek+s5ERJ6LFNmAuu3WP7XR/BpQWUq+XPgk
	a/ANi+jfDf0kzpvss88GG8siZ2xRPb0VKMM/oqL+cEqP67vuCccUlXDqDQ2A1eJ81ymeZ0yoR7B
	t4SvTARhXJ8dwL7HwCy9vSblD4zYX58sfpKoef75SlDgkZa7nbvV0gbGsc3a5IYMT8fZPldeOEc
	sLzJ+qc7s9jYXDIZ8zZtNDTnJvNTzZeGk8m5zB4fBaYACdj/
X-Received: by 2002:a05:600c:a087:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdcf895ad1mr480341905e9.8.1798709988723;
        Thu, 31 Dec 2026 01:39:48 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm925692685e9.5.2026.12.31.01.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:39:48 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH net v2 0/2] net/sched: cls_route: fix fastmap key and fromif lookup
Date: Thu, 31 Dec 2026 12:35:05 +0300
Message-ID: <20261231093729.297940-1-omermetekaya0@gmail.com>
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

Patch 1 stores fastmap entries under the realm that later lookups use.
Patch 2 fixes "fromif" filters, which are linked into one bucket but
searched in another and so rarely match.

Changes in v2:
- Patch 1: read dst->tclassid only once 
- New patch 2

  net/sched: cls_route: store fastmap entries under the full id
  net/sched: cls_route: look up fromif filters in the right bucket

