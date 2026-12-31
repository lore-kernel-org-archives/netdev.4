Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714647;
	b=1i2TIBXBJbm64ot81OgEYJJDbJKNWMa6IFR8df38soJwqcM0unRJqN/4ZDX5Q+WTWUoG
	 axyyhEZ0gdtRQuJhF0u3PjQYjGrv+vtHjCp8OuyrCxwto2FecNppTNFd2bhYgx+FgVVHw
	 cFRC0rz0stNSg8PZn2G86l9YLWI9kAUTTRphLFdgvjxWPDYxdpAgIkQET72sJakA4LtUx
	 B7CatCbcZXI2oMSBbSm2F8Brs2oxnc6whEIxpwZuP1g9YJg9XHTSv9TS5FyF2YtLp/74W
	 //tWEhIGUqB9ESEeKDA5ZRYspDhqXPn8hJlygUjUNZ/HjzmdB1VH8bIPp6T8GAdRUjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8z6Tprvvkgy0Uny22wCHq7llm2xlI5jWkbZKFb8KzmM=;
	b=n4Z9TECkyb3YrwxJZ3desstQe9vdqt6PLHLzfCcrh4iEV9JJNv5GaTfT/tTSjT6fKPuZ
	 dm1DpnlEdTVRbP94R4hsU8ayw9dkLxOzHnSH04DV7BQMw+4IHqIRKxs0cs2GXpjig/Wox
	 qiFPZrc0QQq1oKMV/X/njUCCFQX/L0i5VW4obEQO+/j9fBgsfZdyoL9P64UEgn9VZQudp
	 RWeWYfcMquFJFqQGaCoY9YCYkEd/+wzJvAnnSz1D5tUWnGF7xEYDNnWtOTI0DXEtHi1+T
	 9BwSnrUs6hS0I03CCo9Y3vCi9+iz+On5inqM8YzKyx5pbpzGggFol16Mx9t8YkZD7qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDGprtcM;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B87606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B87606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDGprtcM
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d1f92f073so4570881eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714646; x=1799319446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8z6Tprvvkgy0Uny22wCHq7llm2xlI5jWkbZKFb8KzmM=;
        b=xDGprtcMOXxwVjelC3pDjRI8JI+8MR5YNUynY1qKlOfWy22gIraF2YK4PGP3vKhoIk
         hCRyCyFTSsdTu4bN6jD1Jl515QkwNoonD9ACMeQnid78QaTyMPXpZCPtaJzcP2QCxMtu
         rIjY1nTSfzMrijvM7XYaCQUjEbseRXHlwym1oX240S4VGDBBnCBIBg6m7DJirmnJNJl/
         mYnahO7j7EmXf0k6KRxGl9py73kTVlbm1GORqovPrTydmuIoYNyCQRhblOcY0vfVwoce
         ksdpA8PchpWjGEMmukFX9QvqbMsnQSZX+oc4xpUTmxLnN+ZX5FwZsRV6g6I5BbaCZ39h
         5ZUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714646; x=1799319446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8z6Tprvvkgy0Uny22wCHq7llm2xlI5jWkbZKFb8KzmM=;
        b=fJl5Q1b5ustdhpSNb5NJ3Gq76pjUDlQNpViMjtsR13QEpuJYLNtMh2mKEjKtq7y1sD
         r1F657ZQLpwtbjorIpW+xF+OfziYtWble3n/38GDaEQdwgr50G1azVeQvU0eYIoXAZJn
         monGW6OTk5TLCzUlyo4uZccXCp2e4Q+eALu5NL5mkEmDBxeDiwnWR8vZr0Alh0eIL6K+
         SA2ci8Sho29KZucV2k+/xnNVlO7Bgg7vl4qLIWzVJzZ+lzjUy2mxuXKFr1UHdGJoQBba
         dkRtLkPsn6Fq3C/CdAGAwdLhN1hPbL/Y+PDJQTd8MCfDISRKb32HuzPnUf1q0b6Wdaxi
         keng==
X-Gm-Message-State: AB4q+uFeymInmbyiobBY4iHnDrW8KG9EFffJr1rFqzHLfelZVVgDNsXR
	wStS+yDBfG6nVp6mQdmYKJV9QFZkAau1TOGpTi5fJJMSIU3DgSAq9YwF
X-Gm-Gg: AZFdTZfyJciYrPD40IqPKSQMlKnvxmpWDW2q3L0yo+K/bHtfmgnjMqE60c0Cpi9YdYe
	hkSRE/JJxhfe5khZwLEhPjtzqAya8d5sqhH69iI7oayUeDPkRMwG7xeqD1JU8Etyurror2AHpMd
	wX2jgBiIim6Lj80lJORma1Wkw/C/ouUSqrOvh+FGihDywqmSaS/E2RER+zRt5TwnQE6yFVrNTzG
	l3/fpuGoug2mplAJNNpP+uqZAzDzHHG62dl4M6LUKBV75D8whqbeju4kV7m/ZIBlQsqf1W24GXU
	jn6bJSxH7NUn8zXI1VNKheKd+X6YUGAQAa8zngNeB1JEUC2UPwqvuSwWlBddADFEAIJTU44v21T
	8d8gRLosb482r+RKK5veoDUd6Li6H/U0AO3J0SnBQGxilgULaoTwADBWobp45jaNHDrbWsDJffl
	RpVTaBsrSEZz8enUVUTwq3FEx3h12CYfDTvkATPsMNg8FBVneahDa9Z/bCyQGbdMdwQAVoa4b4x
	yxkMrLARvT5p8DhUfhpI5TI+Woo5QH9VVuTwr5wvPgLL7HJwEfZg+t/CuC7JDcMZNUHkGZm8p2l
	AuPMKRoJqbnalopwWLPZrmvHQSJx+G/pOATXGTJw8KZN0ZtRDHZLUZjrl5diJy+h
X-Received: by 2002:a05:7301:648a:b0:38d:1102:50e9 with SMTP id 5a478bee46e88-38d11028d27mr27168942eec.8.1798714646147;
        Thu, 31 Dec 2026 02:57:26 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm76344593eec.25.2026.12.31.02.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:57:25 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	willemb@google.com,
	horms@kernel.org,
	dsahern@kernel.org,
	petrm@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	dev.kurt@vandijck-laurijssen.be,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net] selftests: rtnetlink: Fix address proto test with new iproute2
Date: Thu, 31 Dec 2026 10:47:43 +0000
Message-ID: <20261231104743.337746-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229104403.734220-1-idosch@nvidia.com>
References: <20261229104403.734220-1-idosch@nvidia.com>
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

On Tue, Dec 29, 2026 at 12:44:03PM +0200, Ido Schimmel wrote:
> This is no longer the case since iproute2 commit 1df57655998f ("ip
> address: proto filters rejects items without proto"), resulting in test
> failures.

Ran kci_test_address_proto with and without this patch in arm64 QEMU
(net at 32e1a4804):

  iproute2                      without patch     with patch
  3fd60a38~1 (parent)           PASS              PASS
  3fd60a38 (the filter change)  FAIL (v4 and v6)  PASS
  v7.4.0                        FAIL (v4 and v6)  PASS
  6.1.0                         SKIP, too old     SKIP, too old

It also passes with v7.4.0 and net.ipv4.conf.all.promote_secondaries=1.

A small nit: 1df57655998f is the commit in iproute2-next. In iproute2.git
and v7.4.0 the same change is 3fd60a38604a, so you may want to cite that
one. Not worth a respin by itself.

Not covered: the other tests in rtnetlink.sh, and other architectures.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
