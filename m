Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865120;
	b=a6gVd7qFqqZM+OqWrEMUGY4fexG+ove+q51k+7ePshOnGvgeGLiCn+pN+Li6jTzfO2jP
	 OQD4wDQ1im6uF76hXBhCQToIZ6KzWmfzX4+i2IHyb7GU0sQYrcXfyiZJoSY6Sn5SNHHe5
	 SfJC/ggzrhdQILFntZkr4lJT6cPCMV87Wm2HVWmAFggGmOfHSuZ0gM9InFdT3SSfua8Q4
	 mGLaxeL3bfoNgiXlmZauZXooh4+rtAcGyloZWvSpHE9s8EJ3sg02A6YIe3ICUvlruWzI4
	 8mDwxFk89x2qGoCt/JHk8s1qVcF42IPEhRoJQwW93jjj/4EMMS+s4k5MNW8RYH898oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=scmSUq8MuDLMz3WNRaHhlGnv8kDqKTyzIxqiswR+tJGJLoF9BVAmDSsG0eI4hFyHEXxV
	 Wfl03ClzGKnG9x33EltdGWQM79At/UYC3FuBPlir3PIjOvk2T4L7sO/J2JB7FpGxy2Mc1
	 0FW5tObD8Lu2xUcZOoD70+dkihSsIXTZBMvJdiM9H2RKIwmVzoScOjG9JFuUcHXNXKfvI
	 2+en14J6/JhLKUlN2Mzu6Tgm3jXez4mZeTGIpRVZpWVETnPB7U1mJvbaxZeFmybOf6PDt
	 jkhwDDCGzpdxYGveVvXfwnootUexg4Q3C1jrtUfgB9q0EtNSW2WAvbz/TSPuFF/W2Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKRNuUi1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239FE606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKRNuUi1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A9931F0092B;
	Thu, 10 Dec 2026 01:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796865119;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nKRNuUi1zcPdSxgBGnEYyEJ+jwSAmSxB4jb+Tgnuaee1DbyP2Qo1hNzTZQ3HGiLct
	 OTBwIBJchKx4TMDXm6NGh6kkv2oZzigDri2KtzhqRBdXK8NBeVQKI8R+tkFwNxHXNs
	 JS6D9q5YUYkOlNx9nRKkHlBiwhCwvJIKfx0wSWdSHICtEcItTJFV62LLup+TvEycaA
	 6Zh0i1EjALZmNrpdrqjIJzwYWOe6HHW2rZ7CoiWTE2Yx3lFXBFWVAAtFguLR+2VLHQ
	 vEgltkBpW7clkUSwop1qBMeLmCrPoXC8vEU5FJWkyiW40xrTrLx28u3/fKHValHQCv
	 qIqYJmY/5Af1w==
From: netdev-bot+sinfo@kernel.org
To: Hyunjun Kim <rlaguswns901@gmail.com>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Subject: Re: [PATCH net] net: mctp: propagate local route creation errors
Date: Thu, 10 Dec 2026 01:11:58 +0000
Message-ID: <179686511874.3307.10508664770656305072@kernel.org>
In-Reply-To: <20261210010713.56011-1-rlaguswns901@gmail.com>
References: <20261210010713.56011-1-rlaguswns901@gmail.com>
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
