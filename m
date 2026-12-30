Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646301;
	b=3A5muMF7Yx84kIYo5EEYpunqrxhAh5ewDciai9L7Qi0MR4hKl6cbF8dwZIXlwiQlEI5a
	 mgDqEqM002JlUL1HlcCSHUdXfOfMmIAYvR1pHRmtpJ572BV4G4BElAlkXzeUa5esF7rI2
	 z9OQPekRw3bBgImnaStkUk98ziSEE1BqCB5xR/Wx6a4U4d/dtb5Lk0EOpNLCyl/HaHVjC
	 O239VUpmh50/Upvb16YJlbgveipbEohI6ChYX78KoCir13v6kR+iOCQe9FPvMdaHmW1cy
	 S/9wrQfVGVisKD5QOT6BMHLG9ieKOeh0hglTnwLgT1GSUBBIyuw/2x0IAuxX32etHng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646301;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IEO0wwk1MP72SSu+j0pDbWRc23vO/C2v1mzK5ZmpcK4=;
	b=NFHzWlZbQO5LAKqZrwfIiNPlCXOyCFxq1o87GKuiFQc2sEbUBSibKEMKjwTMSz+/pnxJ
	 zA8hDEBGtx/3KN8LitrqYzYkAyKFTU5d/wMZ9GoMdigNtOl+qBx6ilyjqq0GFyZALTIbf
	 7inTtSR/1fMBAauIAl+/ycsht40Q1nyNV767ZxOuDOK5TOrpH7ur1ejsqkN3/BTsAzjeX
	 A8oxyGKRnYnM8QyHlzbPo3zAFLrQPQOBg2h4NTlPBQZZO7cSayRpGp8kw4Kx/HmHZxdMm
	 Pr+ztPDhJ68eccSd1T74jvgVMgVTZviO6CZcQrB3TVQoGQUEpHzQxgm/slvtWFjk11Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nY5r4V4m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7300C606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nY5r4V4m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C15291F000D9;
	Wed, 30 Dec 2026 15:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798646301;
	bh=IEO0wwk1MP72SSu+j0pDbWRc23vO/C2v1mzK5ZmpcK4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nY5r4V4moMBXliY0TsMEyqfKt0DHMbrMDdcSZes/3EopG/UapfdlbzMuGkyWO4y+A
	 4gRBjdXFSk8344OsnV+qLYNrRdNOQAMUM2vGSUhoSllSNgbG62nabUce32WLgdSOxc
	 jhFsJgvj/WJ1SyK4w78hyqiQwqoXnwztJ1LUaL8lcWLSNqIkCF2dCPfPC9CAf9+9Zw
	 8wDl57YV2DMblfZIAJvI+ubDE0qQ7jBgv30i8cD1a68bB0iChvPoY+oKGYc0M1TN3h
	 BU23MBkAC22fmbQMr/nm1iuj5Z2gtATvXx2lgM45bx000YAKJMtWElFXOgcAAGFSBO
	 lj9dAGRUhdhjQ==
Date: Wed, 30 Dec 2026 07:58:20 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Shahed Shaikh <shshaikh@marvell.com>, Manish Chopra
 <manishc@marvell.com>, GR-Linux-NIC-Dev@marvell.com, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v2 0/2] qlcnic: fix RTNL use when IP addresses are
 restored
Message-ID: <20261230075820.7633ac62@kernel.org>
In-Reply-To: <20261224125259.3896312-1-sashal@kernel.org>
References: <20261224125259.3896312-1-sashal@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 07:52:57 -0500 Sasha Levin wrote:
> Patch 1 fixes an RTNL deadlock in the 82xx PCI slot reset. Patch 2 stops
> qlcnic_restore_indev_addr() from sleeping under RCU and makes all its
> callers hold RTNL while the addresses are walked.

This is an old adapter, and AFAIU Sashiko found on v1 that 
the PCIe recover / resume code was reliably deadlocking 
for 10 years. 

I think we should be deleting it instead of fixing?
Because there's 6 High and 10 Medium pre-existing
issues clashiko has found, let's save ourselves the
trouble of fixing code that never worked?
-- 
pw-bot: cr
