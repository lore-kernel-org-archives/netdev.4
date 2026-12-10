Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903553;
	b=h/lrGoPYxRVN8da70JMyTGRvScxzt0thRxEWwkIR7XUWL/qOKLMZzjCTNxwoqwk8IAts
	 Fs6NXFbrrSSnU8kwahWWGxjWNwak6pDDT4G2wdlQqslpRvxlPOj3wC/OaY0KlZXEvJ78N
	 YpyPyaATlg0M4Z+0dDvuofWiGsO+yTGV+AMpfVluLIpG54no8VKB1nf/aKA0pGQQof3p6
	 Y2fsNImWhDHmUtDx98G7LX/l231JNcYvgX3nNrFKA1sSVz3cal+7n1k6FjbxzSUIoix3g
	 dvuiXCtA7Qe9eiG5K9enze3sAVnN/ZkJkf45lk8eZAWi0BOTAUJdJwP6cNTSejYkfNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903553;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rFqJCIDKJ6ejWuhhDZ7mTstwFQt9NaRj454Uxw3DW8k=;
	b=VdHM9hBJDPz9PLr63u4Ud142/LZQov07vKAnRLJ2h8nxTwZm69ODoy+oc9Htfd03h6Zs
	 O+Yg4/6oHl16oGT4fzd6aupVNd+aHo1USs1UL4ER3qHVbqrBGO4eTPiWVEbbFnRBU14BC
	 XNS52tRLAbFkOboJ1JcsPvzmbyyFLl+zQ3bKA7y4fWEuagR0ppplGqSHyopO7FQkY8cvP
	 FxCnPo/8TvxJA/v8bji8BQqu7EGXmv4GxDM8X5LPlAlYAaYXWyR7XwlirgNMbTpJIbcZ8
	 Bx+9KdVuK5MCW3sP9vfVu+0LhOCcLbH3TYEQhPPs/gOALXBsxh4HfJHu7dAkfBttQPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HR9uCcGQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C209D606A31D;
	Thu, 10 Dec 2026 11:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HR9uCcGQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F3271F0092B;
	Thu, 10 Dec 2026 11:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903553;
	bh=rFqJCIDKJ6ejWuhhDZ7mTstwFQt9NaRj454Uxw3DW8k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HR9uCcGQYKuUPD415GsJkHK5N90ZRXgWouP8GvT6LOTqb/sobceIFG7bj0ru+b5Bo
	 W3IwLyFguMak+cBDUrtIRmq6nLnzgs1VXpeenQN5uz9eCyG9LqgM2IuRXo4dL2586V
	 ZL1qVMVISiZEXjdmsxsQQmJuwQH84gkpSeq/nfBjhofwjS4A+cOsg1Ia+GnRA8nuxt
	 Uo42EAkQo/X/pa68XMlnzNvjz6sK7ppAbEnFWPjdeQwTTl6hjkI4AfZmNRtIq9UL3P
	 Q62N2/Yb/dsxbSTyS55YydYkuf5BqA0sSc1R54TKN3zHmJobloKTUIP100ArS+O+DM
	 JrvVtqA8YaacQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BD73811966;
	Thu, 10 Dec 2026 11:52:33 +0000 (UTC)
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
Subject: Re: [GIT PULL] wireless-2026-12-03
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179690355211.3049574.270405688297866548.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 11:52:32 +0000
References: <20261203171941.48777-7-johannes@sipsolutions.net>
In-Reply-To: <20261203171941.48777-7-johannes@sipsolutions.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: netdev@vger.kernel.org, linux-wireless@vger.kernel.org

Hello:

This pull request was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu,  3 Dec 2026 09:17:19 -0800 you wrote:
> Hi,
> 
> Some fixes for now. I may have more but they may have to
> wait since I'm not at home for a while.
> 
> Please pull and let us know if there's any problem.
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] wireless-2026-12-03
    https://git.kernel.org/netdev/net/c/08d0d57c8b4e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


