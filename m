Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356646;
	b=CAqG4kHa3J31azR72cLieK5F4cVoNUjZ7gYTTEG57NpACpA5OGxlTjWjnM8BDYugTFKI
	 b/kLUVrphjCCodsKNGsgo7YGzTjMTXSOf183We/p6+dh8AV1m55zHXehlklfrZcFiUZaO
	 sIxLEm07U4qxPo8OODqhH+SYaRXmqXwaJUylgYdtFQgepkg4cLIIdA10sEfkRinOvItz0
	 JiOWVXMmNlnSxyU2Ur/efMqNviJsZWXZeyxdV0XdjG0yslZIQqlXTLSvRwmRQ1WEm6gP1
	 WV0AB4FjXTs692O2RHJstKEpzyhqs9RWzHHynZ8miioaP1eof/cvf2b1L5/pH+/LfBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356646;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=GHzN3K9yDppbbW6iUSJJ9h5afhhPw+g0gVJjAqUbaaFYWlQB2L9hZC9u7sIO3nSYmfQF
	 olQ17dt4PQDB0+Y3nob4BYJDhBESRaylNxByYVehj2t137Yn61++TgMp7gebCSPnI7lOf
	 HMo4aC1hXGRxxPuLiYbMR7hwvIzEgKj1HRTI5eIPWDUZicW26S8pojPgNl9Rn/Qr6UUGS
	 SyP4En/sdKjRu9FD4FF7WsPKQNXmLrzh3VRUmKSm8RRJZcMsvdwcaxbzGZUj87/8lYMzy
	 3qN+Q6o5WGbY1eDnJabmv8YMOelIt+eZ8P4E/0ls+v5KKJLwo5R8k9Z21MUX9Up2asA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcbUCdIw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C9D606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcbUCdIw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB5C1F000D9;
	Sun, 27 Dec 2026 07:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798356646;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dcbUCdIwbmNoGyE5AepZHn2CC6z1Lfmz9qDxLmbDLJsIBNirqUVoJ+ecVrHzjPguG
	 djULNyWPsoQWx4JjgPgi6leJaKv1G5TGL7yQ+NGigPkc2Yo7TayLws+nmQnKzDfP1S
	 AyTP9J1sonUUFxvY8zCDzLUzZWNjle+qau27bcERdC8TXLozhhLVKDR01G70jewcOm
	 mEMBfLK1o7nnu0M79SAqYCde4VAIdcteIYUNdvWmDVNwWxa+ETM12QNjP/7V1LoWMh
	 7egiMJpZjT+qVo0jY34b5yA5e0Ka2m18dTBAqARWZD9Fy3Fpucx1itA/EDjYK0CPa8
	 boiiGYc59pCFg==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: netdev@vger.kernel.org, linux-atm-general@lists.sourceforge.net,
 Chas Williams <3chas3@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>
Subject: 
 Re: [PATCH net] atm: br2684: scope device name lookup to the socket netns
Date: Sun, 27 Dec 2026 07:30:45 +0000
Message-ID: <179835664509.3287.8350582525855184932@kernel.org>
In-Reply-To: <20261227.bug109.0557ad9597c32ef4@jaeyeong.cc>
References: <20261227.bug109.0557ad9597c32ef4@jaeyeong.cc>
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
