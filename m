Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395038;
	b=tn3fJFrbZb+03X+L6cVNC4UhJIpcLIFUcZpL1RFZ9TAHLS0qx7+Vk34OuwOD1BhqbIcy
	 aRmbPi32XGGNAHSngIeCf3NnRNwESIzjLL3po3yLtBcUHfTZrF96E4i1gJPmKkwPmDRSp
	 2831AWv2AX/NMW3kxM2kMSdQ4c0Ba64R2CDYMa7UkGGCZCikkC87eNmaw2kAH50zzu7c7
	 GXbPVKYZdR4CZofl+LW1Z0Yo2PZK/vfQE4Q3PHrKl9Fc/L2SmPNO1VrOxyYfkEIgeXYL9
	 HoV1lBU2zLh+T/TZ2GzFTjlKwzbRDcVcznoS6tch+DB4K569PdhiVW1jp12klUGQOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=0p+26nUrvfSI+LqtATmqX/s9GzrwYLpe7I9JKgKO4o++YeBcwDbVugApbOW644cGeB7C
	 P5vPamHtkxCXzwPG8g9trVouNyW4JmOCE4ItLRbN196cbHe6x6EkH8krFlEychyNLaN3X
	 7LDgXhcfaERyZfML1jrpj2f7F8jUtlLoRQkMB3hKL9NVWZLbNrKWvDGISIsDDsf/DKHSR
	 MH4u5Msi19IvSKA+63hsOUHY5BDMelKx63UsWI27/cGNCgIHZqlzZALOk9MoCnfhrt2Qy
	 69XwvsXIJLV5qR5lmPVIhbGx0nVY7NPIEipbeX5rGh7joFITeNPO9gq/HNyjFPXi9jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0HxTsx2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A38606A333
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 14:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0HxTsx2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2FF31F00897;
	Fri,  4 Dec 2026 14:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395037;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k0HxTsx20WLSy9ZgRfeeCBZkL55I5wntkCiXL6Wni7JTJrCDgWe2vXKpk+r2f7WJY
	 S5cOlGZP7bxnE/mvolaNOAvvWLNzXnw/PiLHqsUXMUErLS3QTxP33FLK7/WbO0Od0Y
	 W3UsHKrvmpH+kkDvvmPo5/yv0h6GjFSKqT5ucCnVTBhlu8/a+lz559SmD9DwV/WFrY
	 3tvatyEarGngMS5gHTccjwfVK9YQSiw0tUJz6K79mnJELPhlc9u8KdrcKcPKRPwj18
	 oiBLS4x+xUUq00KSsKkfbue+7BAEvszaqhAdzs1GesKnmQEc69FQv4xlS7Lrw44g/U
	 VQrjdpE569W1g==
From: netdev-bot+sinfo@kernel.org
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Sunil Goutham <sgoutham@marvell.com>,
 Ratheesh Kannoth <rkannoth@marvell.com>, Geetha sowjanya <gakula@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] octeontx2-af: Prevent double free in nix_setup_txvlan()
Date: Fri, 04 Dec 2026 14:37:16 +0000
Message-ID: <179639503647.3305.13256028613033017346@kernel.org>
In-Reply-To: <20261204143316.649751-2-fourier.thomas@gmail.com>
References: <20261204143316.649751-2-fourier.thomas@gmail.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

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
