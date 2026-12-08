Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735276;
	b=vlLoOinuX1/26+jzNL6HkgozNMePBc5Z3N5aGJa679UUfi/hdHnZA5V18cIV/M9usC87
	 WIHE+XTMM4bWB5DauKfRxNwXfF27GBVbDWtpQimOLSt2/jAzFSKLBLz4/uFymIxLXP6Mf
	 WOXntwuo8XmpNBACkO6jOoNfqt3AdbEnld7VWSpYzXddJiIomW6UePs8NihIdgly5Q/JM
	 jDclXVQED9+ocmZKozYRSDG0jAmq4SE97p6Qg4+9P6RwEMkcZ3hbP7WKMulBXqjxOoguR
	 edsY3VvnH+4mzHs+9w9VU3XCgqYyVUlK1zuTke38Ff2X06KoT5WUeSWz/0RwsqRzSGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=tIEYJn1imexM21iUhwuz8WipR1XsOCKCC2buMKywYgFviuUSRl4yv5m7KMLZyRN28MHz
	 lMQWsu66kwcrRfzG9rLICDEZGOPb1w/4431j1LanTRes+Aa+hUsOFBv0Zq8Drxzh6y8BF
	 F/0O0zLQr6/hv1I1adNg8ATydJFmkTx5YtnCMfidDYmSwIjLyWKdAzA+b53Cf0XgK2Ia5
	 cAsojdlerX0R2GmpZDYmEo3Y976XTMFNwWYKbMIQcd7nLKzWq5AvLZqazaOii1c5G8muV
	 i50KXp0x00TYWJuqX8/k7ei0rOmi7Gnzx3XUyrYtiZD9PTABF7qD0qw/sPdSH45c81A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNHE25Ev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1791606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 13:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNHE25Ev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C05EC1F00936;
	Tue,  8 Dec 2026 13:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735276;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mNHE25Ev/KFkzHsH4Pe3UCPh9Zr3o89k3dN4EhCEPL75w0gnNM3jUcfPN9vOV1A8r
	 cHJQwDLI6nyXaF0GzzPVDo3n35YDSancf6gVFMOhUgHAAeufaxydE8ynz/iRnpzVeY
	 OvltEGjucr77wELhMuKcw8IARaVL4gixT3oLIdQeGxcfLDzBJXI80be6vbo7vmr/i8
	 Fffs+kV6+sI6VZ57aMhBc0BNY1knx/LJgrz7EqruqevqvVxR2Bt9T4xtg3AQVdqaX5
	 ggTtFTxH0MJLNF9Z2z0RVmAqEvqRci8au8/HwbcdpqeJGSF/hXPJysDEL7PsemzAbY
	 jjWkbZ5xIQbjQ==
From: netdev-bot+sinfo@kernel.org
To: Binbin Deng <18983559317@163.com>
Cc: shshaikh@marvell.com, manishc@marvell.com, GR-Linux-NIC-Dev@marvell.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net-next v1] qlcnic: fix use-after-free of learned MAC filters
Date: Tue, 08 Dec 2026 13:07:55 +0000
Message-ID: <179673527532.3307.9271303792540181812@kernel.org>
In-Reply-To: <20261208130201.93748-1-18983559317@163.com>
References: <20261208130201.93748-1-18983559317@163.com>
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
