Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717836;
	b=BeKugdCNIbB26jaHr0NlWZtxFb4r5XpGwKG9AqVl6Qg6NTmIzIMKIYjhQapBANflSvs/
	 UwLDZ8LKhuDK8HR4fzvJkRaq93QMIOQLBuUQ4so2PObcjG5KnpgV9t/+iOSe7MJ+wE58i
	 hzcphehX2ND6w6nR3T1x3BO1yzqZKx+YB095ssfAll4dNjRjBPYUGYfzSRYHyFxCa1HvF
	 arM8BTL6m+1I7WoPG8bYliWiIT2mrkIRFZtErIJipbirTv/QBFawLUF/sCvNLlStuaDff
	 YJdH48u1qlBP6eFIyEeeHgMsJI4zk93uYRNfCbhOe0sHil1belFJu0sFpOeOG3fVbWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=uXTO6BPu7/A6u1aXEAF4SyU2frJ68v5KDd7Cpvx3LTmlPQHlVjyVcrWmXORIBuV3yzbr
	 2gfa9hflEHQeuGIfLtTsTlUF3mrGrBmFfpIvTjJmTkcSagupD6wqI2PoNM6fjjm39f1th
	 sajQYfRvGAL6CS/+9KIDYXqEGTZOxz1LW+QYlOaTkL+T/sN4aejFzu2fPuPEF6xtSCP4U
	 09ywT/l0Hh1r8nFvgfn1xqp+8b7OWH5lNtlOT/xDJMvCRfrsZymEVJrSAssJ2etVpHP1C
	 8Hnzk+IvVDoyf1dTXNzHhd0bXSbQYEZ2T5rJx+HD7hyW744+6evEX1oOGzU4btTz3uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGq8e4h1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0705606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGq8e4h1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B54B1F000DB;
	Thu, 31 Dec 2026 11:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717836;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cGq8e4h1HOAKEG5tMvpacx0NDUef1yH9kfBElTsWeEHRVPzc1dlxd4zHFdqNlnYKe
	 nFVzl6oVZyOtEVTbV4dNgzZdNVvbq0okaLE0eAaVG+8HVpYGoW6luRjC+dw1LsXJ4P
	 O+YfAPtDs0Cfvrzf20dPJl7wBdsPrZorGo4LKS/q4b3WxcqWfOeyrVyALs1UzBjlAs
	 RHw42VQsi7Wb9mcEO2CxCBUKyNAuOQU4AjU5+DdpCznBNcOx9j3mlDT3jKCSec0hI+
	 ZIowrv7kbKHTjD1g5URbx4N1uHp9m/TY80eglZfm4G7XMGB1Y0Mix+2nX8ApP39nSm
	 LBG1/en5Ygpnw==
From: netdev-bot+sinfo@kernel.org
To: Saeed Bshara <saeedb@amazon.com>
Cc: Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 Miroslav Lichvar <mlichvar@redhat.com>, Jian Shen <shenjian15@huawei.com>,
 Jijie Shao <shaojijie@huawei.com>, Andrei Botila <andrei.botila@oss.nxp.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>,
 Arthur Kiyanovski <akiyano@amazon.com>, Amit Bernstein <amitbern@amazon.com>,
 Vadim Fedorenko <vadim.fedorenko@linux.dev>
Subject: 
 Re: [PATCH net v2 0/3] ptp: fix uninitialized sts in PTP_SYS_OFFSET_EXTENDED
Date: Thu, 31 Dec 2026 11:50:34 +0000
Message-ID: <179871783469.3287.2807902342429934626@kernel.org>
In-Reply-To: <20261231114826.3252519-1-saeedb@amazon.com>
References: <20261231114826.3252519-1-saeedb@amazon.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
