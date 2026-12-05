Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470112;
	b=RDbVo+DyLL6EqHbMQdTElNePMiNr5OCJErThfstGB+0OVmMPw1qwfpZGkPTeulIWeFao
	 DdNKcjuAZwdXel+kmWTBisBZDF/wUv68IDMu2w9AGhBCwJMYRBkCflqlb6zstF2NlT/5u
	 cPLzzDu/juVwS0fC0Cg09SlKeJCNgycB1G3MuF3oqVMp4Ij0t/Zq+LIZwu3visgzTLkmd
	 JiwuRdbxqJm8PzRH9hMAuAmsSZimc6/7zdxbNMgE1G68SMctJqYOn7dqDOxcYgVST3fVO
	 7VtrzlTHn0M9yhR99ouH7TDG7OgM8ZQ0ItlzHV6mmC6oU2hm1G/Icwn6SrPHX5uzOuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=ZgnmJkvip/DEIf4UlIXmv+rqmsnzEKImxTvCaz/MwB/TAPiKjKybUG1fT3bXLzjJG+aV
	 ozGRNO9MF81ZiNASfB3B2tV7WjFbDrJI02RFVr/T5LkkN4n+aTRcVLqvT4oKuV1KVbyfa
	 4I3OieMaajCP3k59hs2YO6rBCE+Vet4/g4fK4h8GnUzMwDtU/4OQam9K9vzpMvU+KGVVF
	 HlDPSmkc+yJEdKeAJ8CvKW0n4JGk9Vk4ULDuiiGGQ2kWLn2QcVvcX0JXFcXA9rQpevpCe
	 zdjGs+vO5C1dSV9jeOGmVtoccH1L08odr/h6fb2QfWu8kuOveXYM1Kx78PkgoOfJCkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LodxwhwJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A7F606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 11:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LodxwhwJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98CC71F0092B;
	Sat,  5 Dec 2026 11:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796470112;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LodxwhwJoa7N+g9CTC4JVQeEwSpnqQwZsfwIoH82EiOwWcooMqS/mYyDCOjOg+OMd
	 F7OiAezIxAkN4/V092HSy6XuSRWwLazxeEXeJIQh2kR6BP4LnLaAvcuetVZIPvPOB4
	 Los9IQsWWfb3mpSYPb8mPJPaTKuUQtiCaZWgdDmNjN+iOfWmeLB6oRWPmJLO8h8bXq
	 6yhmhL8oXQi9VG1NYdenv774LAhEcXpNuwtXr5UOE7OqEOJU1csK7WzLOtt/IlSq/4
	 edCwcyJpf2U9BO46X7PgM3ZmdUx3vM1+hBS5CseKOcfEcLVdUTRD1U056GLGRhG7Oc
	 3QU+LGwhyV4Uw==
From: netdev-bot+sinfo@kernel.org
To: yusuhao <ryusoohow@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 David Thompson <davthompson@nvidia.com>, Liming Sun <limings@nvidia.com>,
 Asmaa Mnebhi <asmaa@nvidia.com>, netdev@vger.kernel.org,
 yusuhao <2025461029@korea.edu>
Subject: Re: [PATCH net] mlxbf_gige: propagate IRQ lookup errors
Date: Sat, 05 Dec 2026 11:28:31 +0000
Message-ID: <179647011113.3305.10862548344262855692@kernel.org>
In-Reply-To: <179646975038.118578.13289418743188183076@gmail.com>
References: <179646975038.118578.13289418743188183076@gmail.com>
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
