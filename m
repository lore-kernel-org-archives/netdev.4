Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593737;
	b=WLcKVi9yeoH8S9eegmPhz9A+1QZHORxjKgArqcIqr7g3WXO0A3WoWiSe+f9JROT7xXex
	 V3P5bb56vQn9v8wcFEmnApJPJ8F/6z8XDLLHYNCCxQeRxfdyd7eKUt8/8RFATxr6HIEtH
	 AvsUyRE/IY9Mka5MJIv3W4BDsbILON6H0r4/i9CWcSQKAoFxIKGM35+4z7C0m7cZ4D+wd
	 PtKmOxy4dWQ5a2Ljm+Huxl/dHrnQDwGLqA9vbBKVaq28RVzebx/P+dQOlGq70mMDBHIvB
	 kgUfI1KPFNz0QFB971qWZe61UBAbg3HxDqM4lYq31isOrVufVEbiSvolc7JilmMEy0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MMB7cVTLNVBHLWQyudcPRSadQBHdcpMj5ZpL3j36AF8=;
	b=c53vD+M2NwWBwYk7v/tRvWJJDANSx7RNVf8TT8tPEepWe+qLljlj7pGjoQplrjsYXWi9
	 yBA2QzaRQiXZWfdrK6WFGFpRauCxFhEhDzhip239pT9SP9eiSaXpcHop0/C6OfeOoFHxa
	 QFFnvN7ZHbIFV46ETvuhlOvrji/NxcenJpHj/XtF38KaMEtno//nWQYOU3UrGWxysZag3
	 kPRT+EsgOzw7TUBzsmnL1Hfv7hxa4zV+FQmH45W2+zk2FHli5Lk4w0w88liqpyhb2RpAW
	 DzbEkRnCd8ocMkk7U3oQnWe0olLuuQglgKj3LDTE5ePQj5Sr7caoI923M7+5J8/b+gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezOntc+w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416BE606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezOntc+w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C08B1F000D9;
	Wed, 30 Dec 2026 01:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593737;
	bh=MMB7cVTLNVBHLWQyudcPRSadQBHdcpMj5ZpL3j36AF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ezOntc+wA1PDqwv62xSncp8ykge9AaLnV7xVLA/Vy5PODsG09hmR/jXsdabB3KvwX
	 KR2/0V5mNApcJu10/ZluqP3zIN1G1j0QVgDYB6SVpDC0bnicTSPOlnEgzm9d/5J9OV
	 DC6Pu+ZyMrNXvRMYbIc3OcMl9tFbZJoqZ0btdQYOBrpQLbha/SKTysoEkBby8Qh6U2
	 ZfEVcQZX1niNkgTY6wd/0OdGuf3gShUktcmlgeHncwiR05vPENdbpuYK8gwrVWlg5n
	 GJmgyGaxZM/CJF83Rnu9bv3mEXGPKsP4HeM0sp9foijgjGC1/u2fGjFXPcuUz6f6O3
	 rj0Xe7IWZnW1A==
From: Sasha Levin <sashal@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: jv@jvosburgh.net,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	razor@blackwall.org,
	leon@kernel.org,
	hangbin.liu@linux.dev,
	steffen.klassert@secunet.com,
	cratiu@nvidia.com,
	jianbol@nvidia.com,
	tariqt@nvidia.com,
	jarod@redhat.com,
	acassen@corp.free.fr,
	manbing3@gmail.com,
	pointerliu@126.com,
	netdev@vger.kernel.org
Subject: Re: [PATCH net 5/6] bonding: serialize adding an SA with a failover
Date: Tue, 29 Dec 2026 20:22:14 -0500
Message-ID: <20261230012214.1659812-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179849278685.2435140.7196638066850666201@kernel.org>
References: <20261225031758.2043429-5-sashal@kernel.org> <179849278685.2435140.7196638066850666201@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

> Can bond_ipsec_del_sa() in drivers/net/bonding/bond_main.c still race with a
> failover when xfrm calls it without x->lock?

Yes, when it's called from xfrm_add_sa() or xfrm_state_update(). This
series doesn't fix that, and I should have said so in the changelog.
The findings on 4/6 and 6/6 are the same problem.

It was there before these patches. If an SA is updated, or an add
fails, in the middle of a failover, I still get a use after free in my
tests, even with all six applied. It goes away when xfrm takes x->lock
around marking the state dead and deleting it, so that needs a patch of
its own in net/xfrm.

> Can the driver also see two deletes for one SA? The migrate error paths delete
> first and set the state afterwards:

It can, from xfrm_add_sa(). Not from migration though: a migrated state
isn't offloaded today, so the bond never sees it.

-- 
Thanks,
Sasha
