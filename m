Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648544;
	b=VVfqrTs39nm0+nK4mJSZMq/bSOLh+mj4KvG49lfvNPE8lUKbxZuWM2h1S8nWRQsGU9gS
	 lpduieK7wi3nvTbgHi7+BCdTTGZMp4JFTAUdy51nY8o2namaxoEjriHoIJXHLp2lgST9D
	 eI/E27SiVPK6eqQuVojzjf0ge/I8MSiBl6Ig2+3rVoeI0+AQz1g0q7vyZH0HSN7For1Bd
	 Y0E+1frSPJJk+bp93U+8ZcWhcCMqSQfEss7GTpNVNWbn33OY2cPVE4Nq+pcz3E+9+63jn
	 6Nge/rkXqHKTZ8wQv2i6LjNdXEmt9/1Iu65YcZ74xsf3Cb4wPh2bWoK/KjJyIdTDrDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P5uCmYnS15f7/luLcbm2bWfEgjQNawOqhanjpl7WqQk=;
	b=bKfqO6J4lQgQttQ9UFd5Tx6YrGq42llbx+KwTPq63vhTaQXJed/y6uQZ22tYRlrNfX4d
	 JgwwsElhQ1PvVUc9tYsyY8Bl9jfix+Hbwm2UZRxhYudMQmIuNp4XmhPf38+E0KdfQ+JOh
	 88oa7xrMv0M7JRwFoqC5SubZ5MN+C0nwGRdskJWczhi7nHGzyZFfbGqTZVGCaVfY3MifK
	 6kgvQhAL44grQAFNMwkEyDif7GMebKti64zCkxoHlMtcrbs2/6KPDGulNeaqK2G/ZSxVS
	 bi4eSxQ6S7O4OqhwB+3fg3MYfoL4UsVkae5BFknjGAIH4brJMX1wcJwZD7V4TYfiMig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfXd0yA5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BAF606A6A7
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfXd0yA5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AAB41F000DC;
	Wed, 30 Dec 2026 16:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648544;
	bh=P5uCmYnS15f7/luLcbm2bWfEgjQNawOqhanjpl7WqQk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AfXd0yA5llO2gK+qLvl+uK8mO40LaP3JKGtqo9YRr/PjIcSp2lk9N73q1fjqoWEO/
	 YljcNHOc/4e4DlmCHvkK+iIw3gvgqQQ5SboixNwWu3WJAEbzjLE/+eg38ncZijXFyk
	 fU4levDnZPP5FEyk2rmN9pnPqEV/M8wwDoS4PERMYdMgJbCyAhVOhmhxAkyqAdSPa5
	 UY6+4aTh4qf3zj5L5tbRaVS6sm7WDPHxE9SH2ObNdGLPrA+xmbiRzRosDULQj79z8g
	 orfZt+u42lk9Vo4B0icdVMKIPCVJTD9khPYkFzaL8+DRQm0we7A17689xLuYhPMhgA
	 YuMflcN82q9Zg==
From: Sasha Levin <sashal@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Shahed Shaikh <shshaikh@marvell.com>,
	Manish Chopra <manishc@marvell.com>,
	GR-Linux-NIC-Dev@marvell.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2 0/2] qlcnic: fix RTNL use when IP addresses are restored
Date: Wed, 30 Dec 2026 11:35:42 -0500
Message-ID: <20261230163542.2951267-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230075820.7633ac62@kernel.org>
References: <20261224125259.3896312-1-sashal@kernel.org> <20261230075820.7633ac62@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 07:58:20AM -0800, Jakub Kicinski wrote:
>I think we should be deleting it instead of fixing?

Works for me. Only the 82xx slot reset deadlocks, but I can't test the
83xx recovery either, so I'd drop both.

Do you want a patch to mark it BROKEN, or are we just deleting it?

-- 
Thanks,
Sasha
