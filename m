Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118097;
	b=WCC6QFS2hxJyWRP7HfwCGfBF2LNAvdGyN92kNBni9TDbT4qz5CWXpDX4uaq9Jd4zgn2O
	 QIte2tme0VwL0K5VzQR9lcwyPXL5Lo0FuTn4Mu765xz/a03AV5YFEBnIVZMZHzRwlRABC
	 w+nJ6afdzdoFzyNvAus5Zt5FlczvukcjXwA68077Or1JLotNji+uTc4rMI1ZAyW5+1Yr6
	 pCl/pY012G81x1H46spleobLAXWaEqFiZW90OS3DEIHLR4dITlTFRO1AgtCpX3mYw05qS
	 +JkYZ2R4FuiCPEjRAwzIt+vcyHE2ApYmVwFcntz7DAzWHVTVy6GMLx36a/oE8C64WbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118097;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=L+fO2DNHtnAmT0JLYjwDHzvdU2BFW8J94+WjEIKzrSw=;
	b=EBcQI3nEvSCHQBjep7A2IAMG/q8AIRlC47vzVWvJEgB5iRfM4iFeIjA3BygG1plkVRW3
	 +kVW1PvsA3/ckhs/zyx9lBIcnrbFCoR93LOh/r1q/4IVC/nVZtfgVHHF7NmNcv1+e78m8
	 pnlNT78FSa3j0Uc05NBi9SDJ0AUVq3fDLv5FbFibBsIwaNxWTnZQapLVN/5DCMrwVL7wC
	 2BRKczQnXlnDsOvVt0jjuwjg//Zw2bE16LH+xCQppRgptgHId3yYC6wSCHldBhtoLgZsH
	 KIOZ0gOeKShUJPtimX5Ae6ogAfCwBnq2/KMB/rInANkHHxRNET6am+u+iD2CaRvF1pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHx6osev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3DE606A325
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 09:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHx6osev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A1931F000C1;
	Tue,  1 Dec 2026 09:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118097;
	bh=L+fO2DNHtnAmT0JLYjwDHzvdU2BFW8J94+WjEIKzrSw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XHx6osevzGpyliqgItWjhBCcCzFfwkh/nT5RPpftS9E/jvYoxQzFU5sVLuDGxbfqW
	 qUn5GU8N7mhTiclA4GyIU3rfkIMdkhOwfEZhI9wVODmHkQDVqeuBzu0uGe3sRKH5bI
	 dhsamJ3Dk+nlP5DRaH9egjc+GzxSb7FQrZ20K9P1CxpIBgrlgpzwX8CBymchXUk/Up
	 pLkrH8sqBhyaUoTpUP+O00l5ctNOt/7WO55ulExhIxU2lLzBhwSq1hM/GhRoG68+cf
	 L+m+ZvmQJ/Yf+3YQoTZ6Z/X3+Y3mI0tJlJjAt66PqBn48PoaTsbpPH4Zxind0oA+4m
	 wS6DJIvg8SU3Q==
Date: Tue, 1 Dec 2026 09:41:31 +0000
From: Simon Horman <horms@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com, davem@davemloft.net, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, andrew+netdev@lunn.ch,
	netdev@vger.kernel.org, tomasz.lichwala@linux.intel.com,
	ripatel@wii.dev, xiaolinkui@kylinos.cn, xiaolinkui@126.com,
	runyu.xiao@seu.edu.cn, marcin.szycik@linux.intel.com,
	przemyslaw.kitszel@intel.com, rafal.romanowski@intel.com
Subject: Re: [PATCH net 1/4] ixgbe: fix MDIO bus lifetime
Message-ID: <20261201094131.GL804035@horms.kernel.org>
References: <20261120220022.3133664-2-anthony.l.nguyen@intel.com>
 <179555765601.3135.4530614438146845451@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179555765601.3135.4530614438146845451@kernel.org>

On Tue, Nov 24, 2026 at 10:00:56PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The patch now clears adapter->mii_bus only after
>   unregister_netdev() has returned.

The analysis regarding a dangling pointer seems to be correct,
but there is no corresponding analysis that any path will use
this pointer.

I think this is a theoretical problem and need not block progress of this
patch.

...
