Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.8.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376387;
	b=RdROqN4u4YcBEq6713Rf0b04OtgZXJ7pMqrc1AIlQXwfSElJywgdkFCmtVUKLkmVyCmZ
	 7XjAA8hxL0aV/hLDTG3g7v0o9dr2aoQTzlSfRZrMi/7z74abll/dCzIRC3MR7Nq2cS68I
	 drA05fyw+naGvORTbWrYzvsz/uN1wcQJnftesr7WldMVgbvsYH7RvwYJv95gitM9COOn+
	 6b3YADimkkHkNw8BdRqdAHHmbPyIvfZsGjWv5Kkil5Hxl7Lp2PL7duVymKuOmDqTENJFN
	 LQJVUdXALTlnQAFfwik7IioRRGITQlrt6BHTkrCREj+mrTy7KBaLM6pe722g8FT8kWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376387;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Citrus-Version:X-Citrus-ID:
	 X-Citrus-Virus-Scanned:X-Citrus-Spam-Score:X-Citrus-Spam-Report:
	 X-Citrus-Spam:X-Citrus-Trust;
	bh=M/DOh1jcTZFVEJpi4ELifDMYG/E89YkjZdJY6xaRdJI=;
	b=Kp9WIahz82Hp8aiz3paga4Wujt5sEIZWWgSZyJ3ECIpi1EtO6KGRioho+EtBtBw/mtZC
	 o59mDVmK2buhvD5bPAjtN1UKBQwjyHUJzxufR9GFQslRndwB0U5utQ7f/Ci0e5h0MV3xJ
	 sBo4c5Hi4LsI32ATGX/Pn3vUp5bXUo7aiLSI1/jS32N9hIYVwLj8j3Iq/jCJ4EcEPW/J8
	 F5HuX8uLbjDlRszGHl4LH8bxEIXG/HDfa3MRRmTJ8B2enFAdxkPI9AXwJIy34dea0PJ+l
	 le9ubi8ZtxwCRh3DNAt4+v5W1dSUA2O2hi+ImYTodwe4LDNVPljm4ZHKQ4xvLUDr8TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrus-it.co.uk;
	spf=pass smtp.mailfrom=citrus-it.co.uk;
	dkim=pass header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b="ZtRowP/p";
	arc=none smtp.remote-ip=159.8.160.46
Received: from mail.citrus-it.net (trinidad.citrus-it.net [159.8.160.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D9C606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53D9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=ZtRowP/p
Authentication-Results: citrusmail; dkim=pass header.i=@citrus-it.co.uk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=citrus-it.co.uk;
	s=moruga; t=1797376334;
	bh=VV5kbf1RJ5oKVaaI35bZkniVS9GE0om4xebJtDRCkfM=;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding;
	b=ZtRowP/p8d9aQPqQK1bZxLsAf+s/fkZlvgy/Uc+BIKpOYV8ifqY4xSdYadcVJMfvb
	 opsN0VV3d1eZ9XpkV1zJAtPlbtfkWbERu40AJOhneqmArWInB8NQezYky9trjcI3Kr
	 9KUn9Qt3lSD5mxrzyEFJthFmggL9B3OC2OHcbpw0=
Received: from webmail.citrus-it.net (scorpion.citrus-it.net [141.125.147.104])
	(authenticated)
	by mail.citrus-it.net with ESMTPSA id 6BFNCEY3019577
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 23:12:14 GMT
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 23:12:13 +0000
From: da@citrus-it.co.uk
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
        davem@davemloft.net, chopps@labn.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
        netdev@vger.kernel.org, ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec v2] xfrm: iptfs: don't take the sequence number's
 upper half from skb->cb
In-Reply-To: <179734177597.3136.17346273332485295191@kernel.org>
References: <20261211131747.730553-1-da@citrus-it.co.uk>
 <179734177597.3136.17346273332485295191@kernel.org>
Message-ID: <b2e1b8c80cbcd715843814ab14ea1497@citrus-it.co.uk>
X-Sender: da@citrus-it.co.uk
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Citrus-Version: 6.0.708f41c
X-Citrus-ID: 106BFNCEY3019577
X-Citrus-Virus-Scanned: Clean
X-Citrus-Spam-Score: -3.4
X-Citrus-Spam-Report: ALL_TRUSTED -0.01,SMTP_AUTH -3.3,TXREP -0.102
X-Citrus-Spam: False
X-Citrus-Trust: Trusted

> - [High] For ESN SAs the fix is incomplete, and it adds a new way to
>   wrongly 'jump' the sequence number.

Thanks, this is right. xfrm_replay_seqhi() only gives the right answer
for a sequence number inside the current replay window, and IP-TFS can
process a packet it held for reordering after the window has moved
more than replay_window past it. So on ESN SAs v2 can make the upper
half one too high. Non-ESN SAs aren't affected (it returns 0), and
those are the only ones we had tested.
 
I reproduced it under QEMU: with v2 and ESN, an SA that loses one ESP
packet and then more than a replay window's worth passes nothing until
the reassembly drop timer fires. v3 keeps the value xfrm_input()
computed and checked instead of recomputing it; it follows.
 
pw-bot: cr

