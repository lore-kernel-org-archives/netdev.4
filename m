Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954038;
	b=Td4tXumfs9Y565Xkh0dISlX7bww0yFL5B0nB1GVjTXntZ3nUtIYrO+9bc0HxrQEwTmgO
	 nfx/t6j4gOitQxrDlFk7ynMq7GzaVach0Wzkd+eAOeBoa8RFEmsC3Mliu4U5eif6wHmPo
	 3T2i2u+LYGsB4cSl8Er8s1T3nS61VGL5B1qU/MbnDwhVRDTCQk6PsBNpVKjwGpQ0Ux6hC
	 N4JLGx7nhmBh1f3G/zdcsnfh2odBd6GzMYSWh8RplL0g0yaWUy7eLi5j+SFj1krN/sOMP
	 mcgLJi/ze2dRavOH+Dc82AhB7YtCWwydpgwJhKcDbpHJEXUAqt1h9XzaNilcH8jZzIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=KItjwUeGLWsU5zEVVXcGNYuwVJQv+z566xnM5n1j5jtXLEkjreU6Elsv69WmQB3X/i0Z
	 51AciK78DjPJcK0TZRZBYd7Vq6uxeBzT6dBsvUVrCvF7dDCbHCy2qbi9VmEJ7BjSrS9hT
	 5dqw0AINmnq5T3HcUDcBjwS2aE2Me+igzS20Kp5GFrdTWyvawP/fer2/Ksw8GGG7Ls4Vw
	 8Qi4iLMIvjuZ+or1Ecctd2Ai8Hov+Hi5Ij9EQYtBy2WOmHn3BV9WHR6qIEG6tQ3+iYEB8
	 YJ77LyqXxCP83lxoB1FE6lj0p94uKtAeU8NOGATxoDt2FLKNs0e1yL8UvvMFR8hmLPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RV3Ed8/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F58606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RV3Ed8/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96FDC1F00A04;
	Fri, 11 Dec 2026 01:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954038;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RV3Ed8/vkQW9Y4a5fWjZcvD6MnatTNKOzgHnHAQbDAZWue1+bNTJSO7zI6eDDQMP2
	 BuK/4KRmrpotZuIoYRrvfPT8mPp1F7tdoNk1XlufD0Lq7DsJXDbNdTWhkb0/tSiasI
	 9wNbpHbNFdxKDxP2fCXn1kt3u51vb2/5Q3lxGxhilxP8a3UsFOyfrrOJ3ob7vg3DGc
	 qAqVKw8alwDmpfVLNzKI73qUCSB4Emn1jbJAoA47qgxZhSleRaj82dvOtWGDOdRCSW
	 u4igs9gYHYotO6DUKl94ricyzji4eAVA0hFh5APB6foESpWPAnP18sBDOWMxp4qeZg
	 uc19xTt3FCDAg==
From: netdev-bot+sinfo@kernel.org
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net 0/3] net: airoha: NPU/PPE IRQ, device-link, and stats
 lifetime fixes
Date: Fri, 11 Dec 2026 01:53:57 +0000
Message-ID: <179695403712.3307.4770971938304445127@kernel.org>
In-Reply-To: <20261211014852.2956651-1-yyh94306@gmail.com>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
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
