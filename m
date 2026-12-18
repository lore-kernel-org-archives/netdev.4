Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611119;
	b=XsdjlQFBt23W5w/5MvAkL2aWQb/3W+AVVIrbV+1nS5tAv3HuoZB/4iBSDgFwW1j+kdYj
	 8Tm2ebuKo28XzhELSV7LW5lhwrNGNi+d++neQH91000aGcebK2GuoW3N7nuHZlAKlVixa
	 USxXC6e6yrVbv3KcZXThcLH9zj7CNN7EE4xhg4f40rycXobwMxC1q3oPMO4mQ0EiiKOJ9
	 qgXGITpsesNAV0kgZ5gCuMUcO2VFwaeC+ddDcJgPhYeRSvQks4q1eELmVCRM7WY0ivQR4
	 G2R5eChZF71yhBM56vZPH6/HXukEaWWNGOLmO4/zU6KhH8sgsjqTDFieL0HTW1Behdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611119;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=GKUufHxs9z70dsH3iv/d8iwsCM0YeK1xTfPJ9TcjBUdnOMdkRg79qgR+qXErx/XW83lP
	 yZHcpIfPYTLzIKJf1lDrmjrOu+ZRl6ByMFUNv2NrsVbtKBpGGuAD33f0G1ox60LqdzK8i
	 nOxbBaIwCRGkMuNs4xnAh26/O85qkJ0Vaznzg4ZxPbs+qzzUSQfnHu1QVwTrwXthUuWGe
	 DeQnHUfYe0vjU2iVHDafkSACU8nLLuu9W5PwGycMO2qxGvM2AcjHR9v641CXRPgb1hRaj
	 OAc9VlhYhtBOYu3+5/HL4gWi9Yhu54nhRqMLaFUoudCEgPMkWVEa8bzRNh42rq99+PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HR/FeNf+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FF1606A689
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HR/FeNf+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A9361F000DB;
	Fri, 18 Dec 2026 16:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611118;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HR/FeNf+kZ/rCfGNwPmF9h/AXWbSonEw2LhNc2YNEoJgHG7rFcNdfTOrISjfxGdFk
	 fsh6LyTQrkqR0qy8cx4nLoZobpXO82GYfMefN6Oh6pU2EdTqVS+M91cWukCmpTVNjI
	 CtAZuWXzZ+lwJamOezg7c9VrkFRH9k3u7w6ePRV6ZgyX48CJX9Sq/7S5cNJRCaqWtm
	 2LMbtP0TUI54Y2gqOS0Lb64Rb2awZAFBmhvlXyO9Y4hZwObInmS6ZJlHR5dfVdTWeN
	 vwEXL886H0AkLbLJjjAKn7meTtTuKI4uorwc32SpTrf9UtLQWf7w63wzNKdBQvdBHm
	 675Hr1d4nhdWA==
From: netdev-bot+sinfo@kernel.org
To: Forest Huang <foresthhys@163.com>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Tim Bird <tim.bird@sony.com>, Michael Bommarito <michael.bommarito@gmail.com>,
 netdev@vger.kernel.org
Subject: Re: [PATCH] ila: copy skbs before input locator translation
Date: Fri, 18 Dec 2026 16:25:17 +0000
Message-ID: <179761111762.382735.18211203637959278379@kernel.org>
In-Reply-To: <20261218150455.250657-1-foresthhys@163.com>
References: <20261218150455.250657-1-foresthhys@163.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
