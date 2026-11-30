Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000840;
	b=th7NAWPl0o3zqPZIqA7uzx5O9w/Zl1Sur2IB8BVFr/lphXhbB6Exb2sRe2QbVd5Yhb/w
	 zyAZrUv2h+7TNZlV2xbTU5AJcTuvXt5sMBADB8iPmBCdEcfR6pnqr1QbdtomEFqyvCfdD
	 N+b+IdLkc1Ndz7yFh/ptHz+5vNLikVPXpQpkTnJxSfkAsulojhVaJegaIUAoyQqGT01EO
	 lle3a6zQEzUZe47i3SH8sbqiqSvYYjLdRdfWg59eQqNMyDWnVDIMaT9sAePlQKNYvAvZ0
	 JOT+K5njUQkZMw4tUeUVbhWzsG0CqIhnYd42cMI4crDAAa3W+rLw+mi4X2gXdaYY+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000840;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=I1kQiS/xWMmDFFZGaKRRX7RPWUgdHbvv3j9p7OYoDZ0=;
	b=c2jO/jDipcDbYJfNPYvff0s+SLX8RHQuUOh1QOcNpayO+nspbTPhDZNWcBNI4QmvE2tZ
	 6IA65M0Yp69KnR9f1VFffIYaimnEnPwzMKRvNcNvNV0QDwNTlAnxMONptYsR2UOrOASRT
	 KvwZq1/9pjhrgGEY1AXZNuGAX1dL+MJ+WYSZ2E48RcbwwORNqintVtFv3cqLEHH8vCXsf
	 Yo9hsfFbTOALU5LEAsph2PnbmP3rNIyYSubwRMYx1/fWHSGLGAFiin26gTAb2qmhvCeHq
	 2ugkB2RAVPvBYgxv0w1JCaRcVTfduFtqga0X7QNmeUAH0MTjvPrBjSsljrqVWbaWWQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pk4pIceh;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA4A606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 01:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA4A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pk4pIceh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=I1kQiS/xWMmDFFZGaKRRX7RPWUgdHbvv3j9p7OYoDZ0=;
	b=pk4pIcehOHW3F/lVTndWNyZj07zmECsW3TfCdAYM+X/8N0Ap4vxEstOFw6cMsf
	qD+2w+62sO5QJP752Eyis0vgb9W78x4/QG+93kGQD+PtO9g6TT2MDPD0uhGJBusX
	YiioB3Tx1US610OZi0lSB1Y9H3Q3gvXCnAJblFW7ecPv0=
Received: from ck.. (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBnbpcWzAxrm_zbKQ--.43166S2;
	Mon, 30 Nov 2026 09:06:31 +0800 (CST)
From: chengke <mjkchengke@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: Frank.Sae@motor-comm.com,
	netdev@vger.kernel.org,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	mjkchengke@163.com
Subject: Re: [PATCH v2 2/2] net: phy: motorcomm: add downshift tunable support for YT8531S
Date: Mon, 30 Nov 2026 09:06:30 +0800
Message-ID: <20261130011500.1847020-2-mjkchengke@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179594505001.3146.1116683394141107973@kernel.org>
References: <20261125091638.1847020-2-mjkchengke@163.com> <179594505001.3146.1116683394141107973@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBnbpcWzAxrm_zbKQ--.43166S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRKnQUUUUUU
X-CM-SenderInfo: ppmnux5hqjyvi6rwjhhfrp/xtbC1BcWZGsMzBdN-QAA39

Hi,

Replying to the automated review (this is not a repost).

[High] removal of ret = -ETIMEDOUT

Legitimate and unintended. The tunable functions were reworked against
the file without patch 1/2 applied, and rebasing them in silently
dropped the assignment, reverting patch 1/2 exactly as you analyzed
(the commit message sentence about relying on the fix became wrong
too).

v3 will keep "ret = -ETIMEDOUT;" in yt8521_modify_bmcr_paged() (patch
1/2 stays as is), which also makes the 2/2 commit message sentence
accurate again.

pw-bot: cr

Thanks,
chengke

