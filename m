Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892487;
	b=Y0/zfxxjW8OADHTSgjiPgU+t2YiMwh8kA88WbCuNBYObPga75D+ZJKTuA/KJ2vO5G3uN
	 snexj7NBvl57VDbdIuhxbDNXiyclyK74XFfjQxUiP5R/y5VRVChcbUIhf398V6yyN6LpU
	 BOOcWW0H7qL9MpkYXnU1KXyHcgHpOkB5GItqOwvIBfgF9eqvWv7uvpqo2UpHvvbzyN/X3
	 rh7PFu9NOC9H6Dp9Bi9Yc8vRnFAahfadfxNUnb57lJuuoxKKVAu6sMPoDOoHLqMmkyOYz
	 9Z0Z935Mz1KCtWZp9LaAhbZEqGp/n1r5JIux3skEYgTyPof6gWx6kJ2F2iT6cOD6VVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=oTemnK9bTW0mbPWQGIe3ZAl3NRgbejlDMkPjTqSMOY/ZPU+nUx2ymmsi6OkIVYBmz49M
	 w4nJnKkomdrX7Cb0HO0Cnrw8ICAUEeI0XAtU58PsQzo6LqSKSPW4v/7DvSg4A9rm/dQlS
	 RdiqaYYRuHB+FFo/wAAoVLil9ocUhgRLLjYxdBU0t6qpiaA97vKI1DAoI1lcmvFVoNIVL
	 4pxqFAPFrInDJlK6Ufa75SMLAQH9v+7VYT8OuPNcWgFk+Nzey0mLyNdEAIs6AWXrpNoEF
	 YDe/dZw4vymZFXdyZ/nPXdV77BBqUOinwiFnDyxHFpjow7l1qnU0EFByhHB/3KOfSjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/UAoeTq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E290A606A686
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 12:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/UAoeTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56611F000CA;
	Sat,  2 Jan 2027 12:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798892486;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F/UAoeTqfyv2Dmj2u6qdBvzH/VL0laiVBsIDTbcxd9gevOmEfpozci2ObVpDVeLG8
	 6dc/TWVz4sp69XMrximcvoE2HqAuxcP8hrPF0sboRRyMu6Fkob8Zw8URxKvyVittG/
	 DQqxVBOMh5jKiHapOw9inaFfltXirH5lNfqqd3au2LI225neQZvhJfcPL8+OK6y1/s
	 mjBhqR7oWIdWSunWKKv34I/7IK2Peh51mEPD3BHfPxvAz59dAPr08i077nuEQIOK/1
	 bWy1HTPDZIZjaO4khMeVnsvFwjGQ2Fe9k406uX3jwMgto4cXKiYWa8GscuCmZGIPh2
	 psiXoX3bR9sPw==
From: netdev-bot+sinfo@kernel.org
To: Shirong Zhao <shxzhaosr@163.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net v2] i40e: validate DDP profile layout and section bounds
Date: Sat, 02 Jan 2027 12:21:25 +0000
Message-ID: <179889248548.3287.443892517639325285@kernel.org>
In-Reply-To: <179889216755.16.4099989161284151507@163.com>
References: <179870920765.26450.771106125160111900@163.com>
 <179889216755.16.4099989161284151507@163.com>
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
