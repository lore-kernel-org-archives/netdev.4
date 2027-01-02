Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902779;
	b=tLN2VBzs6LIP3eYdGI3E8fHwsT6TvLwPVpR6pnz9i0XTUc0zizc4dmkygZ7EluI6tQVr
	 1CtMjY6oc1p+w4f4xEdcac679oX8dZqW0eODvAC5y0owh7VPrEqiU4TXRIXcpmAGDQvkD
	 1bA8OzKt9XpGgpOLox1RHS8zNTgU9Vmiu5xC6uQ1Ibq4jnViGd++RrZVcDUSeswKrCoTk
	 LY7YXDPWUjasFRViaVMxaeMdltcsl8lcLrN5eK7rf+ec7JJJFCL/ihtxRDKRNVYx1UC93
	 d8QSYukhQKN4KpVmuIV69D/9RmvWVucZx+v1qSh7um6yteLQvRNj8To3S65aZCpeMYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902779;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PRaLqtJ2U52gieE7CQbFbaqJgUQQXmTTm3reGtUKyLU=;
	b=LzsfKfTRoN9uBVZ517wQQebrZSh5omKt0bC/Z4XzrVULFTTcb6O9bwSM2645wTGpqtnC
	 JEVfyEQJG/2nhwEVfJhjSQZkRwQ53uU12/9CjZtkvQAmvo3dVZNFgEiIr/MDByjOiZNw+
	 vQD2ErGsxV/2BOmk6VRxoR5WIEVN4zwPBN7PrvVeH/zLpLUZo1DoQNjqYLFjoN31IExIM
	 XKIXcsCt9Z0IerRzqtIW8U3CZ34optPxiH8BFY8tLGqmy5kiaO6EDXh8en/DRoKi/acDX
	 SNSKQdwiVNqX/RM2BtcNp56ZlPQZSsgd4NSziqF2mGkR+mK/12TmAlf0Q7XjcPqefyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ty31TCmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6BC606A31F;
	Sat,  2 Jan 2027 15:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ty31TCmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5623F1F000CA;
	Sat,  2 Jan 2027 15:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798902778;
	bh=PRaLqtJ2U52gieE7CQbFbaqJgUQQXmTTm3reGtUKyLU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ty31TCmA0abIuXmYzP1LzpZzIWnUEvUbmCPGQd1bu7vwTWMaZ9Mnb5ZsdlawlpH12
	 cKbDEnojXt2xCb0u/udLGtUYppLXRJYhJBjyrQEkNZOQLNZT16yR9I1pYMBrpxo7zD
	 mfSh1DoCbH+23KJGfeLiwV5aOTo9xLocN2Jb6WEA=
Date: Sat, 2 Jan 2027 16:13:30 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: stable@vger.kernel.org, sashal@kernel.org, kuniyu@google.com,
	idosch@nvidia.com, kuba@kernel.org, netdev@vger.kernel.org
Subject: Re: Please apply commit 20dff14006b1 to 7.3.y
Message-ID: <2027010224-uneven-finalize-7ca9@gregkh>
References: <20270102150235.2048339-1-julius@bairaktaris.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270102150235.2048339-1-julius@bairaktaris.de>

On Sat, Jan 02, 2027 at 04:02:35PM +0100, Julius Bairaktaris wrote:
> Hi,
> 
> please apply to 7.3.y:
> 
>   20dff14006b189baf05011b44e785d100458cc95
>   net: Order blackhole_netdev_init(), inet_init(), and inet6_init().
> 
> It is the first patch of a series of which 7.3.7 took two later ones as
> dependencies:
> 
>   580ada1992c6 ipv4: Batch rt_flush_dev() in netdev_run_todo().
>   483f40f8da5c ipv6: Batch rt6_uncached_list_flush_dev() in
>                netdev_run_todo().
> 
> With these, netdev_run_todo() needs inet6_init() to have run, but in
> 7.3.y it is still a device_initcall() and runs after the built-in
> drivers. A driver that unregisters a netdev in its first probe then
> crashes the boot. On 7.3.11, arm64, with an out-of-tree Ethernet driver
> whose first probe is deferred:
> 
>   Unable to handle kernel read from unreadable memory at virtual address 0000000000000000
>   pc : rt6_uncached_list_flush_dev.part.0+0xc4/0x470
>   Call trace:
>    rt6_uncached_list_flush_dev.part.0+0xc4/0x470 (P)
>    rt6_uncached_list_flush_dev+0x2c/0x40
>    netdev_run_todo+0xf8/0x748
>    rtnl_unlock+0x14/0x28
>    unregister_netdev+0x30/0x50
>    ppe_tc_exit+0x3c/0x60
>    ppe_probe+0xf8/0x140
>    platform_probe+0x60/0xa8
>    really_probe+0xc0/0x2c0
> 
> With 20dff14006b1 on top, the same kernel boots. It applies to 7.3.11
> with an offset and no fuzz. 6.18.y and older do not have the two
> commits.

Now applied, thanks.

greg k-h
