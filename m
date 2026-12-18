Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615756;
	b=D8vTrgJBrm9zjGJqpcTXVTmYwJhFrgGQF5k0OBcx/N/n8d+rdLe6NGnq9wHHGcFNwtx1
	 ytbdCJmUD4+zDW2XW3xA61Wm6szIPv6NHsdo5CpJYhfu4K3NuwKKFbXBYB0nCEEKDSZ/v
	 XD5AR/sMsH82hX5dYIkMbzSFEE/gNmOeLokWuPtf2Y285g0lgREqMJ82Kad7B8hQ7gUo9
	 KH9U04yV5V0gHJdvciQGLGH0Sjd0YE9RngqfNA0SfTHV4/F2d6HUvg9uJjBozQUcSb2/A
	 oqD+FZx1COa9Tlgzym3gjFTaXqRz3pZ+u7RIgVbrWfXvVKs1EXBCdpMmzO0n2W/JDfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615756;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yWO/pOjq68dlPyPLCkSb1QGbEuLglCYuM0tKPz/jhLc=;
	b=w7ogGFZIFxmjupd31Pr6fvEBv5U+fWHmf2AWOiI3kWRRN0J/WY5sKMfTTbcvB65ZA3rr
	 84EEX8WDioOECFTlbhNwUFVrGOa/Zj5VeclSUGRTHrzyf58mvu/DhS8FkyrRkBtiIJ3M+
	 mYUFsnV6mJlbOr7QDLv4O6Lh5gMnh0IzacC2dNfOddxoWo68Odc5m4o3ATIUvTYZBOGMR
	 GrlBbUivk8IUM4DQQeC0+74nwBUicqTy8hw7Ic0cfMLZGcgT338Pt+AdU/jjK+3NN6xOZ
	 MrprmZBae7cAR0TRtjwKRfb0KSpD0MlFjACLoPmeAnk24OtvWeuhpdPgfWuDFlowJ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMYgzpdh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666FD606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMYgzpdh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF571F000D9;
	Fri, 18 Dec 2026 17:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615756;
	bh=yWO/pOjq68dlPyPLCkSb1QGbEuLglCYuM0tKPz/jhLc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bMYgzpdhLiQtUCWIvdrC45KLsi5oAXsLyu25WliG97q/AaFWYOYuJzUezS/G54E+n
	 cmcJuEWTTBqPZ4rTTak1JVTg0nYzUK4Xzpo9DG+VulhI9xI3EdC+nD9AhcGMksuyVj
	 wqmOARxmU08Zdk0KnxFf+BYmnlDKcY2qPAybAFQI1jPfy9ox2zkJoNos2qBbpZieNo
	 M0afh97pwdk04mgzdV6vrA01NFCAqyzwYf1oF3hZ9cwZiFA5sMNeOJbuR96EN+zeR9
	 a3CZGn5Cv7agiuWg4/gaqOGT5H6uxoD4AlAgC8ggT8tigOzz1fMr72A42Tl2BoPclx
	 nDGh12B0EqL1w==
Date: Fri, 18 Dec 2026 09:42:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Wanhui Fu <fuwh1120@163.com>
Cc: geoff@infradead.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
 ritesh.list@gmail.com, sshegde@linux.ibm.com, mokuno@sm.sony.co.jp,
 dcbw@redhat.com, jeff@garzik.org, linville@tuxdriver.com,
 netdev@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH net] net: ps3: Unregister Ethernet when wireless probe
 fails
Message-ID: <20261218094234.71b53e64@kernel.org>
In-Reply-To: <20261204164508.2083305-1-fuwh1120@163.com>
References: <20261204164508.2083305-1-fuwh1120@163.com>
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

On Sat,  5 Dec 2026 00:45:08 +0800 Wanhui Fu wrote:
>  	if (result) {
>  		dev_dbg(&dev->core, "%s: WL init failed\n", __func__);
> +		unregister_netdev(netdev);
>  		goto fail_setup_netdev;

Please add to the goto ladder not in place.
