Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491973;
	b=bxs5bkgMH4xo8i7HXW0vq5ZKqm2PfhPQaeIYdwG9zBKt+9w4W0kU3JeDLXcmiq4zZQgl
	 z8zoMPhw/1AVMSjGr7UHvBroZexfUpImv+agLeSOpusIRt3K7sZ1R/hPBvd8zxjpNhqrT
	 wbYgMnl0Ft8lv4EmCxKYZHCQ5cUG/gLUlJ8Wnnh1g/mbF0MhC4srVZ4hzRj8RALneN/7j
	 Ke848RICrNhk3apnCnF6CSO9byQ3J7WY0kFKs6lHdHyu5DpbGSy+EKIlyh7tBtc82/uqu
	 yiYTZF69rZEuzahHCtLQyYQY6Ld89PFyO4d1AHmYFUP77uJ9RK1CAAoVgv03fz+jdng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=cu5lKk0W6jclNw0s3fPTSxo9UAI+K2cPca2wdSW9LOTj7ajtzgRShpB3LJGik4s5izNm
	 ORNiWX9hAUbPXf1dGPWHguhNoITaUViYset2dbQkQ0RTQj0GGuZu2MjrXFdwAAt8IwRwx
	 ptf0tDbvbUhBV+rSP9c4A5lDzqO0CaDH4gUfiy+BsaRfkE1PBDoZWmBGwfmaYUyNWZJEB
	 51awrGMMUIMzMP5AL3cl209Knd4LEktoANmt2qC4ieD9vpJoEZcv98ifxOKdjkjYbJiOa
	 pGsXRm2O3Dxi3vO43UrvHeb0akP2FTCFWWQg40iXuwgdPqoF78/OfazSOaz4S8bIfYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0uvYVIO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0325E606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0uvYVIO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFEE61F00A07;
	Sat,  5 Dec 2026 17:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491972;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q0uvYVIOZvyl8FI16xCz1ZkOMreHPB9mFidTQ2PynkVTUpiVtrtAFXKkoCBR9i2sv
	 FQQdLOmKy5vllTPN+FVFA4uYNra7pon1U7BxUDLOFoqxIPAEPaWHvC+qQRIE7hbf+y
	 nM1ofXSBjGb2mxH+1hj7b1rzOKJ/4KKqB0hhzZIBFUyRYAqohZJuPooDQmBJjnXEsT
	 bXnG7+u6OEBXGcmGCwALXA5ysqUGDtuCUYFNQHkA/sCrfnIXH8OgFYgzHOrDZq9WwY
	 S9+n/PNpHXUa/cnBlORgtP6mKQ8NCZ3MQRo2eDinSUBR2H2C/SDhJJZqPoMPdH68FO
	 wjMv+I6aiPyIQ==
From: netdev-bot+sinfo@kernel.org
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Lai Peter Jun Ann <jun.ann.lai@intel.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: 
 Re: [PATCH net] net: stmmac: do not toggle RX VLAN offload while running
Date: Sat, 05 Dec 2026 17:32:51 +0000
Message-ID: <179649197135.3305.11939436772334098751@kernel.org>
In-Reply-To:
 <20261205-stmmac-do-not-flip-vlan-offload-v1-1-5b3fa52c306b@oss.qualcomm.com>
References:
 <20261205-stmmac-do-not-flip-vlan-offload-v1-1-5b3fa52c306b@oss.qualcomm.com>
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
