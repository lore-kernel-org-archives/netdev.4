Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509511;
	b=NNtnfaFEzj08NAH8oaXjzIm5GH8DoGPuLx3QR1+1QOTnMMADi2SbrIl3oJYvuHt9lGHf
	 LRgPwen62tgSbQDpIfTAqxeVxOiN1qfp1Wl2kb1Ak1VbYbpz7CNzaLLOQaQjgOXaAd57a
	 LLa2B7Nj+DlSHCawCUcqle8mF1uzeTeHSdzWFonaUvebMP8+F2k+GiPw9xT3VQWmkVC1x
	 rSIn9heZs72co+OlxW474pPEsBcXCiWJs/BXi7WeY45LOLQ0HvSUpaVQ7dINm5qy+QLB6
	 iEGYCNmmxG+7nVlugvCRY0jzJ41raemle8oV+HYcTsMMWwtIwTsLPmQ/WD8NKJNM0eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=Onsvb5KUGomUHOQwO18MrANQXIlck457D0uzpRIQo+wgfcP2MGEQFBqUreBq9LUZOS7b
	 fFENLcC4ReMaeb/TmFT6dUHKBMs8tw8/7AVML9E6e9JNx/4Tv63GieF6XqmElFhtEoLB1
	 hmduRlm6iG7iXC653cMbJSDsK9pDwCrUzD/sG+ulLUZSNH2nblL/LMz+t9uiGL7DN+nNI
	 EaPugtiHSHnFtzp0/+PvBd5/17jKBZrBl+Im8sk7M2blDmB49wWVrGYRIWYAZPsEunpEN
	 dhIz679rHwR0mfFOOiXJbThDyiSqappAsvYQvXk1kuq/eWABNWCmJX9S+JoObfbCoHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMl3AkR4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A6D3606A680
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMl3AkR4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8EF1F01564;
	Thu, 17 Dec 2026 12:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797509510;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XMl3AkR4nHMKLbFMisBMa/aaSoGx0kAd59sN/DclBjbnzEX/M+ZcMcF7nU557dpAE
	 4/hQtZEVsJ7yRuN09zWoWAZeICnm7jbFTN/GhtiA6cAhdTZLQv+9JfvMnT/n81J/md
	 9oc4KZdEnzvapa/FAaABCptNnU/PjLVYOq+tDTGHPnod5nhMlz9gCpbEJv5mCb5eu6
	 iyP5FXjtwUxBbXRqFfTJHg5rP1NcNcLIrnFPc7AqzB6H9qKym54szVAeUk5to1zl+u
	 coECVCG8/OmmM8ebKSiqTw1Q5jdgcuk1SQVp7/icUUL5IecX+fMJuqiKEiHnO6y8uU
	 aC/xYmncCldIA==
From: netdev-bot+sinfo@kernel.org
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: netdev@vger.kernel.org, marcin.s.wojtas@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH] net: mvpp2: fix fwnode leak in ACPI fixed-link check
Date: Thu, 17 Dec 2026 12:11:49 +0000
Message-ID: <179750950972.3303.10987568700814274904@kernel.org>
In-Reply-To: <20261217120926.2743-1-zhiqizhangg@gmail.com>
References: <20261217120926.2743-1-zhiqizhangg@gmail.com>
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
