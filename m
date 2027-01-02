Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907412;
	b=4rY8R6XQWtbpWe9PQJJQqz6cdNYBYmBZJxw5PFIMarSFsFpuParLK3bOB1VOt/nLiuQB
	 UNJ5YKpmfjhHIaeHXJlb7AeAecj8A/AiVdNVViw50M7cWbRy3+6fG+rV0wZnLtx/ePWhU
	 6AFzafJQukNw8i/5UNSrgytpZ3qjOB3+NIcZbSCXKeMSfTIXOvFaJtmwYw4BU6ejnb4G6
	 UMeL4rHiXafCfEeQYOwImU0xDIM+mW7fIyio7CY+9M+LylzO75dVldi1JBK7sOK0QdZZd
	 Ep5jbmiAgKS24344XJav/d+fXb3Kph40QR46gC9Wft/cA8fvaKpnJsqDVGg5XvpRWxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dFQvxWYr5q/T77zqlC+ns7EXFubLO7NIhOq2lAaU10k=;
	b=zhuOqhLkjgpH/4vn1dxiq+TXtPIO9m/ckBPSzCQSAli3v+1PWi+skpeJqAOtsyREarPE
	 z8iss8j3ACu9lzrEZfGDez6xovWoKF+MQZLeWCsG4iMdn0sBPRj8R8RNU3w7qYulIA5H+
	 TQVeg21BispvvR1EC69T2qWa5sPrxKACJ60LIdP28v0a0XiTNkq1vsoCE0Wa34IUe4hPn
	 XtnUZnr8gNl1oZChaahPtWm7W4mOUup2VoiO3MEH7y8+tiDQefQd5/VIojpB4t5wo+odZ
	 1GOpxyTpVqHosoR2OK8HQVSjJFD69mUwCGDsOtg0feZCUq+hwZLk89zldQcDs/wqFZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5fiksNq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6C3606A31F;
	Sat,  2 Jan 2027 16:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5fiksNq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 548111F000C4;
	Sat,  2 Jan 2027 16:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907412;
	bh=dFQvxWYr5q/T77zqlC+ns7EXFubLO7NIhOq2lAaU10k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T5fiksNqm0PN2qWxTgcz7dz6soxbAw6lK00Q7DnECP3IC6efe2l2ejSlYW+MG16h+
	 P6ezAQI2aa/MEI/NU5K6uU7T5Qgx35oxuobb3EQ/897Bwn8AZPuFxtwjGu3B43YL5q
	 SsKoxgvfssA5eYOG7JKS4J4x6CprEhOu4qUs2R30RAc5SXYWocEpE1AW06JzmQD+Vt
	 h3qrofy80A5Bb76snc5fkDf+h/bry7Cxi2yMom0NoSP95hM/RLDUMSTxRkxL508V53
	 jbvxvZdimkDQl57h9GVeheLmSlRqu5Vz9ng1C66gBsQPWZcgqJqIp4qTnBPVDpxZb8
	 FsatKLh6q7IGg==
From: Sasha Levin <sashal@kernel.org>
To: Cameron McDermott <cameron@northflank.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	netdev@vger.kernel.org,
	gmbnomis@gmail.com,
	edumazet@google.com,
	kuba@kernel.org,
	matttbe@kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: Please backport 0e24d17bd966 ("tcp: implement RFC 7323 window retraction receiver requirements") to 6.18.y
Date: Sat,  2 Jan 2027 11:29:52 -0500
Message-ID: <2027-01-01-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c1e82356-9e98-4ece-b2f8-f30ccd7a436b@northflank.com>
References: <c1e82356-9e98-4ece-b2f8-f30ccd7a436b@northflank.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 04:16:08PM +0000, Cameron McDermott wrote:
> Please consider these mainline commits for 6.18.y:
>
> 0e24d17bd966 ("tcp: implement RFC 7323 window retraction receiver
> requirements")
> 81714374a29c ("mptcp: keep rcv_mwnd_seq in sync with subflow rcv_wnd")
> 91934d44468d ("tcp: refine tcp_sequence() for the FIN exception")

Eric, Neal, Kuniyuki: do you object to these three going to 6.18.y
together, in that order? None of them has a Fixes: or a Cc: stable tag.
They apply to 6.18.y.

A regression report against
0e24d17bd966 ("tcp: implement RFC 7323 window retraction receiver requirements")
is still open and unconfirmed [1]: throughput down from about 1 GB/s to
100 MB/s, reported on June 25, no reproducer, tracked by regzbot since
July 1.

> After moving Ceph storage nodes from 6.12.60 to 6.18.71, we see repeated
> replication stalls between OSDs. On the stalled connection we examined,
> both ends held ~4 MB of unsent or unacked data and dropped each other's
> retransmits, with BeyondWindow and TCPACKSkippedSeq increasing on both
> sides. Our monitoring shows no such stalls in 60 days on 6.12.60, and
> dozens in 6 days on 6.18.71.

Cameron, does v6.18.65 stall as well? 6.18.y has
c2213d9b61c1 ("tcp: rate limit receive queue collapsing")
since v6.18.66, which advertises a zero window in more cases, and you
went from 6.12.60 straight to 6.18.71.

> We have not yet confirmed the result under the Ceph workload, and will
> follow up when we have.

Please send that result with all three applied.

Nothing is queued in the meantime.

[1] https://lore.kernel.org/all/585bc5ca-8348-49e6-bbce-acbf6b99d912@yeah.net/

-- 
Thanks,
Sasha
