Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524702;
	b=L1fsmQVKqQGm4Mg3dOlypJJbUILAqk7C/+JIHYDGKdNLMAb1etKyKZ8UXUZwBoHO+u1v
	 iojDN1xMVm5HkfTsnW+jKxWQYPHQehxmzHhul44gTmCtc6YTVt2jpLQKwxsIa9Vi+VYZl
	 XwWD1owmE7TOV6+l9QGHp5iBZQjBDb9FwTalXnV1wpxXd0Hlc/18NlCy8KTUl3fCgdrDH
	 E0UFKOz9AaENmrZYELdTv/AxysPSuxhinMaltPUd9SBonQ46ff6LBldl9DASQGkPi5plD
	 GuBBmp1OMl7ntKHSXeGD40C054SFEf69DBiYZQ9PtEjYD/Zi1qYFRMpWATY6xOozWew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524702;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=AcYgmeqGk6//mvUCjvYBxlGeBKtfC9RKnD+nvryYV7A=;
	b=RNrToEhQXGcGKakUZNhdKFS2FEJUvKaFy0Z++M4bT87RmQcP6Q6S/DAFFXINaZMrNDx3
	 5ZIT/REVwlnG1RFg8HM868plfTj7AeV9HExPUEanRlBkSxV0wudqdsaUNS6E4r9CMMfWd
	 ILS2iLRwhpAUHtiszMXug2j2YuhDvinQcce5AtBBaCe3/rWnZX7Ya0A0oXdkVLpAi5seP
	 kROumbcft8ER0Y7jE90EH+qhdWtLFhZStBJlxxQEXWtGl6dWMXPcF1GeEJSYVqulkrxkx
	 vpfzaQWdcQ2uJH+EfXBHFkOMgcQ83EuAPuGCdTccut3miJRExEIURcpcOKHeVdqvGjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=q9dhz2SK;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653AB606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 02:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 653AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=q9dhz2SK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=AcYgmeqGk6//mvUCjvYBxlGeBKtfC9RKnD+nvryYV7A=; b=q9
	dhz2SKWtFr5uwMioE5rwoY129sRufANVL6unvht7es7vHnwzeKTHcitm4lIhiOlgUH3NfwNIm6zL3
	CNPECSkQvUf/ejA40l6bvxduC3zQ0s30iJFSyDhVrIvihnjH3L/01trIQVzlJDnYR6UHBpGYJuoZ5
	yrEOWQ7CQlSn8+s=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xa28p-003Tqe-8l; Sun, 06 Dec 2026 03:38:19 +0100
Date: Sun, 6 Dec 2026 03:38:19 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Muhammed =?utf-8?B?U2FyxLF5xLFsZMSxeg==?= <asiyee994@gmail.com>
Cc: netdev-bot+sinfo@kernel.org, netdev@vger.kernel.org,
	hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH net] r8169: handle PHY read errors in RTL8168H/RTL8117
 setup
Message-ID: <fafd8760-6eba-4872-a617-760332efb427@lunn.ch>
References: <20261205175625.24461-1-asiyee994@gmail.com>
 <179649377243.3305.8942932924127629387@kernel.org>
 <CAK77STBni5La1m7Xea3QmBxF7cUghWtYjY5CtUuPS9HXUw50yA@mail.gmail.com>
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
In-Reply-To: <CAK77STBni5La1m7Xea3QmBxF7cUghWtYjY5CtUuPS9HXUw50yA@mail.gmail.com>

On Sat, Dec 05, 2026 at 10:08:19PM +0300, Muhammed Sarıyıldız wrote:
> Hi,
> 
> Thanks for the feedback.
> 
> The issue was found through manual source code inspection of the r8169 driver.
>  The error path has not been triggered at runtime. This is a
> theoretical error-handling issue identified during source inspection.

Since this is theoretical, and probably never happens in reality,
please target net-next, not net, and drop the Fixes tags.

https://www.kernel.org/doc/html/latest/process/maintainer-netdev.html

https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html

	Andrew
