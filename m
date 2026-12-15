Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358665;
	b=busW2iEI9RfYowNbgsEeR34mXOm1fy2txFx8aZTMVaXe7WmeAGJdMeNG/llSQSRTZ27e
	 ai9q2N+vncY7XwGu6Ucr+PEm2MrzCnDoETrzcYBB5ZVGUR22Ard7tB5Jwe2XPzGiclgeh
	 R6EwkCD+BJrEw8oG5pr1tEkLjThwegZNb6RvDNr9Q25q3RgU3qXVTEOXhtLaonwxe54WI
	 HS8IXzHLXEZLqV4QRYJRg5O225udu5TbIxIrYPxE5Cn8nhPfCegHot9fZAoGw6ixNP/wF
	 D4p0HnNWfdVnXK/hvPEfX/k40FvnML6DU2tunhFx4ZZxR+U2UeC/8hs5B4UkPWj4uEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358665;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=ip7LgcUz5fy/CgbUunY3HuvthThX+j98QQH1eFn/9bQ=;
	b=slvA5uWTQ664Zy0p07tq30xrb2uTm/GweOa59HqovfrsrFHCbMelvRDI8QoEQ5yjpc6m
	 kc7Yt+//HhR0AUQhqIFtF4QPBCR3eifbBq3POTRrsyIzNQWUb0PzumO65i8P4XDIA7qxr
	 gavjJYHipDRoCQLQOJRycIHu3UDzJhPKGlp1SdB4qcEFASr0yL7iuO0eG3QeQ4voV6HpT
	 u8byQu9/5vd7ZkxTey3pmAZx5Oow/Y9b45osWigy+7mtt90E/2Hnd8DugSJ3bAMK5mhup
	 k35WjCE0X56PiAyCWPX2kzQW5upgoIVZuNEPlOw1PU9F+UdsHvJ1jZfPpVSvn7K5eRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=TGfSN1kx;
	arc=none smtp.remote-ip=117.135.210.8
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E4C606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=TGfSN1kx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ip
	7LgcUz5fy/CgbUunY3HuvthThX+j98QQH1eFn/9bQ=; b=TGfSN1kxH9EuSooEdN
	uhNx6ZIUw3tqbEW3Ag9I/YLxL1nraK2ef36bgLQ0IEVCEQAAxNEQe8xESfcilg6m
	AwIVbF/0XdByEIuQ4uZB61XcaLzDP5V9rU6Pg0d4z8OvE/OK+4BBlLXL8K1iGFLN
	Et8omp1oFuZrkLpX6+E+769yM=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3p1EahCFr+nMBEQ--.62268S2;
	Wed, 16 Dec 2026 02:16:59 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: David Ahern <dsahern@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: Re: [PATCH net] vrf: unshare skb head before pushing Ethernet header in vrf_finish_direct()
Date: Wed, 16 Dec 2026 02:16:58 +0800
Message-Id: <20261215181658.2232486-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212083208.1279467-1-pointerliu@126.com>
References: <20261212083208.1279467-1-pointerliu@126.com>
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
X-CM-TRANSID:_____wD3p1EahCFr+nMBEQ--.62268S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrXry8Kr15WF48ury7tF1UKFg_yoWxWFb_Zr
	y8Zw47Cw45Xr1qgw4ayFWrtFWxKryFqrn09rW3XFyqvryrAws5uFWxAwn8Z3W8WayfKFnx
	Wrn5Wa18Zrn8ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRKD737UUUUU==
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlxtK0WshhBs6EwAA3r

On Sat, 12 Dec 2026 16:32:08 +0800, Zizhen Liu wrote:
> Currently, vrf_finish_direct() checks only skb_headroom(skb) >= ETH_HLEN
> before calling skb_push(skb, ETH_HLEN) and writing the 14-byte Ethernet
> header in place. If the skb was cloned prior to vrf_finish_direct() (for
> example by a netfilter or BPF egress hook), writing into the headroom
> corrupts the shared linear buffer of sibling clones, and valid packets
> with less than ETH_HLEN headroom are silently omitted from VRF packet
> captures.

Please drop this patch. On re-review, the trigger described is not reachable.

Sorry for the noise,
Zizhen Liu

pw-bot: rejected

