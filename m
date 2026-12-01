Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109374;
	b=PLRkG19ZqXOLY35TansSuBhXgzgXtkqnMS2zrDETFdAMXbLYPCH1jzvxx2pLmtZ7SKwg
	 3MHZfAzmvkNR7Hb4SAp7YP7gfh7er4RKoNrVqTmPlCJs8Q+mKdCqvYV0TKndnHwEJHgnr
	 8uXdAfHPX7IsmsrFqQfYksLzvIjF63j/VWN39b91ucAwTNrcpLN5zQ0KppgnXr6ZvED/j
	 o3gzlswNDCknrSnfFXR6m+vYO1JW7gcxzsdSd0Mk0Kt+axzZ496J1RrxtIV67Z6RfYHzJ
	 mo/7OpH+z6UyXRPjvcjjygr+7jM5OnpXqFLOWEYR4JTfLQsrpvPwLNX7Hbzhm6YSP+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nu6KyfgRoJbfPhejdKDYVFE1rytq3/qsVbcDolO2Lsg=;
	b=q68UxGhlycAp8wFEoz3x1+H0lTfMg8cZA9tqXvDymOkI3B1lkU576X9sCJ3o7/jx95jc
	 SszmuueLiloH3sLcKnGDYMvVA2zko4OvLuOlQ5XnFpMkPBB57shlTKzkaORoNCy5XHOGd
	 N1xg33iK43DyDDLsI0u8FBnb5T4EP4USQSqOKKZjlCTkfGL9LL1iWcqmEscanSpKUxW+4
	 snyY7yzbW7N+lCeaVfBpy6qGHjJPzlvs5NWFNSvDUHFRoX9YATYJRJceiuG1vjJ6Plr+Y
	 kBHCllTOWoq/1wKC8G4LSFWXHsfC2k4h+f6cyWtl3BssViBsHifs0ZtwyzkOp7bLRLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlnUWmz4;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9585F606A691
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9585F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlnUWmz4
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c50686daf9cso161956066b.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109372; x=1796714172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu6KyfgRoJbfPhejdKDYVFE1rytq3/qsVbcDolO2Lsg=;
        b=wlnUWmz48yNi6CX9g8kUblkkfPak4hcasgEG3r5ZSfh+/ewu4PsBD0R0wjSs0/VIoa
         8vpomULVoLjjcjlo6b3RdCxHJUvN2GKtfWwclq1VZfzxa0IaNkijbrJR7hRXW2y1+JkJ
         G4KhM14j8vmVYJ13lmWjsj+jamLWighlkOrOzvyNwk5p2u1SN49yKRB1wdne+rf3oBsY
         KctLxrJ5mklynJen5lInOqAvs4RJZLXRFNvL7wtdSDeCqVW3dA0SKF75A7w3V+q4p0Gj
         W9+KvI3Xiu5cNrh9b9zw331fPs4oB4zRkYPAr6sjNhNQK+as9NqvMFmRLHWBj0/WDxjw
         I30Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109372; x=1796714172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nu6KyfgRoJbfPhejdKDYVFE1rytq3/qsVbcDolO2Lsg=;
        b=LApdFQ5pfB5yB1BSCSI5VNfX7hv7GbrLJ55DJAsuw+tGNB8oepazLvoDzQvGTkOMZw
         6eA3z5aDvPn8ED3iMfH+4RXftHqy6EzhiuxJZ1RAyBvk0voC4VsPfvZ3pvgrgp3HnbVN
         2B8AiFWg9+HlwDFrVESdGjLXkD+pWfY735pHGY2lUDE6Zt7VmyfDiVzh7YpCH/KuOzwk
         rEtdVYrloTJpFQP6reijapurPVdJZcaSxIWWtkxAG+dHsWHlKKk9Kq6JLCk7/z8GmpmS
         ucQVYUYzGdGkUztLqiCzTiHiB0OI6SePcARVXI60soXnCls8t+Nt18XH3PUHJ6AHiHtt
         mxUQ==
X-Forwarded-Encrypted: i=1; AL+hErHbAwtQ0hVzGmIYBoVFG1iX/HmbHN3Elb0cg53bV1QNn1iFQ/jbb8iLqBi14vgYnwh8eOaHZMQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7G6RiGDH/7whn8Uxxhf59fpAcbrFv/Yf4IOSlu8ZLcbvPakxw
	BprP/vVKI5QRnpf4cT8cebmnyoU70U5hDPS3u7I9I7BXXAdZd1hDs548
X-Gm-Gg: AZFdTZd4rWCT552brtWDLwJkTt7TFjD24kYYdUsKL4aQBybFHb7nTAyaP9x2nRHYfj1
	UBFjtHFCjjZ161BRTeCdyZ9Asw2UyA62PGsd1yHN8ykliWEuSD23k3ukStnHvu17Rnv0Nink3mf
	x11KYas9DftMkCyV6u70/iSh49yswm36ucJudLZrbB6TXs+VM6rWqJf1jn8PsVaIs/bl7oG3TGH
	fx3nYdxw7A7YGHa8KX/ASTNywQ3vcLiz0rvYEe94PoFwOI/0LLFzDVaa2ylM+9KW7mQZk/HdvL0
	puVW9aAjTfwSPvz1rYfFaiOar3EXa8lmxSbbc1ZYDab1sO6SRX6hw6xizfU+NRssuMCHZZpQxTm
	FzM78cI+20yaBSDqKC08/QNcTm32Ag4TA0B51fNh54pJ+BUiEHP55k6xocgklLKszv5Qw+40O6m
	UfWVaL4YVlkISDiYA4BE8ES4TpcyYNeN1t5r+nd7IyNnkk07O00rTqxG9dhx88SGWhQBOQHULOE
	pGoYAj+ckMaq9BmmBcsD1OEehQ5prJJql/2VNEXKo92bWU48nEK/OWtAJxVbG6UE+vXwhPXWsQR
	KR0dKmwqDT1A2hNlpMZ5sIOBGhK8AqQCeFxIhlp1zduPvTjN3R/bIb7TWtGP3Uj5lgVNw3Z8vA=
	=
X-Received: by 2002:a17:906:ad93:b0:c41:8e21:4d62 with SMTP id a640c23a62f3a-c513a4391ffmr2495745566b.1.1796109371847;
        Mon, 30 Nov 2026 23:16:11 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b030ed9sm1248376466b.86.2026.11.30.23.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:16:11 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: willemb@google.com,
	tianyi@cloudflare.com
Cc: hangbin.liu@linux.dev,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	emmaonana18@gmail.com
Subject: Re: [PATCH net-next v7 0/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:16:02 +0100
Message-ID: <20261201071602.7924-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.18c9c8b6e72e4@google.com>
References: <willemb.18c9c8b6e72e4@google.com>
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

On Sun, 29 Nov 2026 09:42:56 -0500 Willem de Bruijn wrote:
> This no longer applies cleanly to current net-next due to recent
> changes in tools/testing/selftests/net/veth.sh; please rebase and
> resend while retaining the existing Reviewed-by and Tested-by tags.

Done in v8.
https://lore.kernel.org/all/20261201071206.7311-1-emmaonana18@gmail.com/

Thanks,
Omokefe
