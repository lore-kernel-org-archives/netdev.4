Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599830;
	b=wsrzxeJq+lTvyPtsFJS+RMjf0uKAZMgP0rTcbe+BYLAJxRi6W2d8g/7kzMNQcb5Lshcd
	 fZR70E8TNmjoXyCKxefXByVzDv3+qJzluRnNHwxYv8Qx8BFgLPV9cpjomhtOzqSAfaSEV
	 Uy8WQ9CcD6AJzE8ubgcHbL+UO+qReKFOhKfP+Ez5Kk2C2zkwOfh/dyGxyDFxu8ozHCBzp
	 in0uig4TLkjQTZ6IDyIi71GrmhaJEzUp8N4yAYsh+KYH6c4pLLlr5OVGO6kcA+yYb155Z
	 06NG+RZhwdSllhjKo/0mYr7WMjvBMpBBUSTIhZuQc/8XsDn8wHmZ7PjmBSFYQZfwkjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7Glzho0IdnRS8uhyfJC3UqY3+Fi/HZAsjsWJ7JUWbS4=;
	b=T9yw8TlwaJy6HCzKf+BKp4jtCARV5Ij2NXak+0rWAGwnSmKO4dCEYYNZjXZoA4IsbMeS
	 Oh4BA6ZVpGXyhhpJA2qHEgywr9xf/6G1F7qwZL5HYMZVujwxBBL6I7tGxngyuzVoZJ8BT
	 lOoMHwSpv43b38I17NqrXRkGw9d91c2BkCbbj//xweh1iEpzB1ND2aR+/mRX2bx3u8R1B
	 pooVeH7pHxvs+3v8sKJi8YJRqwFlWTdTKpRCjEXlvBM2sSOLLmwB135QyLReFIyVLGjV4
	 mrcHcyxcJdLnNvR5vlGdxZ98kYwJHZxU2iSMNhl7zRZzLjin7/ilLT3u87MjP/9/r0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxBW4344;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC23D606A337
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxBW4344
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C9031F000DE;
	Fri, 18 Dec 2026 13:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599830;
	bh=7Glzho0IdnRS8uhyfJC3UqY3+Fi/HZAsjsWJ7JUWbS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FxBW43440wBV0Z42geIy53tg3PgOxnZ+2C55gZ2ved0Bbw6v0k2M2DZlUwZ/nq8l5
	 +OysmpiwQQ3ZvGrmfZa3aicLur0vQCVwl2f6GUZNzK8nWSYi7MWx91Y0qT/Tha7JUB
	 Ux9mFWD3csjoi6EViiSgNyv6I4EmjSHFWI05M8WGAJXi2gm5rGXxC2okOAsdRbzEHZ
	 MCtrHJiNmYXFHQig+ogdeG80uDc0L8NCQftiV6ggOfQFlbsAInFT42m8PI6XjfZ5kc
	 2wswC9y4bM5naUBNjGfzfndHunYvK77TrPn5GqOG+hqPQtRaeoB6seNhDQKcFUZKrz
	 wbtJtRio/7o4A==
From: Sasha Levin <sashal@kernel.org>
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Francois Romieu <romieu@fr.zoreil.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: niu: take netdev_lock before np->lock in niu_resume()
Date: Fri, 18 Dec 2026 08:17:08 -0500
Message-ID: <20261218131708.2916040-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179751287959.3303.1824173288413805797@kernel.org>
References: <20261217130423.2741683-1-sashal@kernel.org> <179751287959.3303.1824173288413805797@kernel.org>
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

On Thu, Dec 17, 2026 at 01:07:59PM +0000, netdev-bot+sinfo@kernel.org wrote:
>  - Whether the issue was actually triggered, or is only theoretical

It wasn't triggered at runtime. slockdep, a static lock-order checker,
flagged niu_resume() calling netdev_lock() under np->lock, and the code
confirms it.

>  - What hardware the change was tested on.

It wasn't tested on real hardware, it's only compile tested.

-- 
Thanks,
Sasha
