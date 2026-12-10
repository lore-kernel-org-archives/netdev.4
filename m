Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875930;
	b=2dJATiLyMFan4lbGklh6SURajH/7rydvbb7GF2uZTXmwVdBf8KgEGyc15b15MZL9YTOc
	 txoQyDGzPDYtv/XyasVgUOdNsaDKOIdv5o45Fh+BZ4JXY92zA+zf3KZ68SG+PfT9KsHk/
	 bJwKxKbm/tYymg1jB3drrcI8fokYXpkx9xkLu7gQHAJhxyApLcwdrMR2IoNbTm1vPStCa
	 Dg2oNKk/pCu7VAVyu1l+I+ZagCmSy36PvDAq2GNbA1oR6J9wCxbIBTNNppHyI4PX6lKzG
	 Xos6o8dHIuHwX6Ryg3p5PekKPxt7QcjL25Hq8lFzsl6aJ9b8ql0pG1hVgIQbQRaDD9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875930;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=fOrVg8Ji/k/jNkIoOs23zkxeB+tMomL/U3ph+68GG+tHsvIh0M1YlP2wQYWh33ee4Iw1
	 kFpJWKZpEzX0v/dwqz7p62No/191sVWK2eCydSLeaMVRlxeDkex5oRBaKW6WIOMAp18kx
	 dWHjOU/wS4Nyye19hdtGr5sTl+sFPSOwCUgSLsA33exWdBqzyNLcIQKN+WelhSpjW/yhq
	 FuD8hDTFeK2tbwVsN0QbeimGcIuId70Jl3FQHXK179gW6jZO6tvJT5VvUKRSa2/QlprrI
	 TSguB5iyj0YSLcrEvO14WlpU4Yti10Abk8rUaKBZlICQtImxi44Lw5zKm+rR11oMSNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnIkrx7R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D362B606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnIkrx7R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90B81F0092B;
	Thu, 10 Dec 2026 04:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875930;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mnIkrx7RB0dzC+dISfCCnEplVDTPp8R+8VWWjey7vI7xkpmu9dUxWfpO1+ZldgMTS
	 MIQ3TiKBGWEh5NbaA8+jCaW2k4eujWsTZmXMoMZVjyFj0gkwYsaYg6+b4xVDjk4SQ1
	 ua9uvIlaZbYmbfljqLFv9VtkTiIT5W5hKUjX7hM5cShtsOGmmh9CwUKZ+gFgFupnRP
	 yEBUj9IrDnCW0z+9KCqU/ozMVhAv6+w24+hdDcE1aJZ3o1imwjNSUn153wyJP7t6PO
	 MuE+O0dB1OX62SReFYYkUomNOAnXgkOdi5ONK5nKM2uM5PxNzXHg2P8QPF+COMNL1P
	 SzjoqhG96fX4w==
From: netdev-bot+sinfo@kernel.org
To: Dai Wenjie <3596417740@qq.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net v2] ipv6: reject datagrams that leave no room past the
 fragment header
Date: Thu, 10 Dec 2026 04:12:09 +0000
Message-ID: <179687592923.3307.4226780463469637790@kernel.org>
In-Reply-To: <tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com>
References: <tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com>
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
