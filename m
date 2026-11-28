Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795885432;
	b=hxqDS3H2ZrH7efOLpaSpi8asjYskyIW6t1d501lg8lo0E2SCVOgQBTjypAdg4i/YpYM5
	 z6W+HwjOFOtWUsqFazbNwkzyAox2pV5UmMMJ1mmTCv7SuzvPEvP43CgUejl3+43caH63M
	 vMPLXIiWcGzlP6tFozwVde370+yNh55YmfkJE+HUOB3xKrQPmR/pQpEe1yRqAyelTYKYs
	 NS/VeDW+UuH+g4OzQJSVGZodMRGoHS0lHmvlakOtoODzpFLyYNHNXNucUD8rQjNj7z35U
	 gcuRlhRF7aDN9j3LJsZ9E4bqupmJPjwKLdegt2+tqBEEcozYiC0ujOerkbarFbLgNNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795885432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=eYXu2QExjaoacZ++mseujna7ijc9NjWY5cGuHbG1D+hIkFfVsmsfVE7wSKDrHRs/5KC7
	 PnTm2wS8xdFDB33jyiHv74s8tn+BSajJWhm1aai0qe6TXDX1wb9lEVIb/3IS0IytM1MQ0
	 GovhTMgy9g5RqDJVvGbC6/K5FKPoONQSly5tYzB+McrHDpnA6Hu/61EPHyPViqqeO6Ue+
	 3XX7Kb9Bj7R6CEv64dneFIyqBnLVrHJGdMstGnuZG0sT00VUhXCYi0mHwDBaDJLGgKflX
	 3rYlpLgNKAPjmTeTE1GTwBJ/Qs1ZEBC+Q4+9oAmTRIFIuxcn2+Cb/o7uOcH1cI3QUQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xl5HzyC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C9E606A31C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 17:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xl5HzyC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 607FE1F000C1;
	Sat, 28 Nov 2026 17:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795885432;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xl5HzyC6gmwb6Mf75Cabe0g21lCLPTOMe/rqkLturVqbZZ5xbSrMsNevRLS3YITsO
	 ojW245iyemzh3P0y6EoGoXWBQePb8LN4V7dYlYhgAO0PzxGtuq9kNtMnFVCL+1cO4d
	 O9v1wU/dv5YY9bW6jaVOrd6an47QQ9dkoBomhH7s/epN0Aj76wjGO2KNeyAQ8Cidwe
	 lkOzAfpmIUJw9lmnfBuNuaTr+JBVgwdXvc1MEsh9IQIOdY01VPZkGqTSmBsesnR3oP
	 3G6aSwWppiKs8gn9Mq2KnJYSzFhv2YPmsqGhzj1btyOOq7SaYbx3ANGt78R45n/9gD
	 y10NGbqnqnixA==
From: netdev-bot+sinfo@kernel.org
To: Yuwei Chen <2522445001@qq.com>
Cc: netdev@vger.kernel.org, MD Danish Anwar <danishanwar@ti.com>,
 Roger Quadros <rogerq@kernel.org>, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: ti: icssg-prueth: fix device node leak in
 prueth_netdev_init()
Date: Sat, 28 Nov 2026 17:03:51 +0000
Message-ID: <179588543188.3294.18422662871369870293@kernel.org>
In-Reply-To: <tencent_CC61965B59BD6B3C2A8B8259BDE2F6511205@qq.com>
References: <tencent_CC61965B59BD6B3C2A8B8259BDE2F6511205@qq.com>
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
