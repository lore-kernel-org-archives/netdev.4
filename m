Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830177;
	b=Mu5PZTKF2XJWKabAVMdllhU9cGuU01VlsxaASxG1syGaMqojYOZ3Gu6Ky8V5OkY7PDmt
	 vyhBmIU+JL4FX2BTe49E66JdMiJgIKstlIJ0P/jGQcX6Fb+gfMy0bkEihGXMVOGWHoMuT
	 KTbLWR/ZBz9JFGJ3U0kmVSJdlx7ZYvcIxoeVm90cbJ4gYF6VRwIulkEwkfoJp4/mxFZ+3
	 50eBYkpUA3lGZ7fpjUp6atIz1XeaXe4PulKuAdD4kSxub+fZstvuxAIAgQ4Ot67FLZxXk
	 xVRZi+OAtk13lf46lKVjlKKgIpBqfIxLsSOWbJcFKI/kR+7UdimBH6A350OwCTX4SYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=JoJalrRFYby2Kvayuy7/xR5d4/v+Y4bbDcdulZ64MaRTMTA0v3EXhdqu3M7blCl1eUmK
	 cmG984oea3pdVDPMbzJ09va1TU0fxXTYrJnv0zcXCtmj2Q+cfwpVsw9S+NgOVxqqPMeAF
	 33gtMOthPsVpUl+eRVCfWnAEm+4fcru/562tF5djll/BGrSMY9AOU6qNKIdP3us1mv4ZK
	 JcAIAbhCsSs1FF7tptobQFq+NnnHZ4N5JyupvbjQzQ8UHN4xehjkN0OqBGs3mHQZ92WDG
	 lvRa5SM2J6a8cPlptHwIdBpr4sSwmkMh7dDvAJJ2Y/Lo3ZkKteElix+q0AQA5GTM4Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGUchQqe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E70606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGUchQqe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 945BD1F000D9;
	Mon, 21 Dec 2026 05:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797830176;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iGUchQqexzEDPx97xJQBeBpcpGynghd83522eqVKXRJKTVdoYTPuXetttHet5aWhr
	 pophxMjxJt9esHT34x8aie5kK/IUmcZbsAjG660QCC/CEXc9D0TDp4V+CApPLDcxDl
	 tfgtygApsj69SPLCzULSPmUa+Wdmu+ixIDKT80l7fFHhxSfLBpAC/e3k2prMKUh1B2
	 mi9THARvUKw1C/78bmi5fq5UDjE14I5Ftr4Glkjd28QRZFxJyN1wMKZ0VAOB/yrdZ8
	 dgyQFKPWlL5YOqkBSshsJ99bEZwKDYR0IpTefP1qRijdjd93QpBKZxCJavVGYAoQFC
	 toj/Df/Jq05cQ==
From: netdev-bot+sinfo@kernel.org
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Jon Maloy <jmaloy@redhat.com>,
 Tung Quang Nguyen <tung.quang.nguyen@est.tech>, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net
Subject: Re: [PATCH] tipc: order bearer initialization before b->up
 publication and acquire on read
Date: Mon, 21 Dec 2026 05:16:16 +0000
Message-ID: <179783017615.382735.9086848441860399009@kernel.org>
In-Reply-To: <179782992660.3852368.13184417298145808980@otcaix.iscas.ac.cn>
References: <179782992660.3852368.13184417298145808980@otcaix.iscas.ac.cn>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
