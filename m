Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800586;
	b=loCwWv/E7XU8q81H9aDdasWSZOfTu7wtLy3jFjnxzzpvWcXSeokmL6JkHq0aT/lF0Uw2
	 9Zeqvlloh9yx9POWSaM0HW1R6ZK9+geQzgcxvYeKXio830yzXLPnTO5a8/kE9VtnIEaiC
	 7G8mpW9HJoTna+5SezGmEcbCdvddf1T15+G+qmAHmyjFRpOJHFdH4FNAb0dxrC49XCk2J
	 YNnVo5k2TukI2IIheKyAs6fGIWc/qpDJLzTVb5gXs2owt5RgtJ2RGeTVPmXLZRbWCWXKN
	 c8QSuJP+8xd2QEg74Yspuzc1AqDRKfgcaxlcP/WSf9p/EVcGQUB2uAZZnMSE9aRJI6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=hxYmoZ5F2QtpMObunjSqSyysWJ0BtMIImrN6wXEi/xO3Rz0U1rRYTUSuyPLm712nJHUE
	 7DGr0mTcHBRHusbYT21XJegpGda0W3ykIfGfU9mPLLY0pmQRpUXfYItzgx0StDxxGCyrt
	 18N+SlMTtFTGXZcQDdGo1VcPoLevE9401p5Pj+uyqatQxntsk2w5ok7UjIiaqGiaMKbAD
	 AbyiGcQH0zSrlYfG3KhrYLE8VWqhwemLHtmvlNblNHcLz9mEQ/BXQaOTaIv2n2vgJyELf
	 in5+woRCLfwk1i1gc91jY3UIWhI1UADXL/YmffjYzwN+yJP+yLlAPEw402QbX+Ln+Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyBFwhGk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72453606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 10:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyBFwhGk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F7351F000C4;
	Fri,  1 Jan 2027 10:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798800585;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QyBFwhGk1zy/MklrEhAfWZFKUpTBcE93KA4nQ7pMokkgVCESiN6CUckEkUMpj/2YJ
	 NRxUSwfqs38O+AwncKE5zPgABoG8uO5jN/v2/MYIDDVll+54OoRNq4LHe6/A3qQa1i
	 qQ9anX+pjg6eUz9g+VEg2wnJIToCWws3IpF5wgZq2c3hDdet9MYmEcgk8Rw/pVUcby
	 9Tu3LlLR7oCOdQYBi3ntsu3r4JD6yBzl4utdHrcuZP7SU/lBwdKK51S/6HAXvzl2DG
	 75QZb7ZextvZl2NS2dCpTsaLO1smfGVwCL6JYY8MCexusbbo2IuHrlBMOJ2aYKy/ro
	 JoLS5CDgpXyxg==
From: netdev-bot+sinfo@kernel.org
To: Harshal Chaudhari <hchaudhari@marvell.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, marcin.s.wojtas@gmail.com,
 linux@armlinux.org.uk, andrew+netdev@lunn.ch, maxime.chevallier@bootlin.com
Subject: 
 Re: [PATCH net] net: mvpp2: cls: refuse a VLAN rule that names the tag type
Date: Fri, 01 Jan 2027 10:49:44 +0000
Message-ID: <179880058499.3287.14357591021500053898@kernel.org>
In-Reply-To: <20270101104735.2028342-1-hchaudhari@marvell.com>
References: <20270101104735.2028342-1-hchaudhari@marvell.com>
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
