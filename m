Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833879;
	b=PcPkvJ9hAQa8KL/nU9ES/lyB/b84EB/guTKToVaLg5p6NGhdWMyBRwkVb1+OqAZAxSc2
	 oxrOyQN+wmsTOz3Qfs6t5J1Xkg4iSAya2JntPduHc6pdfOyj8d0ffbRBFGk+evFd/TLAS
	 bUTctZxXb5zowCTGWpz6Zeq8ATxpnX7J9hfU0bQiC7apwjDBfYqPcRqbKcp4K/qewf4cq
	 t9DH/ycc72btBnp8/hrS3jPOB5f1830ZU1ajWx9GON5+n6A8IbX+xMr0JuhBC6mfEre27
	 SqPbA8sAqMYaHjk8wu/XDkmW0g6bF3iCY0TUtOEHm6QyTGMoFGaJW11zJbzDBnmenHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833879;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MuFfOe2GYi6TVorjdtPfSTGlMCgDjyznAX/wsB6xan4=;
	b=muOtPw33jlSr3YsELWiBtdpD6hRhgsS6/kVAC3fiVwrJnP/qbbUKcbCANZfKKNhcGdYv
	 o2g/C0l6y+eU7cFekF61VfsGIB5xCHXqvKHNjDruER4b6SgA5uBkZABcPJCD2woTq+Hqr
	 ibbOlJps2xEEnyc9ua1DCIlg5v9bOIlCT3J8xhKtboI4grIy7ae3T+bZjwhRGiS4U3wkn
	 QQh9uZgtm31FGVbFJJzPTlKlkzlIoiu4wAWNGM2XZEW+ZqAJ1DHcORXDrOQFUUayW3BP1
	 0WuWTCwecAXW+9VB7hrMPx9E+cgICNs8uTfLmo+SDyv2Obto/ZUu2nCiV6nmXjnIunw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U1cGnaNz;
	arc=none smtp.remote-ip=95.215.58.122
Received: from mta1.migadu.com (out-122.mta1.migadu.com [95.215.58.122])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501DA606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 501DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U1cGnaNz
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MuFfOe2GYi6TVorjdtPfSTGlMCgDjyznAX/wsB6xan4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797833876; v=1; x=1798438676;
 b=U1cGnaNzF809RIiPnvOsuX/XdGSW8ebu0/xqhDn/B/JXjx9CaAHoIrAbCVfAycMNtrKyjkE8
 7gQrJrwOuOYC4YP2XurcSUFHPt17rirO/FbelyCELB/lVKgDoGey/uHXlM7X4Yo1uSXVwLAOz2f
 gMMuRg/VuE00Ox+yKvIuworI=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7e9a5346f838b6f0;
	Mon, 21 Dec 2026 06:17:56 +0000
X-Mizu-Trace-ID: 7e9a5346f838b6f0
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	shunsheng1218@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH] vhost/net: drop the second grace period from vhost_net_release()
Date: Mon, 21 Dec 2026 01:17:50 -0500
Message-ID: <20261221061750.960622-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <OS3PR01MB1025147507253B221DFADC180E7592@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev> <OS3PR01MB1025147507253B221DFADC180E7592@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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

On Mon, 21 Dec 2026 06:11:41 +0000, Jiaming Fan wrote:
> This makes vhost-net depend on the grace period itself, not just on
> safe worker destruction.
>
> A small suggestion: can we document that guarantee in
> vhost_dev_cleanup()? To prevent someone from accidentally damaging it
> in the future

Agreed. The patch only notes the dependency in vhost_net_release(),
while the grace period itself is the synchronize_rcu() under "if (sync)"
in vhost_workers_free(), whose comment only mentions the lockless work
queuers and the vsock RESET_OWNER path.

v2 will add there that vhost-net also relies on it to cover the
zerocopy callbacks that dropped their last ubufs reference in
vhost_net_flush(), so that it is not dropped or deferred without
another way to wait for them.

Thanks,
Qiliang
