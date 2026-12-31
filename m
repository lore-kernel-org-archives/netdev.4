Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707016;
	b=jxP8LLlE+4aJiqkCn7RPy0Xt7P43vmdzDuFi8tjlhOV8X3/XTea0EpSHZe0SgQxmkW/C
	 GjpeFpF6NPio+FyMTeCMjfJdnQEdukU6zuAqyaVH5LGthgjZ5KVFqr1XjYTsKyOGVkZRO
	 SA3nZgV7G/K52s7r9eraQflZZIYG3HJMPEf69C69Ev0bNElKlNUu9idPHFV1mghbZ1pWS
	 bJn+fHc+ow7rb3+6Dh/004ILkKmIWwFpjNyALwd0KN/mqbXr8gR7Z1SrAIse1pNi+c96a
	 58+QKlG35DoNP9l6e+sSKWeWuh4lsJMWERrc6uUyOQbDSg8BDjXd5c+ncs5z/ihVMcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=jqZWnnMFoZCY3QFll7TUoW7g+iy3C37Jt9dagYSlBb6PWClssOm7FIApSzghjlbJ2DHa
	 gNj3ACuVqwx51WbK9VI8fa/oqrwnOO2E1YSltTFejH9qYKiRsN09oV8qT7j78lmbkwN7C
	 s97CrMQoC9Eun8s8VU7LtqhD0lK9YbzqfNJQVNBnq021K7iplLXLPZJ8tyoJysXQCk+Cg
	 KjFRdNkHWxyTCgOkzvn/Rr+iKQP7wM8iUVCjqzgH3QhzvTsUE1+VhGmmU/8QZMV160r6k
	 V168U0xnUyeDvbJ7Vs8s2o19jccjJTXcDFDEiLMnJVZw7laoRWQl8hQtCBKBn4C+Qxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/tyKtIN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602A2606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 08:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/tyKtIN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3281F000DA;
	Thu, 31 Dec 2026 08:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798707016;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l/tyKtIN8rShRxT7AgNAZyCXCkJx9eDxDXZco5r/7KZv36YwUNjpphqYQcJOYN3bW
	 rC6ImB67GT3J/y6V2y31hzkWJZbboSWK32b2/bX4g4yrY2IAd2MRXru7PYfr64hT3i
	 q097I1e5Q7XzMVvVhuhXzgPqPj4yQByCQYPEDR4h2hSTtg3uMxmafS8/1Rq9uE6J6H
	 e4bYT47bfWpik6pBGWYqDpT0KsFuoDLjP2JLzpUePv7aaoraAcGultDqITQG4vPpeP
	 Oulzv4FDyZT0uUQASn4vVpOIoWBioh+zoQkDTI8Csy3uEVkZKkSfVA1IlQFVxBBpno
	 NW1/e7DXYIJlQ==
From: netdev-bot+sinfo@kernel.org
To: Yue Haibing <yuehaibing@huawei.com>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, petrm@nvidia.com, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] nexthop: cancel resilient upkeep during nexthop replacement
Date: Thu, 31 Dec 2026 08:50:15 +0000
Message-ID: <179870701508.3287.14083322994309988433@kernel.org>
In-Reply-To: <20261231091230.473119-1-yuehaibing@huawei.com>
References: <20261231091230.473119-1-yuehaibing@huawei.com>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
