Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966880;
	b=mr67r4Z2COKO/u4IS3vQVdHg3nXHRK+lvxHI09aFLDaQ3meEcdYoaELBoc8VhQN0Bsgi
	 hHI9ar4+B1eWh4GDPQGJzejD6immBcMjF0ANP6qw+XDo1B4yMaebjxiux99uhQtk2zUy+
	 xcTeSpVSaPKDJiBXn7fMyV8OZXFzxLpj9d4t8NRIFm6QwCX8UypomExx2vibt0yCe8B81
	 4p1rukQDlYlpAFZcZG0yPPVEabiGfWvRfeyz/QFK3aigEIWD+FZHX2OY23EcmWskgKfg/
	 duRSKnZiLPrwqtJbRyr94y4R7hv1QssKYbgEB8gJqc35BKIjwF8RjOYtyMKjVdcyZbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=pmGwN4z2o8catuaJDVbsF5zL7OqiDp6KsLFFrnX5Eug17nAZvrSIf/sfmn4DyEt+DWy7
	 6ZI+OWif2FyEQytmnb41VbkDH9D3q5DrxT5C/7xxiqQEJY0uFntDIv5LxKR9oo3O/oOQ4
	 Yiqo/6rTvx+TkXOg0sEVoCsQg/+tPMNSIIiJlLnRDrxrTbEanRuuMOnswo+79mPyv1hTQ
	 s3sCWqzGfi043lSrj/8E4/+dl+SZS7DR2GDE/izXa20buV4A+WrjsXxIbMJIbQEvKhRlt
	 Om0KpWmRF3a+a/sZt03n/mTWgt0QwpgBIzGmNKFQheFIG1oALZ8AtQgErz64ierAY8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lhV5JcXv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE34D606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 19:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lhV5JcXv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C9821F000D9;
	Tue, 22 Dec 2026 19:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966879;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lhV5JcXvOnysN98sjlAtowRqBhB/Uj7ECCkM8wWmwPM8ETNXrLOHJhVuDRuvKLWIz
	 eOLN90b35Wg0YToU0fYdWRcT2Q++CwMCDyC67hfKqSx0FFgiLisrl1SZNPL9kmpbr4
	 DAIG1s2dHLRo3x9buSyKZd3pxcgUfFEYfmMzxMwSmxFFHa8Lhr0iumwVxPPdybpYpv
	 CY+w2TQivNT1+rfmH1kXo403hTo/fvWT/zf7NzWFjNy8z4Y3KW/NATWq4v+7FoEp5s
	 8Nrh3vQoeV8Oy5QJtgWH1tLWSSNAtz9Z9xGEHwD571rlsl1Pbe9Zs8il4DSdx7hWxr
	 ZgqWlolbivhMw==
From: netdev-bot+sinfo@kernel.org
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, willemb@google.com,
 netdev@vger.kernel.org, dima.ruinskiy@intel.com, tactii@gmail.com,
 andrebrait@gmail.com, ivan.fedyunin@gmail.com
Subject: Re: [PATCH net 0/6][pull request] Intel Wired LAN Driver Updates
 2026-12-22 (e1000e)
Date: Tue, 22 Dec 2026 19:14:38 +0000
Message-ID: <179796687869.3287.17495111411129652472@kernel.org>
In-Reply-To: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
References: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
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
