Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899390;
	b=FElnRt+Jeyf48+eo1G50l2gnqP1Ar/cgITUxElaZ2AB22rXLMTWt5SIBJud7v3rUnkoM
	 9hPwXY2+A1ziZb0RxAnHr9mTQ149tDbi9JCbjvCaRyAVKJf8WpZVoPYnua3Ux1em86eV8
	 XJOOKcR0Tw2XBEkzUaYqR0JOT0ANjgDkS8OVuZ7ibxQcO6BaV15yx+41qmsrGqmVXORyb
	 VVMDuN8eXUYn9+kS0Cb4HrranIb0an979PSJHdzgBsYIxg2jIqxGNKMYzAHHgFBMcTw3g
	 xbT1joIIFi1QKSm7HcgJ7dflvO4+EmpoimXqV9RJGgsyF1UgK+hHnUxJHRgjRdXZU6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899390;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=CBw2b3w9SA9ygX0neKtxZUlNRUmBx18EkOBz8SKRF/RI9FcRcnV+gCb8p+YxWMjZ5qSc
	 PQNXbl6aWmj/WNezOYibfF6tMmZjhWWKGGV3wgxUmt4sO1NsntsLMraqUOmpdRZ2eFpmK
	 zbErRWmPVytsvAzOTj+ATFwT9FUzUg3Fbh1icJ4/e5GClhFnCXs+S9DeBvTQFfyf3St9m
	 orWO9qitXBkZP5+RhEBHKO8YzMe9QeCRSiJGDaDA7e7qd/q32B3/4//YK4FHjMBfX+hQn
	 /vRpEX6B4iGMScxYEfDLOu2IEVA/2/MS5ujrAeb9L/9OD2w4QBbfzzwuDAzyUFqT7KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdcUJmUx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC1D606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdcUJmUx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E67A21F0092B;
	Thu, 10 Dec 2026 10:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899390;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EdcUJmUxtlY/48VSLpNFBagpyBJx6CDX/fbq0IpHT+14ViYwlpvRcO2DUxvVpXA4U
	 juZNPJizKn84e2jRecCzrR3J5Vl2t4qUwd4vI+qJXw4Hokn5eIRL5H1/njO03U605o
	 su6/F+simpSxaWIzEo6eV/Peq1DUWv6HitnTsmoDAmsOom7R5O6prpwvv4KX2qwDAH
	 DkuciFNUZmtX38R43Xi1aHmgt0oREbF0bzk7qfe2Cw34hb0W8uuJJ5FqrUkRmoDqzs
	 iQuieH4Ay2vBCaNfaTpqaxOU+FlfF9RdlJU9TrL2bI2efIFC34T4P3Vh5v55TTjTE5
	 Vn/pUVfdXwtaw==
From: netdev-bot+sinfo@kernel.org
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com,
 andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com, davem@davemloft.net,
 edumazet@kernel.org, horms@kernel.org, jacob.e.keller@intel.com,
 kuba@kernel.org, poros@redhat.com
Subject: 
 Re: [net-next 0/2] ice: fix devlink rate tree teardown from DCB/mqprio
Date: Thu, 10 Dec 2026 10:43:09 +0000
Message-ID: <179689938939.3307.7908392539885511307@kernel.org>
In-Reply-To: <20261210104933.232032-1-przemyslaw.kitszel@intel.com>
References: <20261210104933.232032-1-przemyslaw.kitszel@intel.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
