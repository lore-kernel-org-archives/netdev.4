Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742837;
	b=I6JzxZgPd8OVNOY2Arw7E3f6REGIygHff0m0QekzGw5SVzG/poqTbGStjlqpAZ2o4vCK
	 2y1A2hG2O6KWCx6/sy7r6eiOA5rBJ8VXGPLvRcgPiWJpfOKL+lU8vyxC6j7h0Hj/KRIRJ
	 QbEie1sDJ3HWPl7u+BTWpSEbvVd4V9gjJm0oSaoRSi3pbhNuhUQavaqNp1O+z6DWho/O6
	 juxeYu59AYLZUqXloCwscXH23RDRxgtEkl05sBMqAB2hhsOgcMury4m9aX4bc8pYhBDBH
	 hB5E3vSaAHIbMfuLsp9mT67xgNGcFNWUiNHfoU9xlUqC8MQHdz4oX241slrXUm+nZQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742837;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XRz8NMd4QPhoNspVUJQpm/vrTNc27u3e5k15jh12O9o=;
	b=wZDveCC57s+9ptPj3/7nO9eQQEdlF9pPgUHITAOtDkmcJy9nSlCVxSkxkKsaqc9jz/TW
	 V9XvM/jd0GTv9ij5CUa+yzrdV0KHVGZSBLiTRx7R9cWyTIhJ+oeLue5ch2qHzprgNEMLa
	 jdVjNKZtRgwA2r/+4tIAOK5I6l88nx0ChrGEZL3b60zcnGYpmcqid+Xg0g8VWimMmoFFC
	 cRihfGv8u38dOqQRCtBIpighGztFSEgzKd//tiFfYpFl58kkxneIrsczLK7iatdRycpnn
	 lQtb6cyaYbgolhX2CPKh2RN7t6S5L9pnFWXz8fmLr0uKGHbeWDRLNtWo0zdXFU5FUJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWWY1P9b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1300606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 18:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWWY1P9b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F6561F000CA;
	Thu, 31 Dec 2026 18:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798742837;
	bh=XRz8NMd4QPhoNspVUJQpm/vrTNc27u3e5k15jh12O9o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oWWY1P9buB+B7aYV05vN/MhaklArrXG+ewTWO5LzNqm7fIt2AUAsAyzJDeNr2Flw9
	 KAuDyD43U3IVRoHo8gEX65Red+J/OYu4du2hOPI4ZH0ufs3jDrv46oztzkaVu530pN
	 v7v2/Wk9hkKLcy1vEWmwCaw4GWFPLcYVZYfK6jNQGKprEvCQy8WKCdK6nnwuEYd5OT
	 OdvtTI5yXMzD6Bje+UCJO7GeAPCCW3JanNnFvRRBbGK6lxSBgbYR+SkG3S1hB/Oiej
	 ye3y4ShODLyLu2VwyPO+e4U0MBvlq6+eVujE7gakPZ9EeOvWGVCwzuRWarOcjaBGdm
	 KZZn2e2ZU/Ykg==
Date: Thu, 31 Dec 2026 10:47:16 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org, richardcochran@gmail.com,
 vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 willemb@google.com, jiri@resnulli.us, arkadiusz.kubalewski@intel.com,
 jonathan.lemon@gmail.com, milena.olech@intel.com
Subject: Re: [PATCH net v10 00/12] ptp: ocp: fix SMA routing and DPLL
 selector reporting
Message-ID: <20261231104716.06fb1e22@kernel.org>
In-Reply-To: <CAOQiBWM6eKaZ9_iz=LRT5DiQGgPM21zV6rH-ycxg0BzVo2GoWQ@mail.gmail.com>
References: <20261219143319.46964-1-ahmadexp@gmail.com>
	<20261229161946.41d1ac4e@kernel.org>
	<CAOQiBWM6eKaZ9_iz=LRT5DiQGgPM21zV6rH-ycxg0BzVo2GoWQ@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 31 Dec 2026 10:24:02 -0800 Ahmad Byagowi wrote:
> It covers SMA initialization before sysfs publication, fixed-direction
> capability, DCF and ART frequency table corrections, preserving ART
> state on rejected routes, and leaving routes alone on repeated DPLL
> direction requests. I left the broader selector and locking changes
> out. I also dropped the FB clear-both change: in the model, disabling
> an input could stop an IRIG or DCF output on the other GPIO bank.
> 
> All six applied cleanly to net at 32e1a480465c. Modeled regression tests
> passed at each patch boundary, including 100 teardown/shared-PPS runs
> on the final stack. The relevant objects built with GCC on x86_64 and
> i386 (allmodconfig and allyesconfig) and with Clang on x86_64 (OCP and
> DPLL), with W=1 and KCFLAGS=-Werror. Strict checkpatch was clean. No
> physical hardware was tested for this revision.


Spare the LLM generate summary. Nobody will read this anyway.
