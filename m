Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368254;
	b=o6fFtu5YQFUq/KMRsbCKLhpVyUqPrNJKYc0xnH6+pQIoEXrIUgCY3abpj5u32Y15xeuA
	 dBRLHXETMZEpqIKoWkMnJmgOs8dh9jbJBFj6vDRppMVN+2rGamEqSxfJmwSp1ovXxDpHI
	 HAaROQl385Hd+RE9FaJ2KBs7iuunH6qe3DJStNUNH7hTrnl1R3Iok1Xu/2SUsfgvwIJfO
	 qGicA1lf/ETn1MtDPFXu7Jbo5gFQ+6hO2UmuYarcEL2Mwvf3aAwcOljGxA5jt1FirQz7e
	 Ns4wSikpEmHu0FbkC+L/n0/oKgM5FdNg8yS9ocNJT4WNZ1gqES4/gACHW/PGIDGwESg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=U9CwEhHxE/gj15WFMkxFwal9yRzG907Y/vyywKG+oro=;
	b=uTbLlnmG4CEWwtp7cpmm7qslhJVRCbho++zt0YCBoqqyhCwtmqJVUOYVAJDw01Q4emVq
	 Lt3U7VCKeYTWOsfOOX01RqpKqNQKeRDxhFtobXJcSZqr+I5cGNdJpGago/nMOYam0dj/I
	 kwwFp2x+jGl9DA0oUdIvhLSThJV09TY/xskza9kAK8gVGWTKQPXMZ32QIWaSTAR+Ebf9+
	 nC8u9Xtskrwxw4v+6F/PRAOkUt152kp/pYxku5J63gx83lQG1dsYq7UD5FaoYBtwWgjcN
	 UVtiEBT6uuI6Ypd+hpTrG/TztTUuSaKr3V4u2qK32bTKrO9cKfIYtk2P9Co8ubN3V9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=XKrCpXu2;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665C3606A68C
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 665C3606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=XKrCpXu2
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so1954516eec.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797368252; x=1797973052; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U9CwEhHxE/gj15WFMkxFwal9yRzG907Y/vyywKG+oro=;
        b=XKrCpXu2k37UD4eE6kFIxqxVvcebKsRHHmZZ7NzNXbMGzmoLw1m800YYF+6LXri2bT
         rjEN+FFG/pTFecd/VqK/BaovNurntz9Fe0GBHmkyYBcGHn/R/F15L05WSkzeYzk1bKQq
         IHNjjKhOhpjTLflovKXIVHhZrL6yD+0wevg7d1QcgI3fSXrhLDzOkQvAW5rusyFcxLGy
         W82SXdWMGBpb0ZWFtjk0ZHgeZfviJ4Zb/YINW3J76Oq1Aq1cfzuE6sz5B+SXYvQmH8zF
         /YyP78ne6CfsneJKNecR/ZP/4Xuj/h5NdqjXuQ/9h0/RyeKMFxOUIF9PV+k9UlX/FFER
         4/Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368252; x=1797973052;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U9CwEhHxE/gj15WFMkxFwal9yRzG907Y/vyywKG+oro=;
        b=V4PjV1EneCV32HXgGPf/1Qpe/Ig/Pl2Ui/cNGanHXe9LdDn5OxKJ72mLryR5Bor+8i
         r3//B/oIrnhf8TkkpR2JFlLToMiBR88A3hmpIcHhP5Zu3JhBw3iMcsOv2frjpRheURSw
         +NQV+14+OamTnuF5TOiPUydtFl42p8lLXgoNqHYC5lL2ZCYdEP/VW5bCPc9VfpucyPgD
         Qise1AAQ/MGkbgnP/090aXMIR2qPNF7soppiue3k+9io23hhWSUrgFZeqW0f3Yn/X4c3
         4BJhCk1ynuGuxFp4j2MsrFx9ule17t5uYhAR8lrROd5j3Kx1xyqOWHgjbgqe6Khy6qYj
         YWyQ==
X-Forwarded-Encrypted: i=1; AL+hErEtPdOXayglgPehiyfc+b7BXYXhKTMT4PnCFlJQ+Ayof7lzf4Aal/makUXJES7B/NIauWZadx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6PYtoPOu9W0NYyfx1a1nf/gDIujNOynD17fxVMjWPtZWUv1Wt
	NmT7ZPd8CwlJb7oWALbANZ73XZ2xaj1aSUpiF81i61j+2uqml+YMVZdIrh7NcSyREVA014XQBIV
	mQwc9
X-Gm-Gg: AZFdTZe8BsFn+wSykwOJ5jbVdF6iRI6IsQz2DhRMS7Wj0JctAFXi2iPkHy4fq+2UbZl
	MjJoB20GMZARsHgw26oXbxvth4fmER40XLRihYDt+KHG3TNu4fHD5LSj1JEIaMEYhG/DvOh4CE6
	6dxWKc3etUqN1strrGo7rHlTj487tw4lOZ3R+rT/NCpNdse9NkbJgEKUU6EKcwcK9JoY1KVE6f7
	wiabhTSIlVMvH3tPoZCHjCvmpVbmdGFee2qB72OfkYMPDW359X0fvEFmV8ZMz7erpaOxBU9ih9P
	DpjbhE+s6f5uLFpBxqNhs9EIAez/HA8OY0+2z3esIKAk2r3ssxbLULI0k47m0y7NHX8EUinyqEd
	f7KuE8OI0k+a25BPsX0SuHF50TOSvRPgRKQkGOB7zhyL8M0o1QKs0rwFnXJAJNXiO1XM9Dfy1uk
	b6I3rb3T6IwOPpQ+UR7KYH6+lvF4HBIbamy5H2tD3JmcUvFSI0ewecRUS+3xKdiYwwS2qGkHSF0
	gR87K++HhuGbbT05b9sOI7aeN2PPWerLFWPzAO3h4L00168sNxeDYURaL0UO8EhS4f4Ijx8XPHj
	f2dZbqjbaL9/Mm/NI1UpY//088ndBdXeS3v2TPeO8gUJSL5LZXU5yzPp
X-Received: by 2002:a05:7300:8189:b0:384:df31:69fd with SMTP id 5a478bee46e88-38a54399c55mr723281eec.14.1797368252147;
        Tue, 15 Dec 2026 12:57:32 -0800 (PST)
Received: from medusa.lab.kspace.sh ([2607:fb92:581:19cd::b968])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1b78409a627sm6375948c88.1.2026.12.15.12.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:57:31 -0800 (PST)
Date: Tue, 15 Dec 2026 12:57:30 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: netdev-bot+sinfo@kernel.org
Cc: Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, Mark Bloch <mbloch@nvidia.com>,
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH] net/mlx5e: Hash aRFS-steered packets like RSS
Message-ID: <20261215205730.GA3234-mkhalfella@purestorage.com>
References: <20261215195256.4123856-1-mkhalfella@purestorage.com>
 <179736459440.3294.6343997183327428299@kernel.org>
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
In-Reply-To: <179736459440.3294.6343997183327428299@kernel.org>

On Tue 2026-12-15 19:56:34 +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

Tested on MCX631102AS-ADAT running firmware version 26.42.1000.
