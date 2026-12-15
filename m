Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292976;
	b=3lRsQB25iamAK0cW12+DuMDIdF836691V0SFRUq3OebJ+l8FfLPsdBvtdh6Z7eoIn4Zy
	 K23a9+4t/+OqjX0Hdoz1qTOs4nnHu4ErFzJ3YjlBlzcV5VBjlj7283jAjTnCMs+ndZl2Y
	 BzPZgUxN8lWoU3iJH0S8qmMhRvZnVHW5LSJR3MKB/DXReKH3NIYL+4V6cikuo6CN0p/Iq
	 Uo1u8dH4hM2sVYd78Y6tOPan7+d8p076MySNL5Rug6qCCPgEMtN9FwtLcetFemSa2Ghi4
	 MnXW1peDvp/8WqulIPu6CwVBPm3bqnlxppWJG7L1PazhCovugen7JSlOlOfFwc81lMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=NByepJIOal8Nm7jOn+77Futym5ApcEFLa4bEFX8boNdj+zWoFtsLQeiWhZFoEYKOaISk
	 kfZ87Bi2pIRqcAS82rxUna6aCzu6Jjeshz41m+LHuNna9zruXNxhhaKpRazbImAybjZXw
	 wADXMycwDOJ44hdko7689lS+wKvIBPnluzuE6wqYIt01vpszH3KWAGViqP2X562mWENFT
	 bRq7DUZr5ZL7ucM4pd8Cl/xlRkoCWhB2aLcwzT6cIXqCQip29+m08K1b6W6gSf0uU/RD9
	 unMNAw37PL+SgUH0/54JKG8igvw+M67P6J+7Oi0hk5O+JqroSn4lKtZx00zTbDGPT1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPaJmUbD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D5F606A31D;
	Tue, 15 Dec 2026 00:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPaJmUbD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D46DB1F00936;
	Tue, 15 Dec 2026 00:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292976;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nPaJmUbD9WTETyAlENQ0w53tjjgTkUN7XhsmGfgnhK1KHZYprfL9tkOnfO/IcNNW/
	 66tlJSlLJ3iP+GtDsFCW8U0DDQIfE5ww10PtSaOSdwWprUH/rOOezCS3fBsZy/kCLN
	 W+xL1TnYP5UmXiKa0Vn2H5VYFCPGSk6HN322bHiKVzcSvANceAFI9lDSYk+iuPvXet
	 vDNB5IrIQZOSFzWoglWgMXyNq4qcIZwOJ6A34i5aQtdNegz1FP6yOl4+JCkG6lbDVD
	 vp4cjKNNdYaMyt93T+n6cPCuiRuNSiOJJNhE+G/QWSC1deNkltpNYZeEkifjmnd3q5
	 DwaOgr7g73N/w==
From: netdev-bot+sinfo@kernel.org
To: Jens Axboe <axboe@kernel.dk>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
Date: Tue, 15 Dec 2026 00:02:55 +0000
Message-ID: <179729297541.3294.9474637488033416605@kernel.org>
In-Reply-To: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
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
