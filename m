Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503967;
	b=ckXDHPv0OebVjQinkSkksdxX/16aBV7QqI8pZT7lgvLFllwxrpQ1ftB+EULb9a9riWzi
	 xx1UGkwN+ub7EJiea6DpIMUewXPn6Q2kzHzVK7Sf701p8w28HyqsNwGXcme4MQzLGflJy
	 8i9Y+mA3B9igibIwJsNaD+Abjs1V73SiW9gCMiQbSFGm1aJKZyhaINkHxyYL1zOZqzRqI
	 HEVeSNT3SYHCpNxEzxU+U88IXeDyb3P+TBTeJqKpkp4hTHnNqf3/3pSRwbDZVi3kEEjHY
	 QguFzyvpcZME/ev8XfRhx5JKbnRZy/QNRg5j3cgHk9qaZ4RsykFYxS61r/JHY87ffAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503967;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3seoKZL3BXmSeJgq2vmW6P+oECxZm6mnvyI2nXFG/7w=;
	b=sebDMW8ksqp2coTFDGjxv0Or4f2MSfiGsIJSyZBGPq/5ZuDrrVvjKTiuKIHH9G87kbZM
	 ue0lKZsDPlPkSmQBuyPJU+bPRfI0GDxJLkOnAFMxFRcxxLYxzyrHWnXmO2bPDo7Ike7Ac
	 rAXgo7uyr6zK3jyFW2bntqFHpPIw0vskDbpLwsnb5Sg02crUhMrIjhMFDRPdi0lbHXhk0
	 FxzkZXtkntqEM/RnTWVnmMERGXXTQC4HP48EYf0eOlXvf9evcJ3kzK1jT4htJkscuGijJ
	 7EDIxPHbswG/kulDHEPiD96yn5XuiUR+LXefyQZAPBXkwffRUvUzgOfJCDxzhwyXm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ey8BYDXT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46776606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 00:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ey8BYDXT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 917C31F000D9;
	Tue, 29 Dec 2026 00:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798503966;
	bh=3seoKZL3BXmSeJgq2vmW6P+oECxZm6mnvyI2nXFG/7w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ey8BYDXTrzXy/gK3Ub5AvzTAbM0ePmoylE3yMMytQjYvGUNZ88Az8oLAhj3yZP4Uh
	 C8h5V8CSu8aigqZloD6tsXS+PZPlEjN8+bdrcgcqcricZeMWgmZn3FIL+EpJdRlqS7
	 1Em29u09lPVnkj7ADcA1BkgO8yuGhRAPbc9LxZzlViTwJrQ2b9d22lAryL3f44bg27
	 Web+gu4iJwxikJG/hLpLJ01ZKR8EQ9Jqg0WYA6ZCrP2/47Y+UCZConO7g/hH7poirX
	 Gyud5GBHtqi8Si7iIHZRRKO0WtJDK2FzUQz9SncNjUuUQt33v4Bqx2L8DjB1in7u2x
	 tEEPI+O0SLprw==
Date: Mon, 28 Dec 2026 16:26:05 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: David Yang <mmyangfl@gmail.com>
Cc: netdev@vger.kernel.org, Jian Shen <shenjian15@huawei.com>, Jijie Shao
 <shaojijie@huawei.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>, Zhangfei
 Gao <zhangfei.gao@linaro.org>
Subject: Re: [PATCH net v3] net: hix5hd2_gmac: fix memory corruption across
 interface reopen
Message-ID: <20261228162605.720e7f2e@kernel.org>
In-Reply-To: <20261216220729.3247246-1-mmyangfl@gmail.com>
References: <20261216220729.3247246-1-mmyangfl@gmail.com>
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

On Thu, 17 Dec 2026 06:07:27 +0800 David Yang wrote:
> The block does not releases fetched descriptors with
> hix5hd2_port_disable() while hix5hd2_net_close() releases those ring
> buffers. On Hi3716cv200 the descriptors consumed at the next open
> carried the previous session's stamps and the received frames came up as
> slab garbage, indicating possible memory corruption.

Sashiko seems to ask multiple legit questions here, please address
-- 
pw-bot: cr
