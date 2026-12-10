Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906282;
	b=2IjoTenvl0suAK9Mpl58qf3Bv2WlNlKEJgsysM/BVqCeoyUCNf2ITYuXTsCqaQx7goSg
	 bFnuJfHWVaDOWogFnHgrHwzqPOhGXa/V0ZzZYSZJInWZXzNDgvH+x8WmGil2ejFyhGhkT
	 nqaavdMBZqHauEpK+ZLgX9anzdLYGZu6ty7crWf0yzLkj79XXOASEQ0IESRgnB8XGqqPZ
	 gNa7K0GAnMREctxx2pTNfvn8sSU2elwgdvCAOLjtusLx7TpmLQE1aCWexiB6OS2ej2XB3
	 My+nSndgZT1UEjWD/a6PM+RGeQHdwjl12QuTNUQTv4ZufPWbgvM1dPNdKI8VNP8F7kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906282;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NAywN4Sm4/WlLfg8t4/LKnCQTdYgiJ7JTO7+w/74wDk=;
	b=Fy008P0Rw1HNKN02bSPZZhbdfJNeWtM26l3Y6rT6Ss+OirPj6tq79epI63uKwrqkrTy0
	 T849ZsAiQPUuuXvOYxfM2YDOkjQ1kOp4t4bvFGQisW0pcm+kgM56xlHIokj8d51UOHxcl
	 k2dX+1CEAzmSs3CXD7mgbf+mYZZYNv1ar1LdwantB0pXuxRRRag1FFx8RacnxAh/t3Jzx
	 bw6uFYBGHyPkF6k2zAenu+IlRhfUQ3ygi28Q5of23CtSm3tfGJlcFRTZ3FQ6BTp7y/8xu
	 kLt/d7azVAgygcO4V64GEKplMmjUjeN6JyPSm/I3MpIM1RYH3zE4gXkm2JiRGt5LfUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwn+1Zyi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BD8606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwn+1Zyi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ABC01F00A04;
	Thu, 10 Dec 2026 12:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906282;
	bh=NAywN4Sm4/WlLfg8t4/LKnCQTdYgiJ7JTO7+w/74wDk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kwn+1ZyiphGqW+/RTVkHAInUYFMeJ0wgUy4ssYJSspqIrLwYqox9znbV+YNcGARk8
	 DTZWQoCB2fjMF5jYm4/cXQiNhO8p+DXchfDAPDY3fF4Y2Ub5y417h4opkq2oIJyJ72
	 Uc31f5fLtAUJU+bx6wzSLSqrQLWXx4lpyO9RiyVCmVyZBNuCIG4Pfsz4UpgCmta775
	 isjOluGQsbS9jIFnhQqBwFGlzXsDdDuJLNSu+tZMDITxSZ7iA5y0zovA4zg4D1UIsl
	 aLcr8xjBywXQwK6fVMc7rkdlFbaA3/rq7Ai9MSUUuWwVCg6bbXUfX89UucCwIEZfdX
	 Uq/zfdzukta5g==
Subject: Re: [PATCH net v8 7/8] ptp: ocp: correct the ART 10 MHz input
 selector frequency
From: netdev-bot+sashiko@kernel.org
To: ahmadexp@gmail.com
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, jonathan.lemon@gmail.com
Date: Thu, 10 Dec 2026 12:38:01 +0000
Message-ID: <179690628107.3148.1977796675501905967@kernel.org>
In-Reply-To: <20261208003241.28083-8-ahmadexp@gmail.com>
References: <20261208003241.28083-8-ahmadexp@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message for "ptp: ocp: correct the ART 10 MHz input
  selector frequency" says "A source-derived test checks the ART…

--

ptp: ocp: correct the ART 10 MHz input selector frequency

This commit changes the frequency of the "10Mhz" entry in
ptp_ocp_art_sma_in[] in drivers/ptp/ptp_ocp.c from 1000000 to 10000000.
The new value matches the 10 MHz the pin advertises, so DPLL input
requests and readback agree with the selector.

> ptp: ocp: correct the ART 10 MHz input selector frequency
>
> The ART input selector named 10Mhz is recorded as 1 MHz although
> the pin advertises 10 MHz. Use 10 MHz so DPLL input requests and
> readback agree with the selector. A source-derived test checks
> the ART accessor and its fixed-pin default without hardware.

[Severity: Low]
Is the last sentence accurate for this submission?

The patch changes only the ptp_ocp_art_sma_in[] entry in
drivers/ptp/ptp_ocp.c. Across the series, nothing changes under tools/ or
Documentation/. At the end of the series, nothing under tools/ mentions
ptp_ocp or ocp_art.

A reader or stable backporter might take this sentence to mean that
in-tree test coverage exists for this selector.

The message also doesn't say whether the change was tested on ART
hardware.

Could the sentence be dropped, or reworded to say that testing used an
out-of-tree host model and no card was tested, the way the first patch
in the series does? If the test does exist, could it be included in the
series?

The code change itself looks correct: the 10 MHz selector now matches
DPLL_PIN_FREQUENCY_10MHZ, which the ART pins advertise.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208003241.28083-1-ahmadexp%40gmail.com
