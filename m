Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097673;
	b=c5VJwEcr0e+FmCiIzetXJfWiUUYiEiHMD+SFHPbCZcRt8+URQkpcyBlMANq7v7AvGmKx
	 JYpbKK40edSC3zEB7v5N4CxnrGXT6WnNREWeJNNAN6TB6gewtQ+3bH7KzMnzSgEgsWHMC
	 +dLyB4StRwH/LZWG7kbA5mIqpzzRo5PWNIea9VqewFb2fi3Ugs1/ixfVU7Ivb2lNlHM+Q
	 o1aFuH+xVTUDfiiiDbUlryQeOaj+Y0ElGgIh28eG9Aj2dFU+gvChH0qBxcBMk1hDo8529
	 YmYtcCIwpWgC5Gzcv8wgPSbuPPHD9SNJ5hf/I5tjpnKgI+OZ812+VULo/D2NmQ3OOTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097673;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=JDb6tpjCQCmqPrReslylYetmLb6wsTTGd7ZCTgV6YpsbVTE3HM2LDuIWYxlk9+xVlyy5
	 Qb7mf/ID+iVpEZPpJaHWEoGOYr3PDbQ75sv72DHneLuMApJfNeAMlV+IfqscySfodK0RN
	 wx+6PKKKfmX/KLjlqhK3/SHCKXFPv1GovrCpDdWmVu9ELmqloS03eSvgzSkRg2DtysQlZ
	 RfVuVhxq9QjLgywjziwxB0GyefEIuQLSGW0Zd1xPVhqYGEj1LBH3JnrISt7o2AKIbVirB
	 PgSBdHpBYrg8/qh7GGGcRlpg11On21qa2CX+VVcU7awuXBgmZpJJ1WnLkXcSt7j8rIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXoloWgr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0CE0606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXoloWgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0429A1F000DA;
	Thu, 24 Dec 2026 07:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798097672;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aXoloWgrduq8Io7WN8RQY81bRmIC3RlOoTdgecFESpVpqMD5PStpDadayhB/cXGUz
	 SwmPzrA+XJ5gutu8lbplhumAfafNfZIKkzMgRdN7jeyk4MJx/POtNL8u0FUcFpsdYm
	 12ma9MXnVCL6OCS/g/AbupOh9d2nPs2Eqlj/whIV7+bKWh1k3V+OSo3HnQVl9qopA1
	 0oMlFacmFOCPR9ogXpFfRfMRiH75lyCe1+8yH0ceyw5EFhIurUun4s2XLVm7pMbOQq
	 8yVmohTUubd1oCkYPHYYysMc7JXFryg9chGwahQjgCeFm0IpGtcLc4UjcqzTmcV7Oa
	 9y9JP5MxIxRdg==
From: netdev-bot+sinfo@kernel.org
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>, netdev@vger.kernel.org,
 xuanqiang.luo@linux.dev, victor@mojatatu.com, jhs@mojatatu.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org
Subject: 
 Re: [PATCH net v2 0/2] net/sched: cbs: update all instances on link changes
Date: Thu, 24 Dec 2026 07:34:31 +0000
Message-ID: <179809767154.3287.14048464659333996960@kernel.org>
In-Reply-To: <cover.1798096720.git.zhiqizhangg@gmail.com>
References: <20261223044948.5912-1-zhiqizhangg@gmail.com>
 <cover.1798096720.git.zhiqizhangg@gmail.com>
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
