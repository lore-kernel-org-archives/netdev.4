Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590562;
	b=LlZOK9SgIV1qwsTOzxnJQL2LAaPt5WjlWiE1qiI0iTWoEtF0r42CIKg/j84lrMlZXtf2
	 YrHR+dhKZTcYU25Oyle7F2LQuOMYvhesypqn9eSUcy9uD2MtfTifez59N9Um3pIVn5q7A
	 hsUqPHuWtJbrF8O5P6nOmN8TuWNg5dvcM34zRITTdouLuZ7A9RtK9w2uX8XRAu9Z9y2Gu
	 9FbqVg9l2cC+xwUkTptFzsQ4eTjVbuzKiWfVRmH17Mr1I6ToG7QiTtgOXMe5tWFxsUaci
	 zykg+xCB+Vp2bKj5RsliI+l/Vy+C3oFe+ebOUdQEOVy3xXxYe+SCMxohr+GNuizGCAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590562;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lBGG7U617vhe9kf1woB4dKgWU/qBCYnF/Bz8/KpayEg=;
	b=TqxNQn466o8AiklTKMVcByNjzWG/1YNJ7kIZy1li+fn/gL06NfV67MOpUKIV3iIbkdV/
	 79fcjUqj9m0g5Ld5bdc3nHyRIoWoLmVCBMR50gB56GPu7A11d6kbr755KVgEDXk3i9MIz
	 LYYRo/e+xc1K1B82fovZeoyknG/SBHrxB/fyWC0tfQHqn7p60o4qaWzlUdj0XP92ybtfy
	 tiycUdjUD915XFPXkCpYUoTpSmbzEjHjl+5QwuXseAJXcGOu4KxXC4IJ33G3el5wagqNh
	 cw4c/uGSbvQvajNb2WZ73rOB32oWrg3VPdeus+2U8tOT4pIZJyyfrlfxT3vJRnFi9Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P82lPK4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0670E606A31F;
	Wed, 30 Dec 2026 00:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P82lPK4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35A931F000D9;
	Wed, 30 Dec 2026 00:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798590561;
	bh=lBGG7U617vhe9kf1woB4dKgWU/qBCYnF/Bz8/KpayEg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=P82lPK4s//gPFOd6stR/PMogU8X3cLjTpCXl4vKDTZ0rPXcz7BQs9ty+mbGIdLpiW
	 bUlItvr08kk95d17I55ZGDETRoTEL1wZgfAMrLZh6/WYfj5tR7OFAje/CsSU6bcnmy
	 buJdLSMvDSvNadkDHl88KcqFlgBmuJ5/SIbIrieCMCcCl1URja3qurcJQUhI4DHcjY
	 iB47b6gLUFyPjfOdHF/WV8dLwJcZJcrWjT/yN94K2a/RouAyhwIoybx/odWpaDn8A6
	 p8hUTZ3ZP2PhylC8QSHRCsnf2kd4mn71hhALxssngWMOIcdQWXDGUR/S3QdTrwoQ+i
	 FpJzK/axj1CrA==
Date: Tue, 29 Dec 2026 16:29:20 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime
 Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Mohd Ayaan Anwar
 <mohd.anwar@oss.qualcomm.com>, Lorenzo Bianconi
 <lorenzo.bianconi@oss.qualcomm.com>, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 0/2] net: stmmac: add FuSa error reporting
 infrastructure
Message-ID: <20261229162920.3fd23ea8@kernel.org>
In-Reply-To: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
References: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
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

On Mon, 21 Dec 2026 15:49:06 +0800 Hongmei Xu wrote:
> Functional Safety (FuSa) applications running alongside a stmmac-based
> Ethernet controller need two capabilities the driver currently lacks:
> 
>   1. Asynchronous notification when the hardware detects an error, so a
>      safety monitor can react without polling.
> 
>   2. A controlled path to request a synchronous full-device reset after
>      an uncorrectable error is handled.

Your series does not apply to net-next.
Please rebase. Please repost _no sooner than second week of January_.
(the development tree is closed for the duration of the merge window)
