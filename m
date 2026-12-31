Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703250;
	b=h7dtmf0QzjbYCmjq7id98EyKT0XZuVelXk166P7Pgw/AzXibMskjoxib/BIbXnZ5RbF9
	 EI3dXpeIyzz3OUCKS21gTgMroA/0fybyDRMuMqBH1lvd7G2LJgn+LX14taLTrZwZI7GAS
	 q6vF+OZpBy+VbBohYRHAF7tOLq7jRPS0zeVV3m8HEPNqWPyCSI1MCYTcGCPqk8wM7I0kd
	 Ezc4lS400Mhjpqsrnf0l/fQvUoJ0LeqcX6SVpYnRHNv/vIYRb3dWiETP/q4J68fRATg0y
	 pgeNtCeZh/FflqifEAoXYm53kkBfj17wnuanYiWT0OXNPAPkHl0qIQ568u8ZdUYqfBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+S5Re7WKG5mAWcvY6Xgs1lfctOIPbuPol7WZUuPz4rw=;
	b=qWj5XkVfY1jOudKuHXEfZImSwMXkz5J4yry2yuP8hu22/xi3C0cCJ/0zLYw7Hl0uCRnw
	 CFil5FM5xLPLU0um047zWMp6OnGp3uKQnjLr9XUL+c25KBAjDhbZ3VYyvrdH5NpZHPf8B
	 S73E82oqB6/+mAwz6mvD0q1kCk6pdrkXGGFSncBk6KGG4UziLa/lqKS2d6qIPfy+hGFuG
	 cj79TARHC7Sc/9g22mKB+e8trG6kKGxcGsTgaWQd9KOiSSwWn8INoA8a9sB3GWNfzd5nu
	 HYX02nO4iRM2QqtZNTvwp6vf2VUFlTHPHf27vcRMBoWVBA12oOhvPmbCq5bEH8dZ2KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9g2tW+k;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3BC606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E3BC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9g2tW+k
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf1681so10556354c88.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703249; x=1799308049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+S5Re7WKG5mAWcvY6Xgs1lfctOIPbuPol7WZUuPz4rw=;
        b=o9g2tW+kI0gIjOt4bJDM1qXx/d6+C2hJFJhPfe3gatgiiRuTC73uskVe9aUwQsIfEe
         Gahmf9vPfoUUUES0UPyuj+jitZXhdhB0pCVjNggF5fDDxpvFlbSY4QlSxfxkGrgIlYZy
         HoHfXqr7clSgOyeZ624QFcUZ0jvv6Evgjr32eBVO9dgfeIXLHdMlixqTFWpjF7q6IVuu
         Jw836ILe8WEjnd6xXTWG9ZjPJJZmhGqXi5j4CqGX6C3BnCE9DV/KOgckPRVLFZYxpBb2
         lw9f370myVDO/7dg8A+s/GvbJB/phN37CfOlvtlMWQDV1An93aJXB+nQ1JZgWGkdMP16
         6KRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703249; x=1799308049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+S5Re7WKG5mAWcvY6Xgs1lfctOIPbuPol7WZUuPz4rw=;
        b=AVLh1zRrgrkyy3wINeq38HOxXFp/pK69naUZdmhZZX/4Nqw4ChIM8jE26bHAFLoa9F
         2dJJbNo70HSWVE7P1CxGv0ECOl13JgzgWx33+grfdbcr/3mE/DzKsd36pCg8td4zvELk
         o3pIqF6ayRn2nsqQtbwweWWZhq4lLyP9L/ige+zg4+0OlF5/rMEL6smf3bJGmOArNJ5/
         P5QZcPxKufCwO/nRrJyr8debkiKXXLbzhRJiec48oRqGekKcbqj+RIwgXJy/cFkoaIhz
         5vDUkp7e/rmPUmoATvPxJODdgPsL+OMaowwuX5aLcJorfITHPfL18JpnSBCay/9QTblU
         BDbw==
X-Forwarded-Encrypted: i=1; AL+hErE5WkaqwuE1pGONn5LtpybgnjNBpAYVnz4I3QvdqsJjc9e6QuPuGyv3TMwyebaJ4sK5u7Yn5Es=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJQUfrQhAKQR/CBwFcrU0gR4U/1oDP/tHUbAbDqFrSY07beS1e
	KZXBgDWlyrG84TbqyVg9eH+mAXj3jyVzo+KMl7g93vbajW98xCcU5UQ=
X-Gm-Gg: AZFdTZcEiwZp7BPwJivJnGUk5Twjx/lv9ZKQV8d5lX8x9LQQAaHgxwpWv53d7wPZPng
	5yVunGsgLk9qCanUVRNl5jXkRHO+VIgYjiuN+wNJZLddZXJF1VG2J0h4KzqnYNriIXccDu8MTCs
	rkGfHzcw2FTpevP72W4CeWly1M3rsbX+9IZhnjtha+CHVT6GVse37c0/pVXAKe9N/SsQEMshA2G
	ve8UormW0w1GhCPUoxROTQs7GV4U59RFLGX+ti075Kz9PvlBstlEOIBnW85Ceq6YghfUmJbXmRO
	HjYDX5L396zzmeEPHqHJ5ug0eswMP9xchkVBxgMHt6ZDIw6hefELKnj2Il01d5SSzKIkBK72w/a
	ntR8xM5MnYLS9f8d/MXuIOBufDvHq3+prgrr+QXvqGa/bmyNQmmXmIrNGCo+9fG69Mp0JZn2Kap
	pLiu/fHOHrVeFdIXRc5pWdHFZ0eL18UMO7WIiFg4PfPLY+V7+/PrY/0CBZc7asQMsKZVeBdcjL3
	CuqUqJFSvcCzZ9K4KT3nQx+S+xbRQ446QDaDQH0UTbi2kohNXVU6oqa3xUjDb/vtKOb/R5MsEPl
	kJ8fnsm7m7JgQvMUfPsMe/AW8pqdEpSbkV2D2vugGBaMWTQIQaLhpd6z6vAJg//UOJ0VXqr5/Sm
	QsZigHC6pRc3x
X-Received: by 2002:a05:7022:b151:20b0:1c3:439b:ba4d with SMTP id a92af1059eb24-1c9ba353ee7mr27079456c88.30.1798703249021;
        Wed, 30 Dec 2026 23:47:29 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm105249297c88.1.2026.12.30.23.47.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:47:28 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec] xfrm: limit recursion in esp4_gso_segment() and esp6_gso_segment()
Date: Thu, 31 Dec 2026 16:47:21 +0900
Message-ID: <20261231074722.2740603-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179853211868.2435140.3532076876822866228@kernel.org>
References: <179853211868.2435140.3532076876822866228@kernel.org>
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

> Can a single nested ESP header still crash the kernel with this check in
> place?

Yes. I built it and one nested header still hits the BUG() in __skb_pull()
with this patch applied. The IPv6 extension header case from the end of the
review crashes as well, without any nested ESP header.

v2 rejects any second ESP header instead of limiting the depth, so ESP no
longer uses the shared recursion counter, and the SPI is only compared for
the header added by the xfrm output path. A second patch adds the length
check before the pull in both BEET handlers.

pw-bot: cr
