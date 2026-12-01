Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160718;
	b=KWNHQuIBVDGRBaGAwb+s0F1ZVV5quqqYq7fRTHJCJF6TcxHjQMQH1dlbgW3BZr0VzR6n
	 s2IgF2hHWilp8YSQ+jBE3Gm3+w/ZBfkcTP+phGG/8E0IRqlK7F6XzsmJdydRvAV6ty+TU
	 KuIpbTI4erGTKTxEk791uWFaQXs7/RXEeRd7bSGLMxUxt/VQmZ+SPFx8RRAFH5m5aQG+y
	 YV5o4rA0p5d+Y3cszzWazIP5siJNzksPoWH+qWSM6a1veynb02AY97RUjWw0UR+tRgx7X
	 +h8dfSdqf2H10DOrUpnPiqeemtXPzm3ojsi7hFNxrRdEYJoW41h9bnykYie+vpJwv4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tkmnPI0kSLp4OZM3KPv4kQXNF3c5EOATjedZgW5wH3w=;
	b=4zEdBiAFBxPv9BehO69o0SQ3RGbwtsPxYd1YVi4DzTLKq/Am67SuRyW74pyGSvRhGXK/
	 sPGUd5thjzWc865ey1yjlHBBOUrBudJTK9Rescl2qK6Nej7xasc7iXx4HO6IN9lypTVj0
	 1A9IQOw5FNjimQ0wmc0o7aZhP9BresAp9HwVz2EFimlQg/r2fDMOmjPn4y3vDtZa5NUxc
	 QvIwb27vr+VvlZXzvrpOmAvo3lb4mTxy1bM+Lri5lu/8KqTFsP+K1onUmlfIVE60PSubP
	 uUAMhlKnIlFckuqKok0LRSOyClk/iPI2qOYNPpxOtefOMObAc/CCy4qSU2/61pgJEFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IyB2k9Jt;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E73606A332
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 21:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E73606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IyB2k9Jt
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-930c0f9c1b1so1296764085a.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 13:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796160717; x=1796765517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tkmnPI0kSLp4OZM3KPv4kQXNF3c5EOATjedZgW5wH3w=;
        b=IyB2k9Jt9lkjMCHFWhL7sQqeNxbV68Dzv5ETRmmg29EHFsRggo2dEmorl+mcza4jsf
         qXZdwg1EHeGYhiiARgUX5JLs7K6NtKHcQhXos4bAz+pXLz4bHVPp+UgKUHYpm3lqemuh
         PpMI2DT2fJQtCakQR/bgazyK2LIJAOJBhkXNu3tkkiilcLTST15l5wF87KXKhK6blXls
         Cgz746uaEDnmLyXTDO5rWRwe+zpYkDDTCtTuIbwB75xhT/8App9pxTog12EklDN2xFmr
         ML6JzKpZOzf6bRKib+POBuvHzqkdzUlZ94cQoYjUsnnbxAz/eVK/k2PpIz/OGpsCqVvb
         eeMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160717; x=1796765517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tkmnPI0kSLp4OZM3KPv4kQXNF3c5EOATjedZgW5wH3w=;
        b=ovh0Kno23gt4L2njE3S3SYLeyTi48zpXuKpHjQZyNH6x7frlNxqv3NIqcLLMs2KsI6
         Fvr8VrneivZt7EvtE33yXGtWfCRwu9K1/In4VtU4lVryguDyFEcQrsujsepKFgd/3of8
         r3CuIfu/X0nSB98ycoH6P2YBicg7/m8p5qsttzzmHwB3RAWqBBXSm2SIluKh5YYrlCGH
         LtpdGMwdBJoqcKG+nHiYZj+mhjfBt56P3nTRW4TNSmzTUmZp38njvmoxCp9y/QfJgKbL
         /eJ/bJ7UKRRT4/ZhjrF5PiyHBVSjy21eME1reHegL22BJjwjq9mCSnDKU/QRwg7UzW3j
         rcyA==
X-Forwarded-Encrypted: i=1; AL+hErHtHcJ/OTIZ4lNa8T4q0kq3l8EpCqfvLci340wshVxA15n9xy1eEkbVpzM1m6hxXlNIsl/WSc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HU4y3oH+Pg/ysy1It3Hbg9chICirDJcjzpyVpn1/njrmXKBQT
	TvRb5wwY04AaPHJFA/gWxPdurNxj+rGg8vZTJYvZq+CEKl5rbW5uxJW6GQ9MeKZQwhI=
X-Gm-Gg: AZFdTZdFD82BJHxQZ26qIyZanem1uSXYPZB/XdNZ7P9Pirlyj03McutEXRC88XxxC6M
	wTLK0Q1JNjsgBeXH/ygyESp4RqSJqQVApntbj0ol5Fa2dx6sO/VONpcPcqs8S0vAtsnhoqrJ82P
	VW6L9TXQsZmqlK58hmxcfiiZJZApqe4ZSxmS1BquRz0aqqQB9oWFSv85bmpKbraEW/JX9IApWTi
	REA/iD/W/xGsYFWzZyeZGVqRiMR2azWF9c1v1feSlor2iC+lSUVv8o5F7Mhys3LPfeD9nWVCQFf
	lPwoddrJnnXG1bJrwB6nQ/zEDn7ZQ1EbpvjKBwqlLLiFMWSa2OLsaz1ZHbgbkEGoAQnkxB80Gzz
	kwuygLrY/QT5r2PvsUxgPGfH2xV7dGr69WGN3r5VC4q/SYIwnlT5EJ1clNQ5nfztXzmQWGEvMNR
	RCthrFRGcSq+Rf9XQg7cw7weV98vSpCYjldHqE9Mrpxz0V6Neu4b4SOacNOGGV2n1XgIM5WUNdq
	ZSrRcH9yetAaSRXN2UFpeuXmEhyfKN5yw0hQTl9b9Ad55Tb3PtDd2myzDWh2vMlprbEa2KhwU5/
	YHbTvoiRj3Xckwo5WfFOjYtnD+Q4sV2T8bs7HZNOjKF5Bi3dxfRc9GUenFBgiLaCwRydH2h1fte
	L7G2BvmfU8i41bscjMseI0bo=
X-Received: by 2002:a05:620a:2956:b0:93f:2d10:ea49 with SMTP id af79cd13be357-949bab2fcf2mr7041597585a.45.1796160717063;
        Tue, 01 Dec 2026 13:31:57 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:f93e:7018:6806:9e16])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3f2de5sm2901148485a.29.2026.12.01.13.31.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 13:31:56 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net/smc: cap ADD LINK v2 rkeys to the receive limit
Date: Tue,  1 Dec 2026 16:31:55 -0500
Message-ID: <20261201213155.65668-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d4a8844e-9c1c-48c9-969c-f03696ace29a@linux.ibm.com>
References: <20261128191730.30196-1-bugs@stellman-greene.com> <d4a8844e-9c1c-48c9-969c-f03696ace29a@linux.ibm.com>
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

On Tue, Dec 01, 2026 at 02:45:27PM +0530, Mahanta Jambigi wrote:
> Would dropping role == SMC_CLNT be the *better fix*?

I tried it. On mainline (fe6ff8d5d675) in arm64 QEMU with KASAN,
lockdep and SoftRoCE, I opened 260 SMC-R connections from one client to
one server, held them, and then closed them.

Without any patch, both runs closed cleanly. With role == SMC_CLNT
dropped, the client hung in close() in both runs. The stacks show a
link-group termination worker waiting in smc_cdc_wait_pend_tx_wr()
while close() waits for the same socket lock in smc_release(). With 64
connections, both builds closed cleanly.

I haven't found why the CDC completion never comes, and I haven't run a
peer that reuses its QPN. Dust, as I said before, the 508 count came
from a test-only change inside the writer, not from real connections.

Given that, would you rather keep the cap in smc_llc_fill_ext_v2() as
sent, or should I keep looking into the hang with the client bound?

Andrew
