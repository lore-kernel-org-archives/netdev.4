Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629950;
	b=we+Ym1nJs2K77llfqB7Mc+hYOKvGyNN1tPq4pjYUNrUPOlVdPSgM/aoruIMBR4AJN/nm
	 usAESKd78lXJUZ4aa8+234lQYaWih1cgf9+LaFbHit3EWnij2jJp8MLWqhH6Jm9Tmu7//
	 vFCc8iV5LlpYXNGJ9W5V95VYrMmuy+awkQYap6FF9Ku8VZut+clzD07wj0bidN/ciklp3
	 +ZxvMPcJ6RdGs5m0WkJEpNjWX0wqkv9YZ2vTxMHgE6MM0tEF3+5HbgJIiCjIW5E0U7U+w
	 oyyYFSYAGumuXNODEOH+j9+sBMQZrltTunM6LXcfMXAptU6VP2xnYlc+QEUiZ2XawQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=WMMWQnPGLFdJPVwkEA714S708PVO+5Lrt7qDyfavnodkBM4UrGnvrWwjRdmzgM+pqGFW
	 dGYcwlF3Y+n0Ao2qQe0gIsB7jXZaS/kCgqZGswHO/QNMOYCYWmK2RkLqqrLfSqHBRRDjx
	 xLWsMbI2kS13a4tNTr3PoNLNhUfAxUA//3mSpSO1ejdbjlC8iNewXoaLrxmcJWm7vwNS9
	 PyOlI2kxMl8xKSjKi9UDyG4M+0gUy1h/8iL8s0MNKdv0+LMrQ+PhombNLKGnklbbx3xnX
	 PlBrulYoZ1ILglb6GJM+vE0mVngSereUMAw2Wm7hf+2vpYxuksjz7ctzhzM1FOtj0+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koEcdvZV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCAA606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koEcdvZV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 988801F00936;
	Mon,  7 Dec 2026 07:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629950;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=koEcdvZVcyTPQaOdr0N/cS75UGwVvMQpy72w1JR5zR2aeWfxxZUGpNL2JLNEWxm2b
	 NQqUFRtvch+/P23QIazzKv8OpjWhxYdt4Zw/kjzDwsTHaUCyVzzHEcomzRWFI8JEZJ
	 yPqcquk3uJDCaoA43bJAxfEbgRFXDEX13cJP6B5pp4cvb9mTrmtTCpaimvV+PJ8H0o
	 lMprfvGhpAg0OgHpF/allBj7+gqfc7U9k2e6wGxYZKhiWMThqpVPk22X4cn223PC5v
	 5eRJ5O+uJHPZhy00Na1OJDGwUD9YGwDd0NRmVMblNCF4XJP33yqLxsDyns1M7buJhL
	 fCXdn8dE19cBA==
From: netdev-bot+sinfo@kernel.org
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, UNGLinuxDriver@microchip.com
Subject: Re: [PATCH net-next v5 0/5] net: microchip_t1s: fix collision
 detection on PLCA status change
Date: Mon, 07 Dec 2026 07:52:29 +0000
Message-ID: <179662994914.3307.14879904290180844237@kernel.org>
In-Reply-To: <20261207074817.735437-1-parthiban.veerasooran@microchip.com>
References: <20261207074817.735437-1-parthiban.veerasooran@microchip.com>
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
