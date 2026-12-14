Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235306;
	b=qc3TfwEQ8hn3eFL5gpHhiwB/i628E2VcBkNbu2J/wM/kOk/IMQd2gBw3QEpOh4WDlLSu
	 f4W4GjhJCxPcMkoy7kkdhwfiJ/rGBiyjp0k/3cHKyP0lIVr66z5Fsqba2z97Lobu2ZWTj
	 fKgyTtLlI0vcSZ4lfjyjSKkDge2xyAi/NLtPOf8pqK++snR603J1sjvojLejUPJo65dhC
	 8rMcG2GUPLLvmhqS50TAjP7kp28l5wLUAZwb1eV9+DzraY8H6u4fkkD/qxQSvcMTwHFBN
	 B/6aF3bltQ/mOJ9UPWZSHluqpk3T/C48n4qScrUeT/DqnivbLbt9rbCLCQR6g6fJuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=bwuy8CwXSfayuIEHUn8vtB8t+THfM3ZhuFquzL1n17hJqlTuTWLi97kB1MiiY2YukTFq
	 xNJEuui+oDCU/uY8AAD48u/cxCdKgmmxuwZHZKpRjMGxOXefE0+cvlMvHW71pihuEdtju
	 1bcme3XNULaxIEotoAfC20AgCFXHMdkrW5UjsFi2U4nqWIB9APDep1sOKXviwLdJtYdBs
	 Gi0Is9+KKSULga45DOlpaKzVHI+FCRB3CbbhR+XLwlu+LGiSeRKCJR8ni91Q/MQZw6OI7
	 oYINp3CNVHHmpXt4Uz9oBpKVl2WE9BROGbszt1a0aXB3ildNgs7A+m9KuVgUKmKyilw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOIl82z3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A58606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOIl82z3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8F11F01563;
	Mon, 14 Dec 2026 08:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235306;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dOIl82z38EEMGXOsWw6FvWWIr9WmyY//oOaSgPYn9HwU/0R3NqDvzMArIM7I/hKsg
	 EEvfGW2LXg0BNJ9g492N8A4PaT0+Kou61X3cllF6/a8jNXJpPeEKFJshHhk75Vl4st
	 gWu8V/ZY3gwe4obWgKwyAffj6SGRLfgFZzBb3njAmC6plajYOLDRQCHuP+jjCVa97J
	 Dz33/y/GGNoxPxFsSc2hOwRUdl0zK3KALbRvvu3zkR0tVcNnkljBtASx3ulOy+Xp7I
	 /3LHfY3svTc1CL+aAuclJkeD3gbAAT4QWC+siw+/ro7SWRisTl7jiWZ7QXRY32VUg0
	 sSdkCc/XBQ2+w==
From: netdev-bot+sinfo@kernel.org
To: Andrey Misiurov <andrey.misyrov@gmail.com>
Cc: skalluru@marvell.com, manishc@marvell.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, netdev@vger.kernel.org, thinhtr@linux.ibm.com,
 jiri@nvidia.com
Subject: Re: [PATCH net] bnx2x: fix SGE page leak on 4K page systems
Date: Mon, 14 Dec 2026 08:01:45 +0000
Message-ID: <179723530554.3294.4424795623364904161@kernel.org>
In-Reply-To: <20261214075912.712564-1-andrey.misyrov@gmail.com>
References: <20261214075912.712564-1-andrey.misyrov@gmail.com>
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
