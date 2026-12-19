Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703248;
	b=5mbA3OPGtXJKR6WhhVMTBG9y+Xm/uCCPo0vThaKoFotq4XHAje8FBy0YNFULflh8OEsL
	 9uZQ3Xkf0+jwHLj13Bv9CS/b8rZUk/1DNaaAzBDvuUq0+J/bXF0sFc/MF0BZJ/vGFODC2
	 ORCb3SZ1HaLJnlfiQg9j6osbxAInyiYRaEmi8R1xFtuZu4i37+vwzR8DMI80uUpGbRtt5
	 Z45K9MUKd3LKurVRcayvdcAh5JHkXE7ydILF2TRN+dq30SgD5OC0y5/EVZiFGmJlId7zC
	 ZTZYWO/rcosXWQYD/yMOLTJhVfGDIvBPCiwUyp9/rudMDvQaQXvl1ZeZo0hoXwI6tIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703248;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8fMSEAFZ/22uwhLrZRd+ncBoNKd+pBBQJetUcAjhylE=;
	b=ml1pjPWDG5nfcBok6/zN5lF2yt4W22fFkLdooO8B9oUNsjszwErE8W5MqQocvmoS8Z6J
	 5aeVIQ3iJsCBuQVq9WhdWVIZZFrS95+99ZjiEyll3zVbcpfhLIQC9P97/k/ktcacKTz5h
	 bz9rIw6sd2tziyWBw892WTgWXwSqldIcOIycT8v/Pno7DufJaaVLiCmJzZP+DKpj41dK4
	 Lqk7YQX+XqnYv9t9y6UEfQL7Qm2XKpHgqto3AWju4BLF0T0r3chi8dgfNSp1Ber9ey7zR
	 Vw2O5a2qrypsEQaR+Tdfz9iIQwXJo1oGIRJ42dgoyRv2OCsIP6wXQTnHV5xPbJcX4tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b="U1u/h7ij";
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1C2606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1C2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=U1u/h7ij
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797703245; bh=8fMSEAFZ/22uwhLrZRd+ncBoNKd+pBBQJetUcAjhylE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=U1u/h7ijuC45EcXqq1eLE+zTm5kTwJ4C0WtW77vj8lmkJcjr2XaLDJoFjBmjqOOHs
	 qQBGlMqWsQH9roRHatQ5piG0sFUnVuBAcTTjZ1LlNkapg4EbCiRM6ozuFrsU6FiXD5
	 1iaJWlQr5mSDjaMqck68xxwBr+Z+mEwMo8H6/IEU48Ncy0YB4587e1yUAuRwFmHw7v
	 6M4JhiAAdQNX/t5lcfh8vxE68rfMU6vvDWumYI0M2/SZ6En1+7sLbSwJ9wObkgYQRL
	 AX2e+/PHFa4/jzv4CwDV1XBqFXVZZUzKzJPK5MMLAq9RWKFx2IV/IgK6DeS8cOayQP
	 poDmL7eS8v6GQ==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, cake@lists.bufferbloat.net, Jamal Hadi Salim
 <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net-next v2 1/2] net/sched: sch_cake: count the arriving
 packet in the autorate window
In-Reply-To: <20261218085957.1308631-1-julius@bairaktaris.de>
References: <20261218-cake-ackfilter-window-v2-0-julius@bairaktaris.de>
 <20261218085957.1308631-1-julius@bairaktaris.de>
Date: Sat, 19 Dec 2026 19:00:43 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87jyl5b16c.fsf@toke.dk>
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
Content-Transfer-Encoding: quoted-printable

Julius Bairaktaris <julius@bairaktaris.de> writes:

> With autorate-ingress, cake_enqueue() adds the length of each arriving
> packet to avg_window_bytes, the byte count of the current estimation
> window, which it resets to 0 when it closes a window. When the ACK
> filter drops a queued ACK for the new packet, it adds the new length
> minus that of the dropped ACK. The filter can drop an ACK that is
> longer than the new one: an older ACK whose SACK blocks the new one
> covers, for example two blocks merged into one, which is 8 bytes
> shorter. Right after a window close the u64 count then wraps to nearly
> 2^64, and when this packet closes the window as well, the sample taken
> from it sets avg_peak_bandwidth and, through cake_reconfigure(), the
> shaper rate to tens of Gbit/s.
>
> The dropped ACK was counted in the window it arrived in. Count what
> arrives: the window measures the arrival rate, not the queue.
>
> Fixes: 8b7138814f29 ("sch_cake: Add optional ACK filter")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

Acked-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
