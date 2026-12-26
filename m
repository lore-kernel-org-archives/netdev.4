Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285895;
	b=a2cn3KBxrOt+q0prrQ4s6oIguJq/VIr+5Tebf1sLBp3+PEMC+if6fi+o2D1DjkTZ6O+s
	 IDhdIFq95shvLCFk4ydreeMCf/x+5Hsva4qE/l6yuW3muGk6fzkm6xsdTqn0vp6mHIdf8
	 T8iedEydyh6P9M0STkU7zpEO1elsMgj2grA2s5uqr56olH1K1DKFdrXsIRqaN36XXK5TB
	 RcQpOaIG/wH4O876OTx9lvKwUkCw18oGYish+k8WaK/mtHbqxRVWq3VK1It2Yb4vTZHmk
	 5m76b7NXtyro3lxQ60t7JnAmsg36oyL8qRgTUdHlUciALCHwkH+ny9knsw4xQwIxd3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=YJO+7jkTJJw74mwBos/0yMXnDsM7O87VwWnix5vdG4UdNOblwn5JQAPyXVh05JnHDiBl
	 i+edwGLqdDnuJ/lN7e4IyUCZOIHnDoLvS54zFQYnhlgaKf2lnnglGY0mxWJ1mAsIbTizm
	 DlU8DakhFG2CWE4TbjD5vw/KMTBjPpd7TAp4+sv6ytNRyTi57yI6iTK8VVRVUFEKL+iMx
	 CNCqr5BooPK0JxPJx6VZik/CKAG9oC1t7YX4ox0oUEWHlUXD3AYMix8fcWCdxKqkKp3K0
	 3cs+EZPeWWhlH6lBGrdykp18qK86YHkafhzBe5hEThvTEBAqn2/zOgNIqLPfLr69FBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jf/Ilm1a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDCB606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 11:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf/Ilm1a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F581F000DA;
	Sat, 26 Dec 2026 11:51:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285895;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jf/Ilm1ah4bnlWuVu2VY0Z+73mfxgWPadprRf+N8gkVy5TNLfY02pcnPc+IkDJ2B2
	 rxebM1YqToPugcnhHxC8xv+w0vdG8MXVupvQejJXR7J8/GapJQeJjLL8GHkdPD2AEp
	 DKlPVxaFzYiEVrRUb2oKwhqqGV7peTWweI4gZnPOMPKMjes2bcJIxSI3g7z/kPK4FK
	 CXxye2ygY/se+bZmD3A1NMOxQ5+AGZtD8oNE3Si6H0jG6qIgubL5jDhs+DJBwlz0On
	 J/D3q4kd8Cnw2vR70k3hwThx5USkFD5/xz4oKLzkG1BMlbr9Fg9TZzpN1OSTXFbTLM
	 pcL5WtiNomfjA==
From: netdev-bot+sinfo@kernel.org
To: Saeed Bshara <saeedb@amazon.com>
Cc: Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 Miroslav Lichvar <mlichvar@redhat.com>, Jian Shen <shenjian15@huawei.com>,
 Jijie Shao <shaojijie@huawei.com>, Huazhong Tan <tanhuazhong@huawei.com>,
 Yufeng Mo <moyufeng@huawei.com>, Guangbin Huang <huangguangbin2@huawei.com>,
 Andrei Botila <andrei.botila@oss.nxp.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>,
 "Radu Pirea (NXP OSS)" <radu-nicolae.pirea@oss.nxp.com>,
 Arthur Kiyanovski <akiyano@amazon.com>, Amit Bernstein <amitbern@amazon.com>
Subject: 
 Re: [PATCH net 0/3] ptp: fix uninitialized sts in PTP_SYS_OFFSET_EXTENDED
Date: Sat, 26 Dec 2026 11:51:33 +0000
Message-ID: <179828589380.3287.1831994983362047089@kernel.org>
In-Reply-To: <20261226114652.3854815-1-saeedb@amazon.com>
References: <20261226114652.3854815-1-saeedb@amazon.com>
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
