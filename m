Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111434;
	b=fc7W12XODFWWlOU+7IcwgLScW+UH+Pg7RXa7MGVB/A/xfckMXsLZnHQz3EGMwvhjlRDe
	 i+CVHHCXGnsGnpJj9HG0npq/aPGbHPDwAvRpFQxIp1HiIxFmiqi0NHpak2we3CgrSup0J
	 IiBk23W0ldeKEXpWIoHkRRPXI4Tz+x4WM1c7MojsJZUI8C+TRp28WRXpgw41ddbhQg3Kq
	 qtmr8RL+unv8o1wv8S7GtBLRqQ8DBkI2xwXqQfiwI0My+AsGcxiw2ZWe8LYn3QlCAcH1R
	 BULCaQoUApNCjTHpuvePMF+GsKAyVhu9DLoqRXbyG4xqDtqSSNF8FQmKD7ynZj6Wi4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111434;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=6KwxlLGo2zLc0ZObCcyCqiugL2gnWId877/BLLn04Yk=;
	b=jmX6dwhps3nkPzW5hYiHDjNw/Pn/ny1juexKAoKJgQgla997yrCEvVgcwwBXJWraQI06
	 OsN+i16LNJyg4rMIP3f/LB9vuuOAXHfoyDBpM/h1ew2toDca4YVmkAssijTe5K1A6SyHL
	 dbd8Tclfr7l+0N8e0XQ6yMWCU0yU2FA4cNOtZpP7zYWgEzF5Q1Da0KGVIce3e0cSuF6PQ
	 K1zyf/wCbxNt/X2J9Wd+4S3P4uMsBtCKu1h9MZp4Avp8w+Y8VJ6wWdjPg1IPYIXpmiarQ
	 ePiZDQ8x9bp+Oftpnc0uILwfzaf2zWSga6F1XL6NUnIcuvHEXsm012Y3DZd1OFyKqIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=VaYhX8P8;
	arc=none smtp.remote-ip=79.135.106.29
Received: from mail-10629.protonmail.ch (mail-10629.protonmail.ch [79.135.106.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113C9606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113C9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=VaYhX8P8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797111429; x=1797370629;
	bh=6KwxlLGo2zLc0ZObCcyCqiugL2gnWId877/BLLn04Yk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VaYhX8P8j3k851TX2cGkw/B2XDWvqYd5LuhPT5oyYUplaFSHu65VAr7eAJ0UicJsx
	 HLp/jKLkjO89FsZi9zhbf5OOE4OwaZmK5o0hdGmEKTP9GzDUfEsHr3JgUpVxAsw3eR
	 04Ellmx4b96LGraqY9jwXhEfAtZXcMfRXjRsOmpjLTrw70OQ3B/nnycFhyK23qQCpV
	 KBhLNlnkvfZIHuLqbG+h1V6BK3mi4oDjYsVuTRYtYzXYuY1z7N6NheHkhp9M3wFuYh
	 D8NITt5qPihPg3JemcsZfWTYjNWWa19CQRLeNGMLvuUDawI1Msn+cFbUIFmIbn6fZi
	 8Ku660s/DzpIg==
Date: Sat, 12 Dec 2026 21:37:03 +0000
To: netdev-bot+sashiko@kernel.org
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: "D . Wythe" <alibuda@linux.alibaba.com>, Paolo Abeni <pabeni@redhat.com>, "David S . Miller" <davem@davemloft.net>, Dust Li <dust.li@linux.alibaba.com>, Jakub Kicinski <kuba@kernel.org>, Sidraya Jayagond <sidraya@linux.ibm.com>, Willem de Bruijn <willemb@google.com>, Mahanta Jambigi <mjambigi@linux.ibm.com>, Eric Dumazet <edumazet@kernel.org>, Simon Horman <horms@kernel.org>, Ursula Braun <ubraun@linux.ibm.com>, netdev@vger.kernel.org, Stefan Raspl <raspl@linux.ibm.com>, Wen Gu <guwen@linux.alibaba.com>, Guangguan Wang <guangguan.wang@linux.alibaba.com>, Tony Lu <tonylu@linux.alibaba.com>, linux-rdma@vger.kernel.org, Wenjia Zhang <wenjia@linux.ibm.com>, Hidayath Khan <hidayath@linux.ibm.com>, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4 7/8] net/smc: skip the urgent byte when it is the next unread byte
Message-ID: <20261212213658.1298993-1-hexlabsecurity@proton.me>
In-Reply-To: <179681901312.3148.15429016259643239910@kernel.org>
References: <20261206-b4-disp-7aa83bc6-v4-7-90de285008a0@proton.me> <179681901312.3148.15429016259643239910@kernel.org>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: 8f12a6639cc6888b1b29b169b17ae9f67d679b3b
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

On Wed, 09 Dec 2026 12:23:33 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] The fix can still be bypassed by a race, and the result is the
>   same sender stall the commit says it removes.

Yes. I ran your steps over SMC-R (rxe), on net and with v4, and the
result is the same on both. After the CDC with no new data, urg_state is
SMC_URG_NOTYET. recv(MSG_OOB) returns -EINVAL, a normal recv() does not
skip the byte, and a later send() from the peer times out with
urg_tx_pend still set. Without the second send(MSG_OOB) none of this
happens. I ran it with the urgent byte as the only unread byte, not with
regular data in front of it.

So it is not new with 7/8. smc_cdc_msg_recv_action() writes
SMC_URG_NOTYET without looking at the old state. smc_tx_sendmsg() sets
urg_data_pending before it waits on urg_tx_pend, and urg_data_pending
stays set when the second send(MSG_OOB) returns -EAGAIN.

7/8 covers an urgent byte whose urg_state is still SMC_URG_VALID when
recv(MSG_OOB) runs. If a CDC has already overwritten urg_state, that is
a separate bug, and this series does not fix it.

FWIW, recording the skip at the overwrite is not enough on its own. I
ran a test build that sets urg_rx_skip_pend there, and the sender stalls
the same way. With no data to read, smc_rx_recvmsg_data_available()
skips the byte only for SMC_URG_VALID.

> - [Medium] net/smc: smc_rx_recv_urg() sets urg_rx_skip_pend on MSG_PEEK;
>   never cleared

Yes, and your sequence is new with 7/8. I ran it: with v4, recv(MSG_OOB
| MSG_PEEK) sets urg_rx_skip_pend, and it is still set once the reader
is past the mark. On net it stays clear through the same steps. There it
needs len > 0 and regular data in front of the urgent byte.

> Should the flag only be set when MSG_PEEK is not given, like the
> urg_state update right below it? And should smc_rx_update_consumer()
> also clear it once cons reaches or passes urg_curs, in both the inline
> and non-inline paths?

Yes to both. urg_rx_skip_pend is only needed once urg_state has left
SMC_URG_VALID, so MSG_PEEK has no use for it. And once the reader is at
or past the mark there is nothing left to skip, with or without
SO_OOBINLINE. While it stays set, smc_rx_update_consumer() takes the
slock on every call, as you say.

Two notes from the same runs. urg_rx_skip_pend is not stuck for good:
the next urgent byte that is skipped without SO_OOBINLINE clears it. And
net has a stale urg_rx_skip_pend after an SO_OOBINLINE switch too. There
it takes one regular byte in front of the urgent byte, and no MSG_PEEK.
I have not checked the non-Linux peer case or the 65536-wrap case.

> Should that comment be updated to match the new comment here?

Yes, the comment in smc.h is stale.

Thanks,
Bryam

pw-bot: cr

