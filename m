Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969161;
	b=1LfEjkR+CrbZF8fwjjFzzEDEDYh5kg2c1NUK0Wh5hf56zh3zvINzBvvOgzs3rrPSerDe
	 vAwgcw9zJU+vGKvrllrO0qkFQiuMzgtRmCwrR/HG3TJJWkGBHyS3P+cPZSy52yGg4aUx7
	 eRxlVIvcnk22tfA9W23fKi3MSaADImsHxAzGlcKJl5PTOMhSrJnpDsROBsgQgmbDrfurT
	 iddHINA0+24EiiSoLVCs4Ujx9vI+G/kOgQRsYW+3oXCFxLljHZmfjLtpAWCUYoGhVWRc+
	 zhz9D/rNRtLmwvolvPDXxz9pHX/6I0fNV9lI6I6nRit5WJ8E5tFOrnVZMSJczJ9Ma1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969161;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q8g9VK0hWNbsE5SEgmCXVx+ZTgdNyli8dzX6qOFWNNQ=;
	b=Lt/vUZlhBy4z71PT4TkHF+epX6PALSszQ2Fk8NM/KBaaSeQMKjQGKrPSLeuU6/wgl1Ai
	 tZ66QQZJI67mFzBeraL8wdV+44mU+trAgZqm9udQii3pQ/EP+XIr+x2KPYDXCTTC2/hfm
	 tM7NnKD2DxoVxZt6AUuanc81gCFCEtzSrhxFkg7oFUHL1XckTkAehNWk81UsAMj+xtZSE
	 VmVNmcRf7HanbhzQZMDpXV16YTMImYtovI7IoujNyIYqkSO0pAhzS8T2qFySnQFPZ3IJ0
	 P+yw7a5pBzQ0dW/ZfDpCQITF5O4Ucie1nLkAiyfJUzPuplUd12kdG3lK7rqN/y+VdlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bblcUKZj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BD8606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 19:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bblcUKZj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228D81F000D9;
	Tue, 22 Dec 2026 19:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969161;
	bh=Q8g9VK0hWNbsE5SEgmCXVx+ZTgdNyli8dzX6qOFWNNQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bblcUKZjGly2ipaYbqHGQyqjiuY2jmth1GQpGBEyavkJuCbEmOnwyzG0AdWiKKZkT
	 o9NdRvwYCUJXSS1eu8+OHj5cB6nCc1FLcfJdxs4xQk9+tDWrWd1O3mzZ80g5DNWSTb
	 OMyS39ohpxfVVdeb5mm4FFmpcrO2o/9Hja5qOuQecebr2YltHRIQyGTP2mSbbQKagW
	 S0xVcpm0eOEu49F0JCnteK3YgCAjp7/DCrt7/akL2jDhx9dZxjefBWk3dPf4DdRtJO
	 f1166/hcOv69fZMJqiTye2mj3WnwWO0M93254YUI1hT9c5+IVHWW5C7tBeYAak6xfu
	 Y+jCe/XL+awpQ==
Date: Tue, 22 Dec 2026 11:52:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "Xin Tian" <tianx@yunsilicon.com>
Cc: "Andrew Lunn" <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@google.com>, "Paolo Abeni"
 <pabeni@redhat.com>, "Leon Romanovsky" <leon@kernel.org>, "Junxian Huang"
 <huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>,
 <netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
Subject: Re: [PATCH v3 00/11] net/xsc: add the Yunsilicon XSC ethernet
 driver
Message-ID: <20261222115240.18a6c51e@kernel.org>
In-Reply-To: <20261208120454.692010-1-tianx@yunsilicon.com>
References: <20261208120454.692010-1-tianx@yunsilicon.com>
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

On Tue, 08 Dec 2026 20:05:30 +0800 Xin Tian wrote:
> This series adds a minimal ethernet-only driver for the Yunsilicon XSC
> converged network adapter (PCI vendor 0x1f67).

I see you're replying to sashiko..
Please note that net-next is closed so don't post v4 until it reopens!
