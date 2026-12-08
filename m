Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696841;
	b=5a8UNoUgPWnuUak3fa7mMifvh/gzto6qSbzYLMhtsqa7wzNwGWPeMGV9IALfW0lNqKD8
	 5YAxoOO5pFYH/ci8wmxNtpruIlaXajz/DsQEc2fyfLcY84ASr+ruaBxZrSY9Uj01V1NJs
	 hrjyYTdURjov7yuoAgitxn3+5RNcy+7Yo3FRkW46JmSll0+UrREu5fSeIXtW6je1a1cA6
	 aXK8Rc/iRl1VutAOoCLcmL9MfezssUvMSw3vT0uA8t3OJ/DmO0tY8zciPd5Sy5cQKZRbh
	 d2QGGEIOFBbBhGpwi7uix70BHKEJ4QmfIpJzsikkd0vxQ5oSsDFarWpv8KoTIX1CVNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=mBWrHrCi/GKi67Gqa48c8gDq/PXWGNlnHN/FuTq29tWkucfHoxwX33Bnlarky+5dEtaA
	 Qn7Wqbsv32OOgLI/8BJfKc5AvRKA1dFU8C0UyeFpPYak4Ro2mIESdwSDJGzI6xN3AabSE
	 iAFSa3tR+neYiTPSPLTNtZvx3AxDU5QrJQvjiZArc+GIYO3xyu2pp5pmZPd/2y6cnyEAb
	 3+SNIRZ33H4VHR6LL8iYAXD9wtbKhe9v1FGLXhyu3xjetjKqULCSWScZWG4gNgo/OgDbt
	 XobZ7yaSqRFQjNXCklUEX3CGqYrW3MxrEwL6bGrHAbpGdLfAJVFNPr1vS9qAPQXlRDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLp2jj+i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D10A606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLp2jj+i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E011F00A04;
	Tue,  8 Dec 2026 02:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696840;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fLp2jj+iFJYfQ3xtbeL/w6p9q7V3vgcBnWP84ZVRjbGahYnjHDNLbj+n9iVriFQrH
	 FQ4kk6Tnusp67L1QBE9km9XRBhyBGs46qMNeD9vBb0ti4QGr79xptWN9ouTUAA/87X
	 j0yUJWTZkLsO1GFJdI0oiHnPCS1KSjnMcHPnMeGrGOqYSrA6mkOPdPCOi2DLNRLl5k
	 2+qV+x6JbNCl47rtykRdJOiuHbSpAgjjW+TuYcAJYowWYuCJf3UsH1XTRyJfGqZEze
	 b80PaSCRjGTCMA5zf27vr13PooXdPmsAR/yBF6FuHm66ibuCPO6vk9/dx9qLO1fYn7
	 eKcCCwro0Zdvw==
From: netdev-bot+sinfo@kernel.org
To: Binbin Deng <18983559317@163.com>
Cc: subash.a.kasiviswanathan@oss.qualcomm.com,
 sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Subject: Re: [PATCH net-next v2] net: qualcomm: rmnet: wait for RCU grace
 period before relinking endpoint
Date: Tue, 08 Dec 2026 02:27:19 +0000
Message-ID: <179669683975.3307.8579399214960536144@kernel.org>
In-Reply-To: <20261208022214.15031-1-18983559317@163.com>
References: <20261208022214.15031-1-18983559317@163.com>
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
