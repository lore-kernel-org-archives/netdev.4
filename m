Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597513;
	b=28Pn8Af/ZZcWq1b/73o5N14rgObmGbt5LCF9mIzKw9YB5cZ8sRWCiGbzlmRN2FfLSTqh
	 n0mwK5UT/sQxkPRQRBKwz98GnFqVcs7WUHZbZG1pisBLk+M6+WWYLViCnD0TPDH6PKt8W
	 pECkFIyDsjQ0FbO9U4iUn0/ZJYGG/D9XoPOBAgSg1FfUWNxu1s+hRHpcmRi1xhp4iOaID
	 AtNjmGV34naILMo2WhGzLTYdT1lphFcPXE+Pny3rrmco5zYq10MPPGFOcpCu6Ix3OzVVV
	 fOKqild5v0pcknXopE71CyIyHHnTQYoYGHyVgpKC3ZhkQ5RsM4US7Xdy2TBS1xxd67Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597513;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1TnMm5m+MC8z5KZDf4QuKV2JUPpGqahnUpo0tJwy+6g=;
	b=VfdufdB0Ow7Jahgh+QuKGzHOI687W9L568hByxfVCLPInujYNwYeUddf+mILISFykvvL
	 3srO0RJqbRUe7cOgC3nCBkz9leaKaHkQD1C1+INrEr2cmS5K2uJqkBdZnLQqH77UX3IoX
	 gZhwd4r8Lvy0hjM7nBgCorQC/AAebxgbebf5HyXAM285t7i16IPVY+c5mWQJ6WQARzgNm
	 qyAGI9Nb1eB0wYB/ngLNQIVsXl+eni79OfH9RX0xh+76FgR3wqxK0YBMjqjLv0Uj3PU7Y
	 9HY8hNv58Fi2GRVGEfoSRakGI6mxT1ZO+E13VBlzj3Y+CaNz9/cMjq1DSyw3Viyb7RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUNNyl7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5E5606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUNNyl7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FE51F000D9;
	Wed, 30 Dec 2026 02:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798597512;
	bh=1TnMm5m+MC8z5KZDf4QuKV2JUPpGqahnUpo0tJwy+6g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hUNNyl7zPula6vdlMsJuEXrv8XzhVgj9WtPse9kPqvdDnBhejcst/lkxjzqlh32sK
	 u/79L9jYDjMiOZi4pKvxQ7s24nzkCPtNCyWvi52BplLjp2ZS7mJs+iFmI/1JrGMfSC
	 L/2V7PJUDH1YkUfd3i7Y147dR1q5auGGQWULGZfdXSRrbY9NXTRKOvqH1c4OOI874I
	 FlWQyPsgk97zcc/CQ/iUAKLtfbA3d7mXPdJSQxaNKN9ngClPz3FZa2kbihMsAsKe9Y
	 FLT2V3RQuKnZ+D3Uea2e5q7GEXf/06dU2owwoJw6qvr5YS3Pm0nolyOiwycgOpQZO+
	 AhHwrfZAobFsA==
Date: Tue, 29 Dec 2026 18:25:11 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Zxyan Zhu <zxyan0222@gmail.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next] net: stmmac: enable hardware VLAN insertion
 for TSO on newer cores
Message-ID: <20261229182511.4eb2274a@kernel.org>
In-Reply-To: <20261223063920.378313-1-zxyan0222@gmail.com>
References: <20261223063920.378313-1-zxyan0222@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 14:39:20 +0800 Zxyan Zhu wrote:
> Since commit 3f6a6eb9ef21 ("net: stmmac: move TSO VLAN tag insertion to
> core code") the driver always falls back to software VLAN tag insertion
> for TSO skbs: with the tag left to hardware, segments produced from
> non-first transmit descriptors lose the tag.

net-next is closed, please resend in a week
-- 
pw-bot: defer
