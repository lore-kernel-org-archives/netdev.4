Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872926;
	b=U6gfI3RYta0F/OhS2ZqUKZI8TnN/ISt4FDSnGDW7SaquizBHXOrARZ3/Az0HjlfVAYio
	 c4pNaMH9fLr68A0yxOkYhPfQy4TN5xfYxfyudalo8B7Pj/tuOYTf0z8WxDC0rrqbf2A+T
	 kGtUV/svBpBRO1sEcPnc52xgUXGrytyZU4gtrAZgQPtFqHxxlGNELm92DuTFxxD7bQ6Kv
	 e+bDGmMNlhiHvxu04W0Qh+n3VDn3vrrMDH7oA3Lvuz87vd5j27T4sCvLkYm8Spd6U8ttn
	 ZY+6ELxzncrDrgNqUavhI2gY0rdLzL7HwHSr0gkpwDszEMuCjcF8BuTF4cuTtZGLwxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=bskP/QZWY1Ke9HlnuPIGssAVDqP14AiXs+IdFWFX3O2laNPqug/+pudVEmiKDgu/nNEW
	 G+YWZXvq+yihZ9lxRcyjCNEzXbJCLhpLPJKcJyT04RDDx1GrIRSLbrDtH7ps7QisEM7b3
	 OSyG8wsCauH+ENa9SUlvSzjuAJIkJ/0HVVL3i7KztMciwxkQvyw+2qmb02dA84NWryZzc
	 4ksVpwilWnP2/NS9FfVmUYShiK27iJoPUJppu9o/YDR3DOfE5bY7k7vS5a1UX2t1Z2hLR
	 KZzj8SGFhP0KGbCqeMta5MXjaRJnznO2rJyLymiI3vbRklnYbDpvmbuFdFtUEADks5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgk2Hujo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90D6606A68B
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgk2Hujo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3B71F00A12;
	Thu, 10 Dec 2026 03:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872926;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mgk2Hujo8fUUXMLKDwUEtIOVfHiJSYOyOZ+1FKR2/irqCsQyc1nJKCpzrwi6qaHon
	 vkMlgnaPyEmGwtUcKPx95FFSqe7BxIHexbrzLXVqNI4PAlIxiSa3h8Mb/3gZJxPebc
	 E4TZJ/OI9w/aWxSsUjUrAbOWgaPzlp7zPdiNRYJovD/DV7sV5gjRy38rS4tkqMuXkY
	 F7A/aNh3KFgJNXJpVW1PbFrlEQ8Drf8knPS5L/0w98pXnuBGKzztvhTxV8H6YMlhVv
	 dLoazj1BozEb8mhkug7SLaLLa5tMIgS1Q61Ksx1r9iiLGrkn0xQGa4AKnG/ta2/pHx
	 VMTzPkxGf8sCQ==
From: netdev-bot+sinfo@kernel.org
To: Ratheesh Kannoth <rkannoth@marvell.com>
Cc: kuba@kernel.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 sgoutham@marvell.com
Subject: Re: [PATCH net] octeontx2-af: cn20k: fix X2 rule in X4 slot matching
 all traffic
Date: Thu, 10 Dec 2026 03:22:05 +0000
Message-ID: <179687292581.3307.3970812657796962160@kernel.org>
In-Reply-To: <20261210031941.1808953-1-rkannoth@marvell.com>
References: <20261210031941.1808953-1-rkannoth@marvell.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
