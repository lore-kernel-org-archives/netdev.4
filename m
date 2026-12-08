Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742305;
	b=NWA78DNrej1v+VQilrcnGckY/93BYKIL9x/+Iz2yNhkt7FfD0ElG2ay2n9I3y/YmvGJd
	 dBHnGQ40bpXvKiPxAFDJQe4UHPwYQ+tjMCXTob0qhLkYYRDWW4aXqXyMV1l4MBbsRilJh
	 SiXlwpel/ZI3XCG8tLdeLbnoWkZoocpiG/1CNUDyHbIHpe698xhrFNEjFq2WAHI0dSwTZ
	 7iLxZSO0sVo/t8gHQkxX2i4fduEl72JFjqeA4MnR56wAM64Gv3CDnUQHdB3ybcVaCrwyE
	 zI2nnYoxHZAcyucUY7gNpV/YnkMjbvbJXmcpUdK/QWrKAwFQnSGrUMP0tuVYbu3pDmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8JUGG0xq05HFxpnoyf4rP7zFmCvgwMCrGj3NXUePv1g=;
	b=u05alP4HLjOhLGr8kivMrP86IWDC7iYDBDxtYtTih7Z17cBe8sWeH6iIEjTmLaxyzqhG
	 cO2+m/Vftm9hivHYXg+pTTd6bXxnXUM6VoAEWb7ZV4TxM1mLBIrFd+FeJk3rtBkiP30RW
	 tpKMZzDcQmr9sEQaAcE7fNeacI65uvoQoh4OG/4kvqrKoW9bamuJbEmIsdUCd29+z83SH
	 yrnwmPybK+UYG7/JEbYB4Aq5FhsAGV/FMmuYhXP5G+5LNsUPmh7cG6r2b6chUg5ZLZuW8
	 txBNi5/y5UzgGGGLhWOz0hMAiM0RquXa7aUcMgM7xFAX2hTYtXe1bmEX+9Phph40NWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ospimP5M;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8170D606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8170D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ospimP5M
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so6550705e9.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 07:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742304; x=1797347104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8JUGG0xq05HFxpnoyf4rP7zFmCvgwMCrGj3NXUePv1g=;
        b=ospimP5M7MGgmz3jIy6T7MOMksBmpMd7UCQIZ0VPbUnr4k92oLcoaDfQG8wOG69XIJ
         ZppkoSlvgkY+PpTmaCchnE9NHyDo3gxBbQ0ayEthnGwyNJ3Qdb/ixqx9ufoAuEiBELck
         U1KMTXEW4FUE4hQ/jqzHXwBhAlPD0dYtIf9b+EsOTvaJekR/Uh7CvkAl2VNTrQDDBPwl
         fsmgvqdq+w6Mf/roV9wkBLdlIrFaVri2G2BnojBjZekfupme+TtA1VDUNGLauGy2yBsm
         daETJiqPuWC7MRgPlPlAhzv5JeBbHhxicoA5GDPMNd5fcb0CpxJIiRYznpyCTmWjNmU+
         OZqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742304; x=1797347104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8JUGG0xq05HFxpnoyf4rP7zFmCvgwMCrGj3NXUePv1g=;
        b=nZh9Ic3I4Ysx0W1DHjm3A4qpXDfvh3BtcD5c2uey8Dr0JM0Zw98DFkdkvfJDSxyy9L
         NXhMBDBm4AvvWZG/Xg1IfUGVrOJAPNQqpyoH6kyASa3uerrSgYunO9QNoMnWRM971d8u
         /x00Vu4bEzrthzzkxxrMzFA0BOfUrhOHrdAlJI/P4MS9XwmYlSPfhQoNrHUCCR6UQtQ9
         uotw10dEpa2L/YFF6y1Bci0etHRSLqpm9SSXQKaG6khGW0FGUqtgmaN8tuCI/mMhJyV3
         se8LXee7r551mLRnze4FdQ6kw9b4/7tv4ga9geJKsgU8307gNoV8bW0QsUlDliazCwLq
         5Q3g==
X-Gm-Message-State: APuU4Z/IAObMeKDi93OgfScPp3P8oj1se96kM/dc0KbM1C8Vt5CBXtjX
	tCSpENvRMrDQ59CYfrN861FZomFbPxy+elhVfxGxCNEPTfsmqsCikG5oRQNTUQ7G
X-Gm-Gg: AZFdTZf3CDCGOWknH9gUO7cQegl/fUByPuYyJB48QDZ2a8aACpZJk8LOtCteLU0eMi9
	tdxK+r8T+o5n94n3jjIuKsRgxSIMD+iTUJ/2q3hZ3mkUscu7n3vXa1fh9zEDyy4RmA3zZ10jWpE
	a0qDZeNdnv2YrAmEc/lv9qMozhsDCjtv2zR3cKUv2O2+Rigo1Ygytac1Ucv+dIoLtkDpnZzucrv
	uznU9BoF4Ezv0nMqACw/mbAOvYR7+YQImRzYDXpjHHXIsDXLhxdlfPC+EP8nZAgh2zQ/yADHjxG
	pSPb3QiYsn4FIsCCFCN+LhomVwji6nRCJ68Y8JruIc2cJ7AFdtX851nSXcPoaXewe0gPwpoyVGR
	AW3Jo6aSBVbZZQtZ/UL50gBct7q8Ip7ui1HdncnLUeDO/xPbGLO186/cAVcjNpDEikY7Mleb97T
	XPZnvVpqMaxQD32M66vlNJJ8LieLDOG1K62Ly1CeTbZ54XNWgfvBDOBKBm6CQoiuv3TH41fZgx/
	IpJzWkvc54i0o6BTPCMlcnLrmx1nlZxhItzpXklLO9YPoMc7amlVhN1WyKFS5WZDYDBcZgRalHl
	n8W59H6fuAnlVQcm+6fWXtdRI0od7jcaVSzwZvYW6ljL2cXgT8uuZ+MTFpbELU3k8JSy7RjhHzS
	dMSIwfQ==
X-Received: by 2002:a05:600c:3b86:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc078e3cb6mr57620415e9.3.1796742303664;
        Tue, 08 Dec 2026 07:05:03 -0800 (PST)
Received: from andreayoga.localdomain ([195.96.200.116])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c13d36sm88948875e9.3.2026.12.08.07.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:05:03 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Jakub Sitnicki <jakub@cloudflare.com>
Cc: netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net] tcp_metrics: replace reclaimed entries under RCU
Date: Tue,  8 Dec 2026 16:04:58 +0100
Message-ID: <20261208150459.287891-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208140125.3781455-1-jakub@cloudflare.com>
References: <20261208111709.169014-1-parri.andrea@gmail.com> <20261208140125.3781455-1-jakub@cloudflare.com>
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

On Tue, Dec 08, 2026 at 03:01:25PM +0100, Jakub Sitnicki wrote:
> > A reproducer and the test-only delays are available; I'm sending them
> > to the maintainers privately, referencing this patch.
>
> Not sure what's all the secrecy for. The recipe is given in the patch
> description. LLMs can craft it based on that.

I followed Documentation/process/security-bugs.rst, which asks to send
reproducers to the maintainers only.

> I'm not sure if I'd extract the traversal into the helper.
>
> It was previously folded in and it reads alright (you can simplify it a
> bit):

[...]

Fine with me: it keeps the fix smaller, and your loop is simpler.  I'll
fold it in for v2 once other comments have had time to come in.

Thanks,
Andrea
