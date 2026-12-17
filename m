Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468166;
	b=RQv/15h1V3wV97rEKOYY556pCZdvr29nQ6feNDrGr8ju6WgmVMX+l3eVa4PNrlab9jVo
	 0QQOG+Vf9YQASWs1ww1AlwjsNy9TAZEez18cTzyCWXkT4kMXywK9dMUTbDtDke63p2ENq
	 4B4O6XEHt+/An8bAnCeHUjwoQGSClr4gueHUyqSNeaHOI7L4LmlZzoyCw0TZHLuH51DHb
	 DQaISsXnIBOVS+dAzxNQ8iRhtJgCZkvbQi+ignKYdYVZ0ZbSbDC3Eemd0/oUrFA/cZoCP
	 Vw36s8mXYliWX6yv/4QKtvokqwbn75hfVmutoyF9qN9gOds0gPaxBX2QRxbvyf9beeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468166;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=HOLsu0b7y7zNYQ5ka48+/koGG295RQ3+j+CSP9n236s=;
	b=QpiXWQZBS48bV1Io5KFjPfzD5mIa8lRADxc1Jpw5B0dPT73Uu2Mjjyw/MuEIuTG8rojw
	 SvPACLfOmSpGOg5xpAFh4LGAHKRjNJk+caZt47Tri4JH8hYNtNBXxi44KkFLYx5YQwviu
	 Sn42nERRPt0jvyjtbm+XaliswhVSfpvve96/riM1rRKwxaHEOdJbA5a8p3pmxc2QHAhRl
	 sP+Mw69HYPl40asnLPgJ0RMEQJXW/6/dcHUBxNzWvqsebGa7yx6Hg/Snhq0F1kuxemHiH
	 E2E0H3gFXArwHUreB9f2sn3ZDYls8zseMkWll/apmUH4eMHhMZaWp4/C2bMPeWtMyZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GS530hRh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CDA606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GS530hRh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 842431F01565;
	Thu, 17 Dec 2026 00:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468166;
	bh=HOLsu0b7y7zNYQ5ka48+/koGG295RQ3+j+CSP9n236s=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GS530hRhjb7k+m+4+18/9Cljv0a3KgPHPDZGf8TdlOZxZWQOw7XrA8L8YUoNBa/yC
	 YfISn7PcCk6U/9Eb/LZBU7qhUwzxQbD16E0y6qN8aZdNwT99lHLtBynl9T6AaAfluL
	 E8vQS5AyT0K+NA+yTb9XYYMUyYRKePU/oHl4BFa6eQuJW+KzddKXFQf9YcNVSOAH6x
	 wybmzWk70V/UTIuKkWZtduTzvQ8DTilZy+KpAz+a0uIiw0DQ9uoa/y06k4CNBWSzC1
	 vtb1AI5lS/+M/cgF2Sgk/F6lwFZFJqdVN3DoDEZzr0+G0J5yUU9DKE+Z+91bjq6Xl9
	 VSsiz/qXCsLNA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id DF8B8780043;
	Wed, 16 Dec 2026 19:42:45 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 19:42:45 -0500
X-ME-Sender: <xms:BTAja_3Cc7sAqQClERFiBNlQLYgYBXDYC7CRwst1i7q9gq_vNvWl4Q>
    <xme:BTAja44nRNSXjvHsDJ2RiG07IJDUWli5L15qAD4RUhihIwZI4JBlK7jgCbQowzo-T
    grZWsNxjn0WDuJFT0Ei9eLmsehl64x03kiRNXnluhzf52XYFNJloCU>
X-ME-Proxy-Cause: dmFkZTFEA9gGXmqYJ6axvX4Fu89CWs2OqNCk9xpolpnIXR+KSofF2g7sPOhgb5GKRzR5iZ
    2Hwk+ZGS8PB2yYDR6UGYC1a42owe//UEMqzYfwh8iY/+5pDh11JDVsGkj0h55vNvLecE9V
    hDpsuThl3vr7mJkrGVLobMnptOEchNjtDKAuwHFIJCKZWfQ3RTZpPPvzDTnN8IrSvGBLsy
    OvS9w3iO5lAigyCIKWAD+01aap5cBB80c/b0YBrG+4nY2Eed8SRGIwq7vW2qk12dThrUxY
    g7utiOVZRnOHmJyMacympQ693iUq8MJc5q4D9m1zvrYBso4K3Ia7cQKfqcVyftDJ6jSUEm
    tc4CHtLtwrOXG3PCoTBpwPb9fvQy+CwiRbJ+L0btMLfzrm5EqD7XoGjJ9uAPihP5viEWKm
    T7dJ3dCWzti32/ch7KhWfD0E+lFaWYTjwhwZamwgdChPiwisgUmX75rVbQ7kl6urOXW1u5
    CZOavOLK0F9AP90mZztE7fhdEEB/7Zgci6H7l4W13RSMRBohecUSw0aPcRZQLxrAKuPyIc
    htkOqyqa5kLGfWdHXSWQMcfsnwpIqie7t0BS0+ocpQTnCp+oF606DXqA6j9fe5JQw89PP2
    +DtRAZUEr8GRJblw9/RlRK9MR0+QczCWLdS9S8pyJ6n5qMV9NwexPt1cB+gg
X-ME-Proxy: <xmx:BTAja3ZngTIhhlRQzUQ_Ts3wd5W8nGTDDnq6n-9ydGARk-pxfSGLWw>
    <xmx:BTAjayTkuW_NqZhGQfctjC29PuC1MgnjzKqgHpld_hueL-x2WzRt3Q>
    <xmx:BTAja2-WGe4hZmpffP19CFQMfsoIgwFrSN5_brPieN-sxQEUHTQ2ww>
    <xmx:BTAjaygykgvSNB7eCiQOrZfigfgzb6pLTLUIUqWKUZHcLI6ps7MVqg>
    <xmx:BTAja3aEgPsihNgoc96bTkp1ubFTsDQRY_sJuiKmoRncQiC6McMLL9qD>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 85D8BF6008E; Wed, 16 Dec 2026 19:42:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Af4hSbEc9BCR
Date: Wed, 16 Dec 2026 19:42:25 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Jakub Kicinski" <kuba@kernel.org>
Cc: john.fastabend@gmail.com, sd@queasysnail.net, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org,
 "Rishikesh Jethwani" <rjethwani@purestorage.com>,
 linux-kernel@vger.kernel.org
Message-Id: <1797467892.1.2.0@kernel.org>
In-Reply-To: <20261216163005.02aa58a3@kernel.org>
References: <20261209193735.17030-1-mason@kernel.org>
 <20261216163005.02aa58a3@kernel.org>
Subject: Re: [PATCH net] tls: fix length underflow in tls_enc_record()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 7:30 PM, Jakub Kicinski wrote:
> On Wed, 09 Dec 2026 14:42:27 -0500 Chris Mason wrote:
>> TLS never builds a record that short.  But if a send() from before TLS is
>> still under way, its data can end up between the records, and be mistaken
>> for one.

[ ... ]

> This is a Tx offload, to make sure I understand - in your PoC either
> the fake driver or something else in the kernel intentionally mangled
> the TCP payload between the TLS Tx and the driver Tx?

No, the main reproducer doesn't mangle anything.  Its fake driver only makes
veth claim TLS offload, and the bad length comes from userspace.

One thread is still blocked in a plain send() when TLS gets turned on.
When that send() continues, its data lands between the TLS records that
another thread is sending.  If those packets go through the software
fallback, tls_enc_record() reads user data as the next record header.

(happy to send the setup if it'll help)

-chris
