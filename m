Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116786;
	b=uL060wnBheclwTn1JoNIWF6A8ipCeScYTPjb17mu80FKOlk+GH6cVpUyj8iphsLfC3cf
	 DCsjBTrTd2sPmFRrl0sXnkeNtAt0lLhyV5AnCCZP8nrfTPOu2WsqL/t1dFoxp4AwfZ1xj
	 ilIkR2eBLZe/NO52ctQ+1W3E6j3I5D7fw7w23tKwKeoC3JbjIz+For77rjzEkY8rDIaqC
	 6fOOJB5Hpvod+rwtyLksDw5bOvOM0+KI9SEuLJjuJLEyRmKRY1aVxFXeyk7yD+hQRj7Zf
	 P9I+yTvn8uajyOOcaMeInJwM+MJrkP1EbA84wgGxZUnOkPMUue3bU+22NTgyCdBYVxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116786;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UFjTH2I3ihw1sNioDAHVZeCiAZ/+lqXAKgX0K5HyqYc=;
	b=iI0Ijnvt15cj0g4YxeJNSfuowUrvjIMLtFoMeZPZgrutVaKqbhC1MZ+cEpCi8QHfJNNE
	 n3H22Ie7eccBe21sHt5mSr5GQOy2xBOjHpCg1ETIzSpBrB3sG02L+e9Yj7kbhxTRl46AD
	 n9YFF6qGG4EEAF+dSJhRKQvNrdmzLUmb12ATJuA0f11sQlfXnyrSi02NAoDNvqwnPFD+q
	 CjXCbFkrX1D4t11cUoQ3ocRD+owxSzL5fPm0BI677gUuTO85PHPXuH7KtEBLvY3I/8PkN
	 xThKsZRtZDjUYJUP3uMt9L7o6fFP0XPkG/rHxQCrwJn2uk363AyZmdcz6hf2dEAXV6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWqZtbXp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DC3606A326
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWqZtbXp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BBD31F000DE;
	Thu, 24 Dec 2026 12:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116785;
	bh=UFjTH2I3ihw1sNioDAHVZeCiAZ/+lqXAKgX0K5HyqYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dWqZtbXpbHf+/bDmT7uOC1jfkRlrf7s6avVp/xjkox/zgrdZukWZLjK5iMWUl2ZTf
	 GgNXnNLJpNjoND1hAGor3vSiXJod1L30r2IbB5Lk6r1M9U4y1GE/qPYyGJF3OVn044
	 gts+OqPj8+mA5bTWK93PuDsek+NhvyHuPzDs4iIOU5SubjZkRTZslo+BWc5ObYpcnM
	 eGJ01i7gVObwv/kvjMvbvto0zZyTNhlTN+QZNzLOqJKcBjgDRKKevx+y5P/paLMdzm
	 WnsVRyzDczsCo9DoGvysfgHAoFdlEOGz8wlf0IPbK4I+mWumplrFvGPh6sxGAGnOKL
	 NK/hh8EfW4HtQ==
From: Sasha Levin <sashal@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: sgoutham@marvell.com,
	rkannoth@marvell.com,
	gakula@marvell.com,
	sbhatta@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	hkelam@marvell.com,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] octeontx2-af: npc: Fix lock order in the read base steer rule handlers
Date: Thu, 24 Dec 2026 07:53:03 -0500
Message-ID: <20261224125303.3896346-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179799039908.179043.11110292113084576246@kernel.org>
References: <20261218164823.3544575-1-sashal@kernel.org> <179799039908.179043.11110292113084576246@kernel.org>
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

> - [High] The fix is incomplete.

You are right, the two MCAM write handlers have the same inversion. v2
will take rsrc_lock before mcam->lock in all four handlers.

pw-bot: cr

-- 
Thanks,
Sasha
