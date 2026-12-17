Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466520;
	b=tAjWoocKeAGIuwdplRj2L39kEbtzT6GDW93DCqegWnetXMIsb7Ea7oHwYWjvlY6jkQti
	 +RhGCANs3SM6nbCMiQkZLNZYD7+JZ3HX/E0dsmx8JhoiVY1JJ9+VEPTRiJoJFQX+KuYBs
	 +aPfY0bTuyulKeC5BgYpir/6w9aDGkfjGkE+ojhnpRlQFEc+q019brgLDQ40+W4irfKGN
	 2CmvkEU8R9cPMb2m0z+E0xE4ObElw3abW4++luevUCFTrCgXMlkrnEJe5hyStwbMqZFgC
	 vio7lVwr22MsQtBJfPVRjDq7Vtaz5OTwbhzqJo1LW0qel4amkJAklnq/OPqN0ojA3FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IHI0hRu2R+ukS+IpvEhLV7XaXfvWRPFB2m6SOK4SlNw=;
	b=FR+blowpwKbzzjYpc+mibe8eWGnLPgSlKBHzQrPVv7dIVxmh7YZVnGPoM6P7RxsF6IjE
	 UdUqmviNptALJmD9Ey7O8fsZFT9ILx9EEs/wGYfYzAT7IplvrpPSlb2tLNNfgoQeR805y
	 1WVT+B3HZfWpTC8AR+LWa4htNVIfqHRoYL9z0tl/bZCqsXWyIjcuXoUu6WfIWDb64q8C1
	 8yUqsNqUhZwOYCFPnPdTzfzQ6C3FLb3itedUdYCBa4RrzN8KknKtS/CZTxFtoPCHjXm2A
	 Az6JzMB762wmeZWZFcZU/PZw5Q0baKZVguuYWG0T3+zyuId0LP8Q16u+JdZxTFjuDxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=U8XyO21B;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F111A606A326
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F111A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=U8XyO21B
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b546061d58so367043c88.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797466519; x=1798071319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IHI0hRu2R+ukS+IpvEhLV7XaXfvWRPFB2m6SOK4SlNw=;
        b=U8XyO21B6BJlhPGpBMysQ8QuymNWpSoglS8YzWYq7YgPRQKxxSdqygEMlufzN7REzo
         16vUgyHsCGPE+eMkEBl6ZKTtH4G7iXvjCZkIHYyZyET0O7T9NdMKX3udzIEWLwsp3EXi
         5OtDkeE8zF7x1pv/POyTOG6HL0qR8ykaJCLSH7s/8vXHFkyZ8ZYEl/pULFhHRurNI+af
         ntS6Svs5n9FioZS+a/Jlce7OUIbeWc5zgZXGLzeVC/27PiYUJpYOq3fpDUAoFNazftG2
         AwULg8dzTjG6Yxq7Tn7uTzILq0UnD91TIlQ3dPTbkJdZgToDOX8knr2WewHBg9wbaApp
         bZxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466519; x=1798071319;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IHI0hRu2R+ukS+IpvEhLV7XaXfvWRPFB2m6SOK4SlNw=;
        b=NbO+HbMzvUDu+1+fUhbaWK6n5xCWjOWeTO1bb4VBA8X/9RCkGcyY2+iIEdmDLz3XWo
         FGSyGC8L9Bhv2RYeiZmfOvAlFKD+ICte8AJNBTyeEzp4PUPW1EDlgfx8gyNDWAb5NGUU
         5ZKMHUjxbd76GekjDFio6pV0r2J27Yi7x5rdxVwr9QNuNcuTS9dPCHshI/Xu9blr1UBu
         6/IrWgG/Rglmoh0cCZKDeObd8nFTuCGyoeCq/aOILzgF5GVpQYKz9VYNvBDl6SIyWGFB
         bfZYRmgIQwSO+s2Iy1+IFN86ywGGpACHMudigOP5WYB9uMtjDNpL7el/GwJXLLnyh+kU
         iOvw==
X-Forwarded-Encrypted: i=1; AL+hErFpYJVS96YYb4lauxzyFVeNN1go3ijlr2iVRpjqV3Uo11BTiigr2woxAsT2dW5lRSp8WUVHC8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWkFFzDQrJDmKYWxlo4GyPgXXl0Ye86kAEHfgUE3wgHyI+jh9G
	AChbMZCvE1fsvuRwxRhsF03xz2y/736FT71EuU/j17pGSMvXcDmMtBA5Xco1The2BIbY
X-Gm-Gg: AZFdTZf7S8mAxogAKTT5RyTP9acNI9kuZsR6eXf0S0laQJWcJw8ArO1b48385nXu0xl
	fIpNKnwA0Y01AJ7hjBnJCq4G2O2kh+OKLuRNYivnkGg5NBz/ou+ZNyNe0+5Zyni4K7KnKR725ml
	WHsesK/KxcGNby5a/oSD/0YnIZS9dht6tVJTSUlZYnloouvdX/kt2skkh3kNgjkTB/WN6H8Bppn
	tuA6X4ri1gYFTyg3qk4haRmX6Rglb73gzJVG2HA4Z8re4EI8rKd0U3k2yu475wn0PT4agoxNH7y
	hackNjTm7W9d7MsJrpGdzpbEEfay9F63bLpW0K4qiuoLCxg0PnkwI05TPTyBWsVdpY0iBWIC8LU
	ERwAbqdvvDETTc19WVB9MhmiVF1KGpoUd18YdM3Zuf2a3HZrV+Q7PfalmJcIX+URG8qQ8aNHmb6
	3WU1xCf3ZIMsmZQAT0CEtexb3LjjNyxfL8teWx68jnv3/ExvRcCQyKSnZUzetIVL+fgR8JUjexw
	sh+W7whC7dKnmjkusXVhFjEUSazN4YUOQn1n+aBSmvH4JPTX1j8K6quZdBChy4n+bRbN4PmcJOG
	4ON79Yecxb6wWyP89xvdj/bNt4EGCQ3e1OhDTC1Q6m6yWFZArb8HimpJPGbYyFgkIFSGqw3iCL5
	d0SH8Jgj6f1uPvz57PLOQz1ssnH/mr+drRWHjABu3dspBbJeDpIy69deuNb2m2h2m4hP6vLZG60
	h2X9pzugDSxu/8jQ1kUrKnV8ezzhgsceLrsbRdJ+No44bORXZJWZM8Rg==
X-Received: by 2002:a05:701a:6991:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1bc0c203f03mr13869c88.32.1797466518862;
        Wed, 16 Dec 2026 16:15:18 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm13819299c88.6.2026.12.16.16.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:15:18 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org,
 arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com
Subject: Re: [PATCH net v2 3/3] vsock/test: add test for SOCK_STREAM queues
 over INT_MAX
Date: Thu, 17 Dec 2026 09:13:36 +0900
Message-ID: <179746641646.2669999.16371913499339851097@ikotaslabs.com>
In-Reply-To: <179745359507.3136.5255135093953582399@kernel.org>
References: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
 <20261215201143.1215653-4-ryosuke@ikotaslabs.com>
 <179745359507.3136.5255135093953582399@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

> Should PROGRESS also be sent during the SIOCINQ checkpoint and the tail
> phase?

I reproduced the v2 timeout with injected delays. Both the wait
and control writes use SIGALRM, so v3 checks for progress updates
after each batch and around the shutdown wait, and always sends one
before close. The server allows 20 seconds per line for this test
to cover a full 10-second wait plus the update interval. The same
delay tests passed.

> Is the peer_cid check needed, given that loopback_listener() already checks
> whether loopback is available?

No. v2 skipped the test for both documented peer CIDs. I removed
the check and made client loopback explicit in the test name and README.
The test passed with --peer-cid 1, 2 and 3 in one guest.

> Could the commit message describe this harness change, or could the change
> go in its own patch?

I updated the commit message to explain how the optional run callback
lets both sides report a skip after the NEXT barrier.

pw-bot: cr
