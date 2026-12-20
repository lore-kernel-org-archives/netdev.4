Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727679;
	b=zgBsQo9mQViP27sqUbdGRgD9su2SV4N2e8WkbZq5iHTfv32vgy++AfXUljRaoXyAN8vF
	 FktJSex4mEcsKVElvYj4Q3COnke+HWwhkjdqceEW5I+BimtimRj6hE9/+nMojR7WN2Ppv
	 aCHhzyyuCSZden4ehrd2Y9EYFXr4kjYzN6AUUneZSzh1TWunSlcyL1VeTHeexp3Ahp1Pb
	 y+dW6FbTHHiT9Hov33PyLzQT6PlolqLoanBZb7C0gb4EJdEcB3Lxzgw3A5ObyStklyP2U
	 8Aw8P183Xef5Ly7An5zYs85JBcococz3Ba9P3WwTs+Qi56PkE+vPwZPMbHuT9LlCTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727679;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=koG3A381tjt5a7UZG6+TbQ5INClIC211E5Bw6p10jdw=;
	b=pg/Drx5E/z7FZgDQbrOAXb83lvFtmUZAHS7ZMmOE6EGBfD16daFyrquXekLGtLMxL/KK
	 x1tulPSW7rb5OfWALC2s1V3lJxV1nPqQ6WyNplc2nmYmNofsnjV4FsJcLt9dvah7BzmEp
	 Kn8seFb5wRBGo7GuPrbRcL943xteS3oWARoa39YgwX27EugBLWVs17D4931Z0dQ79kiQ2
	 nQMj6CZmH6zvaGcQIIjvewtfeWggwa96C/J9IO0wRrBFtamUN9fkNFtr7O6Xk8zB8Gq4O
	 sUCbSxnYOZbIlzGSsuTg0lb2Sn/9bQ2AnOVaKgBniZpz2bJclmQgp2PBGS39WGn6cOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTtzwVBq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B24F606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTtzwVBq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0AD41F000D9;
	Sun, 20 Dec 2026 00:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727679;
	bh=koG3A381tjt5a7UZG6+TbQ5INClIC211E5Bw6p10jdw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XTtzwVBqrm511FY3AYuI/wH5J9EPoUJtOMYKKXnWhYB0Rl4mm++Kk0h0nWpn+SLiU
	 n+HCW3tNtvCF5tn2LsCGkGxu4GoDNp86kWuIzSvyRoWgy96EyYtDyCk0f4QSAS+LFO
	 p9Ucbnp84hZf1nXANuDGCC58DsCxyxEh3DxqoEx5DfLSLSxIWkixFIgEpLXSg1aoU+
	 3ai9bfKOC0ArGBkQChkDmPHHbGaU9D2QeKm6hee5hndAfr8xqqWfD55a8YHl7jfSNn
	 ffLgoRY4kPksHiM+EhVLrL45dL3ScGtO65le0BNWe7AUqjCWzZ1oe2fs8oSA2ERQNs
	 pObfjFYtvK2Iw==
Date: Sat, 19 Dec 2026 16:47:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Roi L <roeilev321_@outlook.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Hyunjung Ko <hj351016@gmail.com>
Subject: Re: [PATCH net-next v2] net: ethernet: enc28j60: use eth_mac_addr
 in set_mac_address
Message-ID: <20261219164758.5eb912f7@kernel.org>
In-Reply-To: <LV4PPF63A47B47A22FF1607BE124B335C62DD5C2@LV4PPF63A47B47A.namprd05.prod.outlook.com>
References: <LV4PPF63A47B47ABF2C1A42583781CEB9C0DD5C2@LV4PPF63A47B47A.namprd05.prod.outlook.com>
	<LV4PPF63A47B47A22FF1607BE124B335C62DD5C2@LV4PPF63A47B47A.namprd05.prod.outlook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 18:52:55 +0200 Roi L wrote:
> Actually use eth_mac_addr as it's a wraparound of both operations of checking the
> address via eth_prepare_mac_addr_change and setting the hardware address
> via eth_commit_mac_addr_change.
> 
> Signed-off-by: Roi L <roeilev321_@outlook.com>

 - we need a full name
 - please include a change log under --
 - please don't post new versions in reply to old ones
 - please don't post new version in less 24h
 - please explain how you tested this
 - net next is now closed, please send v3 in 3 weeks
-- 
pw-bot: cr
