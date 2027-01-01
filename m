Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813559;
	b=4Mm4qV22P9I6njLr/f2NJ89PQ5pLR5psDudBEvXdnBrv3GADlqypqQeW2Wge1t50uZNz
	 6Tv4e1wzVlr7r9o6Z/Kuo7cOgXGJHpH/a+oMworcyvM0eRvcwaF8ADkEGYZ6DQoDKSl35
	 YVWZ+nrWkPwwgqniSULw3bMrGi8Sq5c2CD4TnqOJnI5vN7lIOY/4kMZ4JBl6nO6bKrCt0
	 zXACVDR9On+hIAzOpx0Mhzcz+0ZFIeNhVvaietVsju6kXi1zOCNYRe/2EpWbSO0Z8jDqq
	 My/GRhOudofhvKlHuHiVek+aMAlV5Q2KLmEkqG3Dhq+7NRsxvriw7dmuvJ7rnB4mzqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813559;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=sdnK7vu0lJt6z5TW/VOjOnxBAQfwuh2fYtiQeaQKY9bdENe1huMjC5PE4yg63Lyw3lkA
	 IsjXc3V9QB7KjmsxAFTdziT3oQCei97WniVLzEO+yFEQ5wrSMyJz5thAKa3JmAWNRB1Ys
	 +Jx6UXpo/Xc0y8QU6OXrGb5sKaAjbqZJ3WErkdHs6gh8kdl+gKIgQMZoBoTJWb6l1kugt
	 J9u9iHw/T9onDEmgKh7qWaa59NwlVZjRW62HzZ3PUBliA4d7yCVlVNNOSQQLzoc1XdczY
	 J1WCT1u60OrfTgArsFBvoy6ouFUOVzSq53MHTYpKzpoXZua9tfccBetUWsSi4i2LxAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6ySf+La;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C4B606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6ySf+La
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38D341F000C4;
	Fri,  1 Jan 2027 14:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798813558;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b6ySf+La8tLAJm7txLd0xa54bP74dKKHiXlrBjSYroEleEu+dU3PBKu00AARwNH3q
	 Sic+577vBKAhvLiB3CZTuG+SbEzoAIGoZGoXGArWY1d5gsbau4Af5p2g+UQ7bWzmrb
	 YO8VArLSeHyygIJl2bSbwAOC/1rHpF0mGfklM98qrCxe1U/UGDuvp4hAsdgaF/6IKp
	 Kbb2AfozjQFZWOq81ZHn1iryn9WUgQutD5A+LD8VQanzfzyvANjUdwd+6+21xwRL+R
	 XABN8kH/y2TSRDEjKNzPAtRgy4otuUEUTwY763CduqymTn/TAwIjaHouYMikQO2cZ4
	 RGkeHjLnxHvfA==
From: netdev-bot+sinfo@kernel.org
To: Zizhen Liu <pointerliu@126.com>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH net] udp: unshare skb head before modifying headers in
 ufo_fragment
Date: Fri, 01 Jan 2027 14:25:57 +0000
Message-ID: <179881355769.3287.748993529602267403@kernel.org>
In-Reply-To: <20270101142221.3354869-1-pointerliu@126.com>
References: <20270101142221.3354869-1-pointerliu@126.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
