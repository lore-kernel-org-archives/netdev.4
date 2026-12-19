Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717891;
	b=N61fIG/92zf/lkWjItcRtTM9Ts3RiJ+stALix25bW7MyYyh/9BhUIiihiIgu+ieLO7lD
	 GDyU8GvYzkMjHrqGsqzbN1dHPNH4XayHJGezyiTzSAK+oTJzPrPRTe5UK/yrA/kS+6gNY
	 A1g9uy8TG9HnU9YHGg8UTQlyp1VJ3CPZL1t4+qVOh8q1tlpPNOp/focl1onEMdpidjTqs
	 U0D460+Ld7FtOQAukNi+PjI6QZPtPDj01mdhHdLIeZcKE1wo7mf6wrpnPTvgw0zB95BbP
	 04JMOYLxrXl+DrcWxkvAbqXS66+pnM5mUDWEJ/b421ZBxX6kD6dXGX8L19qYv+AYZDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717891;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id;
	bh=gIPbuBtD+h6uSKcylxzM9rpceaWTnZpBjDu8E+mvbUI=;
	b=N0uqgrxISoqNAmclm5PDrEFFgh9SfvUhaTXihp/9edHWS6A/IvOZr4Bw/JYeKVHCSH0H
	 0AV6gpvY8k3JENd186zioravWmMHfTanWSDQNBmPxSPZ5woG57Xw2npnnd7K4cXh/ivY5
	 vjjOEGJShIK5j3LTFL9cEjuWoJEV3rafzrRbiKepDKwOSXIGyFiy6Z1vLiGTGR5ulIkNL
	 XogKFo7mK/QPJ7nAGMbODQni8gu7blpBwk72tPT3CFkFkpA1wMOWuR1hznx5w2LKNatqM
	 k4BTc+ErocHivWc9cFCE76w4pWb/9THkjjHzE3m5jUK9G3QuJRIn9Mh+J2z/Gk+Mwuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pmachata.org;
	spf=pass smtp.mailfrom=pmachata.org;
	dkim=pass header.d=pmachata.org header.i=@pmachata.org header.a=rsa-sha256 header.s=MBO0001 header.b=zk2oP+xW;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535ED606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 22:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535ED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pmachata.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pmachata.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pmachata.org header.i=@pmachata.org header.a=rsa-sha256 header.s=MBO0001 header.b=zk2oP+xW
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jsJTp2K84zKnTS;
	Sat, 19 Dec 2026 23:04:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pmachata.org;
	s=MBO0001; t=1797717886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gIPbuBtD+h6uSKcylxzM9rpceaWTnZpBjDu8E+mvbUI=;
	b=zk2oP+xWy/QE7TcW4dL/bWS3G1OGAqwbdJZJWivUt68JwbCv2wBj85MWcgAawUtD9wDpmi
	sMO1MDx5DkQayBPduS3gMsbBYvps6iw57ynyHDUOtBI2emEHx0i1Gfd6vydKQCZudyuY5Y
	iNiWXghARhUmyCOas51fOJ2dB/HmFpAIFVQPcpe3prCoZQ+tNbBZ9KOqgvvW0tEjVh+Q6F
	S8rvxavJX8YFnhLr23SDqjZNJhMVrRW8fvhSfpaiCKg4tqG4WJLCWVU59uaHzrxrZIJS0r
	knKgZtwIvdpvdAOeS93k+0LYNcnr7vJkkLYMehZPEwaAEUfNRn8nMp4xR2fKUA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of me@pmachata.org designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=me@pmachata.org
From: Petr Machata <me@pmachata.org>
To: Daniel Machon <daniel.machon@microchip.com>
Cc: Petr Machata <petrm@nvidia.com>,  <netdev@vger.kernel.org>,  Ido
 Schimmel <idosch@nvidia.com>,  Danielle Ratson <danieller@nvidia.com>,
  "David S. Miller" <davem@davemloft.net>,  Eric Dumazet
 <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,  Paolo Abeni
 <pabeni@redhat.com>,  Andrew Lunn <andrew+netdev@lunn.ch>,  Richard
 Cochran <richardcochran@gmail.com>,  <mlxsw@nvidia.com>
Subject: Re: [PATCH net-next 00/10] mlxsw: Clean up error handling in PTP
 and parsing depth config
In-Reply-To: <20261218140326.uv44chqrso34cf7k@DEN-DL-M70577.microsemi.net>
	(Daniel Machon's message of "Fri, 18 Dec 2026 15:03:26 +0100")
References: <cover.1797352127.git.petrm@nvidia.com>
	<20261218140326.uv44chqrso34cf7k@DEN-DL-M70577.microsemi.net>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Sat, 19 Dec 2026 23:04:43 +0100
Message-ID: <87a4m1q64k.fsf@pmachata.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Queue-Id: 4jsJTp2K84zKnTS

Daniel Machon <daniel.machon@microchip.com> writes:

> Heh, there seems to be no end to what the bots can dig up in this area. Our
> switchdev drivers get the same treatment in their PTP code.

It is quite crazy, and it's not just PTP code obviously.

> Reviewed-by: Daniel Machon <daniel.machon@microchip.com>

Thanks!
