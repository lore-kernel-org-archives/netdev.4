Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830167;
	b=h4OQ5MeEHQcPPslqeOfV8+q8quNqrljEG1Mpz4FyNR4xfGIHD39O50erfutKczho24LE
	 tDjcEsdWqK3MDupyDGHFUzeDRDXPzosd9pqaVeyrQzYFmJeBuPVKI2j3z4d/R6dgCzri9
	 tKAmyn2EoZM05VT1sBiEFZCZJBeMOGlCgRJT/1eikwVGT9V/rjezZzP8sAMzYWUuz55Z2
	 fcWK9EC9Z+up8t6XEsIX4O5IcarHOTOXapolwVRPDXp2W30Nsqo2bsVGTjyVYjjU+1GBc
	 6HSYxBJ4CutWkSuAL1ZmolOgmOFa89pCrJGbMPqK/C6XjDOQxbPQBjG5g5uKGdMROCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=Fcr/wX893SrCuAwaXyLn45alMbUEJ8tx4W2Vd4wDI2kKryaEWhH6KpMVz/7CSdCL44gg
	 FIsX3Jg+oBDifRoTfRmbOhmbpmGCF6viKbuizrw+xmKDyWfAEiE574cutHNwhTpgnLioA
	 r6U9ZO5SlWMgL4vHv2SVtbWkZU4wtXWbDyWDYNAgREvNQZg+2D24Ixuuq3bGK/Yzbtu05
	 28c78g+y0eBIXazB/N8g48wbPnXunCUjDetUfkVFsgVYlAYJXKRQRGugxlkxoByb6C4wx
	 vt2PgrVtWl+goASRLPa/B8E09PTKCBKUsRk3sdp5NSPM8hDsVsxoME04nwmbomAJYNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFn+UBVj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB63606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFn+UBVj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1BC1F000D9;
	Mon, 21 Dec 2026 05:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797830167;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jFn+UBVjMQAOig0Qf0zuSZwNCDicdxVyltBYktaj2yI1YjeZjBSjQMzQVtPGF/gVb
	 /Ve1h4Nund2Zn0tUF4gaaur8sYJgDZ6hzwmGeRuSOpKkJioyFaIreP9JaoggHbBOX1
	 35BhXVbU9AfF66gSWi5/vWGnLfBOTrA6zbi58U2uMeiqgd/ehkrLY5EcUKHeGCxcdw
	 f32ZbYrUeJD9/tBjmlcXZc+KAH/jIHFUIZO/aYsV8Dsq+FZ7SDxEGrWnmvFVy036Dc
	 oZ/snPrEx/VtVrOoK8cLyju5h2Tt3hAB8sirKQ2+WNGolbVfTHCfkEpN2bIOvaw8+o
	 1WnQ1xvlPkTgQ==
From: netdev-bot+sinfo@kernel.org
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Subject: Re: [PATCH] net: ti: cpts: use ordered writel()/readl() inside PTP
 timestamp bracket
Date: Mon, 21 Dec 2026 05:16:06 +0000
Message-ID: <179783016690.382735.11513482913309838080@kernel.org>
In-Reply-To: <179782992659.3852368.2268221009196513587@otcaix.iscas.ac.cn>
References: <179782992659.3852368.2268221009196513587@otcaix.iscas.ac.cn>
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
