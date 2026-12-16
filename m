Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424216;
	b=xqF1IOa+TNQ6Ltzl7ueHPiT+0R6LK58U3fhdJVfJ7L8IUn+24mYD3fkf3jFrGkAth+CU
	 fso3ywZZl/i1nS1cT/GvhCvFRJyKSaSQl5+h0Qykbd+RLRbPNjLvSrFHCIy3QwQ0wNnSA
	 5zd6vyu+88lFehrmu3ZAu7h54nloqP+IpUIcyxESCo4/qpVNheKgZQhBKQlh5PBAUHCBp
	 iiJ7cxgz6k46SfEjATKaT5EI0XxmVg6JSvWQIjUuVMmpuZjqxC8NzdQZla17iFgBEvMVL
	 qyrzkiLoMKynNPH4DmIkAT8tuxvzfIoK2pSAEzgJfVQkiFP5XKU8tJca2+TlyN7TJBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LGso17J2lsdMu83cUO8hqCzd/AnVJd1l5fULFK8wAy0=;
	b=cEul/EW/Iq88dlTwJJPrUC7mf54ZYxHKwzHZtqD/Ufmuq+dcIAymWM0wTd96x7NHiItk
	 q0A46wYt5+w7++DZmrnfP9GMtV4u2DBAUWyFrDzM6tFuvgtiIOBa66Kxaoksy4UzMLUfW
	 PbuPiH70Qgk65uh2KaXE2/q82fS1NXJ51xjvHwRwzWi35zEpsV6gh7IZpsWVvD+I9zpBY
	 Dx3x6gjnTkZxB5z9tATx7G5Lg97uNBJNHINzdvVZLMVS78WtZLqMbjDGJ3lXaPvVjL5fR
	 FCBSeLwuJICIUKJpMS4wZD5OthvmqteLDmxqXV/ftcesIOYlR/Oxq14jgI51S3fGc6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrIk6LUx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB3A606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrIk6LUx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BB4F1F00936;
	Wed, 16 Dec 2026 12:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424216;
	bh=LGso17J2lsdMu83cUO8hqCzd/AnVJd1l5fULFK8wAy0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VrIk6LUxgZmGCvPh9bnHBDUcfyjUImxgjwSNVFd9dwKLW67p//PwuGUTEOPbJSK6O
	 pB4RAOooaD453Zdib9M2loS+jljA0o9sVPhmiktn+WlkT1C4yQ2MRNye0l31AY+s8l
	 LgOKPAnuB5AEOKJ828PGzxDA+TuZ6zFj6TGJ3OUyue3dFrYoarOXZ40x8rs60qPqb/
	 GGeeXT51B3tQf/xo64WhmBngTlZZp1jhgUZIltM5AcP/INoBSG8RnQbf3JeejMOugt
	 384fAwU3m3RnnFJhO37yPS6ORratRV7F0iIi8Zlm2PWpLQImBUUsvq1JXRUDh+gQ22
	 kWVHDqSVbNfjQ==
From: Sasha Levin <sashal@kernel.org>
To: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: Jon Maloy <jmaloy@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net
Subject: Re: [PATCH net] tipc: drop tunnel messages received on the broadcast link
Date: Wed, 16 Dec 2026 07:30:14 -0500
Message-ID: <20261216123014.2891644-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DU0P189MB2369CC3C713C6AB0C8CB7DD5C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261215170802.852106-1-sashal@kernel.org> <DU0P189MB2369CC3C713C6AB0C8CB7DD5C65E2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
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

On Wed, Dec 16, 2026 at 03:19:44AM +0000, Tung Quang Nguyen wrote:
> Man-in-the-middle (MITM) tampering and crafted messages must be rejected at
> an earlier stage, not here.

This isn't about tampering. It's a remote DoS: one packet and the
receiving CPU spins on bclock in softirq forever.

No man in the middle is needed. tipc_node_bc_rcv() looks the node up by
the prevnode field of the header, so any node in the cluster can send
this.

Which earlier stage do you mean? The check is in tipc_bcast_rcv(), right
before the broadcast lock is taken.

> Furthermore, detecting other types of crafted messages would require
> additional checks, which could negatively impact TIPC performance.

It's one compare on msg_user(), which tipc_bcast_rcv() reads again right
after. We already drop bad packets from peers in the broadcast code, see
2b66974a1b61 ("tipc: fix out-of-bounds read in broadcast Gap ACK blocks").

> The solution is to use IPsec or TIPC's encryption feature, as described here:
> https://datatracker.ietf.org/doc/html/draft-maloy-tipc-01.txt#section-6

That doesn't help here. A node that has the key can still send the
packet and hang its peers.

-- 
Thanks,
Sasha
