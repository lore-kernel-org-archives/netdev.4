Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548584;
	b=b41WRsIbSHbgYgkzH8H8ZueqHBECItKA546L1ryyPUoONiiormL3A7SDQEgRVRqexAM0
	 Q3A5/icoe+ZQUStit8CxBeSs0ktZN6FW02yvVM6hpJtKpYcYmfDIewmbEbZQr0+FGqZUA
	 /ZnwTv9txereyQSMTLQ/qHvXpDNiKHoXKYmCTYyQwko0HnsNF6Hgrn/DdsyuMrsy3PVYT
	 dtrdMrNpho8hXT/X7IzlILoGLenag+l/mCxTlS8RMboS5tyk+5F/RxbeoWwRiI3kiGVSk
	 BkDm+oi87DRyyAeXA7jrSvsYSb2VuL87GqGTTUOCRvEXl12H6Bv5yX/3X/3Oed5TcXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=q6kTgQEvO6ETxpq9a/en8x4hl34AMlFZWSznD56c5ZQyyaRjkNBPJtOLYZuErtHdFH2T
	 9YNOjfvc+ESyxlMDSdbPBSB3FXvvRnpmY4eF3IUC0yBiwzaKZ1PhbC+C2nNY3OtkNngTe
	 Ll/TMt+l6dGBhQbcfbZ3gaU8voSX4Cma9ofop6Fn+AckEAVdlG0vbtWN5/LoWdWHzQS6k
	 hqqH5zUuNGP+1Y6Zl5b53+Aze/EiPJaqob+/bzaBcojqhqZ5sXQqBA14yuhgSbj7cbs8I
	 WG/HGGJIFjqtdY/QR7bsiJWrxceIoyya2+zdCY3Ro0VDH9TbvtqRn/pfCh9RETcwGew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUBrgZd0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0544606A686
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUBrgZd0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51721F000DB;
	Tue, 29 Dec 2026 12:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548584;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lUBrgZd0cSgoOXCOoJhb1WG8SYGSBajwqlJyE0qvP17bzA0oyj+1Yvkx4jM1g9vnV
	 PIHh0YYMm5lawWJoE61SDfFv8WoBnGVPecMGa5FeKAjzaxr5kUwh7qQAjS6lrvrVhv
	 WRVRWjBvxrNVgFN1NOHlNqrn9bDX6ztflY6LzxGjcpSEVjrQky3Emt9BmHBUR8kLwj
	 +TmOjwN2RPLp7Ou/DP1GxCNNeLaMjUICtv77aLul85K0mBVWatnO6tBcQN9c1++v9B
	 G4rNjxKllh7tyYpcvcvMpqF77axw0pUtTHrtm8Oe+Y7DGT3r/gFFrkLpsMqm65bNnM
	 RoMoiD0zH8l/g==
From: netdev-bot+sinfo@kernel.org
To: Aleksander Jan Bajkowski <olek2@wp.pl>
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 xiaofeis@codeaurora.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: qca8k: check for NULL phy in port_enable
Date: Tue, 29 Dec 2026 12:49:43 +0000
Message-ID: <179854858345.3287.12978290129843573171@kernel.org>
In-Reply-To: <20261229124436.1389523-1-olek2@wp.pl>
References: <20261229124436.1389523-1-olek2@wp.pl>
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
