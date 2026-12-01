Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108095;
	b=UugmQzQQRhU6wO8X1FCiwNX2QF4PlVrWd3X0wOf3+sTSRcaztyVUyZEpHWbyZkTbXMAD
	 JkitrmXJtuqRy/UxPrp21pbc/yuvRxzeq9lSHwIiWhZ9gIYqmbPd5g7xi/FLMua+CAeRa
	 NTYuTeq+yqeaXtwXa8Gfmuv/VvzI2WK6E0lhHmTt/BBB/TS8FGvuR10O50fsGELynsafu
	 qzVg+hSsf1ZSzk6HIxrzG31739U8Ot/H+Z9TIJgFDe58tZMp/Go7Y6fWJQVLCvFXs378x
	 Cmb25H0b/bWo3Iks8A2AOZZWDzUEXr6AWcUGN4Tdr0zHLd9vixKEcoDX+TRq3c4re8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108095;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=SDccGfkJ+grBP8tHlOjJkyKl/VnylDwtDm942Z+uQcFyZdE3+H5VK9GSY1iar2NQlrW/
	 TcZhEPEey/JECsdTioe5HzkencqMHAfB0X+vzpvEwXB1T39/lxyJ2YRmSoIcPwc3LaZIj
	 giFjLyL6Ye611uvJwwgF/vTWWEWhsHBDPQnSM15r3s7nr/5jRu2Yii1HCoe3RUxqJJUqd
	 msPxVs+NMj8rYtScqk0FoSU99XScFGMhp07Ht4aIKF+xGL5UdNy1/37FScWM+ZoaF1gx0
	 h84MqaL96nI6JeapLW8Ih3RNs4QP7LOCmZQL4MCQDVLkbuBfT8eJeT1+kU9PBnZZAAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JNS/E66z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88173606A68A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 06:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNS/E66z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149D61F00897;
	Tue,  1 Dec 2026 06:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796108094;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JNS/E66zDR1tnYY852coSGaY4qrbAmidHObeDaFsyMRQL/2e4qYJbrKk1BH9E6jnv
	 uOdUixWtUKP2OnRUZHHdMJ1/oH/htghLWsq/mdYYBOY1zoJhu3jbzLcQ3OEyhgwOkJ
	 YDLJBHuQsJcrVO52+b6vPHk7+zV/luN8WGYoAt9KY+nO1y2v3jtnewf9hzy/uXJz5k
	 M/hep0AOGil2yDrTAlHP6R+Y/XA6ROnz1sFz/yeiUIcN4XXoG5QyGHXs8Kj1YMMjXh
	 f0SGW/ss0ZqG9GM8/iBdl3EV09CkYwCwMqKNbmxZuzamVM944tEmVG92UYkEpAbfeC
	 4QSSOAplh9d7g==
From: netdev-bot+sinfo@kernel.org
To: Eric Joyner <eric.joyner@amd.com>
Cc: netdev@vger.kernel.org, Brett Creeley <brett.creeley@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Vadim Fedorenko <vadim.fedorenko@linux.dev>,
 "Nikhil P. Rao" <nikhil.rao@amd.com>, Eric Dumazet <edumazet@kernel.org>
Subject: Re: [PATCH net-next v7 0/6] ionic: FEC reporting fixes and
 .get_fec_stats handler
Date: Tue, 01 Dec 2026 06:54:53 +0000
Message-ID: <179610809356.3305.8085223191172261704@kernel.org>
In-Reply-To: <20261130-ionic-get-fec-stats-v7-0-730c1672f561@amd.com>
References: <20261130-ionic-get-fec-stats-v7-0-730c1672f561@amd.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
