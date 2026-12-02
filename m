Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231330;
	b=W//HCNg3Djvr0R+WdRTxNwheimvWTYxlIl2W5WIuqVvf9zh3PCItjFwcEOx4Jd4v6Sja
	 Wpm24xUFvNC5XZ58yKlxiBcXasa3RVZKFigVz/oy++LpS/6yt1qkrdtax25axBWmyrFy1
	 24Q6Ad6cmtQkr83LjIwt/c7TrTI3Z6mGDz8U9bXKjDqaybn8z1jONQSr+yzw2ZOWvp+/m
	 dgkzkIHzUGniQl1EHiD+SEobG3TuuzyQ/K+nrmf/1kdWMtlDoMLkyW4ec6ZeNlFvaFi7d
	 hGYwihp7QcH5QrtmmsZ+373LQ+op5Dl3piKc7lWJyDElAPalQCArtmvw/9qobDbVYoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=n8E7dsPrL58kCDJTI5EdwROj0v29s3Ew2EnYsEnaWXJD4LpGwH6yDOPX4M3smFFIClao
	 u63nWEWIRz+TCoGmRPqR/eWH721dsrp8Cf3llJrBl9v1iYmrTQfc4J6DjLRL1cAtG6HJ/
	 SKpTe/zSF6ot4NekWocq/GU8ppcfIlnyICww7CxU+cjBJVFEeSZFWvDbbXjSYGgtY1md1
	 r0KOc2E6vTxoSM8TFOYMOs1uiZBqrY9OsNcytXfYiGP1mF9sffP3Jb30cw9gdINgOaV3m
	 ZqoJkkR4vWR1R7ajVe/ZSOoQ39EO5CdISKOhCmWRNUFRS/ZhuSjcpS6GUV5o3XV2wzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlOpTIgh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04565606A325
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 17:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlOpTIgh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16AB81F00896;
	Wed,  2 Dec 2026 17:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231329;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nlOpTIgh4tjjhZDFzdEOvsaqS5WzsqF+yzhlmLNuF1zH+MthmfjmT7lCgU+pxFAbW
	 XxfNHdM34Th9ZUwM64PMEE0vQCN6u2iIGHSqbZFz/2W7S78fta7cy02FV7z/hRFp7P
	 sg8HDLY2xeNV4sBpMQ+aNlalfrJscqAMPxyx2mwTdKmARV/QGLlMuGeFgCjM4kj+jw
	 GNZegWR/weK1stxx1pau5YLMYRbGOXy10lu5B2FL1HLo29VZWq6SIRew4SQ8PTudt1
	 Ou1aMlGq4WEOWfcuIFJCCbdL5ID8NnXeQ7GSm+lKLx2eFg8Lo9Ts18zwIEtW5FOm/9
	 MP+IlVog4UTbQ==
From: netdev-bot+sinfo@kernel.org
To: Savvas Etairidis <setairidis@gmail.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, saet@hms.se,
 Andre Pribil <andpr@hms.se>, Bela Scholtes <besc@hms.se>,
 Michail Georgios Etairidis <miet@hms.se>
Subject: 
 Re: [PATCH net] net: stmmac: hold the MDIO bus lock during the MAC soft reset
Date: Wed, 02 Dec 2026 17:08:48 +0000
Message-ID: <179623132864.3305.11683167786055454986@kernel.org>
In-Reply-To: <20261202170439.2911343-1-setairidis@gmail.com>
References: <20261202170439.2911343-1-setairidis@gmail.com>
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
