Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312694;
	b=LPGfqhYArJNJObb25TQiDEj8CVYaX7SUdom5Z4uYxgZdHlZjD4FzJvv0/I2ZGGrBAkhX
	 ghFbOOoQxdQAXhQFMm507eWTL0VI3WKEwd7BxjOveZiGk1mpuu5y0IgR3z5o/xadh/Lvq
	 BsU7Tfd9bEeJR69Jqr26EcWJHZUDnNjawPjGwZbaxceiH4GVzjOexUoYP5+oP/V4PLWLD
	 zhyZyPqPOH8fe5eBztr1Nd8v16AddCGO11SMiqWlC2cQ7F1HyXg61X/aat6t0Rc+ys0i8
	 ZTVu1it8PnDSf6AwZGoQOcyEgvUnJpopoEOncQjLdNwdHnguYIDNAM/InMJ5D64psXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312694;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yCXlBVRRFmqWHmLp36TdK+mXLKZxSAgiwRTU/OE/OHs=;
	b=jCPoAapk8ShFzSy0CVLYjykUY5ImKLFJ0+08aUbIUASoUQN6h3ZeI52pje4BT3NJGNwf
	 b69TICWzJ9Dx3ur7wVAvKbPKpa6xB+T5TZ+zmWg5z+eEapqPyrgdeI2aETwZJSw06h1JE
	 M+inCJrZBtQstQwW39CL7onU0HtCsbrNTQAr8oYXvyAmUFXQFKTiQnliiauofRrXzDAfi
	 7FkhczksYIX6kGmDogLoMsxh7Mny1f3Rnusd10AESkN9eWGkUxy7RDNvhHTYqcOBIU1yr
	 gbx8anQjgXEaeqP1M/DT7hphY7QN7IjQvB+NiFGU+MToBQ8+MVX72F3l4VuBmAfJLQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="leG2bx/D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE07606A339
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 15:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leG2bx/D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1F911F000C1;
	Thu,  3 Dec 2026 15:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312693;
	bh=yCXlBVRRFmqWHmLp36TdK+mXLKZxSAgiwRTU/OE/OHs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=leG2bx/DRSzGTGUXRcxkPDJW77H3bVZhQSeoJdfQ6aYt47PiN4lw1v1+LzPCsrcve
	 DHi3eBc5xJz3uEMv6kDZcXZLRf36Z1sHOwaGOCzSHwVZijI12FLauXCj+4JDSg/41h
	 oRdECCfc8/CNAyd/4UQHYpvkxgdKmOIXfI1ZTRTmWthqzlDMzGFquBLlVU4GY/mZMd
	 N55o1Q6eb0U2ywcPpwNaEnxoGqw0+3BMpPUXFcTZpPV8j54DYW9ngb4mZpEbVyAz4R
	 PwM1yR3HDVK/0K4Zz4nlwn9SI+8OrmpU/rhqro14lufF7UH9PXYH/SqQ1BTrHMrmM8
	 41k1S95gG4hhQ==
Message-ID: <6a5a9bc8-9cb2-4caa-b5a8-9c7d17fd6e94@kernel.org>
Date: Thu, 3 Dec 2026 09:44:51 -0600
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 00/13] ipv6: validate cached dsts against the
 netns route generation
Content-Language: en-US
To: Ido Schimmel <idosch@nvidia.com>, ralf@mandelbit.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, ja@ssi.bg
References: <20261201174021.7211-1-dsahern@kernel.org>
 <20261203153447.GA3201592@shredder>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261203153447.GA3201592@shredder>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 8:34 AM, Ido Schimmel wrote:
> So, I think Ralf's v5 [1] is a better approach and also easier to
> review: Keep the per-node validation for inline nexthops and per-netns
> validation for nexthop objects.

ok, I am fine with that. In the interest of time, I will drop this set
and we move forward with Ralf's.
