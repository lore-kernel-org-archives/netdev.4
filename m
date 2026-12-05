Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449694;
	b=WM2J3THlNJIgkxmoFHQXbAUgt61LrpgJJam1u7q3RBkC2tO+quMnvn3TEnFq/IS0wLpd
	 zcXe/5m+57nirrFTtumOXec9A/XV4Cb1DY+3lQKaVkov4XbqDnd0F0Iyl48CGWUOJzL0u
	 OqK/qMd+DJ50mepLfqU/bVQWeeQ8jCVqhJ4X+EuI/322L/RkT+PdZOaNk0NJtr2rVzohw
	 ODHpDByvSA7TMwDTleB5chdqr5dSVWf7IaMi7MqpFSZbkgSTj4h12dGxvLYff/ATjYstD
	 fR+apnafNewoTcvTU11QG4dwB9aWbyeBA6f01ygIFC9pPvUJMWfW7XQ/HJGgGXXyBYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449694;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=fufLokZbNesp05vVPhqLgTg4cY+/JwEY6R+w0wKCGcjMNrt6VEcE41CsJUs1dHJd4c/P
	 PVMnuaDhduZzalKUVyvVs7L00jLnAhDtWue9i7GpkO1/PdhjPebwoNiyNw/lqao+iBv0h
	 mD7f2aLmJQ6h01ubLx5m2fNClN/YVBlnlbTXywijGSVYGMbzgWXBvoww1kT30iexAgVNY
	 ymrVGoHg29DHnkSlw3wLa/xZD8QEzPUmFbSNJ7ewpaJqQqTGGJ1DgOY/XMRw9+Mt0h0Ew
	 C2fVtGEHkBsvDOLIX/YxCwCkDjTaZhFefCdMXbm/uZ45l/r7SO1irnLabsTQEq3SJUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vb1HNzBr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59249606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 05:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vb1HNzBr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576B91F00936;
	Sat,  5 Dec 2026 05:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796449693;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vb1HNzBrxDlKlOWjjR4FCLO7yDb9SPRzk8YsZi85tmPM09vvTf/Ju5YDWhvW++FhT
	 6S+snnyqH/UpqI1h9y5QBYOnFtGBBH1CGqXB0C6nj3xEf4WlQORHzcthHwqXWPFx4P
	 yBJ2c4OIAmOohRw6Vg5UeJIi8QDJs6zNbfx9AE2fEZc6XxnyX8v8HT8BJrzcny3Mj9
	 MbWt8nj8tAf/ztIBjRCRveIY0PB8DMEmZEF+g8XsFk1K+BwZkBGMMZnlDoI8LB28oe
	 CELrek40HXZ+EwyTpYnuVQGntMWNAP/6dxFvZSXbH//6q7dtm1GekxkKu/l+R63JQq
	 E/3iTIzn3G2uQ==
From: netdev-bot+sinfo@kernel.org
To: Shawn Shao <shawnq1@163.com>
Cc: edumazet@kernel.org, kuniyu@google.com, pabeni@redhat.com,
 willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH] net: preserve recvmmsg count after timeout copyout failure
Date: Sat, 05 Dec 2026 05:48:12 +0000
Message-ID: <179644969281.3305.2221621822552340332@kernel.org>
In-Reply-To: <20261205054245.2964596-1-shawnq1@163.com>
References: <20261205054245.2964596-1-shawnq1@163.com>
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
