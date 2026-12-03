Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317324;
	b=pdNSGujfJAsir7ZRJnc/CHHEBN7SyCB6aWxvdu8oB3QF5TLU6ciKHiLWTza6FfIgfhdZ
	 TUyK2xTqBGEr4AFOWdLLQiGdFNgITXhXKrZGyZYD9hoAygankfKzlsf2DJDNjN5cLmAKd
	 qWd54N9xQQRbblBD1jjVsVaZ4oerQ05MxoGJae9b8Qy6HXv1Brcq30LP4FnypnmbYTikW
	 /J3KCif81O1MkWE2N3ZjjLLgqixQyQvebSSks7qnIAXNKtphXAXsYrFIgEj48VW6V0oho
	 B9xbYnZZD3E11/sdxO8sp9x0XaxbUZFr9wOOfwmyZxqQP2hU7tusCWUNRmk8HYa6YRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=t8XhjQPpoT3GeK48H1vZaEK4SEPydnRLCJZ+zz1cMX+Bhu5gtHuL0NWylV9MjBnthw5e
	 XTNAcICK8X8bSDB5Hrbx69I1rKtWuZhH3X3K9Y3cr/77LAdDuzPV8EhmvmCDj7aN8zQ7s
	 W1v//SLmTxnOt1k3huGptKBNcHFWNK7Qj8DF7CcEV7kL/Lp7FV+aXQsTBTBybV4GIqs0T
	 M9dGTeUIVlBIJPi/9q6+DkagE/DkFz7kB2NlwKfpTRe+yjb9jmhKWIxEJfNJAi/HrqLUC
	 +dRoX1x8K0tm4rJPQbUF8A2xjFV0WgMxsnnNq2JfLXjT3noVZNJ0+7nk7E5pYuqWjNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZ0PzkUV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F27606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 17:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZ0PzkUV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77F9C1F000C1;
	Thu,  3 Dec 2026 17:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317324;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZZ0PzkUVl+Iv6BE9e8e0PomN9aHZrXRXEa3zUHEB7s0hzns1ia9kOYg4L2m9/JxE2
	 s7MiXDEqDF1b0CHWKU8WXlssBHbzCdAlhq2UxnxqL6fysgwIa3neK9OwrkkPQ7wu7v
	 e8eGWoCD3eDbLor/APV3UZaJUwGRTOo57eewMvzF0dlqno1pjs8bQaz1dT690LCwR+
	 MDG+4vURyYBHHbxIrvgcOsD2B/lJn0o9GvMEt6qx9jfNKzSp8LgT1cF0Rp15gruT60
	 bXmL2Dk2xqT9OHvVmjRndxrAIaN+bgoagifrinooNGVYhm7zAGGKyeOKV1wcQ3Dysy
	 FC5NWON22IvpA==
From: netdev-bot+sinfo@kernel.org
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 tuong.t.lien@dektech.com.au, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net
Subject: 
 Re: [PATCH net] tipc: Fix skb leak on multicast synchronization failure
Date: Thu, 03 Dec 2026 17:02:02 +0000
Message-ID: <179631732293.3305.14318869357321366702@kernel.org>
In-Reply-To: <20261203165440.1053583-1-haoxiang_li2024@163.com>
References: <20261203165440.1053583-1-haoxiang_li2024@163.com>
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
