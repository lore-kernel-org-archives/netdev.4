Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709417;
	b=vD6S0kTyVRA6XBeTxJjBwCmBsFstvNEe56gRKhboRZmXNTxAMreO8RUWotUYlGjnG1CK
	 /IB84sqPUpPAWy+RtJqXAa8MoAUpOBqFDH2OvRn7zEG9uGEvXJlbEBIvYjR4o+u19IGiZ
	 E6XO+or6+mRSlkNuEjvc7eO+j5T9FsIRg7hGZ19T92t/RRRTDpSapgHgdTMYojx9ZJ6YR
	 bCWIOPEZJ917EdLRn8bQmWZfzOnAoa+uz5PsNpilaJAin8+JpNne/h4dR+jPaKJ6ZySXi
	 qUuRlq5SbmRoaVjPbI4WgqeFXyyWF9T1HlZUiYiR5A8q+ESug6epPyKuhDlOMRywpEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=lRQ5lc1XPCgjNQgP6hsCGBoqyNzrj3OOr+CGyvzxvR8MSa0BGqVnoOfQknd/JHkzhD+h
	 lHynfZ1z3MznlMRwoEyRDieZnWbr9mA1xrMZEO255GEHEynoeRl3eUQr52kg3LBenncDK
	 O7PAoorH8ypy+wXBUDNC0Cq5y/Ne6jdn99V1r5oqJXDAPWahjKKgykp4PZQFIkUdrWM/V
	 cwNJeitpTWuN5JJjsuzCLwhQEdznxJX6qUzqN6XZ+nsqx3fPOrr55XbcSVp9txKNd/qxO
	 lWQe+m8JmUOnmzJ+meeCL8m8BERDtxzMOSL24UPp6iFLOUpmG5DACGF4cwDupFG66Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSAnPBFE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE2E606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSAnPBFE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD6271F000DA;
	Thu, 31 Dec 2026 09:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798709417;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SSAnPBFER2Z4tanY/91scVKrw8R9ojM3I77rQ/ymRAGzZpx64nFpa1DWjtg5jKeaC
	 5mgZZuO+PmcLRXwXjNlcyzMP0Ob2GUmUOz/7IdA6MO4C8K8MTSmsZjVYQtDd/OpL7Q
	 2aMMxLd6VBPsx5EQdvzM36INzDTxiq1QQcQRa6w6gJKhxXfjM7cNl3ZXClOuT9PPp+
	 /TBWsEtve0whm+H6BU0BKvtDSNK2nvk5O62rNCcsDMyS0+Kez6hSsd6NCkltUHg5Hv
	 DNHTPvjPSzakPsuMtirUZI49VQAFsPdLhZ5+MREupW8h4EMEMMbm5PlCSg7pbMVUBf
	 pdi5MIJT9WFmw==
From: netdev-bot+sinfo@kernel.org
To: Shirong Zhao <shxzhaosr@163.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] i40e: validate DDP profile layout and section bounds
Date: Thu, 31 Dec 2026 09:30:16 +0000
Message-ID: <179870941627.3287.17678814704015524673@kernel.org>
In-Reply-To: <179870920765.26450.771106125160111900@163.com>
References: <179870920765.26450.771106125160111900@163.com>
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
