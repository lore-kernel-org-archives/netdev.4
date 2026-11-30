Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000839;
	b=Q29KYDq86M0koGZDIX9sZilFjPesH/eO8Zt9mpKKtIKfyjDaUYJwtMSytV5Zzt1M2U/j
	 t+DzSD5qz+C/5Kjpu74SW8MqKbXpOy9ZTPU8DAVyQqASTdXIbi92OBHaIc9sECUwL+jbF
	 CvUFujHG0RGSgO3xizBnlT4usDGNrp4Y7DE7rPAb1yNgr0+XT+myeR6qIZZUNXYg0wr12
	 ablxqUqOsy+YzvkPc0vdUh9Bml+KI9tH87JUyxkkr4lkIXztcZTCGy/6Q8pTvBgs0/3sd
	 AIghZWFMAK1K808oEcVWiMrmSLPv3kxX/xzrsXzGmuvVW0+O+cXtxxpAcorjx8vOn+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000839;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=dy/7RK2OJ1tDJpo1gZHr6XLhf3ha2NwR/nqmhzONTnY=;
	b=XH1XjRzvpmGJP6XJ96KXK5QoQpx4qIkcaxedI6rxXbF76E9YsecM6eUGWTxrMihstx48
	 izTSdr2t3tCPpPmuZz8Gd21hiEZ719cL1EQdFqhA3VD+VMoGX5MMEqn+wZr010PtdSCjH
	 QHeVQ1ReU5GVNGhEwnLYELj8Nz/dsZJXd1V1rkwrdczt0+xJpWgjkuoHbmt57qtkSavNE
	 OpC2MZlZE/Wn+BhYbFhPpFpjN865FdbTkpmQvacIDkFFf4z3EhsFTF1NU2P/t5RuJavDa
	 rLJTg9YbodrBoqKSvf8tLX1kus81Z2YyoQiRf2UrxXqaz57F2/rhdn0w2c59rEupJhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZJZf9RWl;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A20606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 01:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A20606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZJZf9RWl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=dy/7RK2OJ1tDJpo1gZHr6XLhf3ha2NwR/nqmhzONTnY=;
	b=ZJZf9RWlA+ge7ejwrn5HQ5XDQNhVZpLxZLkMRbRcZvIuk/kI4tmWmPOlmUiHZS
	3HLLoRZbksULGWgtgNkVd6QjnmMvGDNDd0/ImC8bcc/U4n7QCUAQ3iGq+4wo7Cxy
	9vPRUwLb2LLgDj0uDoUJ86MPVHPmDVtWcq34rIZIvdKcc=
Received: from ck.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCHTs4NzAxr8RbJKw--.15750S2;
	Mon, 30 Nov 2026 09:06:21 +0800 (CST)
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
Subject: Re: [PATCH] net: phy: motorcomm: add downshift tunable support for YT8531/YT8531S
Date: Mon, 30 Nov 2026 09:06:21 +0800
Message-ID: <20261130011500.1847020-1-mjkchengke@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179594341431.3146.13055685725510422390@kernel.org>
References: <20261125085509.1844883-1-mjkchengke@163.com> <179594341431.3146.13055685725510422390@kernel.org>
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
X-CM-TRANSID:_____wCHTs4NzAxr8RbJKw--.15750S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr47Cr4xCF1kCw1rWF1kuFg_yoW8Gw47pa
	yY9FWjvFykCryDtan7Xw4DAa4Uur4SkF4Yyr98Ga4fAw15ZF1Syr42qFnIyrWqkrs5C3y5
	GrsIqFy8ZFs8KFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU7Ma8UUUUU=
X-CM-SenderInfo: ppmnux5hqjyvi6rwjhhfrp/xtbC9g4UYmsMzA4wdwAA3s

Hi,

Replying to the automated review of the v1 patch (the series was
restructured in v2; this is not a repost).

[High] .get_tunable/.set_tunable on the YT8531 entry

Legitimate, and already addressed in v2
(<20261125091638.1847020-2-mjkchengke@163.com>): the tunable support is
now scoped to the YT8531S entry only, which has .read_page and
.write_page (yt8521_read_page/yt8521_write_page), so the paged helpers
are safe there. The YT8531 entry was dropped from the series.

[Medium] raw UTP-space BMCR reset in yt8531s_set_downshift()

Legitimate concern; both sub-cases are real:

(a) forced link: unlike genphy_soft_reset(), the helper does not
    re-apply the forced speed/duplex settings after the reset, so a
    link forced with "ethtool -s ... autoneg off" would come back with
    autoneg enabled while phydev->autoneg still says AUTONEG_DISABLE.

(b) suspended: the reset clears BMCR_PDOWN while phydev->suspended
    stays set, powering the copper side back up behind phylib's back.

For reference, marvell's m88e1111_set_downshift() ends with
genphy_soft_reset(), which handles (a) via genphy_setup_forced() but
has the same exposure to (b).

Unless maintainers prefer otherwise, I plan to handle both in v3:
restore the forced settings after the commit reset when
phydev->autoneg == AUTONEG_DISABLE, and skip the commit reset with
-EBUSY when phydev->suspended is set.

pw-bot: cr

Thanks,
chengke

