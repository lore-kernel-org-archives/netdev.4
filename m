Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240214;
	b=uSJ72G/WiSCFzTM1SywmUZ8gNvpz4ayaIKUiUj6uEdMKaSmF/A8rKxURlzxsjjg7TtmY
	 7okDecqpsfWE7cNqYSjwD6BHSl0/Qnu5mvP26LENLVVMmI7MPjVYmh261qspvtFVJMGFa
	 gxKuM8kvWYQFAIRHWODk6yf8OuU6Cfs6rQpcDa61LkuVoMp3KpAdCFqJIc8jDaVn/XpY8
	 YotMdVWtZGJiDyWd8j6FwP9JVyCNQ6lMoprZP3yZAoCVAE0hISeSX/OV0xV7zMtsxPm/j
	 g0yyHHPbl93I/CurifAYef+7JZL3r+u/cQWOOd3+dX1VZzbp6v/ZS+5TkTXk3EjNDcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cGVVAFJaJT0zqcPDczutY1FqV2UNkNZNB5NAc8Fsi38=;
	b=3R+oMOIqHQck11b7cw9iF7xx1Q4W9ZOrufymbBhXFdYQRWvHcLQ2tKheemfmY0PNeov8
	 fzZDL03fkF0wReR+h7URnRxN5Hwai+1VnSABpo3RU+W7+7IS8YpruwfGJEjaPZvmh82U9
	 2JiyxN8NZFoiiMAEUKY5jEIS928x7BiahZt8MpwAobMCbwW5R3gdw6BWTEd4dGw6Ae830
	 NMNYSm6wLmcRh+pWLYO86J1eXQHGmn0JayV3K982/imWNt8FT0HA8pwo4+yJAf/gTSDDb
	 QNGPVJ0MDzyglBWRTNJvXjLD9aekXDDPq8EOABGJwA6y40getjNHbVKECB3fCoSKhRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jmxudzmY;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BF6606A336
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 19:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BF6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jmxudzmY
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c55ba309c2so15519736b6e.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 11:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796240213; x=1796845013; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGVVAFJaJT0zqcPDczutY1FqV2UNkNZNB5NAc8Fsi38=;
        b=jmxudzmYwFs0U2I8UcNxzqIl43fGURjm9lt4yuFGVnc3UVG09RKAnE0piDdwJqRCUF
         yu5hKijAgDGbiSLL5KtogKgQWK2X9q7FQ5ozYG6DcwhQCJTE1uyKoHYaDgG/atGfKv+g
         +9/fy3kMmurG6+6g5yPRmhzwrTDSg25uAN10Cjc5yJDeaz/yDrA5W7jvTvCD6ZsWeTUN
         2oP6F0TIFL0T7g3D2//WSw/FPPhm5dTGRq4lWCikI+EwQoeSTKTUykx2MRcn1S3j2l3H
         eeyksTolLdCY1txz6GAcJo/5PMP0oYywhpOUNOAsVId7lRv45epg7b2D6VnHduSKUMgc
         iaRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240213; x=1796845013;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cGVVAFJaJT0zqcPDczutY1FqV2UNkNZNB5NAc8Fsi38=;
        b=G/tlAVBTXlH+yjrIJGfGD0IkJN1NuS9pi7C+/snEkssA7Wt1LhrBofrCN6EOFeIoOt
         4ByAH8QiieHiqhETT9HGxobhr0oB5CB7FvHui8yJwnoT5RpZi1TQ+8AIXhWg1zk3Sv8Y
         /hfjIXWnLQBeuKX2SacgqOlJmhkhKJ1GyNQApg8CQ/xjaEriwIcezJVV4iMxhArE9Nx1
         OT3iae9o7W6YGjjXAhxNnDh4ptxKon9MZvpFji3pW/ioXRDENLxveo75/g7Oy2B2/X6B
         B5YuhoQ1dZGzIYkxxBg6oSfh4JOnIEMyruB1VPbpynoWSIG7UH+zPxOHwtT7Ar9+pfnM
         wqCw==
X-Forwarded-Encrypted: i=1; AL+hErET2JAwe2+cFapBoAqoR7aaZyUBHA2c7aFPBtaRgf92E5aHbzElxaVRj0CFhk0XhyEI4o5CkY0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OuOrFg5tePh35/qYSydzWCiSC/jvRAIghhGj4EsYW6tlE4NG5
	ZkCq6ctLNMi8SYNhjQ7ZWkr1ZxvY6hyY8Ay+0n87zs9laBfmh3kdmOCli9D8stk6oeeojVXIuFO
	KQJFdq5e/22f1kgb96hPdvzpSK+KZqg==
X-Received: from iocow25-n1.prod.google.com ([2002:a05:6602:c5d9:10b0:9e9:eb8f:d448])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:190b:b0:540:5827:6d8a with SMTP id 5614622812f47-57a0dd3f659mr40077027b6e.66.1796240212484;
 Wed, 02 Dec 2026 11:36:52 -0800 (PST)
Date: Wed,  2 Dec 2026 19:36:50 +0000
In-Reply-To: <20261130164729.981519-1-zhenwenliang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130164729.981519-1-zhenwenliang@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261202193650.869679-1-zhenwenliang@google.com>
Subject: Re: [PATCH net] net/rds: use wq_has_sleeper() in rds_transition_frwr_state()
From: Zhenwen Liang <zhenwenliang@google.com>
To: Allison Henderson <achender@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com
Content-Type: text/plain; charset="UTF-8"

v2: https://lore.kernel.org/r/20261202172415.2785749-1-zhenwenliang@google.com/
