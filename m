Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830136;
	b=kKTmjkICxRATfFYZ7DqeOPDTnMjYYjv0d7aN4/d0dCdWqP6sq7gclMhsarjyQacWT+cY
	 xPRsTGyHF+KvqCf3KXQfIWUEeEgCFl0CISHP5JTozPLXuwle/B/dw6OqPWkEItmRBMIkU
	 F6DM0hteFEZnsLxMwd86ZMpLcmZ2bc0c3z5c2x8bIpmKTA+XeeOMFrOGKzm2UiviC2hRZ
	 AuVWW0MK0ow/uXI+LimEaGh6FOvUZWJB9/0iuph+YxCb3uuTYBWYMY0MFuX9OeU/3d5wQ
	 hxf3PYHf1Sjp1M8l8LQcTW7hcTGkKVmGGQR+v8dXdVgYFTXCP7iJwPAPGba90Ja6URA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=s+CnrDVGjm2lD9MKqUhwWAYyX9g3R4snRh5/9YHXV7krXnK5ZVcShAIte+9WBy3xwRcE
	 S4yjIFvLOJ+H4hQJGnda3D5spPlzokRv6ils+LL8s7Cw+k3vJ+4Dj4LKibiLvHxCrToxB
	 F2OCC6XE+ETSSGdmKZSZEMxAf2FNh3oX9Ysl4MEdenr4PAkw9bh9UgIAoPy7UXMrVeT1E
	 SKBwtIkgjvvYb9xb9difrw0q+PakgUABq3VhMXNOvIwr7WDRTBC/41N1ZrPTqPOsKILyR
	 BxWHjYhUrnRYWLIj1GfzK1rZkkTd1R2aV9FVJj73Hgc6wQaslMmNhykHQ9EOUGT0+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpskA7P+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B84606A334
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpskA7P+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 169E91F000DC;
	Mon, 21 Dec 2026 05:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797830136;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EpskA7P+w1GW/5BvHwXT4l0xmnfbDHhQNQoj58fKfpfnVlVEVVeuIb7P32y/b99to
	 NHfkeSPbGpJzxP4MxIZ2NNt4hBV+jtrXqtX9Z/OAZbAu0akEHjJTuqeYzWGVyaI4Yr
	 ecP/qv5ZtnnoHQ5WK6UtLKT8rCGWj6R22aFoExdB0Q5D0zm97naRsv3wCraGsrYFGs
	 NgD9ZF9+OklXz6zGMRK40ahMjEv3Kq6FqaBBuiqZKwyGv1nUUck9sO8QifasvG4Fej
	 NO95m8tKS3BsmiMdWjcxIYwBLqrH/MJ4hoMAneebJcX7H+ZeI9FRZlWHzMMRWEjvsv
	 fjBisEOf6BZLA==
From: netdev-bot+sinfo@kernel.org
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>,
 netdev@vger.kernel.org
Subject: Re: [PATCH] net/mlx5e: replace smp_mb__after_atomic() with smp_rmb()
 in __flow_flag_test()
Date: Mon, 21 Dec 2026 05:15:35 +0000
Message-ID: <179783013562.382735.11112188479477621132@kernel.org>
In-Reply-To: <179782992658.3852368.2380872140482444780@otcaix.iscas.ac.cn>
References: <179782992658.3852368.2380872140482444780@otcaix.iscas.ac.cn>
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
