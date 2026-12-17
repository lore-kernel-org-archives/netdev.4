Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495227;
	b=PEKmdiwvK+6JUvnSkprOZca4PZ1kTQsVYC8gOuvrSr/+m2jBjGyXSO4dAFPfu2ddAB4C
	 p9lXiFj7cwviXKei165lu7UijdOdRbwxrIGg3GbvZifoAjixgjGl7e1nSxj/skwzRRIvA
	 xpPH2aHvz7fEfWYuRHWzETMmi1USHV5ySWygCpSHs11QQzDKkVo/GWXzftRa+9oRHaXF8
	 Y5O9xlCTXL+N7R2JRWGCM3uPVdAXEb/bIyh/knaVSHnoWnvMUW3RJv5dGz+aHYk45f3jK
	 2HGmVzVjhqGZ97E119pZhl1I0aF6R0Xpz2q5QLh7ACeH7V1Re7JkvntwPs1rbfa/hbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495227;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=7Fu20h/+WLLdC85gXXckPbKmjTzs2eIxm3NX4uZYo9o=;
	b=nmaaQvS2kxBhV2nhWsjQ3Rgr65sDFofpcOlOhxceuEAGqBIJXusEofuh4YCJNSv6mXCo
	 wxr2g7g60rTSbw/2Li1UvFrAbst3RfLjVyyHH+hRM1LUbcCMqDJ1kRWyzCE0Om28yL7/J
	 mbvP3dFzsfpm7DBMn0155zYuvegsU1JWVq1319mmf72Tjawydu7d3J7CKsJs6HEF3Nzo3
	 DNRfMULRWVpYCP0Fg30alg+VJQlrJcKWzXBFlUlZnlkbcI4W+PRrXBQHDiVc+s0OHXOJH
	 bhWKxVtJouu2NJ4MnISf8dRdhjNl6mpxIDjF7JybOH/UwUvdDrYiEBLkdB2T6B0vKZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="lXZewd/f";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E431606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E431606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lXZewd/f
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 503311A1AF3;
	Thu, 17 Dec 2026 08:13:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1BDDB604ED;
	Thu, 17 Dec 2026 08:13:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1408E103C1116;
	Thu, 17 Dec 2026 09:13:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797495223; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=7Fu20h/+WLLdC85gXXckPbKmjTzs2eIxm3NX4uZYo9o=;
	b=lXZewd/fg1AsO60uQsk1XarmpzVQqxLCOBXohDtCjdpXdMHJ//vwJbfiLVnMOyIrwE0Fcd
	NrjkwmeYgxCA6mzyDkB8QcCl37cybe8AoxX6lPpD3qXl0NH0hLH4PJvJ+zDlHQaMssC7sF
	VPAGdBjDf7Z8kx+9k2SICcpIbvvRNtdSq+TcTy7uAMBSALeiFmcDOqm38lMN7thXJZ+ggP
	L6fcK4NWAkyjZlLkCuMUFuqCOJo3oMmQlcBwB7RglP6yhoir8eY2fbvusUbILKjrCVQ3/L
	XzDSvWDzf5R6ov9ag1+Fla4c595JAZ/cRlYpt+9JESBNPViUQmXWOTQFDN9Yyw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Cc: Marcin Wojtas <marcin.s.wojtas@gmail.com>,  Russell King
 <linux@armlinux.org.uk>,  zzjas98@gmail.com,  Andrew Lunn
 <andrew+netdev@lunn.ch>,  "David S. Miller" <davem@davemloft.net>,  Eric
 Dumazet <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,  Paolo
 Abeni <pabeni@redhat.com>,  netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net: mvpp2: don't arm stats_work from ethtool
 get_stats on a down port
In-Reply-To: <20261216-kbug-l2870-v2-1-6b497121cb77@gmail.com> (Zijie Zhao
	via's message of "Wed, 16 Dec 2026 14:03:30 -0600")
References: <20261216-kbug-l2870-v2-1-6b497121cb77@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 09:13:33 +0100
Message-ID: <87bj6k72aa.fsf@bootlin.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 16/12/2026 at 14:03:30 -06, Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org> wrote:

> From: Zijie Zhao <zzjas98@gmail.com>
>
> mvpp2_ethtool_get_stats() goes through mvpp2_gather_hw_statistics(),
> which re-arms the self-rearming stats_work, even when the interface is
> down. Only mvpp2_stop() cancels the work, so it keeps polling the
> counters every second, and removing the device frees the port with the
> work still pending, leading to a use-after-free.
>
> Only re-arm the work when the interface is running; otherwise just
> read the counters under gather_stats_lock.
>
> Found by a static analysis tool.
>
> Fixes: e5c500eb298a ("net: mvpp2: fix GOP statistics loop start and stop conditions")
> Suggested-by: Miquel Raynal <miquel.raynal@bootlin.com>
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
