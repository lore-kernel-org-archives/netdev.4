Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650120;
	b=cSFZu9PWsVP9JZkvZ3fC7pZ+JJjtlArbtsp6/gOMu4FvfOsUJ7SNE+dYEsuTq3Q/0RlG
	 H4N52XD7FZGWkSgj9x9Q0tRzY1hiT4qOhjZpohHA8zrwWYQlpnSBHj5ZToRSdcFPlecZs
	 uPS9F5EtFesyHz7uL9v9a5IKAGW5wczVAHvVtYHEGeSe2z+yf0UeKC/kDRwCMAbBfi+rP
	 2ABSQNVVxrr9IPH0H+QHKv2e4iJG8i8TkM0ai4G5+e27h4T+4SOWy55Qas7XYErpnxiIh
	 kK0tV0iGqDYFm3SoQlv6q0tZhngTjGnmBhu50Pe+fVLk4fQXWbFWYZA5ITdJ3ofgokQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=NjuJ/lUnqLGnLeTocW5haga5iFZjNLZNIwPtLebFsBVyVhVTNhMYPyR0mQQK/jVNjGa7
	 yKcjcqi5fy38xsgAyyptibVwxL7upmxChUKBHbQStbtb6Kmqjcu46HIeAJsYMD7C3IGlT
	 6+kQpvF3MIQQ+i8Fx/3dn9GdKj2qgpZntZ6V1EbGceeVmlmbk901g1doKTzaQCyUWDBsE
	 o5hd9Zkvg0aENo99jDtg4OTmi5+WoNWmlH7DK0u4NBCkUChH2Qgypk3DyNB7hrYlhXruk
	 j3jroDR7vUNV4sSTFjcuXXlITp8BL1Kmfk1lj8ctBXREPGPbV+jg5s4qmvVdNiQqSKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5VrYp1b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE47B606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5VrYp1b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32EFC1F00936;
	Mon,  7 Dec 2026 13:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650120;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h5VrYp1bw35N5dTgPNirQCcH4LYVcUPEVCETssK8UYY5zqsB7KjzYW2AjJDlLtexA
	 4Yq3odGI/HIyZjKssVPX4EU6damosHEWdhFXXW1KFd52Z22YtQtYIQzB/HR4sOurSX
	 YFScgb+XngeSJEcLtUJ/TX7TMzrAhwWadM3yeAyRF05NfaPQoOs3JnR1vHtQFnqTgy
	 M8CP+i1w6wnwJ84f2F2sK6KnOZwmjxJf2gg70STYA0yuRAl6baHtpBi6gL1Xydi3OH
	 AvkZBeidD9/JPcttX/iTEmU688AL6eDd9L9NAIk4iqx6NiOyMdraMNOL9WJzyMxpOr
	 YbTgVULmNFWcw==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>,
 Paul Fertser <fercerpav@gmail.com>, "David S.Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] net/ncsi: lock the channel queue while selecting a TX channel
Date: Mon, 07 Dec 2026 13:28:39 +0000
Message-ID: <179665011976.3307.12195288198294246263@kernel.org>
In-Reply-To: <179664975203.59020.15320931917946647738@jaeyeong.cc>
References: <179664975203.59020.15320931917946647738@jaeyeong.cc>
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
