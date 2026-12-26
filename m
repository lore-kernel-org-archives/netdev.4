Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307900;
	b=WeQ8cVd2OsNtxMVJ/IT6gs3yWpzdgKiRDI9oNLhiQZqYDQb7slOD82NN39BThD3Fa2xU
	 ABJTCRjN4rnhttLVXT+Yt54co8v1mmXYyQdUkxIaBQ1LuqQmMZdn3EN5guWVCcQDiIZPR
	 HYAT04OX/MpcvfsShTSn9k06o1iVFSirKG3l8lRB8AI0GLnq1nC9CHv1O/QZigK+uB/FO
	 VW6M8ZUOxrkdYnJ3cZFnNH6sgyppvFkGC1vV5WnBlIxO64qZIMFnRDqHwj23hjLvJn2i1
	 WUq1TD1u0dQMcca2LMuysR9SSTYGG+61hKmNvZVFG51QhD0tYO0B6zsL3++ySvfDfdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307900;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=f2ouVv3M2pUkbydk5odvmB92ZZPh6Hp2S+wPGmj8+I8=;
	b=yC680li9PgYKPG+bfjeosIFcHfNadSSCV5EqU16N36Bgv+27LA2CzvaxoCuRN91VbYdq
	 VB8dPK+ZGDLG5sHpwhm7Q0TZFJqF4UCfiRw3JHCdSlsUFvP4jYp3XQMO/TOhOwGlQwqrg
	 oi4QQwDo+s8RyR/jE+lq0CEin1+cx9+ClQ4ACDQ1GyfIPharljQxHKqeTvFq6sK2ynY3E
	 avVduXS0Q+Zel9qx3H1nPTJZalPOdfnnfXjfuQ6sb0C3Jbydo63/Rj73AHcFoh/FGnOKd
	 QBpaJIZbXwU0UZgTWcsnvAC3RrpKhKb4cxTjwWXQpExZPZ8jykf8ilbZ6iLKez8veWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZeuGy3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2FC606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 17:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZeuGy3B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58451F000DB;
	Sat, 26 Dec 2026 17:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798307900;
	bh=f2ouVv3M2pUkbydk5odvmB92ZZPh6Hp2S+wPGmj8+I8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hZeuGy3BOujF6gKwJtTo/rfpw6Qv/0rrHjvmat1bwqnMIUdFss6akmBNI1JKrYSIL
	 9dLeQbKBTXMfnMaKOeLSwd28cs+4Y7XUdjA0vWWJxTNIiBOFkA+Lpbn1d1oXOol03K
	 fKapR452Jku+cEpkrbWHfY8hHiuvQeDYySB6d8461n0Pk7mOfcpqlC7HwOWAyEMust
	 eesJfwsjBp5ubky28YVZLKySdJB7eAC2M58HInnG/4z1alEwbMKEnClpy9J82iZU/E
	 GPYX14XiLQ4IXP4X2pc/Q7LI4C38Dp5Qmuzc2hE4+kmrNd7mpC5kmy1Sw7YcdNrKc/
	 ZDU3wTCnFMj+Q==
Date: Sat, 26 Dec 2026 09:58:18 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>, Nikolay Aleksandrov
 <razor@blackwall.org>, Leon Romanovsky <leon@kernel.org>, Hangbin Liu
 <hangbin.liu@linux.dev>, Steffen Klassert <steffen.klassert@secunet.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Jianbo Liu <jianbol@nvidia.com>, Tariq
 Toukan <tariqt@nvidia.com>, Jarod Wilson <jarod@redhat.com>, Alexandre
 Cassen <acassen@corp.free.fr>, Eren Chou <manbing3@gmail.com>, Zizhen Liu
 <pointerliu@126.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net 1/6] bonding: restore the NULL check of xso.dev in
 bond_ipsec_dev()
Message-ID: <20261226095818.3db13d55@kernel.org>
In-Reply-To: <20261225031758.2043429-1-sashal@kernel.org>
References: <20261225031758.2043429-1-sashal@kernel.org>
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

On Thu, 24 Dec 2026 22:17:53 -0500 Sasha Levin wrote:
> Subject: [PATCH net 1/6] bonding: restore the NULL check of xso.dev in bond_ipsec_dev()

Sasha, please slow down, we don't want to see more than 5 outstanding
patches from AI-based generators.
