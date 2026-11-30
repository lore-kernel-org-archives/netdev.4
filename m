Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055025;
	b=TSEljpCrIRaeBW0Ntx4vsND8oBa0ikPHAyBum+vWjkzlg9wYFidtsLnr8qfZ83pnySts
	 wNmwqaQILuWU0dmkT7kcZ6XR69OyILLTzQc2uvodWy3e83RdTztoiQRewo+zjAF9TKFdA
	 FK71qVjzz329wTC/jFO39yl+yXd56YqAEs/tza9lEnLR++xK0IkTvhIPqfshx6kc6I6b7
	 8WNJE6Yz45quXOdE3spJlEDM1NWev+sMFx/VuvOiNxTNjKwxlac1gvwRWfAaezZ72X9Fl
	 7oaYZ6O0TNalzKx1gKvNSokZpZ3RiKVno92HEOUWL6SgJPLbFkkGMn1gEXQPGk6D0QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055025;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6E3gdKqheHGlMVXWVfuY1rE1/DV0qOugUs7jzGiKhsM=;
	b=CvixP4iZehNvZJ1WC1e/3QmRFyIZFSMWNeqvrkG2IPrWkonKLDfnxK/VwLQSUMeyOp++
	 if0OEW+xqWA9srfjnYLni+Urv/R7eBBOnyyKTkVujU90ejUvaIoLBhKIWau/dWkQ4NxWJ
	 r5/F7TCY1mRO/RUWjUVhw4TLsJP7LWZjB+RKCfxJ1CG4+U72t9ZpRTBqKhJq1ug861m4x
	 fE1FDFCAYpAtKU/GTEt4n0uWFwv+cDfXVJMKztg4MGEr85xOKRUeJBv4WmCrR94ywnEZj
	 mtrXXBnln+0DLWeu3duIXtBSnZbiN+5oZhcjXkA0/X+u4JWnaKrRr9q2DvfXhedu8Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gM4ZHLC+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D936606A338
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gM4ZHLC+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2C141F00899;
	Mon, 30 Nov 2026 16:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055025;
	bh=6E3gdKqheHGlMVXWVfuY1rE1/DV0qOugUs7jzGiKhsM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gM4ZHLC+1sMnJ9z/0k+qOQfi0FGGWFhc+utNXPrOqfPEMA9E97wH2deO67I/UuFma
	 TdoKvRxzfdWvU1+054ds9kl1BKEryvnQaJ93w2WPXZ1aw/lLwj+F8J1ue178Lq4aGe
	 Rej+pjCintFO9ekvEZDkFl9CpGWz0yMghCemc55S6mHMmf7Fx4j639UMlhmyjWmjhS
	 MDhOHYol4k+L64q4I1pwBxSdYITSFymHbqAbDkLUxd/ARSomvGGMWoTA/LeSL6Eswl
	 m36f9g2hmT61lWJtQ+nZAjeJOSqSUicV/JHH6agaBbZcDxrnggcE707WX2lW7Xh8J6
	 4b9LZwv36mR5A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB7FA39E4DAB;
	Mon, 30 Nov 2026 16:10:24 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: selftests: use
 netmem_get_pp_ref_count_ref() in
 net_test
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179605502349.3403811.232712597189496192.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 16:10:23 +0000
References: <20261123192150.4012944-1-nilayvaish@google.com>
In-Reply-To: <20261123192150.4012944-1-nilayvaish@google.com>
To: Nilay Vaish <nilayvaish@google.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 11:21:50 -0800 you wrote:
> The page_pool KUnit cases read page->pp_ref_count directly. The
> page_pool fields of struct page are being moved behind struct
> netmem_desc, and netmem_get_pp_ref_count_ref() is the accessor for the
> reference count.
> 
> Read the count through a small helper built on that accessor, and pass
> it the netmem reference that the tests already hold for the page. The
> order-1 block of netmem_ref_test_pp_page() holds the reference of the
> tail page while it checks the count of the head page, so it converts the
> head page explicitly.
> 
> [...]

Here is the summary with links:
  - [net-next] net: selftests: use netmem_get_pp_ref_count_ref() in net_test
    https://git.kernel.org/netdev/net-next/c/ac4607255f45

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


