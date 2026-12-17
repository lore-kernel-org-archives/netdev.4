Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512881;
	b=o09FQ3W9eWHGcrSez5ikxvBFWPuSBqQyVpK4huF34y6O76OaJwhSj/OE3nbNK92qLbnh
	 1L8GoH4JRNaXAyOB9iWYgar7q+IfGc+ACOsaVwJUc1sA1pgkPEQoXBtRrMtWx/ao/Mq3O
	 Y89B6LwmCFUZriq4Ktfn+QY6owGNU695o5LuuxJ4UTPRoOIaAe0nbellUt3uZSKTY4Vmy
	 QqamructIFAWhaQ7gRkGJK+6MSRk1IDywsI+bWXrxLrnZtnCMSwWpJwEG0gvI8Gh44Z90
	 92zXGmqJs8OieuyZqsb5u9XWmbSyQSVUifJ9RB05/PxksuKmC5m3OyHbLoyfjTPwTeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=CBRQmsv2ip6vBMhcMI1ucsBV5iyKK8Fxdw7dzY6hTyLjDLvImOly5252MgfBlU7QEuuh
	 1e6nUB3vntteHpUEMxl1esN2wi0vwT1TXZWeMT6zdbRDOgM9I2ZOJcTD6/PZZOMrmjA4v
	 UmS5xa2EbYLoVzCxdygkbxkCR/lk0JXpSjdAw+tFhwLgmaYOS0Hzg9cjcRPwpKQh76lEN
	 M7AfDinxDkkaGDlPASeNItVDnyiTMDii4IbDk4ka57la7gtSjbY1gmqyePbo4Lv5fe6zr
	 RYXs7xVJK31HPYLU+OKMQ9mnicQK76d4vTZx80UX6YPwGWy9xzSPCxb8PTb5zeUcxrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBcLb7N5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655C1606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBcLb7N5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7294B1F01565;
	Thu, 17 Dec 2026 13:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512881;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VBcLb7N5yzXbYgkVHOkiblA50oBdsTVVlAx3Y7UqzQwdfPBabSWl3tQyGe1sonTYR
	 9iRhZTkOtUcTwy/KQa9ZU1y9jsoAowlij+5dMhp6TKTxLrA8aaDLlnZ45hd45JDFCh
	 CQCG4UNZl2bOvAPjx438BBBhT69/5on63voISdGqCAHt5K2se6p3BLPT/124Pigxmb
	 yiym5rTPuexo6w5VbfpDDEi6vV3dDYjyth2LgLn0mPlxFR+JQOPEuILpvZ7SVwiO4r
	 s2Gb9D1ZP2jdHYurJFgi77ALUp/19eSpbPLTHpWU9ZCrOTOp6iV6JTEtcDwDvp2lLk
	 /lO7NH5+BVQ1Q==
From: netdev-bot+sinfo@kernel.org
To: Sasha Levin <sashal@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, Francois Romieu <romieu@fr.zoreil.com>,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] net: niu: take netdev_lock before np->lock in niu_resume()
Date: Thu, 17 Dec 2026 13:07:59 +0000
Message-ID: <179751287959.3303.1824173288413805797@kernel.org>
In-Reply-To: <20261217130423.2741683-1-sashal@kernel.org>
References: <20261217130423.2741683-1-sashal@kernel.org>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
