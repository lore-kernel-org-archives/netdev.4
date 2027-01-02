Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906901;
	b=cKo7eUH3Q0w0carIFJF40kBBjRmDDpeao8S9l54tu/yI/L07NfrXa2xLODuQ5yk/SK6F
	 th0fhM18aCfzEjJLi/WMUDKn2F2I1jKx6H12WTYf25kLpF7La9LLnZAUBl2CFuUb1EvOM
	 TBDnzZyhUI1uCHaUmLxHLurYKTwGz4VzfZqt6ZHm9wD2BSgPzk0C5zq9mH7OOH7/NN/RP
	 mdv62ojKpj2OqwvoUQhuSQpAbosflN1/vlFFAT6PMpEJANZ98EdB20HptALP62WoqO61G
	 uy6I6evlTAlCcW+o1OKZR4k3rE+yJnW8pUcLJ5e8K9t6iru0WF/TLa8lFun/WPcPVMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=XnPGVSltl14QDiiuBsPYpJ5hmLXVd49Uz+2aB74kpmjfOoQo4gQEjNzfMD3NN+cZ1cyE
	 6YnEXsI3JC+VrGESpbDPfRhmbLo0R9LfSP/RMakHgGmfu8+tAPjtR5Nh4nsIXT6OEeqdF
	 DJsNstWch6pvBlIPIx44MXPVLAYujSO/WAURdOX/AUeTT2Oe9N1k4JGaHna0sM1qVAWEg
	 YgQdcf4ysIhB4/uF9q5O2OrDaj2nypwgHollk59s6mHzuQA7aSaf9GqTsUWTHOBMoTEp/
	 TxvutgWpwmMphtyq406vPIpNZuxDauX/7rpBjfX8wpd5lKDHL50+78f4Iv+1xQGR/4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/0F0zFS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F695606A31F;
	Sat,  2 Jan 2027 16:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/0F0zFS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD08D1F000C4;
	Sat,  2 Jan 2027 16:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798906901;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M/0F0zFS4We3IQcDnVsORo97IaCiRJnTscmexFDm5b3b0GAWQD2jne/J2ko6+Y8Ue
	 vQECp1li9y9/msmSXdEhTDbffg90YKRdFtgyiU2Yo58eyB3nPYw14yM3XmmVH2czXP
	 XwUylQ6EiirSGEEWUeEwVQftkXTJCNQOrjpsoe3nk7E4vPKQSQYJHi2O6KcqQPXJL/
	 0HmN9g6ntliKWEQ4oKpTCTGMpDQfmm2lIPvGFqkwFL3NLw+lN39a94MpadhVFGuOy4
	 NG2DcY4hj8TZSuTaRV+5FtTOk6zBvQW1HSaUXVurrZg6egZ0P+Bdsb13Cr0kLZpjDy
	 jLfqSKhGJ87+A==
From: netdev-bot+sinfo@kernel.org
To: Shawn Shao <shawnq1@163.com>
Cc: alex.aring@gmail.com, miquel.raynal@bootlin.com, kuba@kernel.org,
 linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net v2] mac802154: enforce configured security levels on RX
Date: Sat, 02 Jan 2027 16:21:40 +0000
Message-ID: <179890690023.3287.5522812810820928797@kernel.org>
In-Reply-To: <20261231052805.c6b7a1705f604482@163.com>
References: <20261224073538.1581722-1-shawnq1@163.com>
 <20261230111257.6a586338@kernel.org>
 <20261231052805.c6b7a1705f604482@163.com>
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
