Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878913;
	b=f07Zcuuj/qO4aWuSFz4GAlHmEETYn7HDNtciNWRgsKu+QImro51c0kHYUlZ3iP3xZLKU
	 0xF/cPiPvk+whO7KVkP6jy68P16+Jnd4JO1EiUrH78IbcYsOQWZyrOZwtT4zxF9XoHHuG
	 SfHdsstDpr8b0Q7LtX2Wa20epVBeYO1UrOXCr0HiwIBqnTuZJlx/+MwTtf3dc++zwbBq6
	 fnl8oX9c0gcmjuHkLJsVxC5idYTRqPHMQZnnJxD9JY2K9g5+4U3q+0+1IJ7lh5Lz0f+Sp
	 CICdIl2C/ltUluom/DdVthxa9pt5IEiqTy2YIT7qCIEra3SSoPU4DQdVGJFX9NYMTew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=CS/Dh6qflTGv8Ft5xItRiy69Sau74hP7xBBL3KkusAYoZufMpeoQxR/89ZxbyXznzgEi
	 TefXhmyiUltcRysQ61RnaOwl2j2smnwdZ8MZv5nzXo1ydRoi4wKG+L77A1Ya3JuwgxRdr
	 PDwxhQ5quHUFhYPMPgavNQLN+rIsCgH8OV8E6OoPa+M0fAWic7WFdMgR+Zvg3HhmdBjQw
	 un3YKizxePTP7fZucRB2qrLdDgN1jgWhhs7LhL5VYPLv++wW75jVAi7xo0JhMGfHeK3Ft
	 4ex7i06CUJRdihs7WBcC6s7UP2CuHIyLt3Ubvr0QGvq8UTaaTb+No1j21aRVAexgkag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyteAHe9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6DE606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 08:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyteAHe9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B73C21F000CA;
	Sat,  2 Jan 2027 08:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798878913;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XyteAHe9fN/NKIMmr0bE6LbZA56Jq0D0wAG4pjMbhoSDMZYrw3aEPAySyaOflkWHR
	 V+/ZdLRBmjVZ61v9Vya0vxRUDy4abpyfS6WLgYvp0zn7XwUwVsdLVSGPcR61pCpP7V
	 JITolsBwdy5evehnGBcwRZExoD3nkCXSUogbwE6dn4FonuXOFPkAdqtmlw4ZmB308n
	 WyDIJt9cZ1mi1OWPlREpveQPLGYWm2NL6zktr3zb7v+vYvhuJe6C7q8hHr+aRE6Nii
	 9HeltXLNzkYDIO2PRGIkU/7ZYdjRyJzYvao8SUUDMsbCBCo8OFWryZlosoj3/tSabJ
	 pN5/iJtm1gqLw==
From: netdev-bot+sinfo@kernel.org
To: Ginger Li <ginger.jzllee@gmail.com>
Cc: Potnuri Bharat Teja <bharat@chelsio.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] cxgb4: Take the reference to a CLIP entry under the lock
Date: Sat, 02 Jan 2027 08:35:12 +0000
Message-ID: <179887891230.3287.16222301030035182843@kernel.org>
In-Reply-To: <20270102082933.1807852-1-ginger.jzllee@gmail.com>
References: <20270102082933.1807852-1-ginger.jzllee@gmail.com>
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
