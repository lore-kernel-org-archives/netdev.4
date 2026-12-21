Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855335;
	b=qayCHay5Ec3ismPhx6QUh0Q9sg1NNlsRHzRvbQmVeKxZTt++VP05pZvqBluxURPpC1fg
	 uAaQViJ3Rg3W0P8hJVsdbu8jNKP2IMiWKwlbABWci1Nzk2ZNjbGSdKXBNYPtzB6B1wN5K
	 xU06jXtmzS2W/+BhWicuR8mord94rmcWkIEJtQQJjhguT+bGequ1R9YHNOBmnPYfU5r/G
	 P5Cf1JGxVBHbveEgHl5AsbDNcpUsHq4BZAIy8B5foMbuapimWF4eL/TK4bKA41aPYoOqb
	 XKMiVMRctWBGGitBREHAbJ/1dowBpHbFrs3ikmW17/yzvFRwUem+BoqOHMi4BXuu3Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855335;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=IsOIvEKyT7KaluR68yUqiNl5V7NjiYmgyjWWpOSRNVI=;
	b=LBycgC5mbeqQqwannBexQGDtCAw2Zt3dUE/4JXRaEuwSFfLloqk4naPTQ8lzC7ziZcS6
	 PK3mjrGRBe5FojjuYFPpv2YiIg0A4/3rEbOMhkm8NID12/8T0UTAV/pvVtk3NbYMDSQxT
	 4O1oe/PkykKVy/p7BZuWY2EwO+l4PJ9L8eAVOddEhb9e7MwmHwX/oVxH4vxNmzAVfvYdn
	 HZCmgduaXmG3HgYMYHbKOXrnhoFB4FOvfBvITlNLfnDkItPr39f4vDW3DwAW3yopV+4/Q
	 RhKqkCbt3s7d47MqqVl3/Q90QvYa3JxZMb/mEnLl/BTrB+qaiGAa+xLPjwphFovZu/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=EZcbhdzx;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EF1606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51EF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=EZcbhdzx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=IsOIvEKyT7KaluR68yUqiNl5V7NjiYmgyjWWpOSRNVI=; b=EZcbhdzxMkA8yuUWAI4SK6cxHr
	h/B/RQ1Ga7bGxIROkPi1pPP6bpAHe8RY4L5MiLqBeYkn5bR3OoyoMMhg/dji3o5fAR9ih2TxtTfVu
	H+Ra+CflC8r9SbDI/8hberJFLZEMMJ8lKw8hZZPlT5CHdkOcSEnTFVcVPHMWMUDlK9cM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfcIe-006NzJ-99; Mon, 21 Dec 2026 13:15:32 +0100
Date: Mon, 21 Dec 2026 13:15:32 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alexey Golyshin <stas2z@gmail.com>
Cc: Christian Marangi <ansuelsmth@gmail.com>, netdev@vger.kernel.org,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Yongzhao Chen <yongzhao.derek@gmail.com>
Subject: Re: [PATCH net] net: dsa: qca8k: fix NULL PHY dereference on
 fixed-link user ports
Message-ID: <915602af-3a49-4638-adb2-a798865b9483@lunn.ch>
References: <20261221075319.1852612-1-stas2z@gmail.com>
 <6b28dd2c.5604a738.1d6ea1.72ac@mx.google.com>
 <CADpXU7MLB=H=09GLsRZNz3CRnpBq8eTqDM-3f9KJYOBgUcWHug@mail.gmail.com>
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
In-Reply-To: <CADpXU7MLB=H=09GLsRZNz3CRnpBq8eTqDM-3f9KJYOBgUcWHug@mail.gmail.com>

> Should I send a v2 with the stable Cc tag, or can it
> be added when applying the patch?
> 
> Alexey

I _think_ you can add it by replying to the email and putting it on a
line of its own. A Cc: tag is not that different to a Reviewed-by:
tag. You have the subject line correct, so the CI system would of run
the tests on the correct tree.

    Andrew
