Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308513;
	b=vJKmNJ9W6QMlaZpxsmLw2HdodtjKe7tw/fE4h75cJjWeKXHlurRB5ZIiRUnxroszAp2s
	 Pn2TdVI5wmQORTgvegFD8xOCB0KIIRFE9cYFYkL+H/SLNChMSlPP0yW+bbMgmrz/WpSAH
	 eVuQog4MSAuElQbL0nsMop2a9MlcMxmxosJpcDXNK90AO47QbsocDbqBNNkq/aYagWqVd
	 mMqxdd7tz8lOnisss/wDsGaOI6345aeam7WpMiA38UOoxAIEqJ44sU9+qG2QdCxwsgLjk
	 OY2MMaJHz2T/2e7esYnLqmMNaTKB7SSbt3kRwGMs2uefgN30Rql2/rNpumGw3FBVWOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308513;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VMHBC/BdAUWxlL/+HwnMOnUBcmYH/tN1bkIf8W0M7g4=;
	b=zgZTfpCTh/jeQxoAE338SOxcI/7aKAb8QSFfgJ6ij4KTEuANJmHoG2L2b+mhrmMAiRN5
	 YAOe9U+LwtStrPAl3T6qlXbJ5xSzOFJ1gYGi3cUhRpM5mUFsslMH9kZC5lUt2yX8wR1Cz
	 nkRszz7gCMQQX+EP6l38Qm0uluuN2RY76fTLbT6HL9maIGKmWTEKOgcQmzqMd6yTEGK5s
	 x2YR/fqggWrG3BXHkOcMme134xV20veySXnzS7ajtvF6KmD38wKONwcsn3Uz81pKP66BJ
	 bmCKoUnTecK0ec//H2ns6xh0FPM7c9KX2ThkXR7XcqegOpKSY9bLqTNT1IqCm39Ynnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0BJO9fP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85392606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 18:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0BJO9fP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BA161F000DE;
	Sat, 26 Dec 2026 18:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308513;
	bh=VMHBC/BdAUWxlL/+HwnMOnUBcmYH/tN1bkIf8W0M7g4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F0BJO9fPTINa2PsIHT1qSvWWWwhSpbOc7zi4UUuD4ghrWq8YOH30bmhl7ltzTLp38
	 Vyv4jKytf8RJdJEPZieVOleJABmNaj2OEjAtUozkVh1qhvQ5nrGz+Pn8sa9xlJTCea
	 5ne8uzCrtXLYR3vs0BPwg8yuZViO1eYUbpmdZ8Y7heh+L19LRdzaj7AWP8xV55d4tt
	 wASwcyZ0UFGlZhGWA8nX+rJOu4JjzARX4dykADcSJxu4ev/DKZTQxBte1qULeIJTue
	 kgv3Na1fJTayEhSidVoKUeBPTbjtzO52YhNfqNZiYyCBmr3lNs7NJ5OkIatHR9lHX0
	 RQbQiollxifog==
Date: Sat, 26 Dec 2026 13:08:31 -0500
From: Sasha Levin <sashal@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Leon Romanovsky <leon@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Cosmin Ratiu <cratiu@nvidia.com>, Jianbo Liu <jianbol@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>, Jarod Wilson <jarod@redhat.com>,
	Alexandre Cassen <acassen@corp.free.fr>,
	Eren Chou <manbing3@gmail.com>, Zizhen Liu <pointerliu@126.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net 1/6] bonding: restore the NULL check of xso.dev in
 bond_ipsec_dev()
Message-ID: <azACn1h5eEblJtlg@laps>
References: <20261225031758.2043429-1-sashal@kernel.org>
 <20261226095818.3db13d55@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261226095818.3db13d55@kernel.org>

On Sat, Dec 26, 2026 at 09:58:18AM -0800, Jakub Kicinski wrote:
>On Thu, 24 Dec 2026 22:17:53 -0500 Sasha Levin wrote:
>> Subject: [PATCH net 1/6] bonding: restore the NULL check of xso.dev in bond_ipsec_dev()
>
>Sasha, please slow down, we don't want to see more than 5 outstanding
>patches from AI-based generators.

Ack, will do, and sorry about that.

-- 
Thanks,
Sasha
