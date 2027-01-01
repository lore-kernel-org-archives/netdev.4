Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763406;
	b=UAO9+rtqtDjEhxGSq78ruJiRu/zV0MIztbt+DBgMFTYW2dQgcZNj1EJJxDuB55OycuHo
	 zoAe04MuXR6SRmwo2GNO0IfQHWI26HeluCBb5yb6Vu6RaqNC1bSqUxE/hIIZKgVDzBEYr
	 aQIchulweogVF51ozj307Tdg69wDdOlZ5Tdb4GLzHtDjfLtnjCtAfPbjB/RFb7JEA4Bd8
	 vN9nGvAm6Zo9BMUjtvkAXTumsppTZdMeHNnF1kvh9OJRcVZ127ciZiQQUJTYX17MCO0qz
	 NGpQecgJA1MaqKsUYwtLSpW4RH4dtn4zSda5MMkATcGScbOj5QQXA7Mja8FVHiokHkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qSzbglgJ8N77FCtIGllkhhfBlavtF+i/eDw+d6rRuL0=;
	b=RzDbIfM+PSlxMGq3XBnJvWj5dAzVGxdM42so9A6TXSGCIqnP0U7gJ+Jna/d03kk2HIga
	 NNy9Mo+8uqwcCIw9nin7neNZ/4n1Mv5PnVJlZg/99VO08c+ZWackF9iT181YdPvj4d/af
	 7PG3iYru8vtiAf6mf5h5XlpZUhQFjE6nV1V8NfHAdWbrA7jTpz2y54zjgMTwM6SH+P3Pc
	 3Tmgtrvpd7nRsh3++QESy3htuWQ5JdWo/ShEZSZ7V/infmk6OS2IUZfgdjiFHXO0BmVO/
	 YTiCBTlLjIyAX3rKv1vXM7TN9ehc82wugDbjpyJdwlzUrYpomTYGlAiRyuUR5SKQguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTjXBw8b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72556606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 00:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTjXBw8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0699A1F000CA;
	Fri,  1 Jan 2027 00:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763406;
	bh=qSzbglgJ8N77FCtIGllkhhfBlavtF+i/eDw+d6rRuL0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jTjXBw8b81C1coqABYY02gwgxHqmAENv0zktIYzrcCXLswg6aBCUSRGd+jNqNmo0f
	 3wJHhpYbyKyrvgA2OwDPiRN6xHklI5+4ITLrqHqTFxNB/sU69tqA2cET65iN18gCfd
	 YEU0hpA7yhXK3R5TOUo4mZpK9FAzqnr33pO41swoBd6HosPxxoPXTbqpz0VcsRa45G
	 FiAXghEpxsFwy0fmjc6mGNEeCBRtnilex3bPlZwL0aCO/nqvcG3RAYjiWBhhMWOVFW
	 KCvw7wFpjfXitoTfAHnIdI8NEnKtO6BWVG8kX/rytCj3jWCQnTIG0QhFT+9FAEY0R4
	 +N1sBPkHD00Lw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3EDA380820F;
	Fri,  1 Jan 2027 00:30:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net] tap: complete the zerocopy buffer when the device is
 gone
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179876340479.105386.12817474262449375726.git-patchwork-notify@kernel.org>
Date: Fri, 01 Jan 2027 00:30:04 +0000
References: <20261228202512.412685-1-omermetekaya0@gmail.com>
In-Reply-To: <20261228202512.412685-1-omermetekaya0@gmail.com>
To: =?utf-8?q?=C3=96mer_Mete_Kaya_=3Comermetekaya0=40gmail=2Ecom=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: willemdebruijn.kernel@gmail.com, jasowangio@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, cbulinaru@gmail.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 28 Dec 2026 23:23:58 +0300 you wrote:
> If the tap device has been deleted, tap_get_user() frees the skb and
> returns success before the ubuf is attached to it. The ubuf is never
> completed, and vhost_net_flush() later waits for it forever.
> 
> Complete it before returning.
> 
> Found by Sashiko. Tested in QEMU with
> vhost_net.experimental_zcopytx=1 on a deleted macvtap:
> VHOST_NET_SET_BACKEND hung before and returns after the change.
> 
> [...]

Here is the summary with links:
  - [net] tap: complete the zerocopy buffer when the device is gone
    https://git.kernel.org/netdev/net/c/e77151f45808

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


