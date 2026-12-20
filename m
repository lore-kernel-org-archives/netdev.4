Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780430;
	b=E08tbf60oL41fiWR2VhqdhFN04/gSWaaJ+77thVRKVgsgK27Bs1CYsrWafItrPZYzKmj
	 K7Mr9ZheafrJfLx3K415leN69YMaIEhmkvxiX87wIpjnl0d0OUI20JNs81VQjdHI6tJXD
	 JiOZ6K1XOK1zKWvtlLnvD7sNByJX9EIOqXN02U/cavP/E8p+o5CbuKMp76PgooYdisE5l
	 +9GdjQro9sn4T8oy8JRtDvQK99y9rg2AP6Tr0HPylN4v45BEOA1EicOSNr9wC/lXf1SJF
	 Fd4IUMmzQxQHrsVDVvFl614jOY+Xv9zzHryTKKtaje7vqc2mxgzh/o4LUIDAHs/C0cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780430;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XP6VIixKJ+IdYu94UyHW1oPiIMktN8WOJpRezgdtRfU=;
	b=Fy66KOiEPTBTsceeDbckDFCNR0+6WLPvNZC1VATRJI+2x61c5+kgBszcWtp46S4eSmDC
	 hn0LCzCUcvWnUuDrO0zaMX0qKlWtUgJTC8KACi2rxPyiXnkf7H+lag7MPUYPHFohl4Lr6
	 kazJ3999fiVljkpg+C8Du6DJww3KW1wRg6XepaTwa1B0F5B39SJsNLjRLpgYgDsc1Eabb
	 4BTTFfXg6QzhUoGwzcPJqyofc2nxqUpYt/se9kz0Aqx/MdLkXt1dFrSvsRtojHviJP3rn
	 2M8wF4QewguRosxZDaf58vzGow0bmEH2HsesGGw5QwAVxTpOWgaB3cj+05vaZq/+rrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPzuTaBX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6557F606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 15:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPzuTaBX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A372C1F000D9;
	Sun, 20 Dec 2026 15:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780430;
	bh=XP6VIixKJ+IdYu94UyHW1oPiIMktN8WOJpRezgdtRfU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gPzuTaBXBrWHm+mEGvrDmn/P4E0DhJA7pQg+uBnvWLlSOk1yN8o4S1nMnZHvpJ66b
	 insatIWqvFtoezlwco057lu/nCIL5eF0zewRzGYPnecKG44VHsRCtnrwhpyck4Sjv2
	 86vFXj270h43LOlS7PDNztZp3d1stVYhD6uEC79++lVm2bqedFb5E5IFuIP7sF8YUh
	 HMbF2055hOyNOHPYVRfXlNTA0e8SpaSfGCz/HGD/647wjEfhqMnI9IVM1b8c2RRG/s
	 UsZdKr2mN712s7XK+HkChWm4p1z45Gc28DZvlf/c82CMEpBYzq/hiBix5C/K/d9DbE
	 n0CvugzSS7zzw==
Date: Sun, 20 Dec 2026 07:27:09 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell
 <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Kalash Nainwal <kalash@nexthop.ai>, Kuniyuki
 Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH v2 net-next 0/6] tcp: Sort listeners in lhash2 by score.
Message-ID: <20261220072709.3411de18@kernel.org>
In-Reply-To: <20261218024919.1313996-1-kuniyu@google.com>
References: <20261218024919.1313996-1-kuniyu@google.com>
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

On Fri, 18 Dec 2026 11:48:29 +0900 Kuniyuki Iwashima wrote:
>  include/linux/rculist_nulls.h                 |  21 +

kdoc warn prevents AI from gobbling this up:

Warning: include/linux/rculist_nulls.h:155 missing initial short description on line:
 * hlist_nulls_add_before_rcu

Let's wait for 7.6 with this
-- 
pw-bot: cr
