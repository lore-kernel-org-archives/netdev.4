Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447809;
	b=FXZNoztb/wjShizktsuPMxj3CvRuYzCa9ZH3YEFQUBtu1/tM3QOlAj5TFY38FmytPWVU
	 iKcQ6z6xT4YjlujQMqzCTjalQqiLRgq72wbXiSAuFhoYSBHYur1UWqZc1a/iL5zbhp3oq
	 g8j1d6gV09/Xn10IUnTJ4eworF6IpbjyP+4F4D4K16JrHko+EJJbwTjY619N+AO6WDJ/d
	 0qDKcosDNa5VO4Nb5oPDFdyGXKGd6ngWzDwseoIktiyc1HTwZ+4T4dIaSZN+VtyfKuoc+
	 wryQAUpgEo9YnnsithB0OS5qO3+vjtp/AZUCiLfO+VNehro3xyjCzAzJYYbZvXs1swA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=mj1SW1PQWmny/lSb/nfJsvcAXhF3v+Dd0wRHtGVbOn2dKwc6KDG+wsbn2wOctGb1Vond
	 zQuXAKqZOSNMYuFCjvcfJYZeK1hykc2fArmNvFTbzBL7oJWg49WPp+iRuj+N2wkeCByAP
	 mUJWz+NMPkewhjifuDJM9rSOBpAR1aFbajncGSaP1JHV57x/pmA5v+BcWFHHKIrPEPPt9
	 +tJIP0feplcdVY6qLzqxeyR+fUaFvjLBNiSZ9sCBdub0cFwJi/+0uCVdD97T5boM0wFpj
	 rzn3xCNVDUQUycZ7zXrb6hpqBQioNCDRnHEW13IkmGfbjX7fBbn3XVehq9ccm3/b1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcSlLn+y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62209606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcSlLn+y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64BCE1F000D9;
	Mon, 28 Dec 2026 08:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798447809;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WcSlLn+ytBFRfMRndCb+Gpg5zEx3U8KSW/uXJ6aEgn4UUrLdWjyUIzjE25qQKHOcD
	 iTZp+MhKQHcaVK4riu96XKawXAScacKSDtFpRiNHp6NrSLIYv2c6TaLInk05w9/Xtr
	 LD87g0AGvPAnz1hEpEKH54UUwSctkYc5kogwbXUCrTKaCBSbysHt0Rg1gSe5xlkJun
	 fNdLE+cHJdLzQssW0Wxe7bHRvQ45eJGC5s9S0tK2kIUHs0iIA+/uHmVeaUZ9GsMJau
	 NZRJRfgGzVUfr/zuQyD8JIB6of1rlQZ/MIDIDKyes2s+nO3U+5G2wNxZMfMQOcjUSX
	 1rQfMaFRA1nkg==
From: netdev-bot+sinfo@kernel.org
To: Yue Haibing <yuehaibing@huawei.com>
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net
Subject: 
 Re: [PATCH net] tipc: fix skb leak in tipc_l2_send_msg() on bearer teardown
Date: Mon, 28 Dec 2026 08:50:07 +0000
Message-ID: <179844780795.3287.10616902279666913206@kernel.org>
In-Reply-To: <20261228091123.1795378-1-yuehaibing@huawei.com>
References: <20261228091123.1795378-1-yuehaibing@huawei.com>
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
