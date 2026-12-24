Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116779;
	b=upp8Lnb71RVAwn8X9Wy8PDyfiQs9SaBbWS6TM15rqMc5H29Dsd3xJJv2OMyF0rXS8DQt
	 BCK62Nm7SvGuf0TuqljtplJHvNmpfSTV+0+oSR/9tIq0eZqwJWj3Otm9uF4kAtK9OKOAH
	 zbszTJWfmkdhj2zR82cZMzVJ4ueSnLmWFIOcCSFP83AtR78L4U+90Nl3S6OnVO3M5x75T
	 QinV0vzpQRe0JGagtteYp44konxA/jGI2E/z+RPyn/uLA86HMDc+/ERFtC43awMVwEbTG
	 RN4y4Eekzg0FokkLX9RWjZnKg9/ZAqrqSgE7HtRTejVD5o+gFC4gNNIY/Bg4KkmSTqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Zk+UzK7zOPGehEToovIvnPGlayMKILjZYsfhTnj+ViU=;
	b=C9c8U5MzntjpOqubTFEfsdOETZZhuNHYKjQaP2VLGq+bw8Pok42sthe4ToSWvNoY1HPM
	 WFU8X2l9hmQsy/KFKeQk0FwWMCfr8DBcwPdcTtLZj/xqXfZVQUbQtSJwX9H65rVXOT4Ed
	 e+SRykqRqREai9qUeb1ILm4BZMbsZGjaYTjI8thi7Ix5FwjLDudvGSMzSjbu1J1RwCtSI
	 4u9iIc6Y26K1wKNFMtgIUuILlC474qdxMA8XjPqXTBff4j2n6m954S/uK8+y4JgFoRdkI
	 Q+lS+8br7bPpc/5+XI/h2db7El95N12tPy812zuFQ99INNeTliKKZbzJhDh6rziAwzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIocxcHJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBB1606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIocxcHJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2B0A1F000D9;
	Thu, 24 Dec 2026 12:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116778;
	bh=Zk+UzK7zOPGehEToovIvnPGlayMKILjZYsfhTnj+ViU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LIocxcHJMN48q9e2lShhw74AtD8yEWalYoKmVr2A403dSLSATfgwiQ4SpnqHddzsh
	 Zlq/886rbVBHdaA3njhB68234hzkyqzNbXNc/IhrYG4fr8k+OzSdsFVPUpWO1ha3GB
	 orzLoKd3KDZ6N+fuHCmccl6eX1k/CAkGRT0LiH6Wy7x4KyuTqeFEsXmdNARvSL5t5b
	 E+6BGwdXFJvlWCD7n69/wIGT+djczu5MwfJi4wC744YatRT0OaAm2B29lgSk4MAAPA
	 229psL3ejpe7GOu6UlNbUTR9Lf3/FxNibyI2jbb5r9Wy03JaY+PbU9/dNHN3vnKRVF
	 5KZLP/ajOYEQw==
From: Sasha Levin <sashal@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: shshaikh@marvell.com,
	manishc@marvell.com,
	GR-Linux-NIC-Dev@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] qlcnic: don't sleep under RCU in qlcnic_restore_indev_addr()
Date: Thu, 24 Dec 2026 07:52:56 -0500
Message-ID: <20261224125256.3896297-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179799039758.179043.12464490910363574127@kernel.org>
References: <20261218164757.3544212-1-sashal@kernel.org> <179799039758.179043.12464490910363574127@kernel.org>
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

> - [High] This patch adds a use-after-free race on the IPv4 address lists
>   of VLAN devices.

You are right, v1 leaves the walk unprotected on the paths that do not hold
RTNL, and the walk of the main device's list already was. v2 will take RTNL
around both.

pw-bot: cr

-- 
Thanks,
Sasha
