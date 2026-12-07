Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796669758;
	b=diksUic/r3XJ/o8cT1uXLY1GGrO8zquRpM2TqF3nDWv1L8iWj4cTXKcOqVg95OzG72YY
	 CHHx99OAsn+xHPBZbihUwUOJ+XhPBzb/Bp0NVj1SsDrZlb/WNP9O+PfRnJWjSTb902XE2
	 SjawFlFR6wIg5ZNShvEKPmr8LVJnsuoGiGloUX+N6FanNwBrnoz2jVxJWnGkWS0ENmHyC
	 It0UVI4vcOTIVGt69qExvo32mneKFgXKo5I04q7dMM7ePZvSNjAvzdtk1YkXBzQx1t9Xz
	 VcRkSynIPWJvtpUQ1foA+yagNTX03bF7OGgL4ljAOqNPUAsVk/3mVspJ1DbmpLXtrow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669758;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=PeKhZSXM9QvxsVlnl/1DF+EBlUeY4BGd2LFlSwl/e1s=;
	b=zQ+TzHRgLuuiC6Qg1poWOJMk9cEQTNh56CDQaNal+oiYD1cU/Esynq7PxZfppQXfWzIi
	 mKxFdHbTmcqvC6zLYg4STGZclXXKh4PcIMhHF9g/oMgZkYS5kIa7/SP5duVyJXuN76D4D
	 GSjBMsjDffRBKdHzpJeISn9buAB7zstXY4gUqT5ZBJ+cOsNt7cTF7LfJodMaqk9q3ZzAH
	 032QAfTm1tPyo0vBLXLJPPTfr8Dbz6VZVw1SpXIjfPJNDO69U7iHfUHln15uhUfxHvyBI
	 FIq2dc3B5PU1JpFx7BwMP5Fyh55yxG9L3p+soXk0ShTVdWz9ZOmQjI8H7MZvBnQVAFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=asgari.net;
	spf=pass smtp.mailfrom=asgari.net;
	dkim=pass header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=HratGJpL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.50
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CA6606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4CA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=asgari.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asgari.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=HratGJpL
ARC-Seal: i=1; a=rsa-sha256; t=1796669737; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=hjOQGHN4lmljKUcNK7PUTBuRQO1GTPRMBjdd+BFXBIC5ca/JC267jEFLV2C09W2NgAydbzOTdK1B35r9c0eRNhCQE71W7wKDBBZsH2LVt2jWIgzOcytEJXtecunDU3c+7MU80K8w6YsqqrAdw4KfgWFf+4xVr9eNCZdHKHDw+zE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796669737; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=PeKhZSXM9QvxsVlnl/1DF+EBlUeY4BGd2LFlSwl/e1s=; 
	b=SPXA6Qhn1j9s9wwHp+kWA5JJpjk9Cpn3KksF9U+amScMJLwc+L+q7ix4eowQcssbF5rnXkyCGioV8fNW5FF5NUoOP/UxlOPxiJoLacAdwXu91xS5C23N+qjjzb6o7VtW9+9DlGoxIv8umz3p58SHnhn4tqHjHu+op6LQ2OlGaYI=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=HratGJpLNbTHsvPmBO4OGa2f+tMrVBb7NhDX3NC7y8tpuDPPHZ04cqYdsVZ0FD9704MudiyIWSar9ZdAw9KLEN8cCcILAbH1VL2JzFHcF05eO+8HpnnTacQpY/WenHxcOsHUT/GZIwexeIoU8RN+jAX7rH0aD7OMW8V7sMUg+M4=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=PeKhZSXM9QvxsVlnl/1DF+EBlUeY4BGd2LFlSwl/e1s=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796669734720204.7522427176807; Mon, 7 Dec 2026 19:55:34 +0100 (CET)
Date: Mon, 07 Dec 2026 19:55:34 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "netdev" <netdev@vger.kernel.org>
Cc: "edumazet" <edumazet@kernel.org>, "ncardwell" <ncardwell@google.com>
Message-ID: <1a251dc7f20.793f24351224603.7458656209707984756@asgari.net>
In-Reply-To: 
Subject: [BUG] tcp: repeated EPOLLOUT and EAGAIN under TCP memory pressure
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail

Hi,

On mainline 13781efe819f (7.4.0-rc6+), one nonblocking TCP writer on
loopback received 12,035,689 level-triggered EPOLLOUT returns in three
seconds. After each return, send() on the same socket failed with
EAGAIN. The writer used 2,999.933 ms of CPU time without queuing a
single byte.

The peer's reads were paused. I requested a 16 MiB SO_SNDBUF and
getsockopt() reported 32 MiB. TCP memory usage was 56.34 MiB at both
ends of the interval, between the low and pressure-entry marks. The
1 GiB guest kept its boot tcp_mem thresholds. I raised net.core.wmem_max
and net.core.rmem_max to 256 MiB each. Sending resumed about 38 ms into
the recovery phase, when the peer and background receivers drained
together.

In an earlier comparison, /proc/net/sockstat showed 35 TCP sockets in
use before each writer started. In about three seconds the explicitly
sized sender saw 90,010 EPOLLOUT returns, each followed by EAGAIN. With
SO_SNDBUF left unset, epoll_wait() timed out 30 times and returned no
writable events.

A separate 200 ms trace recorded sock:sock_exceed_buf_limit events
with kind=SK_MEM_SEND while the writer kept getting EAGAIN.

I used a standalone C reproducer for these measurements and can share
the source if helpful.

Jason Baron reported this behavior in 2015.
https://lists.openwall.net/netdev/2015/08/11/59

Is the repeated writable indication expected with an explicit SO_SNDBUF,
or is the TCP write-readiness check worth revisiting for this case?

Thanks,
Alireza


